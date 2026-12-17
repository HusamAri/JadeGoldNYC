import { format, parseISO, isValid } from "date-fns";
import { tr } from "date-fns/locale";

import { dayKeyNY } from "@/lib/period";

function toDate(value: string | Date | null | undefined): Date | null {
  if (!value) return null;
  const d = typeof value === "string" ? parseISO(value) : value;
  return isValid(d) ? d : null;
}

/** Tarih biçimi (Türkçe). */
export function formatDate(
  value: string | Date | null | undefined,
  pattern = "d MMM yyyy",
): string {
  const d = toDate(value);
  return d ? format(d, pattern, { locale: tr }) : "—";
}

/**
 * Sipariş gününü Etsy'nin kendi dosyalarındaki gibi gösterir: UTC günü.
 *
 * Etsy "Sold Orders" CSV'sinin `Sale Date` sütunu UTC günüdür (Leander, 12
 * sipariş, 2026-12-17: New York ve İstanbul tutmadı, yalnız UTC 12/12 tuttu).
 * Dönem süzgeçleri ve reklam paylaştırması New York takviminde kalır; ikisi ay
 * sınırında ayrışırsa `countsInPreviousMonth` bunu söyler.
 */
function utcDayKey(value: string): string {
  if (value.length <= 10) return value;
  const d = new Date(value);
  return Number.isNaN(d.getTime()) ? value.slice(0, 10) : d.toISOString().slice(0, 10);
}

export function formatShopDate(
  value: string | null | undefined,
  pattern = "d MMM yyyy",
): string {
  if (!value) return "—";
  return formatDate(utcDayKey(value), pattern);
}

/** Ekrandaki (UTC) ay ile hesabın (New York) ayı farklı mı? */
export function countsInPreviousMonth(value: string | null | undefined): boolean {
  if (!value || value.length <= 10) return false;
  return utcDayKey(value).slice(0, 7) !== dayKeyNY(value).slice(0, 7);
}

/** Tarih + saat biçimi (Türkçe). */
export function formatDateTime(
  value: string | Date | null | undefined,
  pattern = "d MMM yyyy HH:mm",
): string {
  const d = toDate(value);
  return d ? format(d, pattern, { locale: tr }) : "—";
}

/** Tam sayı / ondalık biçimi (Türkçe). */
export function formatNumber(
  value: number | null | undefined,
  digits = 0,
): string {
  return new Intl.NumberFormat("tr-TR", {
    minimumFractionDigits: 0,
    maximumFractionDigits: digits,
  }).format(value ?? 0);
}
