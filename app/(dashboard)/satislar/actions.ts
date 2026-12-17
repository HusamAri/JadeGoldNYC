"use server";

import { revalidatePath } from "next/cache";

import { createClient } from "@/lib/supabase/server";
import { requireMembership } from "@/lib/auth";
import {
  manualSaleSchema,
  saleFormSchema,
  type ManualSaleValues,
  type SaleFormValues,
} from "@/lib/validations/sale";
import { upsertSaleItemCosts } from "@/app/(dashboard)/satislar/maliyet/actions";
import { parseMoneyToCents } from "@/lib/money";
import { createGoldCostForSale } from "@/lib/gold-cost-entry";

export interface SaleActionResult {
  ok?: boolean;
  id?: string;
  error?: string;
  fieldErrors?: Record<string, string[]>;
}

function toRow(values: SaleFormValues) {
  const row = {
    order_no: values.order_no || null,
    buyer_name: values.buyer_name || null,
    buyer_email: values.buyer_email || null,
    status: values.status,
    order_date: new Date(values.order_date).toISOString(),
    ship_country: values.ship_country || null,
    item_total_cents: parseMoneyToCents(values.item_total),
    shipping_cents: parseMoneyToCents(values.shipping),
    tax_cents: parseMoneyToCents(values.tax),
    discount_cents: parseMoneyToCents(values.discount),
    etsy_fees_cents: parseMoneyToCents(values.etsy_fees),
    grand_total_cents: parseMoneyToCents(values.grand_total),
    currency: (values.currency || "USD").toUpperCase(),
    notes: values.notes || null,
  };
  if (!row.grand_total_cents) {
    // item_total indirim SONRASI nettir; indirim bir daha düşülmez.
    row.grand_total_cents =
      row.item_total_cents + row.shipping_cents + row.tax_cents;
  }
  return row;
}

export async function createSale(
  values: SaleFormValues,
): Promise<SaleActionResult> {
  const parsed = saleFormSchema.safeParse(values);
  if (!parsed.success) {
    return {
      error: "Form geçersiz.",
      fieldErrors: parsed.error.flatten().fieldErrors,
    };
  }
  const m = await requireMembership();
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("sales")
    .insert({
      ...toRow(parsed.data),
      org_id: m.org_id,
      source: "manual",
      created_by: m.user_id,
    })
    .select("id")
    .single();
  if (error) return { error: error.message };

  const saleId = (data as { id: string }).id;

  // Altın maliyet kalemlerini otomatik oluştur (arka planda, hatayı yut)
  createGoldCostForSale(supabase, saleId, m.org_id).catch(() => {});

  revalidatePath("/satislar");
  revalidatePath("/maliyetler");
  revalidatePath("/panel");
  return { ok: true, id: saleId };
}

export async function updateSale(
  id: string,
  values: SaleFormValues,
): Promise<SaleActionResult> {
  const parsed = saleFormSchema.safeParse(values);
  if (!parsed.success) {
    return {
      error: "Form geçersiz.",
      fieldErrors: parsed.error.flatten().fieldErrors,
    };
  }
  await requireMembership();
  const supabase = await createClient();
  const { error } = await supabase
    .from("sales")
    .update(toRow(parsed.data))
    .eq("id", id);
  if (error) return { error: error.message };

  revalidatePath("/satislar");
  revalidatePath(`/satislar/${id}`);
  revalidatePath("/panel");
  return { ok: true, id };
}

export async function deleteSale(id: string): Promise<{ error?: string }> {
  await requireMembership();
  const supabase = await createClient();
  const { error } = await supabase.from("sales").delete().eq("id", id);
  if (error) return { error: error.message };

  revalidatePath("/satislar");
  revalidatePath("/panel");
  return {};
}

// ── Elle satış: sipariş + kalemler + kalem maliyetleri ─────────────────────

export interface ManualSaleResult extends SaleActionResult {
  /** Satış yazıldı ama bazı maliyetler yazılamadıysa sebebi. */
  warning?: string;
}

const COST_KEYS = ["gold", "silver", "labor", "gem", "packaging", "other"] as const;

/**
 * Sipariş ve kalemleri `create_manual_sale` RPC'siyle TEK işlemde yazar (0206);
 * ardından girilen kalem maliyetlerini mevcut kalem maliyeti yolundan geçirir.
 * Maliyet yazımı başarısız olursa satış geri alınmaz: kalem "maliyeti eksik"
 * olarak görünür ve Satış & Maliyet tablosundan tamamlanır.
 */
export async function createManualSale(values: ManualSaleValues): Promise<ManualSaleResult> {
  const parsed = manualSaleSchema.safeParse(values);
  if (!parsed.success)
    return { error: parsed.error.issues[0]?.message ?? "Form geçersiz." };
  const v = parsed.data;
  await requireMembership();

  const items = v.items.map((it) => ({
    title: it.title,
    sku: it.sku,
    quantity: Math.max(1, parseInt(it.quantity || "1", 10) || 1),
    unit_price_cents: parseMoneyToCents(it.unit_price),
  }));
  if (items.some((it) => it.unit_price_cents < 0)) return { error: "Birim fiyat eksi olamaz." };

  const supabase = await createClient();
  const { data, error } = await supabase.rpc("create_manual_sale", {
    p: {
      order_date: v.order_date,
      order_no: v.order_no,
      buyer_name: v.buyer_name,
      ship_country: v.ship_country,
      status: v.status,
      currency: v.currency.toUpperCase(),
      shipping_cents: parseMoneyToCents(v.shipping),
      tax_cents: parseMoneyToCents(v.tax),
      discount_cents: parseMoneyToCents(v.discount),
      etsy_fees_cents: parseMoneyToCents(v.etsy_fees),
      notes: v.notes,
      items,
    },
  });
  if (error) return { error: error.message };
  const out = data as { sale_id: string; item_ids: string[] } | null;
  if (!out?.sale_id || out.item_ids.length !== items.length)
    return { error: "Satış yazıldı ama kalem kimlikleri okunamadı; Satışlar listesini kontrol edin." };

  const failures: string[] = [];
  for (let i = 0; i < v.items.length; i++) {
    const it = v.items[i];
    if (!COST_KEYS.some((k) => parseMoneyToCents(it[k]) > 0)) continue;
    // Yalnız girilen türler gönderilir (boş alan "sil" anlamına gelir, yeni kalemde gereksiz).
    const entered = Object.fromEntries(
      COST_KEYS.filter((k) => parseMoneyToCents(it[k]) > 0).map((k) => [k, it[k]]),
    );
    const res = await upsertSaleItemCosts({ sale_item_id: out.item_ids[i], ...entered });
    if (res?.error) failures.push(`${it.title}: ${res.error}`);
  }

  revalidatePath("/satislar");
  revalidatePath("/satislar/maliyet");
  revalidatePath("/siparisler");
  revalidatePath("/panel");
  return {
    ok: true,
    id: out.sale_id,
    warning: failures.length
      ? `Satış kaydedildi; ${failures.length} kalemin maliyeti yazılamadı (${failures[0]}).`
      : undefined,
  };
}
