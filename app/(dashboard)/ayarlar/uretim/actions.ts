"use server";

import { revalidatePath } from "next/cache";

import { createClient } from "@/lib/supabase/server";
import { requireMembership, isManager, MANAGER_ONLY_ERROR } from "@/lib/auth";
import {
  groupSchema,
  parseKeywords,
  producerSchema,
  stageSchema,
  type GroupValues,
  type ProducerValues,
  type StageValues,
} from "@/lib/validations/production";

export interface ProductionActionResult {
  ok?: boolean;
  error?: string;
}

const PATHS = ["/ayarlar/uretim", "/siparisler", "/satislar/maliyet"];

function done(): ProductionActionResult {
  for (const p of PATHS) revalidatePath(p);
  return { ok: true };
}

function friendly(message: string, what: string): string {
  if (/duplicate key|_uq/i.test(message)) return `Bu isimde bir ${what} zaten var.`;
  return message;
}

async function manager() {
  const m = await requireMembership();
  return isManager(m.role) ? m : null;
}

// ── Üreticiler ─────────────────────────────────────────────────────────────

export async function saveProducer(values: ProducerValues): Promise<ProductionActionResult> {
  const m = await manager();
  if (!m) return { error: MANAGER_ONLY_ERROR };
  const parsed = producerSchema.safeParse(values);
  if (!parsed.success) return { error: parsed.error.issues[0]?.message ?? "Geçersiz veri" };
  const v = parsed.data;
  const row = {
    name: v.name,
    role: v.role,
    phone: v.phone || null,
    note: v.note || null,
    active: v.active,
  };
  const supabase = await createClient();
  const { error } = v.id
    ? await supabase.from("producers").update(row).eq("id", v.id).eq("org_id", m.org_id)
    : await supabase.from("producers").insert({ ...row, org_id: m.org_id });
  if (error) return { error: friendly(error.message, "üretici") };
  return done();
}

// ── Aşamalar ───────────────────────────────────────────────────────────────

export async function saveStage(values: StageValues): Promise<ProductionActionResult> {
  const m = await manager();
  if (!m) return { error: MANAGER_ONLY_ERROR };
  const parsed = stageSchema.safeParse(values);
  if (!parsed.success) return { error: parsed.error.issues[0]?.message ?? "Geçersiz veri" };
  const v = parsed.data;
  const supabase = await createClient();

  if (v.id) {
    const { error } = await supabase
      .from("production_stages")
      .update({ label: v.label, kind: v.kind })
      .eq("id", v.id)
      .eq("org_id", m.org_id);
    if (error) return { error: error.message };
    return done();
  }

  const { data: last, error: lastError } = await supabase
    .from("production_stages")
    .select("sort_order")
    .eq("org_id", m.org_id)
    .order("sort_order", { ascending: false })
    .limit(1);
  if (lastError) return { error: lastError.message };
  const { error } = await supabase.from("production_stages").insert({
    org_id: m.org_id,
    key: `custom_${crypto.randomUUID().slice(0, 8)}`,
    label: v.label,
    kind: v.kind,
    sort_order: ((last?.[0]?.sort_order as number | undefined) ?? 0) + 10,
  });
  if (error) return { error: error.message };
  return done();
}

/** Aşamayı bir sıra yukarı ya da aşağı taşır (komşusuyla sort_order değiştirir). */
export async function moveStage(id: string, dir: "up" | "down"): Promise<ProductionActionResult> {
  const m = await manager();
  if (!m) return { error: MANAGER_ONLY_ERROR };
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("production_stages")
    .select("id, sort_order")
    .eq("org_id", m.org_id)
    .order("sort_order", { ascending: true });
  if (error) return { error: error.message };
  const rows = (data ?? []) as { id: string; sort_order: number }[];
  const i = rows.findIndex((r) => r.id === id);
  const j = dir === "up" ? i - 1 : i + 1;
  if (i < 0 || j < 0 || j >= rows.length) return { ok: true };
  [rows[i], rows[j]] = [rows[j], rows[i]];
  // Sırayı baştan numaralar: eşit sort_order değerleri de böylece ayrışır.
  for (let k = 0; k < rows.length; k++) {
    const want = (k + 1) * 10;
    if (rows[k].sort_order === want) continue;
    const { error: e } = await supabase
      .from("production_stages")
      .update({ sort_order: want })
      .eq("id", rows[k].id)
      .eq("org_id", m.org_id);
    if (e) return { error: e.message };
  }
  return done();
}

/** Yalnız hiçbir kalemin kullanmadığı aşama silinir (silinen aşama kalemleri "aşamasız" bırakırdı). */
export async function deleteStage(id: string): Promise<ProductionActionResult> {
  const m = await manager();
  if (!m) return { error: MANAGER_ONLY_ERROR };
  const supabase = await createClient();
  const { count, error: countError } = await supabase
    .from("sale_item_production")
    .select("sale_item_id", { count: "exact", head: true })
    .eq("org_id", m.org_id)
    .eq("stage_id", id);
  if (countError) return { error: countError.message };
  if ((count ?? 0) > 0)
    return { error: `Bu aşamada ${count} kalem var. Önce onları başka aşamaya taşıyın.` };
  const { error } = await supabase
    .from("production_stages")
    .delete()
    .eq("id", id)
    .eq("org_id", m.org_id);
  if (error) return { error: error.message };
  return done();
}

// ── Gruplar ────────────────────────────────────────────────────────────────

export async function saveGroup(values: GroupValues): Promise<ProductionActionResult> {
  const m = await manager();
  if (!m) return { error: MANAGER_ONLY_ERROR };
  const parsed = groupSchema.safeParse(values);
  if (!parsed.success) return { error: parsed.error.issues[0]?.message ?? "Geçersiz veri" };
  const v = parsed.data;
  const supabase = await createClient();

  // Yedek grubun işareti kaldırılamaz: mağaza yedeksiz kalır ve eşleşmeyen
  // kalemler hiçbir gruba düşmez. Önce başka bir grup yedek yapılır.
  if (v.id && !v.is_fallback) {
    const { data: cur, error: curError } = await supabase
      .from("product_groups")
      .select("is_fallback")
      .eq("id", v.id)
      .eq("org_id", m.org_id)
      .maybeSingle();
    if (curError) return { error: curError.message };
    if (cur?.is_fallback)
      return { error: "Bu grup yedek grup. Önce başka bir grubu yedek yapın; işaret kendiliğinden buradan kalkar." };
  }

  // Mağaza başına tek yedek grup: yenisi işaretlenirse eskisinin işareti önce kalkar.
  if (v.is_fallback) {
    let q = supabase
      .from("product_groups")
      .update({ is_fallback: false })
      .eq("org_id", m.org_id)
      .eq("is_fallback", true);
    if (v.id) q = q.neq("id", v.id);
    const { error } = await q;
    if (error) return { error: error.message };
  }

  const row = {
    name: v.name,
    include_keywords: parseKeywords(v.include),
    exclude_keywords: parseKeywords(v.exclude),
    is_fallback: v.is_fallback,
  };
  if (v.id) {
    const { error } = await supabase
      .from("product_groups")
      .update(row)
      .eq("id", v.id)
      .eq("org_id", m.org_id);
    if (error) return { error: friendly(error.message, "grup") };
    return done();
  }
  const { data: last, error: lastError } = await supabase
    .from("product_groups")
    .select("sort_order")
    .eq("org_id", m.org_id)
    .order("sort_order", { ascending: false })
    .limit(1);
  if (lastError) return { error: lastError.message };
  const { error } = await supabase.from("product_groups").insert({
    ...row,
    org_id: m.org_id,
    sort_order: ((last?.[0]?.sort_order as number | undefined) ?? 0) + 10,
  });
  if (error) return { error: friendly(error.message, "grup") };
  return done();
}

export async function deleteGroup(id: string): Promise<ProductionActionResult> {
  const m = await manager();
  if (!m) return { error: MANAGER_ONLY_ERROR };
  const supabase = await createClient();
  const { data, error: readError } = await supabase
    .from("product_groups")
    .select("is_fallback")
    .eq("id", id)
    .eq("org_id", m.org_id)
    .maybeSingle();
  if (readError) return { error: readError.message };
  if (!data) return { error: "Grup bulunamadı." };
  if (data.is_fallback)
    return { error: "Yedek grup silinemez: eşleşmeyen kalemler oraya düşer. Önce başka bir grubu yedek yapın." };
  const { error } = await supabase
    .from("product_groups")
    .delete()
    .eq("id", id)
    .eq("org_id", m.org_id);
  if (error) return { error: error.message };
  return done();
}
