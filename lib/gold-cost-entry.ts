/**
 * Satış kalemlerinden otomatik altın maliyet kalemi oluşturma.
 *
 * Her satış gerçekleştiğinde (manuel, CSV, Etsy):
 *  1. sale_items'dan kalem başlıkları çekilir
 *  2. Başlık/ürün bilgisinden ayar (10K/14K) ve ağırlık tespit edilir
 *  3. Güncel altın fiyatıyla malzeme + işçilik maliyeti hesaplanır
 *  4. İki ayrı maliyet kalemi yazılır: "malzeme" ve "iscilik"
 *
 * Stok tutulmadığından tedarik satış sonrası yapılır — bu yüzden maliyet
 * satış anındaki altın fiyatına göre hesaplanır.
 */

import type { SupabaseClient } from "@supabase/supabase-js";

import { getGoldPricePerOunce } from "@/lib/gold-price";
import {
  detectKarat,
  extractWeightGrams,
  calculateGoldCost,
  detectLaborClass,
  SUPPLIER_LABOR_PER_PIECE_CENTS,
  type GoldCostBreakdown,
  type KaratType,
} from "@/lib/gold-cost";

export interface GoldCostResult {
  saleId: string;
  processed: number;
  skipped: number;
  goldCostCents: number;
  laborCostCents: number;
}

/**
 * Tek bir satış için altın maliyet kalemlerini oluşturur.
 *
 * İdempotent: aynı satış için zaten `source = 'gold_auto'` kaydı varsa atlar.
 * Bu sayede Etsy sync tekrar çalışsa bile çift maliyet yazılmaz.
 */
export async function createGoldCostForSale(
  supabase: SupabaseClient,
  saleId: string,
  orgId: string,
): Promise<GoldCostResult> {
  const result: GoldCostResult = {
    saleId,
    processed: 0,
    skipped: 0,
    goldCostCents: 0,
    laborCostCents: 0,
  };

  // Daha önce yazılmış KALEMLER (kalem-seviyesi idempotency). Satış seviyesinde
  // kontrol edilirse, çok kalemli siparişte bir kalem maliyetlenince sonradan
  // ağırlığı girilen diğer kalem asla işlenmez (Devin/Codex bulgusu). Yalnız
  // sale_item_id'si zaten gold_auto olan kalemleri atlarız.
  const { data: existing } = await supabase
    .from("costs")
    .select("sale_item_id")
    .eq("sale_id", saleId)
    // 'invoice' = Tamsan faturasından girilmiş GERÇEK maliyet; üstüne
    // otomatik tahmin yazılmaz (2026-08 kalibrasyon geri-doldurması).
    .in("source", ["gold_auto", "invoice"]);
  const costedItemIds = new Set(
    ((existing ?? []) as { sale_item_id: string | null }[])
      .map((r) => r.sale_item_id)
      .filter(Boolean) as string[],
  );

  // Satış bilgisi
  const { data: sale } = await supabase
    .from("sales")
    .select("order_date, status")
    .eq("id", saleId)
    .maybeSingle();
  // Tam iade ve iptalde tahmin yazılmaz (0211: DB de bu durumda tahmini siler).
  if (!sale || ["cancelled", "refunded"].includes((sale as { status: string }).status)) {
    return result;
  }
  const orderDate = (sale as { order_date: string }).order_date.slice(0, 10);

  // Satış kalemleri
  const { data: items } = await supabase
    .from("sale_items")
    .select("id, title, quantity, product_id, sku")
    .eq("sale_id", saleId);
  if (!items || items.length === 0) return result;

  type ItemRow = {
    id: string;
    title: string | null;
    quantity: number;
    product_id: string | null;
    sku: string | null;
  };
  const saleItems = items as ItemRow[];

  // Varyant ağırlıkları SKU'ya bağlı (product_variants.weight_grams) — asıl
  // güvenilir ağırlık kaynağı burası (products.weight_grams neredeyse boş).
  // Kalemin SKU'suyla eşleşen varyantın gramı/adı çekilir.
  const skus = [
    ...new Set(saleItems.map((i) => i.sku).filter(Boolean)),
  ] as string[];
  const variantMap = new Map<
    string,
    { weight_grams: number | null; name: string | null }
  >();
  if (skus.length > 0) {
    const { data: variants } = await supabase
      .from("product_variants")
      .select("sku, name, weight_grams")
      .eq("org_id", orgId)
      .in("sku", skus);
    for (const v of (variants ?? []) as {
      sku: string;
      name: string | null;
      weight_grams: number | null;
    }[]) {
      if (!variantMap.has(v.sku)) {
        variantMap.set(v.sku, { weight_grams: v.weight_grams, name: v.name });
      }
    }
  }

  // Ürün bilgisi (zenginleştirme alanları)
  const productIds = [
    ...new Set(saleItems.map((i) => i.product_id).filter(Boolean)),
  ] as string[];
  const productMap = new Map<
    string,
    {
      title: string;
      description: string | null;
      tags: string[] | null;
      materials: string[] | null;
      weight_grams: number | null;
    }
  >();
  if (productIds.length > 0) {
    const { data: products } = await supabase
      .from("products")
      .select("id, title, description, tags, materials, weight_grams")
      .in("id", productIds);
    for (const p of (products ?? []) as {
      id: string;
      title: string;
      description: string | null;
      tags: string[] | null;
      materials: string[] | null;
      weight_grams: number | null;
    }[]) {
      productMap.set(p.id, {
        title: p.title,
        description: p.description,
        tags: p.tags,
        materials: p.materials,
        weight_grams: p.weight_grams,
      });
    }
  }

  // Altın fiyatını çek
  const goldPricePerOunce = await getGoldPricePerOunce();

  // Org ayarlarından özel alım fiyatlarını çek
  const { data: orgData } = await supabase
    .from("organizations")
    .select("gold_settings")
    .eq("id", orgId)
    .maybeSingle();
  const gs = (orgData as { gold_settings?: { purchase_price_14k_cents?: number; purchase_price_10k_cents?: number; purchase_price_18k_cents?: number; labor_model?: string } } | null)?.gold_settings;
  // İşçilik modeli ORG-BAZLI seçilir: Tamsan kalibrasyonu (parça başına)
  // yalnız üreticisi Tamsan olan org'da geçerlidir (EON — gold_settings'te
  // labor_model='per_piece'). Jade ve diğerleri eski gram-başına modelde
  // kalır; tedarikçileri farklı, o veriye kalibre edilmedi.
  const perPieceLabor = gs?.labor_model === "per_piece";
  // YALNIZ org'un girdiği fiyatlar (Partial) — 18K boşsa calculateGoldCost
  // canlı spottan türetir (melt18 + 14K işçilik primi); malzeme/işçilik maliyet
  // satırları da böylece 18K için dürüst kırılımla yazılır.
  const customPurchasePrices: Partial<Record<KaratType, number>> = {};
  if (gs?.purchase_price_14k_cents) customPurchasePrices["14K"] = gs.purchase_price_14k_cents;
  if (gs?.purchase_price_10k_cents) customPurchasePrices["10K"] = gs.purchase_price_10k_cents;
  if (gs?.purchase_price_18k_cents) customPurchasePrices["18K"] = gs.purchase_price_18k_cents;

  // Maliyet kategorilerini çek
  const { data: cats } = await supabase
    .from("cost_categories")
    .select("id, key")
    .eq("org_id", orgId)
    .in("key", ["malzeme", "iscilik"]);
  const catMap = new Map<string, string>();
  for (const c of (cats ?? []) as { id: string; key: string }[]) {
    catMap.set(c.key, c.id);
  }

  const costRows: {
    org_id: string;
    category_id: string | null;
    description: string;
    amount_cents: number;
    currency: string;
    cost_date: string;
    vendor: string | null;
    sale_id: string;
    sale_item_id: string;
    source: string;
    notes: string | null;
  }[] = [];

  for (const item of saleItems) {
    // Kalem zaten maliyetlenmişse atla (kalem-seviyesi idempotency).
    if (costedItemIds.has(item.id)) continue;
    const prod = item.product_id ? productMap.get(item.product_id) : null;
    const variant = item.sku ? variantMap.get(item.sku) : null;
    const combinedTitle = prod?.title ?? item.title ?? variant?.name ?? "";
    const description = prod?.description ?? null;
    const tags = prod?.tags ?? null;
    const materials = prod?.materials ?? null;

    // Ayar tespiti başlığa ek olarak varyant adından da beslenir (varyant adı
    // çoğu zaman "14K …" taşır, ürüne bağlı olmayan kalemlerde tek ipucu odur).
    const karatText = [combinedTitle, variant?.name ?? ""]
      .filter(Boolean)
      .join(" ");
    const karat = detectKarat(karatText, tags, materials);
    // Ağırlık önceliği: satılan tam varyantın SKU'suna bağlı gram (en kesin) →
    // ürün gramı → son çare başlık/açıklama regex'i (gerçek veride ~%1.7 isabet).
    const weightGrams =
      variant?.weight_grams ??
      prod?.weight_grams ??
      extractWeightGrams(combinedTitle, description);

    if (!karat || !weightGrams) {
      result.skipped += item.quantity;
      continue;
    }

    const cost: GoldCostBreakdown = calculateGoldCost(
      goldPricePerOunce,
      karat,
      weightGrams,
      customPurchasePrices,
    );

    const qty = item.quantity || 1;
    const goldCents = cost.totalGoldCostCents * qty;
    // İşçilik: Tamsan org'unda parça-başına (2026-08 kalibrasyonu — eski
    // gram-başına model küçük yüzükleri %38'e kadar eksik maliyetliyordu);
    // diğer org'larda eski model (alım $/g − eritme $/g) aynen sürer.
    const laborClass = detectLaborClass(
      `${combinedTitle} ${variant?.name ?? ""} ${item.sku ?? ""}`,
    );
    const laborCents = perPieceLabor
      ? SUPPLIER_LABOR_PER_PIECE_CENTS[laborClass] * qty
      : cost.totalLaborCostCents * qty;

    result.goldCostCents += goldCents;
    result.laborCostCents += laborCents;
    result.processed += qty;

    const label = `${karat} ${weightGrams}g`;

    // Malzeme kalemi (altın değeri)
    costRows.push({
      org_id: orgId,
      category_id: catMap.get("malzeme") ?? null,
      description: `Altin malzeme — ${label} × ${qty} (${combinedTitle.slice(0, 60)})`,
      amount_cents: goldCents,
      currency: "USD",
      cost_date: orderDate,
      vendor: perPieceLabor ? "Creations By Tamsan" : "Altin Tedarik",
      sale_id: saleId,
      sale_item_id: item.id,
      source: "gold_auto",
      notes: `Ons: $${goldPricePerOunce} | Ayar: ${karat} | Agirlik: ${weightGrams}g | Adet: ${qty}`,
    });

    // İşçilik kalemi
    costRows.push({
      org_id: orgId,
      category_id: catMap.get("iscilik") ?? null,
      description: `Iscilik — ${label} × ${qty} (${combinedTitle.slice(0, 60)})`,
      amount_cents: laborCents,
      currency: "USD",
      cost_date: orderDate,
      vendor: perPieceLabor ? "Creations By Tamsan" : "Altin Tedarik",
      sale_id: saleId,
      sale_item_id: item.id,
      source: "gold_auto",
      notes: perPieceLabor
        ? `Iscilik sinifi: ${laborClass} (parça başına, Tamsan kalibrasyonu 2026-08)`
        : `Iscilik orani: %${(cost.laborMarkup * 100).toFixed(1)}`,
    });
  }

  if (costRows.length > 0) {
    await supabase.from("costs").insert(costRows);
  }

  return result;
}

/**
 * Birden fazla satış için toplu altın maliyet hesabı.
 * Geriye dönük (retroaktif) toplu işlem için kullanılır.
 */
export async function createGoldCostsForSales(
  supabase: SupabaseClient,
  saleIds: string[],
  orgId: string,
): Promise<{
  totalProcessed: number;
  totalSkipped: number;
  totalGoldCostCents: number;
  totalLaborCostCents: number;
}> {
  let totalProcessed = 0;
  let totalSkipped = 0;
  let totalGoldCostCents = 0;
  let totalLaborCostCents = 0;

  for (const saleId of saleIds) {
    const r = await createGoldCostForSale(supabase, saleId, orgId);
    totalProcessed += r.processed;
    totalSkipped += r.skipped;
    totalGoldCostCents += r.goldCostCents;
    totalLaborCostCents += r.laborCostCents;
  }

  return { totalProcessed, totalSkipped, totalGoldCostCents, totalLaborCostCents };
}

/**
 * Toplu/geriye dönük altın maliyeti — KÜME-tabanlı (`rebuild_gold_costs` RPC).
 *
 * Node döngüsü (processGoldCostsForRecentSales) satış başına birkaç sorgu atar;
 * on binlerce satışta 40sn cron bütçesine sığmaz. Bu yol tüm çözülebilir
 * kalemleri (SKU → product_variants.weight_grams) tek deyimde işler; ağırlık
 * girildikçe her çağrıda kendiliğinden dolar. RPC service_role ister —
 * çağıran istemci admin (service role) olmalı.
 *
 * @returns eklenen maliyet satırı sayısı (malzeme + işçilik).
 */
export async function rebuildGoldCostsBulk(
  supabase: SupabaseClient,
  orgId: string,
): Promise<number> {
  const goldPricePerOunce = await getGoldPricePerOunce();
  const { data, error } = await supabase.rpc("rebuild_gold_costs", {
    p_org_id: orgId,
    p_gold_price_per_ounce: goldPricePerOunce,
  });
  if (error) throw new Error(error.message);
  return (data as number) ?? 0;
}

/**
 * Henüz gold_auto maliyeti olmayan tüm satışları bulup işler.
 * Etsy senkronizasyonu sonrası veya geriye dönük toplu hesaplama için.
 */
export async function processGoldCostsForRecentSales(
  supabase: SupabaseClient,
  orgId: string,
): Promise<{
  totalProcessed: number;
  totalSkipped: number;
  totalGoldCostCents: number;
  totalLaborCostCents: number;
}> {
  const emptyResult = {
    totalProcessed: 0,
    totalSkipped: 0,
    totalGoldCostCents: 0,
    totalLaborCostCents: 0,
  };

  // Tüm geçerli satış ID'lerini çek
  const { data: allSales } = await supabase
    .from("sales")
    .select("id")
    .eq("org_id", orgId)
    .not("status", "in", "(cancelled,refunded)");
  if (!allSales || allSales.length === 0) return emptyResult;

  // Zaten gold_auto maliyeti olan satış ID'lerini çek
  const { data: existingCosts } = await supabase
    .from("costs")
    .select("sale_id")
    .eq("org_id", orgId)
    .eq("source", "gold_auto")
    .not("sale_id", "is", null);

  const processedSet = new Set(
    ((existingCosts ?? []) as { sale_id: string }[]).map((r) => r.sale_id),
  );

  const pendingSaleIds = (allSales as { id: string }[])
    .map((s) => s.id)
    .filter((id) => !processedSet.has(id));

  if (pendingSaleIds.length === 0) return emptyResult;

  return createGoldCostsForSales(supabase, pendingSaleIds, orgId);
}
