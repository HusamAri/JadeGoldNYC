/** Olası başlık adları arasından ilk dolu değeri (case-insensitive) döndürür. */
export function pick(row: Record<string, string>, names: string[]): string {
  const keys = Object.keys(row);
  for (const n of names) {
    const target = n.toLowerCase().trim();
    for (const key of keys) {
      if (key.toLowerCase().trim() === target) {
        const v = row[key];
        if (v != null && String(v).trim() !== "") return String(v).trim();
      }
    }
  }
  return "";
}

/** Çeşitli tarih formatlarını ISO'ya çevirir; başarısızsa null. */
export function parseDateLoose(s: string): string | null {
  if (!s) return null;
  const d = new Date(s);
  return Number.isNaN(d.getTime()) ? null : d.toISOString();
}

/** Metinden tam sayı ayıklar; başarısızsa null. */
export function parseIntLoose(s: string): number | null {
  if (!s) return null;
  const n = parseInt(String(s).replace(/[^\d-]/g, ""), 10);
  return Number.isFinite(n) ? n : null;
}

/**
 * Etsy CSV tarihi (`mm/dd/yy`) → o günün 12:00 UTC anı. Etsy dosyadaki günü UTC
 * yazar; öğlene sabitlemek günü hem UTC hem New York takviminde aynı tutar.
 * Tanınmayan biçimde `parseDateLoose`'a düşer.
 */
export function parseEtsyDate(s: string): string | null {
  const m = /^\s*(\d{1,2})\/(\d{1,2})\/(\d{2}|\d{4})\s*$/.exec(s ?? "");
  if (!m) return parseDateLoose(s);
  const year = m[3].length === 2 ? 2000 + Number(m[3]) : Number(m[3]);
  const month = Number(m[1]);
  const day = Number(m[2]);
  if (month < 1 || month > 12 || day < 1 || day > 31) return null;
  return new Date(Date.UTC(year, month - 1, day, 12)).toISOString();
}
