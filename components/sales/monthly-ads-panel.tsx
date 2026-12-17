"use client";

import { useState, useTransition } from "react";
import { useRouter } from "next/navigation";
import { toast } from "sonner";

import type { AdsMonthRow } from "@/lib/db/queries/sale-costs";
import { addMonthlyAds } from "@/app/(dashboard)/satislar/maliyet/actions";
import { formatMoney } from "@/lib/money";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";

const MONTHS_TR = ["Oca", "Şub", "Mar", "Nis", "May", "Haz", "Tem", "Ağu", "Eyl", "Eki", "Kas", "Ara"];

/** "2026-11-01" → "Kas 2026" (saat dilimi kaymasın diye metinden okunur). */
function monthLabel(iso: string): string {
  const [y, mo] = iso.split("-");
  return `${MONTHS_TR[Number(mo) - 1] ?? mo} ${y}`;
}

/**
 * Aylık reklam: ay başına havuz (Etsy Ads + elle), satışlara dağıtılan ve
 * dağıtılamayan tutar; altında Etsy dışı reklam için küçük giriş.
 */
export function MonthlyAdsPanel({
  months,
  defaultMonth,
  canEdit,
}: {
  months: AdsMonthRow[];
  defaultMonth: string;
  canEdit: boolean;
}) {
  const router = useRouter();
  const [pending, startTransition] = useTransition();
  const [month, setMonth] = useState(defaultMonth);
  const [amount, setAmount] = useState("");
  const [channel, setChannel] = useState("");

  function onSubmit(e: React.FormEvent) {
    e.preventDefault();
    startTransition(async () => {
      const res = await addMonthlyAds({ month, amount, channel });
      if (res?.error) {
        toast.error(res.error);
        return;
      }
      toast.success("Reklam eklendi; o ayın satışlarına paylaştırıldı");
      setAmount("");
      router.refresh();
    });
  }

  return (
    <div className="mt-6 border-t border-[color:var(--rule)] pt-4">
      <p className="mono-label mb-2">Aylık reklam · satışlara gelir payıyla bölünür</p>
      {months.length === 0 ? (
        <p className="text-sm text-muted-foreground">
          Henüz reklam harcaması yok. Etsy Ads, hesap dökümü senkronlanınca kendiliğinden gelir.
        </p>
      ) : (
        <table className="w-full text-sm">
          <thead>
            <tr className="mono-label text-left">
              <th className="py-1 font-normal">Ay</th>
              <th className="py-1 text-right font-normal">Etsy Ads</th>
              <th className="py-1 text-right font-normal">Elle</th>
              <th className="py-1 text-right font-normal">Dağıtılamayan</th>
            </tr>
          </thead>
          <tbody>
            {months.map((r) => (
              <tr key={`${r.month}:${r.currency}`} className="border-t border-[color:var(--rule)]">
                <td className="py-1.5 whitespace-nowrap">
                  {monthLabel(r.month)}
                  {r.provisional && <span className="mono-label ml-1.5">sürüyor</span>}
                </td>
                <td className="py-1.5 text-right tabular-nums">{formatMoney(r.etsy_ads_cents, r.currency)}</td>
                <td className="py-1.5 text-right tabular-nums">{formatMoney(r.manual_cents, r.currency)}</td>
                <td
                  className={`py-1.5 text-right tabular-nums ${r.unallocated_cents !== 0 ? "text-[color:var(--negative)]" : "text-muted-foreground"}`}
                  title={r.unallocated_cents !== 0 ? "O ay gelirli satış olmadığı için hiçbir kaleme yazılamadı" : undefined}
                >
                  {formatMoney(r.unallocated_cents, r.currency)}
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      )}
      {months.some((r) => r.unallocated_cents !== 0 && !r.provisional) && (
        <p className="mt-2 text-xs text-muted-foreground">
          Kırmızı tutar: o ay gelir getiren satış olmadığı için hiçbir siparişe yazılamadı. Sipariş
          kârlarında yok, işletme giderinde var.
        </p>
      )}
      {canEdit && (
        <form onSubmit={onSubmit} className="mt-3 grid grid-cols-[1fr_1fr] gap-2">
          <Input
            type="month"
            aria-label="Ay"
            value={month}
            onChange={(e) => setMonth(e.target.value)}
            disabled={pending}
            required
          />
          <Input
            aria-label="Tutar"
            inputMode="decimal"
            placeholder="Tutar (ör. 120,50)"
            value={amount}
            onChange={(e) => setAmount(e.target.value)}
            disabled={pending}
            required
          />
          <Input
            aria-label="Kanal"
            placeholder="Kanal (Meta, Google…)"
            value={channel}
            onChange={(e) => setChannel(e.target.value)}
            disabled={pending}
            required
          />
          <Button type="submit" size="sm" disabled={pending} className="h-9">
            {pending ? "Ekleniyor…" : "Reklam ekle"}
          </Button>
          <p className="col-span-2 text-xs text-muted-foreground">
            Yalnız Etsy dışı reklam girilir. Etsy Ads hesap dökümünden gelir; Offsite Ads siparişin kendi ücretindedir.
          </p>
        </form>
      )}
    </div>
  );
}
