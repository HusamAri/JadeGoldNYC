// Gerçek bileşenleri sahte veriyle statik HTML'e çizer (Next ve Supabase
// gerekmez). Kullanım: scripts/ui-lab/README.md
import React from "react";
import fs from "node:fs";
import path from "node:path";
import { renderToStaticMarkup } from "react-dom/server";

import { OrderTrackGrid } from "@/components/sales/order-track-grid";
import { SaleCostGrid } from "@/components/sales/sale-cost-grid";
import { MonthlyAdsPanel } from "@/components/sales/monthly-ads-panel";
import { ManualSaleSheet } from "@/components/sales/manual-sale-sheet";

// tsx bileşenleri klasik JSX ile derler; React globalde bulunmalı.
(globalThis as unknown as { React: typeof React }).React = React;

const org = "o";
const stages = [
  ["s1", "Yeni", "todo"], ["s2", "Üretimde", "doing"], ["s3", "Hazır", "doing"],
  ["s4", "Kargolandı", "done"], ["s5", "İptal", "cancelled"],
].map(([id, label, kind], i) => ({ id, org_id: org, key: id, label, kind, sort_order: (i + 1) * 10, color: null }));
const producers = [["p1", "Görkem Usta"], ["p2", "Tamsan Atölye"]].map(([id, name], i) => ({
  id, org_id: org, name, role: "producer", phone: null, note: null, active: true, sort_order: i,
}));

type Spec = {
  no: string; date: string; title: string; sku: string | null; status: string; line: number; disc: number; tax: number;
  refund?: number; fees: number; gold?: number; silver?: number; labor?: number; label?: number; ads?: number;
  stage: number; producer?: number; due?: string; late?: boolean; group: string; note?: string; qty?: number;
};
const specs: Spec[] = [
  { no: "4276761361", date: "2026-12-11T07:04:42Z", title: "Mens Hammered Band Ring, 4mm Textured Solid Gold Wedding Band for Him", sku: null, status: "completed", line: 182000, disc: 45500, tax: 16039, fees: 13474, stage: 1, producer: 0, due: "2026-12-22", group: "Altın", ads: 2890 },
  { no: "4276335535", date: "2026-12-11T00:52:11Z", title: "Sterling Silver Rope Chain 3mm, 24 inch", sku: "BAS-SLV-S01-3MM-24IN", status: "completed", line: 21300, disc: 5325, tax: 1717, fees: 1594, silver: 4200, stage: 3, producer: 1, group: "Gümüş", label: 705, ads: 338 },
  { no: "4275415937", date: "2026-12-10T16:37:18Z", title: "Solid Gold Figaro Bracelet 14K Yellow, 7.5 inch", sku: "BAS-HM-B04-14KY-7_5IN", status: "completed", line: 138250, disc: 34563, tax: 10939, fees: 10204, gold: 52000, labor: 13000, stage: 1, producer: 0, due: "2026-12-14", late: true, group: "Altın", note: "Alıcı 7,25 inç istedi", ads: 2195 },
  { no: "4270445705", date: "2026-12-08T01:39:18Z", title: "Sterling Silver Curb Bracelet 10.2mm, 9 inch", sku: "BAS-SLV-S04-10_2MM-9IN", status: "partially_refunded", line: 19500, disc: 4875, tax: 1367, refund: 2400, fees: 1221, stage: 3, group: "Gümüş", label: 573, ads: 259 },
  { no: "4258130831", date: "2026-12-01T03:16:05Z", title: "Sterling Silver Rope Chain 4.1mm, 20 inch", sku: "BAS-SLV-S01-4_1MM-20IN", status: "completed", line: 32900, disc: 8225, tax: 0, fees: 2553, stage: 0, group: "Gümüş", ads: 560 },
  { no: "4254994648", date: "2026-11-29T10:52:34Z", title: "Solid Gold Cuban Bracelet 18K Rose, 8.5 inch", sku: "BAS-HM-B01-18KR-8_5IN", status: "partially_refunded", line: 174125, disc: 43531, tax: 0, refund: 30594, fees: 10187, gold: 36000, labor: 8440, stage: 3, producer: 0, group: "Altın", ads: 11925 },
  { no: "4252282576", date: "2026-11-28T01:16:44Z", title: "Sterling Silver Curb Bracelet 8.5mm, 8 inch", sku: "BAS-SLV-S04-8_5MM-8IN", status: "refunded", line: 14100, disc: 3525, tax: 989, refund: 10575, fees: 0, stage: 3, group: "Gümüş", label: 573 },
  { no: "4238948699", date: "2026-11-19T18:47:45Z", title: "Solid Gold Hammered Ring 14K White, US 9", sku: "BAS-HM-R06-14KW-US9", status: "cancelled", line: 57100, disc: 14275, tax: 3801, refund: 42825, fees: 0, stage: 4, group: "Altın" },
];
const rows = specs.map((s, i) => {
  const gross = s.line - s.disc;
  const refund = s.refund ?? 0;
  const net = gross - refund;
  const gold = s.gold ?? 0, silver = s.silver ?? 0, labor = s.labor ?? 0, label = s.label ?? 0;
  const cogs = gold + silver + labor;
  const total = cogs + s.fees + label;
  const st = stages[s.stage];
  const p = s.producer != null ? producers[s.producer] : null;
  return {
    sale_item_id: `i${i}`, sale_id: `sale${i}`, org_id: org, order_no: s.no, etsy_receipt_id: Number(s.no), order_date: s.date,
    status: s.status, currency: "USD", title: s.title, sku: s.sku, quantity: s.qty ?? 1, product_id: null, etsy_listing_id: null,
    etsy_transaction_id: 1000 + i, variations: null, buyer_name: `Alıcı ${i + 1}`, ship_country: "United States", share: 1,
    unit_price_cents: s.line, line_total_cents: s.line, discount_alloc_cents: s.disc, shipping_income_alloc_cents: 0,
    tax_alloc_cents: s.tax, refund_alloc_cents: refund, gross_revenue_cents: gross, net_revenue_cents: net,
    etsy_fees_alloc_cents: s.fees, shipping_label_cents: label, return_label_cents: 0, other_cost_cents: 0, other_item_cents: 0,
    gold_cents: gold, silver_cents: silver, labor_cents: labor, gem_cents: 0, packaging_cents: 0, recovered_cents: 0,
    cogs_cents: cogs, total_cost_cents: total, net_profit_cents: net - total, ads_alloc_cents: s.ads ?? 0,
    net_profit_after_ads_cents: net - total - (s.ads ?? 0),
    has_gold: gold > 0, has_silver: silver > 0, has_labor: labor > 0, has_gem: false, has_packaging: false,
    gold_manual: gold > 0 && i % 2 === 0, silver_manual: silver > 0, labor_manual: false, gem_manual: false, packaging_manual: false, other_manual: false,
    refund_unknown: false, refund_count: refund ? 1 : 0, refunds_synced_at: null, returned_at: null, shipped_at: s.stage >= 3 ? s.date : null,
    sale_source: "etsy", message_from_buyer: null, expected_ship_date: s.due ?? null, image_url: null,
    producer_id: p?.id ?? null, producer_name: p?.name ?? null, shipper_id: null, shipper_name: null,
    production_note: s.note ?? null, production_updated_at: null, stage_id: st.id, stage_label: st.label, stage_kind: st.kind,
    stage_color: null, stage_sort: st.sort_order, stage_auto: s.stage >= 3, group_id: s.group, group_name: s.group, group_color: null,
    group_manual: false, due_date: s.due ?? null, is_late: s.late ?? false,
  };
});
const ads = [
  { month: "2026-12-01", currency: "USD", pool_cents: 11355, etsy_ads_cents: 11355, manual_cents: 0, allocated_cents: 11355, unallocated_cents: 0, items: 7, provisional: true },
  { month: "2026-11-01", currency: "USD", pool_cents: 28205, etsy_ads_cents: 23205, manual_cents: 5000, allocated_cents: 28205, unallocated_cents: 0, items: 4, provisional: false },
  { month: "2026-10-01", currency: "USD", pool_cents: 23402, etsy_ads_cents: 23402, manual_cents: 0, allocated_cents: 0, unallocated_cents: 23402, items: 0, provisional: false },
];

/* eslint-disable @typescript-eslint/no-explicit-any */
const sections: [string, string, string][] = [
  ["siparisler", "Sipariş Takibi", renderToStaticMarkup(<OrderTrackGrid rows={rows as any} stages={stages as any} producers={producers as any} canSeeMoney />)],
  ["maliyet", "Satış & Maliyet", renderToStaticMarkup(<SaleCostGrid rows={rows as any} canEdit />)],
  ["reklam", "Aylık reklam", renderToStaticMarkup(<MonthlyAdsPanel months={ads} defaultMonth="2026-12" canEdit />)],
  ["yeni", "Elle satış girişi", renderToStaticMarkup(<ManualSaleSheet today="2026-12-17" currency="USD" />)],
];
const dir = path.dirname(new URL(import.meta.url).pathname);
const html = `<!doctype html><html lang="tr"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<link rel="stylesheet" href="../theme-lab/out.css"><title>ui-lab</title></head>
<body class="bg-background text-foreground"><main class="mx-auto w-full max-w-[1400px] px-5 pt-5 pb-16 sm:px-8 lg:px-14">
${sections.map(([id, title, body]) => `<section id="${id}" class="mb-10"><h2 class="mb-3 text-sm font-semibold">${title}</h2>${body}</section>`).join("\n")}
</main></body></html>`;
fs.writeFileSync(path.join(dir, "out.html"), html);
console.log("rendered", sections.map((s) => `${s[0]}:${(s[2].length / 1024).toFixed(0)}KB`).join(" "));
