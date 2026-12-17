"use server";

import { revalidatePath } from "next/cache";

import { createClient } from "@/lib/supabase/server";
import { requireMembership } from "@/lib/auth";
import {
  productionPatchSchema,
  type ProductionPatchValues,
} from "@/lib/validations/production";

export interface OrderActionResult {
  ok?: boolean;
  count?: number;
  error?: string;
}

/**
 * Bir ya da çok kalemin aşamasını, üreticisini, göndericisini, terminini ya da
 * notunu yazar. Yalnız gönderilen anahtarlar değişir; boş metin o alanı temizler.
 * Yazım `set_item_production` RPC'sinden geçer: mağaza sınırını ve aşama
 * geçmişini (sale_item_stage_events) veritabanı tutar.
 */
export async function setProduction(values: ProductionPatchValues): Promise<OrderActionResult> {
  await requireMembership();
  const parsed = productionPatchSchema.safeParse(values);
  if (!parsed.success) return { error: parsed.error.issues[0]?.message ?? "Geçersiz veri" };
  const { ids, ...rest } = parsed.data;
  const patch: Record<string, string> = {};
  for (const [k, v] of Object.entries(rest)) if (v !== undefined) patch[k] = v;
  if (Object.keys(patch).length === 0) return { ok: true, count: 0 };

  const supabase = await createClient();
  const { data, error } = await supabase.rpc("set_item_production", {
    p_ids: ids,
    p_patch: patch,
  });
  if (error) return { error: error.message };
  const count = typeof data === "number" ? data : 0;
  // Sıfır hedef başarı değildir: kalem başka mağazaya aitse RPC 0 döner.
  if (count === 0) return { error: "Hiçbir kalem güncellenmedi (kalem bu mağazaya ait değil)." };
  revalidatePath("/siparisler");
  return { ok: true, count };
}
