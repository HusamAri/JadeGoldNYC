"use client";

import { useMemo, useState, useTransition, type KeyboardEvent } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { toast } from "sonner";

import type { OrderOpsRow } from "@/lib/db/queries/orders";
import type { Producer, ProductionStage } from "@/lib/types";
import type { ProductionPatchValues } from "@/lib/validations/production";
import { setProduction } from "@/app/(dashboard)/siparisler/actions";
import { formatMoney } from "@/lib/money";
import { countsInPreviousMonth, formatShopDate } from "@/lib/format";
import { isCostIncomplete, netAfterAds } from "@/lib/pnl";
import { cn } from "@/lib/utils";

type Patch = Omit<ProductionPatchValues, "ids">;

const CELL =
  "jg-focus-outline h-8 w-full rounded-md border border-transparent bg-transparent px-1.5 text-sm hover:border-[color:var(--rule)] focus:border-[color:var(--hairline)] disabled:opacity-60";

function variationText(row: OrderOpsRow): string {
  return (row.variations ?? [])
    .map((v) => [v.formatted_name, v.formatted_value].filter(Boolean).join(": "))
    .filter(Boolean)
    .join(" · ");
}

/** Sipariş tarihinden bugüne gün sayısı (açık iş kaç gündür bekliyor). */
function daysSince(iso: string, now: number): number {
  return Math.max(0, Math.floor((now - new Date(iso).getTime()) / 86_400_000));
}

/** Ok tuşları aynı kolonda satır değiştirir (Excel alışkanlığı). */
function moveRow(e: KeyboardEvent<HTMLElement>, col: string, index: number) {
  if (e.key !== "ArrowDown" && e.key !== "ArrowUp") return;
  // Seçim kutusunda ok tuşu değeri değiştirir; satır atlamak için Alt gerekir.
  if (e.currentTarget.tagName === "SELECT" && !e.altKey) return;
  const next = document.querySelector<HTMLElement>(
    `[data-col="${col}"][data-row="${index + (e.key === "ArrowDown" ? 1 : -1)}"]`,
  );
  if (next) {
    e.preventDefault();
    next.focus();
  }
}

export function OrderTrackGrid({
  rows,
  stages,
  producers,
  canSeeMoney,
}: {
  rows: OrderOpsRow[];
  stages: ProductionStage[];
  producers: Producer[];
  canSeeMoney: boolean;
}) {
  const router = useRouter();
  const [pending, startTransition] = useTransition();
  const [selected, setSelected] = useState<Set<string>>(new Set());
  const [saved, setSaved] = useState<string | null>(null);
  const [now] = useState(() => Date.now());

  const activeProducers = useMemo(() => producers.filter((p) => p.active), [producers]);
  const makers = useMemo(() => activeProducers.filter((p) => p.role !== "shipper"), [activeProducers]);

  function save(ids: string[], patch: Patch, message: string) {
    startTransition(async () => {
      const res = await setProduction({ ids, ...patch });
      if (res?.error) {
        toast.error(res.error);
        return;
      }
      setSaved(ids.length === 1 ? ids[0] : null);
      if (ids.length > 1) {
        toast.success(`${res.count} kalem: ${message}`);
        setSelected(new Set());
      }
      router.refresh();
    });
  }

  const allSelected = rows.length > 0 && rows.every((r) => selected.has(r.sale_item_id));
  function toggleAll() {
    setSelected(allSelected ? new Set() : new Set(rows.map((r) => r.sale_item_id)));
  }
  function toggle(id: string) {
    setSelected((prev) => {
      const next = new Set(prev);
      if (next.has(id)) next.delete(id);
      else next.add(id);
      return next;
    });
  }
  const ids = [...selected];

  return (
    <div className="flex flex-col gap-3">
      {ids.length > 0 && (
        <div className="sticky top-2 z-10 flex flex-wrap items-center gap-3 rounded-md border border-[color:var(--hairline)] bg-background px-3 py-2">
          <span className="mono-label">{ids.length} kalem seçili</span>
          <select
            aria-label="Seçilenleri aşamaya taşı"
            className={cn(CELL, "w-44 border-[color:var(--rule)]")}
            value=""
            disabled={pending}
            onChange={(e) => {
              const s = stages.find((x) => x.id === e.target.value);
              if (s) save(ids, { stage_id: s.id }, `${s.label} aşamasına taşındı`);
            }}
          >
            <option value="">Aşamaya taşı…</option>
            {stages.map((s) => (
              <option key={s.id} value={s.id}>
                {s.label}
              </option>
            ))}
          </select>
          <select
            aria-label="Seçilenlere üretici ata"
            className={cn(CELL, "w-44 border-[color:var(--rule)]")}
            value=""
            disabled={pending}
            onChange={(e) => {
              if (e.target.value === "__none") save(ids, { producer_id: "" }, "üretici kaldırıldı");
              else {
                const p = makers.find((x) => x.id === e.target.value);
                if (p) save(ids, { producer_id: p.id }, `${p.name} atandı`);
              }
            }}
          >
            <option value="">Üretici ata…</option>
            {makers.map((p) => (
              <option key={p.id} value={p.id}>
                {p.name}
              </option>
            ))}
            <option value="__none">Üreticiyi kaldır</option>
          </select>
          <button type="button" className="ghost-link text-sm" onClick={() => setSelected(new Set())}>
            Seçimi bırak
          </button>
        </div>
      )}

      <div className="overflow-x-auto">
        <table className="ledger w-full min-w-[640px] md:min-w-[900px] border-collapse text-sm">
          <thead>
            <tr className="border-b border-[color:var(--rule)] text-left">
              <th className="w-8 py-2">
                <input type="checkbox" aria-label="Tümünü seç" checked={allSelected} onChange={toggleAll} />
              </th>
              <th className="hidden py-2 pr-3 sm:table-cell">Tarih</th>
              <th className="hidden py-2 pr-3 sm:table-cell">Sipariş</th>
              <th className="py-2 pr-3">Kalem</th>
              <th className="hidden py-2 pr-3 text-right 2xl:table-cell">Adet</th>
              <th className="hidden py-2 pr-3 2xl:table-cell">Grup</th>
              <th className="py-2 pr-3">Aşama</th>
              <th className="py-2 pr-3">Üretici</th>
              <th className="py-2 pr-3">Termin</th>
              <th className="py-2 pr-3 text-right">Gün</th>
              {canSeeMoney && <th className="py-2 pr-3 text-right">Kâr (reklam sonrası)</th>}
              <th className="py-2">Not</th>
            </tr>
          </thead>
          <tbody>
            {rows.map((r, i) => {
              const id = r.sale_item_id;
              const variation = variationText(r);
              const open = r.stage_kind === "todo" || r.stage_kind === "doing";
              const profit = netAfterAds(r);
              const noCost = isCostIncomplete(r);
              return (
                <tr
                  key={id}
                  className={cn(
                    "border-b border-[color:var(--rule)] align-top",
                    selected.has(id) && "bg-[color:var(--surface-2)]",
                  )}
                >
                  <td className="py-2">
                    <input
                      type="checkbox"
                      aria-label={`${r.order_no ?? ""} kalemini seç`}
                      checked={selected.has(id)}
                      onChange={() => toggle(id)}
                    />
                  </td>
                  <td className="hidden py-2 pr-3 whitespace-nowrap tabular-nums sm:table-cell">
                    {formatShopDate(r.order_date, "d MMM")}
                    {countsInPreviousMonth(r.order_date) && (
                      <span className="text-muted-foreground block text-[10px]">
                        önceki aya sayılır
                      </span>
                    )}
                  </td>
                  <td className="hidden py-2 pr-3 whitespace-nowrap sm:table-cell">
                    <Link className="ghost-link" href={`/satislar/${r.sale_id}`}>
                      {r.order_no ?? "—"}
                    </Link>
                    <div className="mono-label mt-0.5 normal-case tracking-normal">
                      {r.buyer_name ?? ""}
                      {r.ship_country ? ` · ${r.ship_country}` : ""}
                    </div>
                  </td>
                  <td className="max-w-[340px] min-w-[150px] py-2 pr-3 sm:min-w-[200px]">
                    <div className="line-clamp-2" title={r.title ?? undefined}>
                      {r.title ?? "—"}
                    </div>
                    {/* Dar ekranda gizlenen kolonların özeti: sipariş, gün, adet, grup. */}
                    <div className="mono-label mt-0.5 normal-case tracking-normal 2xl:hidden">
                      <Link className="ghost-link sm:hidden" href={`/satislar/${r.sale_id}`}>
                        #{r.order_no ?? "—"}
                      </Link>
                      <span className="sm:hidden"> · {formatShopDate(r.order_date, "d MMM")} · </span>
                      {r.quantity} adet{r.group_name ? ` · ${r.group_name}` : ""}
                    </div>
                    {variation && <div className="mt-0.5 text-xs text-muted-foreground">{variation}</div>}
                    {r.message_from_buyer && (
                      <div className="mt-1 border-l-2 border-[color:var(--hairline)] pl-2 text-xs italic text-muted-foreground">
                        {r.message_from_buyer}
                      </div>
                    )}
                  </td>
                  <td className="hidden py-2 pr-3 text-right tabular-nums 2xl:table-cell">{r.quantity}</td>
                  <td className="hidden py-2 pr-3 whitespace-nowrap 2xl:table-cell">{r.group_name ?? "—"}</td>
                  <td className="py-2 pr-3">
                    <select
                      aria-label="Aşama"
                      data-col="stage"
                      data-row={i}
                      className={cn(CELL, "min-w-28")}
                      value={r.stage_id ?? ""}
                      disabled={pending}
                      onKeyDown={(e) => moveRow(e, "stage", i)}
                      onChange={(e) => save([id], { stage_id: e.target.value }, "")}
                    >
                      {!r.stage_id && <option value="">—</option>}
                      {stages.map((s) => (
                        <option key={s.id} value={s.id}>
                          {s.label}
                        </option>
                      ))}
                    </select>
                    {r.stage_auto && r.stage_id && (
                      <div className="mono-label mt-0.5 normal-case tracking-normal" title="Aşama elle seçilmedi ya da Etsy durumu öne geçti">
                        {"Etsy'den"}
                      </div>
                    )}
                  </td>
                  <td className="py-2 pr-3">
                    <select
                      aria-label="Üretici"
                      data-col="producer"
                      data-row={i}
                      className={cn(CELL, "min-w-32")}
                      value={r.producer_id ?? ""}
                      disabled={pending}
                      onKeyDown={(e) => moveRow(e, "producer", i)}
                      onChange={(e) => save([id], { producer_id: e.target.value }, "")}
                    >
                      <option value="">Atanmadı</option>
                      {makers.map((p) => (
                        <option key={p.id} value={p.id}>
                          {p.name}
                        </option>
                      ))}
                      {/* Pasif ya da yalnız kargo görevli üretici atanmışsa seçenek kaybolmasın. */}
                      {r.producer_id && !makers.some((p) => p.id === r.producer_id) && (
                        <option value={r.producer_id}>{r.producer_name ?? "?"}</option>
                      )}
                    </select>
                  </td>
                  <td className="py-2 pr-3">
                    <input
                      type="date"
                      aria-label="Termin"
                      data-col="due"
                      data-row={i}
                      className={cn(CELL, "w-[8.5rem] tabular-nums", r.is_late && "text-[color:var(--negative)]")}
                      defaultValue={r.due_date ?? ""}
                      key={`due:${id}:${r.due_date ?? ""}`}
                      disabled={pending}
                      onBlur={(e) => {
                        if (e.target.value !== (r.due_date ?? ""))
                          save([id], { due_date: e.target.value }, "");
                      }}
                    />
                    {r.is_late && <div className="mono-label mt-0.5 text-[color:var(--negative)]">gecikti</div>}
                  </td>
                  <td className="py-2 pr-3 text-right tabular-nums text-muted-foreground">
                    {open ? daysSince(r.order_date, now) : "—"}
                  </td>
                  {canSeeMoney && (
                    <td
                      className={cn(
                        "py-2 pr-3 text-right whitespace-nowrap tabular-nums",
                        profit < 0 && "text-[color:var(--negative)]",
                      )}
                    >
                      {formatMoney(profit, r.currency)}
                      <div className="mono-label mt-0.5 normal-case tracking-normal">
                        gelir {formatMoney(r.net_revenue_cents, r.currency)}
                      </div>
                      {noCost && r.net_revenue_cents > 0 && (
                        <div
                          className="mono-label mt-0.5 normal-case tracking-normal text-[color:var(--neon-ink)]"
                          title="Ürün maliyeti girilmedi; bu kâr olduğundan yüksek görünür"
                        >
                          maliyet eksik
                        </div>
                      )}
                    </td>
                  )}
                  <td className="py-2">
                    <input
                      type="text"
                      aria-label="Not"
                      data-col="note"
                      data-row={i}
                      className={cn(CELL, "min-w-28")}
                      placeholder="Not"
                      defaultValue={r.production_note ?? ""}
                      key={`note:${id}:${r.production_note ?? ""}`}
                      disabled={pending}
                      onKeyDown={(e) => {
                        if (e.key === "Enter") e.currentTarget.blur();
                        else if (e.key === "Escape") {
                          e.currentTarget.value = r.production_note ?? "";
                          e.currentTarget.blur();
                        } else moveRow(e, "note", i);
                      }}
                      onBlur={(e) => {
                        if (e.target.value.trim() !== (r.production_note ?? ""))
                          save([id], { note: e.target.value }, "");
                      }}
                    />
                    {saved === id && <div className="mono-label mt-0.5">kaydedildi</div>}
                  </td>
                </tr>
              );
            })}
          </tbody>
        </table>
      </div>
    </div>
  );
}
