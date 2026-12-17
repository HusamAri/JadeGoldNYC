"use client";

import { useMemo, useState, useTransition, type ClipboardEvent } from "react";
import { useRouter } from "next/navigation";
import { Plus, Trash2 } from "lucide-react";
import { toast } from "sonner";

import { createManualSale } from "@/app/(dashboard)/satislar/actions";
import type { ManualSaleItemValues, ManualSaleValues } from "@/lib/validations/sale";
import { SALE_STATUSES } from "@/lib/constants";
import { formatMoney, parseMoneyToCents } from "@/lib/money";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { cn } from "@/lib/utils";

/** Kolon sırası Etsy "Order Items" dosyasına yakın tutulur; yapıştırma bu sırayı izler. */
const COLUMNS: { key: keyof ManualSaleItemValues; label: string; numeric?: boolean; wide?: boolean }[] = [
  { key: "title", label: "Kalem adı", wide: true },
  { key: "sku", label: "SKU" },
  { key: "quantity", label: "Adet", numeric: true },
  { key: "unit_price", label: "Birim fiyat", numeric: true },
  { key: "gold", label: "Altın", numeric: true },
  { key: "silver", label: "Gümüş", numeric: true },
  { key: "labor", label: "İşçilik", numeric: true },
  { key: "gem", label: "Taş", numeric: true },
  { key: "packaging", label: "Paket", numeric: true },
  { key: "other", label: "Diğer", numeric: true },
];
const COST_KEYS = ["gold", "silver", "labor", "gem", "packaging", "other"] as const;

const emptyItem = (): ManualSaleItemValues => ({
  title: "",
  sku: "",
  quantity: "1",
  unit_price: "",
  gold: "",
  silver: "",
  labor: "",
  gem: "",
  packaging: "",
  other: "",
});

const CELL =
  "jg-focus-outline h-9 w-full rounded-none border-0 bg-transparent px-2 text-sm focus:bg-[color:var(--surface-2)]";

type Header = Omit<ManualSaleValues, "items">;

export function ManualSaleSheet({ today, currency }: { today: string; currency: string }) {
  const router = useRouter();
  const [pending, startTransition] = useTransition();
  const [head, setHead] = useState<Header>({
    order_date: today,
    order_no: "",
    buyer_name: "",
    ship_country: "",
    status: "paid",
    currency,
    shipping: "",
    tax: "",
    discount: "",
    etsy_fees: "",
    notes: "",
  });
  const [items, setItems] = useState<ManualSaleItemValues[]>([emptyItem()]);

  const setCell = (row: number, key: keyof ManualSaleItemValues, value: string) =>
    setItems((prev) => prev.map((it, i) => (i === row ? { ...it, [key]: value } : it)));

  /** Tablodan (Excel, Numbers, Sheets) yapıştırma: sekme = kolon, satır sonu = satır. */
  function onPaste(e: ClipboardEvent<HTMLInputElement>, row: number, col: number) {
    const text = e.clipboardData.getData("text");
    if (!text.includes("\t") && !text.includes("\n")) return;
    e.preventDefault();
    const lines = text.replace(/\r/g, "").split("\n").filter((l) => l.trim().length > 0);
    setItems((prev) => {
      const next = prev.map((it) => ({ ...it }));
      lines.forEach((line, li) => {
        const target = row + li;
        while (next.length <= target) next.push(emptyItem());
        line.split("\t").forEach((value, ci) => {
          const column = COLUMNS[col + ci];
          if (column) next[target][column.key] = value.trim();
        });
      });
      return next.slice(0, 100);
    });
  }

  const totals = useMemo(() => {
    const filled = items.filter((it) => it.title.trim());
    const lines = filled.reduce(
      (sum, it) => sum + Math.max(1, parseInt(it.quantity || "1", 10) || 1) * parseMoneyToCents(it.unit_price),
      0,
    );
    const costs = filled.reduce(
      (sum, it) => sum + COST_KEYS.reduce((s, k) => s + parseMoneyToCents(it[k]), 0),
      0,
    );
    const discount = parseMoneyToCents(head.discount);
    const shipping = parseMoneyToCents(head.shipping);
    const tax = parseMoneyToCents(head.tax);
    const fees = parseMoneyToCents(head.etsy_fees);
    const revenue = lines - discount + shipping;
    return {
      count: filled.length,
      lines,
      costs,
      revenue,
      grand: revenue + tax,
      profit: revenue - fees - costs,
      discountTooBig: discount > lines,
    };
  }, [items, head]);

  function submit() {
    const filled = items.filter((it) => it.title.trim());
    if (filled.length === 0) {
      toast.error("En az bir kalem girin.");
      return;
    }
    if (totals.discountTooBig) {
      toast.error("İndirim kalem toplamından büyük olamaz.");
      return;
    }
    startTransition(async () => {
      const res = await createManualSale({ ...head, items: filled });
      if (res?.error) {
        toast.error(res.error);
        return;
      }
      if (res.warning) toast.warning(res.warning);
      else toast.success("Satış kaydedildi");
      router.push(res.id ? `/satislar/${res.id}` : "/satislar");
      router.refresh();
    });
  }

  const cur = head.currency.length === 3 ? head.currency.toUpperCase() : "USD";
  const headField = (key: keyof Header, label: string, props: React.ComponentProps<typeof Input> = {}) => (
    <label className="flex flex-col gap-1">
      <span className="mono-label">{label}</span>
      <Input
        value={head[key]}
        onChange={(e) => setHead((h) => ({ ...h, [key]: e.target.value }))}
        disabled={pending}
        {...props}
      />
    </label>
  );

  return (
    <div className="flex flex-col gap-6 pb-24">
      <section className="grid grid-cols-2 gap-3 md:grid-cols-4">
        {headField("order_date", "Sipariş tarihi", { type: "date", required: true })}
        {headField("order_no", "Sipariş no", { placeholder: "isteğe bağlı" })}
        {headField("buyer_name", "Alıcı")}
        {headField("ship_country", "Ülke", { placeholder: "US" })}
        <label className="flex flex-col gap-1">
          <span className="mono-label">Durum</span>
          <select
            className="jg-focus-outline h-9 rounded-md border border-[color:var(--rule)] bg-transparent px-2 text-sm"
            value={head.status}
            disabled={pending}
            onChange={(e) => setHead((h) => ({ ...h, status: e.target.value as Header["status"] }))}
          >
            {SALE_STATUSES.map((s) => (
              <option key={s.value} value={s.value}>
                {s.label}
              </option>
            ))}
          </select>
        </label>
        {headField("currency", "Para birimi", { maxLength: 3 })}
      </section>

      <section>
        <div className="overflow-x-auto border border-[color:var(--rule)]">
          <table className="w-full min-w-[980px] border-collapse text-sm">
            <thead>
              <tr className="border-b border-[color:var(--rule)]">
                <th className="mono-label w-8 px-2 py-2 text-left font-normal">#</th>
                {COLUMNS.map((c) => (
                  <th
                    key={c.key}
                    className={cn("mono-label px-2 py-2 font-normal", c.numeric ? "text-right" : "text-left", c.wide && "w-[28%]")}
                  >
                    {c.label}
                  </th>
                ))}
                <th className="mono-label px-2 py-2 text-right font-normal">Tutar</th>
                <th className="w-8" />
              </tr>
            </thead>
            <tbody>
              {items.map((it, r) => {
                const line = Math.max(1, parseInt(it.quantity || "1", 10) || 1) * parseMoneyToCents(it.unit_price);
                return (
                  <tr key={r} className="border-b border-[color:var(--rule)] last:border-b-0">
                    <td className="px-2 text-muted-foreground tabular-nums">{r + 1}</td>
                    {COLUMNS.map((c, ci) => (
                      <td key={c.key} className="border-l border-[color:var(--rule)] p-0">
                        <input
                          aria-label={`${c.label}, satır ${r + 1}`}
                          className={cn(CELL, c.numeric && "text-right tabular-nums")}
                          inputMode={c.numeric ? "decimal" : undefined}
                          value={it[c.key]}
                          disabled={pending}
                          onChange={(e) => setCell(r, c.key, e.target.value)}
                          onPaste={(e) => onPaste(e, r, ci)}
                          onKeyDown={(e) => {
                            // Son hücrede Enter yeni satır açar (Excel alışkanlığı).
                            if (e.key === "Enter" && r === items.length - 1 && items.length < 100) {
                              e.preventDefault();
                              setItems((prev) => [...prev, emptyItem()]);
                            }
                          }}
                        />
                      </td>
                    ))}
                    <td className="border-l border-[color:var(--rule)] px-2 text-right tabular-nums">
                      {formatMoney(line, cur)}
                    </td>
                    <td className="text-center">
                      <button
                        type="button"
                        aria-label={`Satır ${r + 1} sil`}
                        className="jg-focus-outline p-1 text-muted-foreground hover:text-foreground disabled:opacity-40"
                        disabled={pending || items.length === 1}
                        onClick={() => setItems((prev) => prev.filter((_, i) => i !== r))}
                      >
                        <Trash2 className="size-4" />
                      </button>
                    </td>
                  </tr>
                );
              })}
            </tbody>
          </table>
        </div>
        <div className="mt-2 flex flex-wrap items-center gap-3">
          <Button
            type="button"
            size="sm"
            variant="outline"
            disabled={pending || items.length >= 100}
            onClick={() => setItems((prev) => [...prev, emptyItem()])}
          >
            <Plus className="size-4" />
            Satır ekle
          </Button>
          <span className="text-xs text-muted-foreground">
            Tablodan kopyalayıp bir hücreye yapıştırabilirsin; kolonlar soldan sağa aynı sırayla dolar. Maliyetler kalem toplamıdır (adet başı değil).
          </span>
        </div>
      </section>

      <section className="grid gap-6 md:grid-cols-[1fr_320px]">
        <div className="grid grid-cols-2 gap-3 self-start md:grid-cols-4">
          {headField("shipping", "Alıcının ödediği kargo", { inputMode: "decimal" })}
          {headField("discount", "İndirim", { inputMode: "decimal" })}
          {headField("tax", "Vergi", { inputMode: "decimal" })}
          {headField("etsy_fees", "Pazaryeri ücreti", { inputMode: "decimal" })}
          <label className="col-span-2 flex flex-col gap-1 md:col-span-4">
            <span className="mono-label">Not</span>
            <Input
              value={head.notes}
              onChange={(e) => setHead((h) => ({ ...h, notes: e.target.value }))}
              disabled={pending}
            />
          </label>
        </div>
        <dl className="flex flex-col gap-1.5 border-t border-[color:var(--rule)] pt-3 text-sm">
          {(
            [
              ["Kalem toplamı", totals.lines],
              ["İndirim", -parseMoneyToCents(head.discount)],
              ["Kargo geliri", parseMoneyToCents(head.shipping)],
              ["Gelir (vergi hariç)", totals.revenue],
              ["Pazaryeri ücreti", -parseMoneyToCents(head.etsy_fees)],
              ["Kalem maliyetleri", -totals.costs],
            ] as const
          ).map(([label, cents]) => (
            <div key={label} className="flex justify-between gap-4">
              <dt className="text-muted-foreground">{label}</dt>
              <dd className="tabular-nums">{formatMoney(cents, cur)}</dd>
            </div>
          ))}
          <div className="mt-1 flex justify-between gap-4 border-t border-[color:var(--rule)] pt-2 font-medium">
            <dt>Reklam öncesi kâr</dt>
            <dd className={cn("tabular-nums", totals.profit < 0 && "text-[color:var(--negative)]")}>
              {formatMoney(totals.profit, cur)}
            </dd>
          </div>
          <div className="flex justify-between gap-4 text-muted-foreground">
            <dt>Alıcının ödediği (vergi dahil)</dt>
            <dd className="tabular-nums">{formatMoney(totals.grand, cur)}</dd>
          </div>
          {totals.discountTooBig && (
            <p className="text-xs text-[color:var(--negative)]">İndirim kalem toplamından büyük.</p>
          )}
          <Button type="button" className="mt-3" disabled={pending || totals.count === 0} onClick={submit}>
            {pending ? "Kaydediliyor…" : `Satışı kaydet (${totals.count} kalem)`}
          </Button>
        </dl>
      </section>
    </div>
  );
}
