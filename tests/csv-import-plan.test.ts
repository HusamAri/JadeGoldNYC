import { test } from "node:test";
import assert from "node:assert/strict";

import { decideSale, planItems } from "../lib/csv/import-plan";
import type { MappedSaleItem } from "../lib/csv/types";

const item = (tx: number | null, title = "x"): MappedSaleItem => ({
  etsy_transaction_id: tx,
  title,
  sku: null,
  quantity: 1,
  unit_price_cents: 1000,
  line_total_cents: 1000,
  currency: "USD",
});

test("API ve elle girilen sipariş korunur, CSV kaydı güncellenir", () => {
  assert.equal(decideSale(undefined), "insert");
  assert.equal(decideSale({ id: "a", source: "csv" }), "update");
  assert.equal(decideSale({ id: "a", source: "etsy" }), "keep");
  assert.equal(decideSale({ id: "a", source: "manual" }), "keep");
  assert.equal(decideSale({ id: "a", source: null }), "keep");
});

test("kalem işlem numarasıyla eşlenir, id korunur, hiçbir şey silinmez", () => {
  const plan = planItems(
    [
      { id: "i1", etsy_transaction_id: 11 },
      { id: "i2", etsy_transaction_id: 22 },
    ],
    [item(22, "yeni ad"), item(33)],
  );
  assert.deepEqual(
    plan.update.map((u) => [u.id, u.item.title]),
    [["i2", "yeni ad"]],
  );
  assert.deepEqual(plan.insert.map((i) => i.etsy_transaction_id), [33]);
  assert.equal(plan.skipped, 0);
});

test("bigint metin olarak gelen işlem numarası da eşlenir", () => {
  const plan = planItems(
    [{ id: "i1", etsy_transaction_id: "4455667788" as unknown as number }],
    [item(4455667788)],
  );
  assert.equal(plan.update.length, 1);
  assert.equal(plan.insert.length, 0);
});

test("kimliksiz kalem yalnız boş siparişe eklenir", () => {
  assert.equal(planItems([], [item(null), item(null)]).insert.length, 2);
  const full = planItems([{ id: "i1", etsy_transaction_id: null }], [item(null)]);
  assert.equal(full.insert.length, 0);
  assert.equal(full.skipped, 1);
});

test("aynı işlem numarası dosyada iki kez gelirse bir kez yazılır", () => {
  const plan = planItems([], [item(5), item(5)]);
  assert.equal(plan.insert.length, 1);
  assert.equal(plan.skipped, 1);
});
