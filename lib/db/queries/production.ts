import { createClient } from "@/lib/supabase/server";
import { fetchAllPages } from "@/lib/db/queries/listings";
import type { Producer, ProductGroup, ProductionStage } from "@/lib/types";

/**
 * Sipariş takibi sorguları (0205): üreticiler, aşamalar, ürün grupları.
 * Multi-tenant kilidi: org_id AÇIKÇA eşlenir (RLS'e yaslanılmaz).
 */

export async function listProducers(orgId: string): Promise<Producer[]> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("producers")
    .select("id, org_id, name, role, phone, note, active, sort_order")
    .eq("org_id", orgId)
    .order("active", { ascending: false })
    .order("sort_order", { ascending: true })
    .order("name", { ascending: true });
  if (error) throw new Error(`Üreticiler okunamadı: ${error.message}`);
  return (data ?? []) as Producer[];
}

async function readStages(orgId: string): Promise<ProductionStage[]> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("production_stages")
    .select("id, org_id, key, label, kind, sort_order, color")
    .eq("org_id", orgId)
    .order("sort_order", { ascending: true });
  if (error) throw new Error(`Aşamalar okunamadı: ${error.message}`);
  return (data ?? []) as ProductionStage[];
}

async function readGroups(orgId: string): Promise<ProductGroup[]> {
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("product_groups")
    .select(
      "id, org_id, name, color, include_keywords, exclude_keywords, is_fallback, sort_order",
    )
    .eq("org_id", orgId)
    .order("sort_order", { ascending: true });
  if (error) throw new Error(`Gruplar okunamadı: ${error.message}`);
  return (data ?? []) as ProductGroup[];
}

/** Yeni kurulan mağazada varsayılan aşama ve gruplar yoksa bir kez tohumlanır. */
async function ensureDefaults(orgId: string): Promise<void> {
  const supabase = await createClient();
  const { error } = await supabase.rpc("ensure_production_defaults", { p_org: orgId });
  if (error) console.error("[production] varsayılanlar tohumlanamadı:", error.message);
}

export async function listStages(orgId: string): Promise<ProductionStage[]> {
  let rows = await readStages(orgId);
  if (rows.length === 0) {
    await ensureDefaults(orgId);
    rows = await readStages(orgId);
  }
  return rows;
}

export async function listGroups(orgId: string): Promise<ProductGroup[]> {
  let rows = await readGroups(orgId);
  if (rows.length === 0) {
    await ensureDefaults(orgId);
    rows = await readGroups(orgId);
  }
  return rows;
}

/**
 * Grup başına satılan kalem sayısı (kuralların canlı etkisi). Sayı display
 * limitinden türetilmez: dar kolonla TAM küme okunur.
 */
export async function countItemsByGroup(orgId: string): Promise<Map<string, number>> {
  const supabase = await createClient();
  type Row = { group_id: string | null };
  const rows = await fetchAllPages<Row>((from, to) =>
    supabase
      .from("sale_item_ops")
      .select("group_id")
      .eq("org_id", orgId)
      .order("sale_item_id", { ascending: true })
      .range(from, to) as unknown as PromiseLike<{
      data: Row[] | null;
      error: { message: string } | null;
    }>,
  );
  const out = new Map<string, number>();
  for (const r of rows) {
    const k = r.group_id ?? "none";
    out.set(k, (out.get(k) ?? 0) + 1);
  }
  return out;
}
