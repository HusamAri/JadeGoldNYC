import { test } from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { join } from "node:path";

import { parseCsv } from "../lib/csv/parse";
import { detectEtsyOrders, mapEtsyOrders } from "../lib/csv/mappers/etsy-orders";
import { compareKept } from "../lib/csv/import-plan";
import { countsInPreviousMonth, formatShopDate } from "../lib/format";

// Leander "Sold Orders" dökümü (2026-12-17), alıcı bilgileri silinmiş hâli.
// Beklenen değerler aynı gün panelde API senkronuyla duran kayıtlardır:
// [sipariş, sipariş anı, indirim sonrası mal, indirim, kargo, vergi, toplam].
const PANEL: [number, string, number, number, number, number, number][] = [
  [4276761361, "2026-12-11T07:04:42Z", 136500, 45500, 0, 16039, 152539],
  [4276335535, "2026-12-11T00:52:11Z", 15975, 5325, 0, 1717, 17692],
  [4275415937, "2026-12-10T16:37:18Z", 103687, 34563, 0, 10939, 114626],
  [4270445705, "2026-12-08T01:39:18Z", 14625, 4875, 0, 1367, 15992],
  [4271096800, "2026-12-07T03:15:39Z", 78844, 26281, 0, 4928, 83772],
  [4265495926, "2026-12-04T03:48:16Z", 7100, 0, 0, 497, 7597],
  [4258130831, "2026-12-01T22:16:05Z", 24675, 8225, 1940, 0, 26615],
  [4258265162, "2026-11-30T19:15:12Z", 62625, 20875, 0, 5010, 67635],
  [4254994648, "2026-11-29T10:52:34Z", 130594, 43531, 6970, 0, 137564],
  [4252282576, "2026-11-28T01:16:44Z", 10575, 3525, 0, 989, 11564],
  [4245274716, "2026-11-23T18:57:45Z", 38550, 12850, 0, 3971, 42521],
  [4203830541, "2026-10-18T03:55:32Z", 83047, 44718, 0, 5273, 88320],
];

const parsed = parseCsv(
  readFileSync(join(__dirname, "fixtures", "etsy-sold-orders.csv"), "utf8"),
);
const { sales, warnings } = mapEtsyOrders(parsed.rows);

test("dosya sipariş düzeyi şablon olarak tanınır ve 12 sipariş çıkar", () => {
  assert.ok(detectEtsyOrders(parsed.headers));
  assert.equal(sales.length, 12);
  assert.deepEqual(warnings, []);
});

test("tutarlar paneldeki API kaydıyla kuruşu kuruşuna aynı", () => {
  for (const [receipt, , item, discount, shipping, tax, grand] of PANEL) {
    const s = sales.find((x) => x.etsy_receipt_id === receipt);
    assert.ok(s, `sipariş ${receipt} yok`);
    assert.deepEqual(
      [s.item_total_cents, s.discount_cents, s.shipping_cents, s.tax_cents, s.grand_total_cents],
      [item, discount, shipping, tax, grand],
      `sipariş ${receipt}`,
    );
  }
});

test("dosyadaki gün panelin gösterdiği günle (UTC) aynı, karşılaştırma fark bulmaz", () => {
  for (const [receipt, at, , , , , grand] of PANEL) {
    const s = sales.find((x) => x.etsy_receipt_id === receipt)!;
    assert.equal(formatShopDate(s.order_date), formatShopDate(at), `sipariş ${receipt}`);
    assert.equal(
      compareKept({ id: "x", source: "etsy", grand_total_cents: grand, order_date: at }, s),
      null,
    );
  }
});

test("karşılaştırma toplam ve gün farkını söyler", () => {
  const s = sales[0];
  const diff = compareKept(
    { id: "x", source: "etsy", grand_total_cents: 152500, order_date: "2026-12-12T07:00:00Z" },
    s,
  );
  assert.match(diff ?? "", /toplam dosyada 1525\.39, panelde 1525\.00/);
  assert.match(diff ?? "", /gün dosyada 2026-12-11, panelde 2026-12-12/);
});

test("ekranda Etsy günü; ay sınırında hesap ayı ayrıca söylenir", () => {
  assert.equal(formatShopDate("2026-10-18T03:55:32Z"), formatShopDate("2026-10-18"));
  assert.equal(countsInPreviousMonth("2026-10-18T03:55:32Z"), false);
  assert.equal(countsInPreviousMonth("2026-12-01T03:00:00Z"), true);
  assert.equal(countsInPreviousMonth("2026-12-01T12:00:00Z"), false);
});

test("tek kalemli siparişte SKU kalemi açılır, SKU yoksa açılmaz", () => {
  const withSku = sales.find((x) => x.etsy_receipt_id === 4276335535)!;
  assert.equal(withSku.items.length, 1);
  assert.equal(withSku.items[0].sku, "BAS-SLV-S01-3MM-24IN");
  assert.equal(withSku.items[0].line_total_cents, 21300);
  assert.equal(sales.find((x) => x.etsy_receipt_id === 4276761361)!.items.length, 0);
});
