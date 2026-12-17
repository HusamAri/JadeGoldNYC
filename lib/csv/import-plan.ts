import type { MappedSaleItem } from "@/lib/csv/types";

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
