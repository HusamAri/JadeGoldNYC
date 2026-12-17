import { createClient } from "@/lib/supabase/server";
import { fetchAllPages } from "@/lib/db/queries/listings";
import type { SaleItemPnlRow } from "@/lib/pnl";
import type { StageKind } from "@/lib/types";

/**
 * Sipariş Takibi sorguları: `sale_item_ops` görünümü (security_invoker → RLS).
 * Multi-tenant kilidi: org_id AÇIKÇA eşlenir.
 */

export interface OrderOpsRow extends SaleItemPnlRow {
  sale_source: string | null;
  message_from_buyer: string | null;
  expected_ship_date: string | null;
  image_url: string | null;
  producer_id: string | null;
  producer_name: string | null;
  shipper_id: string | null;
  shipper_name: string | null;
  production_note: string | null;
  production_updated_at: string | null;
  stage_id: string | null;
  stage_label: string | null;
  stage_kind: StageKind | null;
  stage_color: string | null;
  stage_sort: number | null;
  /** true = aşama elle seçilmedi ya da Etsy (kargolandı/iptal) öne geçti. */
  stage_auto: boolean;
  group_id: string | null;
  group_name: string | null;
  group_color: string | null;
  group_manual: boolean;
  due_date: string | null;
  is_late: boolean | null;
}

export type OrderView = "acik" | "gec" | "tumu";

export interface OrderListOptions {
  search?: string;
  view?: OrderView;
  groupId?: string;
  stageId?: string;
  /** Üretici id'si ya da "none" (atanmamış). */
  producerId?: string;
  from?: string;
  to?: string;
  limit?: number;
  offset?: number;
}

const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
export const isUuid = (v: string | undefined): v is string => !!v && UUID_RE.test(v);

function sanitize(term: string): string {
  return term.replace(/[,()%*]/g, " ").trim();
}

interface OpsBuilder {
  eq(c: string, v: string | boolean): OpsBuilder;
  is(c: string, v: null): OpsBuilder;
  gte(c: string, v: string): OpsBuilder;
  lte(c: string, v: string): OpsBuilder;
  in(c: string, v: string[]): OpsBuilder;
  or(f: string): OpsBuilder;
}

/** `skip`: sayaçlar kendi boyutunu süzmeden okur (aşama çipi diğer aşamaları da saymalı). */
function applyFilters<T>(
  query: T,
  orgId: string,
  o: OrderListOptions,
  skip: { stage?: boolean; view?: boolean } = {},
): T {
  let q = (query as unknown as OpsBuilder).eq("org_id", orgId);
  if (o.from) q = q.gte("order_date", o.from);
  if (o.to) q = q.lte("order_date", o.to);
  if (isUuid(o.groupId)) q = q.eq("group_id", o.groupId);
  if (o.producerId === "none") q = q.is("producer_id", null);
  else if (isUuid(o.producerId)) q = q.eq("producer_id", o.producerId);
  if (!skip.stage && isUuid(o.stageId)) q = q.eq("stage_id", o.stageId);
  if (!skip.view) {
    // Aşama açıkça seçildiyse görünüm süzgeci uygulanmaz (bitmiş aşama da listelenebilsin).
    if (o.view === "gec") q = q.eq("is_late", true);
    else if ((o.view ?? "acik") === "acik" && !isUuid(o.stageId))
      q = q.in("stage_kind", ["todo", "doing"]);
  }
  if (o.search) {
    const s = sanitize(o.search);
    if (s)
      q = q.or(
        `order_no.ilike.%${s}%,title.ilike.%${s}%,sku.ilike.%${s}%,buyer_name.ilike.%${s}%,production_note.ilike.%${s}%`,
      );
  }
  return q as unknown as T;
}

export async function listOrderItems(orgId: string, opts: OrderListOptions = {}) {
  const supabase = await createClient();
  const limit = opts.limit ?? 50;
  const offset = opts.offset ?? 0;
  // Açık işlerde en eski sipariş üstte (ilk yapılacak iş); "tümü"nde en yeni üstte.
  const oldestFirst = (opts.view ?? "acik") !== "tumu";
  const { data, count, error } = await applyFilters(
    supabase.from("sale_item_ops").select("*", { count: "exact" }),
    orgId,
    opts,
  )
    .order("order_date", { ascending: oldestFirst })
    .order("sale_item_id", { ascending: true })
    .range(offset, offset + limit - 1);
  if (error) throw new Error(`Sipariş kalemleri okunamadı: ${error.message}`);
  return { rows: (data ?? []) as OrderOpsRow[], count: count ?? 0, limit, offset };
}

export interface OrderCounts {
  total: number;
  open: number;
  late: number;
  unassignedOpen: number;
  byStage: Map<string, number>;
  /** Üretici başına AÇIK kalem (iş yükü). */
  openByProducer: Map<string, number>;
}

/**
 * Sayaçlar dar kolonla TAM kümeden kurulur (display limitinden sayı türetilmez).
 * Grup, üretici, dönem ve arama süzgeçleri uygulanır; aşama ve görünüm uygulanmaz.
 */
export async function getOrderCounts(
  orgId: string,
  opts: OrderListOptions = {},
): Promise<OrderCounts> {
  const supabase = await createClient();
  type Row = {
    stage_id: string | null;
    stage_kind: StageKind | null;
    producer_id: string | null;
    is_late: boolean | null;
  };
  const rows = await fetchAllPages<Row>((from, to) =>
    applyFilters(
      supabase.from("sale_item_ops").select("stage_id, stage_kind, producer_id, is_late"),
      orgId,
      opts,
      { stage: true, view: true },
    )
      .order("sale_item_id", { ascending: true })
      .range(from, to) as unknown as PromiseLike<{
      data: Row[] | null;
      error: { message: string } | null;
    }>,
  );
  const out: OrderCounts = {
    total: rows.length,
    open: 0,
    late: 0,
    unassignedOpen: 0,
    byStage: new Map(),
    openByProducer: new Map(),
  };
  for (const r of rows) {
    if (r.stage_id) out.byStage.set(r.stage_id, (out.byStage.get(r.stage_id) ?? 0) + 1);
    const open = r.stage_kind === "todo" || r.stage_kind === "doing";
    if (!open) continue;
    out.open += 1;
    if (r.is_late) out.late += 1;
    if (r.producer_id)
      out.openByProducer.set(r.producer_id, (out.openByProducer.get(r.producer_id) ?? 0) + 1);
    else out.unassignedOpen += 1;
  }
  return out;
}
