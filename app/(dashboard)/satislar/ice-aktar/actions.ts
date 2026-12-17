"use server";

import { revalidatePath } from "next/cache";

import { createClient } from "@/lib/supabase/server";
import { requireMembership } from "@/lib/auth";
import { logAudit } from "@/lib/audit";
import { createGoldCostsForSales } from "@/lib/gold-cost-entry";
import {
  compareKept,
  decideSale,
  planItems,
  type ExistingItemRef,
  type ExistingSaleRef,
} from "@/lib/csv/import-plan";
import type { MappedSale, MappedSaleItem } from "@/lib/csv/types";

export interface CommitImportResult {
  ok?: boolean;
  imported?: number;
  skipped?: number;
  /** Etsy API'sinden ya da elle girildiği için dokunulmayan sipariş. */
  kept?: number;
  /** Korunanlardan dosyayla (toplam ve gün) tutanlar. */
  matched?: number;
  mismatches?: string[];
  error?: string;
}

export async function commitSalesImport(input: {
  filename: string;
  template: string;
  sales: MappedSale[];
}): Promise<CommitImportResult> {
  const m = await requireMembership();
  const supabase = await createClient();

  if (!input.sales.length) {
    return { error: "İçe aktarılacak satır bulunamadı." };
  }

  const { data: batch, error: be } = await supabase
    .from("csv_imports")
    .insert({
      org_id: m.org_id,
      module: "sales",
      filename: input.filename,
      mapping_template: input.template,
      status: "previewed",
      row_count: input.sales.length,
      created_by: m.user_id,
      raw_preview: input.sales.slice(0, 20),
    })
    .select("id")
    .single();
  if (be) return { error: be.message };
  const importId = (batch as { id: string }).id;

  let imported = 0;
  let skipped = 0;
  let kept = 0;
  let matched = 0;
  const mismatches: string[] = [];
  const errors: string[] = [];
  const newSaleIds: string[] = [];

  // Var olan siparişler tek seferde okunur: API ya da elle girilmiş kayıt
  // CSV ile ezilmez (lib/csv/import-plan.ts).
  const receiptIds = [
    ...new Set(
      input.sales
        .map((s) => s.etsy_receipt_id)
        .filter((v): v is number => v != null),
    ),
  ];
  const existingByReceipt = new Map<number, ExistingSaleRef>();
  for (let i = 0; i < receiptIds.length; i += 300) {
    const { data, error } = await supabase
      .from("sales")
      .select("id, source, etsy_receipt_id, grand_total_cents, order_date")
      .eq("org_id", m.org_id)
      .in("etsy_receipt_id", receiptIds.slice(i, i + 300));
    if (error) return { error: error.message };
    for (const r of (data ?? []) as {
      id: string;
      source: string | null;
      etsy_receipt_id: number | string;
      grand_total_cents: number | null;
      order_date: string | null;
    }[]) {
      existingByReceipt.set(Number(r.etsy_receipt_id), r);
    }
  }

  for (const s of input.sales) {
    const fields = {
      order_no: s.order_no,
      buyer_name: s.buyer_name,
      buyer_email: s.buyer_email,
      status: s.status,
      order_date: s.order_date,
      ship_country: s.ship_country,
      item_total_cents: s.item_total_cents,
      shipping_cents: s.shipping_cents,
      tax_cents: s.tax_cents,
      discount_cents: s.discount_cents,
      etsy_fees_cents: s.etsy_fees_cents,
      grand_total_cents: s.grand_total_cents,
      currency: s.currency,
      csv_import_id: importId,
    };

    const existing =
      s.etsy_receipt_id != null
        ? existingByReceipt.get(s.etsy_receipt_id)
        : undefined;
    const decision = decideSale(existing);
    if (decision === "keep") {
      kept++;
      const diff = existing ? compareKept(existing, s) : null;
      if (diff) mismatches.push(diff);
      else matched++;
      continue;
    }

    let saleId: string;
    if (decision === "update" && existing) {
      const { error } = await supabase
        .from("sales")
        .update(fields)
        .eq("id", existing.id)
        .eq("org_id", m.org_id);
      if (error) {
        errors.push(error.message);
        skipped++;
        continue;
      }
      saleId = existing.id;
    } else {
      const { data, error } = await supabase
        .from("sales")
        .insert({
          ...fields,
          org_id: m.org_id,
          source: "csv",
          etsy_receipt_id: s.etsy_receipt_id,
          created_by: m.user_id,
        })
        .select("id")
        .single();
      if (error) {
        errors.push(error.message);
        skipped++;
        continue;
      }
      saleId = (data as { id: string }).id;
      newSaleIds.push(saleId);
      if (s.etsy_receipt_id != null) {
        // Aynı dosyada sipariş iki kez geçerse ikincisi güncelleme olur.
        existingByReceipt.set(s.etsy_receipt_id, { id: saleId, source: "csv" });
      }
    }
    imported++;

    if (!s.items.length) continue;

    // Kalem silinmez: maliyet, üretici ve aşama kaleme bağlıdır.
    let existingItems: ExistingItemRef[] = [];
    if (decision === "update") {
      const { data, error } = await supabase
        .from("sale_items")
        .select("id, etsy_transaction_id")
        .eq("sale_id", saleId);
      if (error) {
        errors.push(error.message);
        continue;
      }
      existingItems = (data ?? []) as ExistingItemRef[];
    }
    const plan = planItems(existingItems, s.items);
    const itemFields = (it: MappedSaleItem) => ({
      title: it.title,
      sku: it.sku,
      quantity: it.quantity,
      unit_price_cents: it.unit_price_cents,
      line_total_cents: it.line_total_cents,
      currency: it.currency,
    });
    for (const u of plan.update) {
      const { error } = await supabase
        .from("sale_items")
        .update(itemFields(u.item))
        .eq("id", u.id);
      if (error) errors.push(error.message);
    }
    if (plan.insert.length) {
      const { error } = await supabase.from("sale_items").insert(
        plan.insert.map((it) => ({
          ...itemFields(it),
          org_id: m.org_id,
          sale_id: saleId,
          etsy_transaction_id: it.etsy_transaction_id,
        })),
      );
      if (error) errors.push(error.message);
    }
    if (plan.skipped) {
      errors.push(
        `Sipariş ${s.order_no ?? saleId}: ${plan.skipped} kalem işlem numarası olmadığı ya da yinelendiği için yazılmadı.`,
      );
    }
  }

  await supabase
    .from("csv_imports")
    .update({
      status: "committed",
      imported_count: imported,
      skipped_count: skipped,
      error_log: errors.length ? errors.slice(0, 50) : null,
      committed_at: new Date().toISOString(),
    })
    .eq("id", importId);

  await logAudit(supabase, {
    orgId: m.org_id,
    action: "csv.import",
    entityType: "csv_import",
    entityId: importId,
    summary: `CSV içe aktarma: ${imported} satış eklendi/güncellendi${
      skipped ? `, ${skipped} atlandı` : ""
    }${kept ? `, ${kept} korundu (API ya da elle girilmiş)` : ""}`,
    source: "csv",
    diff: { imported, skipped, kept, matched, mismatches: mismatches.slice(0, 50), filename: input.filename, template: input.template },
  });

  // Altın maliyet kalemleri yalnız YENİ siparişe otomatik açılır; güncellenen
  // siparişin maliyeti elle girilmiş olabilir.
  if (newSaleIds.length > 0) {
    createGoldCostsForSales(supabase, newSaleIds, m.org_id).catch(() => {});
  }

  revalidatePath("/satislar");
  revalidatePath("/maliyetler");
  revalidatePath("/panel");
  return { ok: true, imported, skipped, kept, matched, mismatches: mismatches.slice(0, 20) };
}
