/**
 * Alan tipleri — Supabase şemasıyla (supabase/migrations) eşleşir.
 * Provizyon sonrası `supabase gen types` ile üretilen types/database.types.ts
 * bunları tamamlayabilir; sorgular bu tiplere cast eder.
 */

export type Role = "owner" | "admin" | "member";

export interface Organization {
  id: string;
  name: string;
  slug: string | null;
  etsy_shop_id: number | null;
  default_currency: string;
  created_at: string;
}

export interface Member {
  id: string;
  org_id: string;
  user_id: string;
  role: Role;
}

export type SourceKind =
  | "manual"
  | "csv"
  | "etsy"
  | "etsy_ledger"
  | "gold_auto"
  | "shipstation"
  | "shopier"
  | "invoice";

export type SaleStatus =
  | "open"
  | "processing"
  | "paid"
  | "completed"
  | "shipped"
  | "cancelled"
  | "refunded"
  | "partially_refunded";

export interface Sale {
  id: string;
  org_id: string;
  source: SourceKind;
  etsy_receipt_id: number | null;
  order_no: string | null;
  buyer_name: string | null;
  buyer_email: string | null;
  status: SaleStatus;
  order_date: string;
  ship_country: string | null;
  item_total_cents: number;
  shipping_cents: number;
  tax_cents: number;
  discount_cents: number;
  etsy_fees_cents: number;
  grand_total_cents: number;
  currency: string;
  csv_import_id: string | null;
  notes: string | null;
  created_by: string | null;
  created_at: string;
  updated_at: string;
  // 0174 — Etsy receipt'in kalan alanları + iade özeti (kontra gelir).
  refunded_cents?: number;
  refund_count?: number;
  last_refund_at?: string | null;
  /** NULL = iade verisi henüz Etsy'den okunmadı (tutar BİLİNMİYOR). */
  refunds_synced_at?: string | null;
  total_price_cents?: number | null;
  vat_cents?: number;
  gift_wrap_cents?: number;
  is_gift?: boolean | null;
  needs_gift_wrap?: boolean | null;
  message_from_buyer?: string | null;
  payment_method?: string | null;
  is_paid?: boolean | null;
  is_shipped?: boolean | null;
  shipped_at?: string | null;
  etsy_updated_at?: string | null;
  buyer_user_id?: number | null;
  ship_city?: string | null;
  ship_state?: string | null;
}

export interface SaleItem {
  id: string;
  org_id: string;
  sale_id: string;
  product_id: string | null;
  etsy_transaction_id: number | null;
  title: string | null;
  sku: string | null;
  quantity: number;
  unit_price_cents: number;
  line_total_cents: number;
  currency: string;
  created_at: string;
  // 0174 — transaction'ın kalan alanları + iade/geri kazanım.
  etsy_listing_id?: number | null;
  shipping_cost_cents?: number;
  is_digital?: boolean | null;
  variations?: { formatted_name?: string; formatted_value?: string }[] | null;
  etsy_product_id?: number | null;
  paid_at?: string | null;
  shipped_at?: string | null;
  expected_ship_date?: string | null;
  buyer_coupon_cents?: number;
  shop_coupon_cents?: number;
  returned_at?: string | null;
  /** İade edilen ürünün geri kazanılan değeri (stoğa dönüş/eritme); COGS'tan düşer. */
  recovered_cents?: number;
  return_note?: string | null;
}

/** receipt.refunds[] aynası (0174). */
export interface SaleRefund {
  id: string;
  org_id: string;
  sale_id: string;
  amount_cents: number;
  currency: string;
  refunded_at: string;
  reason: string | null;
  note_from_issuer: string | null;
  status: string | null;
  created_at: string;
}

/** receipt.shipments[] aynası (0174). */
export interface SaleShipment {
  id: string;
  org_id: string;
  sale_id: string;
  receipt_shipping_id: number | null;
  carrier_name: string | null;
  tracking_code: string | null;
  notified_at: string | null;
  created_at: string;
}

/**
 * Kalem-başı maliyet türü (0174). gold/labor/gem/packaging = COGS;
 * shipping_label/return_label/other = satış gideri.
 */
export type CostKind =
  | "gold"
  | "silver"
  | "labor"
  | "gem"
  | "packaging"
  | "shipping_label"
  | "return_label"
  | "other";

/** Maliyete katlanan taraf (EON ortaklık yapısı): H | Y | I (I = doğrudan kârdan). */
export type CostBearer = "H" | "Y" | "I";

export interface CostCategory {
  id: string;
  org_id: string;
  key: string;
  label_tr: string;
  is_system: boolean;
  /** Bu kategorideki maliyetlere otomatik atanan taraf (boşsa atama yok). */
  default_bearer: CostBearer | null;
}

export interface Cost {
  id: string;
  org_id: string;
  category_id: string | null;
  description: string;
  amount_cents: number;
  currency: string;
  cost_date: string;
  vendor: string | null;
  /** Maliyete katlanan taraf; NULL = atanmamış (tek sahipli org'larda normal). */
  bearer: CostBearer | null;
  sale_id: string | null;
  /** Kaynağı olan satış kalemi (0061); boşsa sipariş/aylık seviye. */
  sale_item_id?: string | null;
  source: SourceKind;
  receipt_url: string | null;
  notes: string | null;
  created_by: string | null;
  created_at: string;
  updated_at: string;
  /** Kalem-başı maliyet türü (0174); NULL = türsüz (aylık özet vb.). */
  cost_kind?: CostKind | null;
  /** Dış kayıt anahtarı: "ledger:<entry_id>" | "ss:<shipment_id>" (0174). */
  external_key?: string | null;
  // join kolaylığı
  category?: CostCategory | null;
}

export type AuditAction =
  | "insert"
  | "update"
  | "delete"
  | "auth.login"
  | "auth.logout"
  | "csv.import"
  | "etsy.connect"
  | "etsy.sync"
  | "etsy.reconcile"
  | "etsy.stock_push"
  | "etsy.variant_sync"
  | "etsy.sku_assign"
  | "etsy.image_upload"
  | "etsy.image_delete"
  | "etsy.listing_create"
  | "etsy.reprice"
  | "etsy.seo_push"
  | "etsy.relabel"
  | "etsy.inventory_rebuild"
  | "etsy.rewrite"
  | "etsy.desc_strip"
  | "etsy.alt_strip"
  | "etsy.translation_pull"
  | "etsy.redesign_push"
  | "etsy.personalization_push"
  | "etsy.listing_state"
  | "listing.archive"
  | "listing.delete_etsy"
  | "report.export"
  | "profile.update"
  | "org.created"
  | "shipstation.credentials"
  | "shopier.credentials"
  | "pinterest.connect"
  | "shopier.sync";

export interface Profile {
  id: string;
  full_name: string | null;
  avatar_url: string | null;
}

export interface AuditLog {
  id: string;
  org_id: string;
  actor_id: string | null;
  actor_label: string | null;
  action: AuditAction;
  entity_type: string;
  entity_id: string | null;
  summary: string | null;
  diff: unknown;
  source: string;
  ip: string | null;
  created_at: string;
}

export interface Product {
  id: string;
  org_id: string;
  etsy_listing_id: number | null;
  sku: string | null;
  title: string;
  status: string | null;
  price_cents: number | null;
  currency: string;
  url: string | null;
  quantity: number | null;
  target_quantity: number | null;
  has_variations: boolean | null;
  image_url: string | null;
  views: number | null;
  num_favorers: number | null;
  /** Manuel girilen aktif indirim yüzdesi (0..90; 0 = indirim yok). Etsy API
   *  aktif Sale/kupon vermediğinden satıcı kendi girer; indirimli fiyat panelde
   *  türetilir (lib/discount.ts), Etsy'ye yazılmaz. Migration 0115. */
  discount_pct: number;
  /** İndirim tarih aralığı + minimum sepet eşiği (panel planlaması, 0118). */
  discount_start_at: string | null;
  discount_end_at: string | null;
  discount_min_order_cents: number | null;
  /** Panel arşiv damgası — dolu = listelerden gizli (Arşiv filtresi hariç). */
  archived_at: string | null;
  created_at: string;
  updated_at: string;
}

/** Bir listing/ürüne bağlı galeri görseli — sıralanabilir, çıkarılabilir. */
export type ListingImageSource = "upload" | "drive" | "url";

export interface ListingImage {
  id: string;
  org_id: string;
  product_id: string;
  url: string;
  storage_path: string | null;
  source: ListingImageSource;
  drive_file_id: string | null;
  alt: string | null;
  position: number;
  created_by: string | null;
  created_at: string;
}

export interface Design {
  id: string;
  org_id: string;
  name: string;
  description: string | null;
  status: string;
  product_id: string | null;
  storage_bucket: string;
  storage_path: string | null;
  thumbnail_path: string | null;
  tags: string[] | null;
  version: number;
  created_at: string;
  updated_at: string;
}

export type ReviewStatus = "yeni" | "yanitlandi" | "isaretli";

export interface Review {
  id: string;
  org_id: string;
  etsy_review_id: string | null;
  product_id: string | null;
  sale_id: string | null;
  rating: number | null;
  review_text: string | null;
  language: string | null;
  buyer_name: string | null;
  review_date: string | null;
  source: SourceKind;
  status: ReviewStatus;
  internal_note: string | null;
  response_text: string | null;
  responded_at: string | null;
  created_at: string;
  updated_at: string;
}

export interface StarSellerSnapshot {
  id: string;
  org_id: string;
  period_label: string;
  period_start: string | null;
  period_end: string | null;
  next_chance_on: string | null;
  message_response_rate: number | null;
  on_time_shipping_rate: number | null;
  avg_review_rating: number | null;
  low_review_count: number | null;
  case_count: number | null;
  order_count: number | null;
  note: string | null;
  created_at: string;
  updated_at: string;
}

export interface CsvImport {
  id: string;
  org_id: string;
  module: string;
  filename: string | null;
  file_path: string | null;
  mapping_template: string | null;
  status: string;
  row_count: number;
  imported_count: number;
  skipped_count: number;
  error_log: unknown;
  raw_preview: unknown;
  created_by: string | null;
  created_at: string;
  committed_at: string | null;
}

export interface EtsyConnectionStatus {
  status: "connected" | "expired" | "revoked" | "disconnected";
  shop_id: number | null;
  last_sync_at: string | null;
  expires_at: string | null;
}

export interface ShopMetric {
  id: string;
  org_id: string;
  period_label: string;
  period_start: string | null;
  period_end: string | null;
  visits: number | null;
  orders: number | null;
  revenue_cents: number | null;
  cart_abandon_amount_cents: number | null;
  cart_abandon_count: number | null;
  rating: number | null;
  ads_spend_cents: number | null;
  ads_revenue_cents: number | null;
  traffic_sources: Record<string, number> | null;
  notes: string | null;
  created_by: string | null;
  created_at: string;
  updated_at: string;
}

export interface ProductMetric {
  id: string;
  org_id: string;
  product_id: string | null;
  period_label: string;
  product_title: string;
  sku: string | null;
  views: number | null;
  orders: number | null;
  revenue_cents: number | null;
  ads_clicks: number | null;
  ads_spend_cents: number | null;
  ads_revenue_cents: number | null;
  notes: string | null;
  created_by: string | null;
  created_at: string;
  updated_at: string;
}

export type CartRecoveryStatus = "yeni" | "iletildi" | "kazanildi" | "kayip";

export interface CartRecovery {
  id: string;
  org_id: string;
  buyer_name: string | null;
  buyer_email: string | null;
  cart_value_cents: number | null;
  item_summary: string | null;
  abandoned_at: string | null;
  status: CartRecoveryStatus;
  action_taken: string | null;
  incentive: string | null;
  recovered_value_cents: number | null;
  notes: string | null;
  created_by: string | null;
  created_at: string;
  updated_at: string;
}

export type TaskStatus = "todo" | "doing" | "done";
export type TaskPriority = "P0" | "P1" | "P2" | "P3";
export type TaskLane = "A" | "B" | "owner";

export interface Task {
  id: string;
  org_id: string;
  title: string;
  description: string | null;
  status: TaskStatus;
  priority: TaskPriority;
  lane: TaskLane | null;
  assignee_id: string | null;
  effort: string | null;
  due_date: string | null;
  sort_order: number;
  notes: string | null;
  /** Süren görevin ilerleme yüzdesi (0-100); null = belirtilmedi. */
  progress: number | null;
  /** Görev ikon anahtarı (lib/task-style.ts TASK_ICONS). */
  icon: string | null;
  /** İsimlendirilmiş renk anahtarı (lib/task-style.ts TASK_COLORS). */
  color: string | null;
  /** Bu görevin çıktığı kaynak rapor (varsa) — bkz. `Report`. */
  report_id: string | null;
  created_by: string | null;
  created_at: string;
  updated_at: string;
}

export interface TaskAssignee {
  user_id: string;
  full_name: string | null;
  avatar_url: string | null;
  role: Role;
}

/** Görev + atanan kullanıcının profil bilgisi (join kolaylığı). */
export interface TaskWithAssignee extends Task {
  assignee?: TaskAssignee | null;
}

export type TaskNoteKind = "note" | "handover";

export interface TaskNote {
  id: string;
  org_id: string;
  task_id: string;
  body: string;
  kind: TaskNoteKind;
  author_id: string | null;
  author_label: string | null;
  created_at: string;
}

// ── Raporlar (kayıtlı analiz raporları) ──────────────────────────────

/** Rapor gövdesindeki bir bulgu bölümü. */
export interface ReportFinding {
  heading: string;
  body: string;
}

/** KPI/istatistik kartı — önce/sonra veya tekil değer. */
export interface ReportStat {
  label: string;
  value: string;
  delta?: string;
  direction?: "up" | "down" | "flat";
}

/** Günlük zaman serisi noktası (ör. indirim % + sipariş adedi). */
export interface ReportTimelinePoint {
  date: string;
  discountPct: number;
  orders: number;
}

/** Yıldan yıla karşılaştırma noktası. */
export interface ReportYoyPoint {
  label: string;
  value: number;
  note?: string;
}

export type ReportTierKey = "reinstate" | "test" | "hold";

/** Bir kademedeki tek listing satırı; `taskId` doluysa Görevler'e bağlıdır. */
export interface ReportTierItem {
  title: string;
  priceCents: number;
  evidence: string;
  action: string;
  taskId?: string;
}

export interface ReportTier {
  key: ReportTierKey;
  label: string;
  note: string;
  items: ReportTierItem[];
}

/** `reports.content` JSONB'sinin şekli. */
export interface ReportContent {
  findings: ReportFinding[];
  stats: ReportStat[];
  timeline?: { points: ReportTimelinePoint[]; cutoffDate: string; cutoffLabel: string };
  yoy?: ReportYoyPoint[];
  tiers: ReportTier[];
  sourceNote?: string;
}

export interface Report {
  id: string;
  org_id: string;
  title: string;
  category: string;
  summary: string | null;
  content: ReportContent;
  report_date: string;
  created_by: string | null;
  created_at: string;
  updated_at: string;
}

/** Rapor + o rapordan çıkan (bağlı) görevlerin canlı durumu. */
export interface ReportWithTasks extends Report {
  tasks: TaskWithAssignee[];
}

export interface ReportListItem {
  id: string;
  title: string;
  category: string;
  summary: string | null;
  report_date: string;
  created_at: string;
  taskTotal: number;
  taskDone: number;
}

// ── Sipariş takibi (0205) ──────────────────────────────────────────────────

export type ProducerRole = "maker" | "shipper" | "both";

/** Üretici: yalnız isimdir, panele giriş yapmaz. */
export interface Producer {
  id: string;
  org_id: string;
  name: string;
  role: ProducerRole;
  phone: string | null;
  note: string | null;
  active: boolean;
  sort_order: number;
}

export type StageKind = "todo" | "doing" | "done" | "cancelled";

export interface ProductionStage {
  id: string;
  org_id: string;
  key: string;
  label: string;
  kind: StageKind;
  sort_order: number;
  color: string | null;
}

export interface ProductGroup {
  id: string;
  org_id: string;
  name: string;
  color: string | null;
  include_keywords: string[];
  exclude_keywords: string[];
  is_fallback: boolean;
  sort_order: number;
}
