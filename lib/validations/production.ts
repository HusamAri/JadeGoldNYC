import { z } from "zod";

/** Üretici (yalnız isim; giriş yapmaz). */
export const producerSchema = z.object({
  id: z.string().uuid().optional(),
  name: z.string().trim().min(1, "İsim gerekli").max(80),
  role: z.enum(["maker", "shipper", "both"]),
  phone: z.string().trim().max(40).optional().or(z.literal("")),
  note: z.string().trim().max(300).optional().or(z.literal("")),
  active: z.boolean(),
});
export type ProducerValues = z.infer<typeof producerSchema>;

export const stageSchema = z.object({
  id: z.string().uuid().optional(),
  label: z.string().trim().min(1, "Etiket gerekli").max(40),
  kind: z.enum(["todo", "doing", "done", "cancelled"]),
});
export type StageValues = z.infer<typeof stageSchema>;

/** Anahtar kelimeler virgülle ayrılmış metin olarak gelir. */
export const groupSchema = z.object({
  id: z.string().uuid().optional(),
  name: z.string().trim().min(1, "İsim gerekli").max(40),
  include: z.string().trim().max(600),
  exclude: z.string().trim().max(600),
  is_fallback: z.boolean(),
});
export type GroupValues = z.infer<typeof groupSchema>;

/** Toplu üretim güncellemesi (set_item_production RPC yaması). */
export const productionPatchSchema = z.object({
  ids: z.array(z.string().uuid()).min(1).max(500),
  stage_id: z.string().uuid().or(z.literal("")).optional(),
  producer_id: z.string().uuid().or(z.literal("")).optional(),
  shipper_id: z.string().uuid().or(z.literal("")).optional(),
  due_date: z
    .string()
    .regex(/^\d{4}-\d{2}-\d{2}$/)
    .or(z.literal(""))
    .optional(),
  note: z.string().trim().max(500).optional(),
});
export type ProductionPatchValues = z.infer<typeof productionPatchSchema>;

/**
 * "14k, solid gold,  gold" → ["14k", "solid gold", " gold"].
 * Liste ekranda ", " ile birleştirilir; virgülden sonraki İLK boşluk ayraçtır.
 * Ondan sonra kalan baştaki boşluk ANLAMLIDIR: " gold" kelime başını arar
 * ("marigold" eşleşmez). Küçük harf, tekil, boşlar atılır.
 */
export function parseKeywords(raw: string): string[] {
  const seen = new Set<string>();
  raw.split(",").forEach((part, i) => {
    const body = i > 0 && part.startsWith(" ") ? part.slice(1) : part;
    const core = body.trim().toLowerCase();
    if (core.length === 0) return;
    seen.add(body.startsWith(" ") ? ` ${core}` : core);
  });
  return [...seen];
}
