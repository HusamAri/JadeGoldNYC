import type { MappedSale, MappedSaleItem } from "@/lib/csv/types";

/**
 * CSV içe aktarma kararları (saf, test edilebilir).
 *
 * Kurallar:
 *  - Etsy API'sinden ya da elle girilmiş bir sipariş CSV ile EZİLMEZ: API
 *    kaydı iade, ücret ve durum bilgisini taşır, CSV taşımaz.
 *  - Kalem hiç silinmez: kaleme maliyet, üretici ve aşama bağlıdır
 *    (sale_item_production silmede kaskad gider, costs bağını kaybeder).
 *  - Kalem Etsy işlem numarasıyla (etsy_transaction_id) eşlenir.
 */

export interface ExistingSaleRef {
  id: string;
  source: string | null;
  grand_total_cents?: number | null;
  order_date?: string | null;
}

const utcDay = (iso: string) => new Date(iso).toISOString().slice(0, 10);

/**
 * Korunan (API) sipariş ile dosyadaki satırı karşılaştırır: dosya Etsy'nin
 * kendi dökümüdür, panel onunla tutmalı. Tutuyorsa null, tutmuyorsa farkın
 * okunur açıklaması döner.
 */
export function compareKept(
  existing: ExistingSaleRef,
  sale: Pick<MappedSale, "order_no" | "grand_total_cents" | "order_date">,
): string | null {
  const diffs: string[] = [];
  const fmt = (c: number) => (c / 100).toFixed(2);
  if (
    existing.grand_total_cents != null &&
    sale.grand_total_cents > 0 &&
    Number(existing.grand_total_cents) !== sale.grand_total_cents
  ) {
    diffs.push(
      `toplam dosyada ${fmt(sale.grand_total_cents)}, panelde ${fmt(Number(existing.grand_total_cents))}`,
    );
  }
  if (existing.order_date && utcDay(existing.order_date) !== utcDay(sale.order_date)) {
    diffs.push(
      `gün dosyada ${utcDay(sale.order_date)}, panelde ${utcDay(existing.order_date)}`,
    );
  }
  return diffs.length ? `Sipariş ${sale.order_no ?? "?"}: ${diffs.join("; ")}` : null;
}

export type SaleDecision = "insert" | "update" | "keep";

export function decideSale(existing: ExistingSaleRef | undefined): SaleDecision {
  if (!existing) return "insert";
  return existing.source === "csv" ? "update" : "keep";
}

export interface ExistingItemRef {
  id: string;
  etsy_transaction_id: number | null;
}

export interface ItemPlan {
  /** Var olan kalem: yalnız alanları güncellenir (id korunur). */
  update: { id: string; item: MappedSaleItem }[];
  insert: MappedSaleItem[];
  /** İşlem numarası olmadığı için eşlenemeyen, yazılmayan kalem sayısı. */
  skipped: number;
}

export function planItems(
  existing: ExistingItemRef[],
  incoming: MappedSaleItem[],
): ItemPlan {
  const byTx = new Map<number, string>();
  for (const e of existing) {
    if (e.etsy_transaction_id != null) byTx.set(Number(e.etsy_transaction_id), e.id);
  }
  const plan: ItemPlan = { update: [], insert: [], skipped: 0 };
  const seen = new Set<number>();
  for (const item of incoming) {
    const tx = item.etsy_transaction_id;
    if (tx == null) {
      // Kimliksiz kalem: sipariş boşsa eklenir, doluysa çift kayıt riski
      // yüzünden yazılmaz.
      if (existing.length === 0) plan.insert.push(item);
      else plan.skipped++;
      continue;
    }
    if (seen.has(tx)) {
      plan.skipped++;
      continue;
    }
    seen.add(tx);
    const id = byTx.get(tx);
    if (id) plan.update.push({ id, item });
    else plan.insert.push(item);
  }
  return plan;
}
