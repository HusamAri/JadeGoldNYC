import Link from "next/link";
import { ClipboardList } from "lucide-react";

import { requireMembership, isManager } from "@/lib/auth";
import {
  getOrderCounts,
  isUuid,
  listOrderItems,
  type OrderListOptions,
  type OrderView,
} from "@/lib/db/queries/orders";
import { listGroups, listProducers, listStages } from "@/lib/db/queries/production";
import { resolvePeriod } from "@/lib/period";
import { strParam, numParam, type RawSearchParams } from "@/lib/searchparams";
import { formatNumber } from "@/lib/format";
import { PageHeader } from "@/components/page-header";
import { EmptyState } from "@/components/empty-state";
import { SearchInput } from "@/components/data-table/search-input";
import { FilterSelect } from "@/components/data-table/filter-select";
import { Pagination } from "@/components/data-table/pagination";
import { SegLinks } from "@/components/instruments";
import { OrderTrackGrid } from "@/components/sales/order-track-grid";
import { cn } from "@/lib/utils";

export const metadata = { title: "Sipariş Takibi" };

const VIEWS: { key: OrderView; label: string }[] = [
  { key: "acik", label: "Açık" },
  { key: "gec", label: "Geciken" },
  { key: "tumu", label: "Tümü" },
];

const PERIODS: { value: string; label: string }[] = [
  { value: "7d", label: "Son 7 gün" },
  { value: "30d", label: "Son 30 gün" },
  { value: "month", label: "Bu ay" },
];

/**
 * Sipariş Takibi: satılan her kalem tek satırda, aşaması ve üreticisiyle.
 * Düz liste iskeleti: üstte sayı şeridi, grup sekmeleri, aşama çipleri, tablo.
 * Kaynak `sale_item_ops`; yazım `set_item_production` RPC'si.
 */
export default async function SiparislerPage({
  searchParams,
}: {
  searchParams: Promise<RawSearchParams>;
}) {
  const sp = await searchParams;
  const search = strParam(sp.search);
  const viewRaw = strParam(sp.view);
  const view: OrderView = viewRaw === "gec" || viewRaw === "tumu" ? viewRaw : "acik";
  const groupId = strParam(sp.group);
  const stageId = strParam(sp.stage);
  const producerId = strParam(sp.producer);
  const periodKey = strParam(sp.period) ?? "all";
  const offset = numParam(sp.offset);
  const limit = 50;

  const m = await requireMembership();
  const period = resolvePeriod(periodKey);
  const opts: OrderListOptions = {
    search,
    view,
    groupId: isUuid(groupId) ? groupId : undefined,
    stageId: isUuid(stageId) ? stageId : undefined,
    producerId: producerId === "none" || isUuid(producerId) ? producerId : undefined,
    from: periodKey === "all" ? undefined : (period.fromIso ?? undefined),
    to: periodKey === "all" ? undefined : period.toIso,
  };

  // Aşama ve gruplar aynı tohumlama çağrısını paylaşır: önce aşamalar okunur.
  const stages = await listStages(m.org_id);
  const [groups, producers, { rows, count }, counts] = await Promise.all([
    listGroups(m.org_id),
    listProducers(m.org_id),
    listOrderItems(m.org_id, { ...opts, limit, offset }),
    getOrderCounts(m.org_id, opts),
  ]);

  /** Verilen anahtarları değiştirerek link kurar; sayfa sıfırlanır. */
  const href = (patch: Record<string, string | undefined>) => {
    const cur: Record<string, string | undefined> = {
      search,
      view: view === "acik" ? undefined : view,
      group: opts.groupId,
      stage: opts.stageId,
      producer: opts.producerId,
      period: periodKey === "all" ? undefined : periodKey,
      ...patch,
    };
    const q = new URLSearchParams();
    for (const [k, v] of Object.entries(cur)) if (v) q.set(k, v);
    const s = q.toString();
    return `/siparisler${s ? `?${s}` : ""}`;
  };

  const filtered = Boolean(
    search || opts.groupId || opts.stageId || opts.producerId || periodKey !== "all" || view !== "acik",
  );
  const activeProducers = producers.filter((p) => p.active);
  const load = activeProducers
    .map((p) => ({ name: p.name, id: p.id, n: counts.openByProducer.get(p.id) ?? 0 }))
    .filter((p) => p.n > 0)
    .sort((a, b) => b.n - a.n);

  return (
    <div className="flex flex-col gap-6 pb-24">
      <PageHeader
        eyebrow="01 · Satış & Kâr"
        title="Sipariş Takibi"
        description="Satılan her kalem tek satırda: hangi aşamada, kimde, ne zaman çıkacak. Aşamayı ve üreticiyi satırdan değiştir; birden çok satırı seçip toplu taşı."
        secondary={
          <>
            <Link className="ghost-link" href="/satislar/maliyet">
              Satış & Maliyet
            </Link>
            <span>·</span>
            <Link className="ghost-link" href="/ayarlar/uretim">
              Üretim ayarları
            </Link>
          </>
        }
      />

      {/* Sayı şeridi */}
      <section aria-label="Özet" className="band grid-cols-2 gap-y-4 lg:grid-cols-4 lg:gap-y-0">
        <div className="stat">
          <span className="mono-label">Açık kalem</span>
          <div className="ledger-num mt-3 text-[40px]">{formatNumber(counts.open)}</div>
          <div className="mono-label mt-2">{formatNumber(counts.total)} kalem içinde</div>
        </div>
        <div className="stat">
          <span className="mono-label">Geciken</span>
          <div className={cn("ledger-num mt-3 text-[40px]", counts.late > 0 && "text-[color:var(--negative)]")}>
            {formatNumber(counts.late)}
          </div>
          <div className="mono-label mt-2">
            {counts.late > 0 ? (
              <Link className="ghost-link" href={href({ view: "gec", stage: undefined })}>
                listele
              </Link>
            ) : (
              "termini geçen yok"
            )}
          </div>
        </div>
        <div className="stat">
          <span className="mono-label">Atanmamış</span>
          <div className="ledger-num mt-3 text-[40px]">{formatNumber(counts.unassignedOpen)}</div>
          <div className="mono-label mt-2">
            {counts.unassignedOpen > 0 ? (
              <Link className="ghost-link" href={href({ producer: "none", view: undefined, stage: undefined })}>
                üretici ata
              </Link>
            ) : (
              "açık işlerin hepsi birinde"
            )}
          </div>
        </div>
        <div className="stat">
          <span className="mono-label">Üretici yükü</span>
          <ul className="mt-3 flex flex-col gap-1 text-sm">
            {load.length === 0 && <li className="text-muted-foreground">Açık iş atanmadı.</li>}
            {load.slice(0, 4).map((p) => (
              <li key={p.id} className="flex justify-between gap-3">
                <Link className="ghost-link truncate" href={href({ producer: p.id, view: undefined, stage: undefined })}>
                  {p.name}
                </Link>
                <span className="tabular-nums">{formatNumber(p.n)}</span>
              </li>
            ))}
          </ul>
        </div>
      </section>

      {/* Grup sekmeleri + görünüm */}
      <div className="flex flex-wrap items-center gap-3">
        <SegLinks
          items={[
            { label: "Hepsi", href: href({ group: undefined }), on: !opts.groupId },
            ...groups.map((g) => ({
              label: g.name,
              href: href({ group: g.id }),
              on: opts.groupId === g.id,
            })),
          ]}
        />
        <SegLinks
          items={VIEWS.map((v) => ({
            label: v.label,
            href: href({ view: v.key === "acik" ? undefined : v.key, stage: undefined }),
            on: view === v.key && !opts.stageId,
          }))}
        />
      </div>

      {/* Aşama çipleri */}
      <div className="flex flex-wrap gap-2" role="group" aria-label="Aşama">
        {stages.map((s) => {
          const on = opts.stageId === s.id;
          return (
            <Link
              key={s.id}
              href={href({ stage: on ? undefined : s.id })}
              aria-current={on ? "true" : undefined}
              scroll={false}
              className={cn(
                "jg-focus-outline flex items-center gap-2 rounded-full border px-3 py-1 text-sm transition-colors",
                on
                  ? "border-[color:var(--foreground)] bg-[color:var(--foreground)] text-[color:var(--surface)]"
                  : "border-[color:var(--rule)] hover:border-[color:var(--hairline)]",
              )}
            >
              {s.label}
              <span className="tabular-nums opacity-70">{formatNumber(counts.byStage.get(s.id) ?? 0)}</span>
            </Link>
          );
        })}
      </div>

      <div className="flex flex-wrap items-center gap-3">
        <SearchInput placeholder="Sipariş no, ürün, SKU, alıcı, not…" />
        <FilterSelect
          paramKey="producer"
          placeholder="Üretici"
          allLabel="Tüm üreticiler"
          options={[
            { value: "none", label: "Atanmamış" },
            ...producers.map((p) => ({ value: p.id, label: p.active ? p.name : `${p.name} (pasif)` })),
          ]}
        />
        <FilterSelect paramKey="period" placeholder="Dönem" allLabel="Tüm zamanlar" options={PERIODS} />
        <span className="mono-label ml-auto">{formatNumber(count)} kalem</span>
      </div>

      {rows.length === 0 ? (
        <EmptyState
          icon={ClipboardList}
          title={filtered ? "Bu süzgeçte kalem yok" : "Açık sipariş yok"}
          description={
            filtered
              ? "Süzgeçleri gevşet ya da Tümü görünümüne geç."
              : "Etsy senkronundan ya da elle girişten gelen satışlar burada görünür."
          }
        />
      ) : (
        <>
          <OrderTrackGrid
            rows={rows}
            stages={stages}
            producers={producers}
            canSeeMoney={isManager(m.role)}
          />
          <Pagination count={count} limit={limit} offset={offset} />
        </>
      )}
    </div>
  );
}
