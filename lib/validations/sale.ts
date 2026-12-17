import { z } from "zod";

export const saleStatusEnum = z.enum([
  "open",
  "processing",
  "paid",
  "completed",
  "shipped",
  "cancelled",
  "refunded",
  "partially_refunded",
]);

/**
 * Satış formu. Parasal alanlar metin olarak alınır (örn. "12,34") ve
 * server action içinde `parseMoneyToCents` ile cent'e çevrilir.
 */
export const saleFormSchema = z.object({
  order_no: z.string().trim().max(120),
  buyer_name: z.string().trim().max(200),
  buyer_email: z.string().trim().max(200),
  status: saleStatusEnum,
  order_date: z.string().min(1, "Tarih gerekli"),
  ship_country: z.string().trim().max(100),
  item_total: z.string(),
  shipping: z.string(),
  tax: z.string(),
  discount: z.string(),
  etsy_fees: z.string(),
  grand_total: z.string(),
  currency: z.string().trim().min(1, "Para birimi gerekli").max(3),
  notes: z.string().trim().max(2000),
});

export type SaleFormValues = z.infer<typeof saleFormSchema>;

/** Elle satış kalemi: tutarlar metin ("12,34"), action'da cent'e çevrilir. */
export const manualSaleItemSchema = z.object({
  title: z.string().trim().min(1, "Kalem adı gerekli").max(300),
  sku: z.string().trim().max(120),
  quantity: z.string().trim().max(6),
  unit_price: z.string().trim().max(32),
  gold: z.string().trim().max(32),
  silver: z.string().trim().max(32),
  labor: z.string().trim().max(32),
  gem: z.string().trim().max(32),
  packaging: z.string().trim().max(32),
  other: z.string().trim().max(32),
});
export type ManualSaleItemValues = z.infer<typeof manualSaleItemSchema>;

/** Elle satış: sipariş başlığı + kalemler (create_manual_sale RPC, 0206). */
export const manualSaleSchema = z.object({
  order_date: z.string().regex(/^\d{4}-\d{2}-\d{2}$/, "Tarih gerekli"),
  order_no: z.string().trim().max(120),
  buyer_name: z.string().trim().max(200),
  ship_country: z.string().trim().max(100),
  status: saleStatusEnum,
  currency: z.string().trim().length(3, "Para birimi üç harf olmalı"),
  shipping: z.string().trim().max(32),
  tax: z.string().trim().max(32),
  discount: z.string().trim().max(32),
  etsy_fees: z.string().trim().max(32),
  notes: z.string().trim().max(2000),
  items: z.array(manualSaleItemSchema).min(1, "En az bir kalem gerekli").max(100),
});
export type ManualSaleValues = z.infer<typeof manualSaleSchema>;
