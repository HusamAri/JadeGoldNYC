import { parseMoneyToCents } from "@/lib/money";
import { pick, parseEtsyDate, parseIntLoose } from "@/lib/csv/helpers";
import type { MappedSale, SalesMapResult } from "@/lib/csv/types";
import type { SaleStatus } from "@/lib/types";

/** Etsy "Orders" CSV imzası: sipariş başına satır (kalem yok). */
export function detectEtsyOrders(headers: string[]): boolean {
  const lower = headers.map((h) => h.toLowerCase().trim());
  return (
    lower.includes("order id") &&
    (lower.includes("order total") || lower.includes("order value")) &&
    !lower.includes("item name")
  );
}

function mapStatus(raw: string): SaleStatus {
  const s = raw.toLowerCase();
  if (s.includes("cancel")) return "cancelled";
  if (s.includes("refund")) return "refunded";
  return "completed";
}

/** Etsy "Orders" → sipariş kayıtlarına (sale) eşler. */
export function mapEtsyOrders(rows: Record<string, string>[]): SalesMapResult {
  const warnings: string[] = [];
  const sales: MappedSale[] = [];

  rows.forEach((row, idx) => {
    const orderId = pick(row, ["Order ID", "Order Id"]);
    if (!orderId) {
      warnings.push(`Satır ${idx + 2}: Order ID boş, atlandı.`);
      return;
    }
    const currency = pick(row, ["Currency"]) || "USD";
    const orderDate =
      parseEtsyDate(pick(row, ["Sale Date", "Date Paid"])) ??
      new Date().toISOString();
    const grand = parseMoneyToCents(pick(row, ["Order Total"]));
    // Order Value indirim ÖNCESİ ara toplamdır; sales.item_total_cents ise
    // indirim SONRASI nettir (API senkronuyla aynı kural).
    const value = parseMoneyToCents(pick(row, ["Order Value", "Item Total"]));
    const discount = parseMoneyToCents(pick(row, ["Discount Amount"]));
    const shipping = parseMoneyToCents(pick(row, ["Shipping", "Order Shipping"]));
    const itemTotal = value
      ? Math.max(value - discount, 0)
      : Math.max(grand - shipping, 0);
    // Etsy vergiyi kendi tahsil ettiğinde "Sales Tax" 0 gelir; gerçek vergi
    // Order Total ile mal + kargo arasındaki farktır.
    const statedTax = parseMoneyToCents(
      pick(row, ["Sales Tax", "Order Sales Tax"]),
    );
    const tax =
      statedTax || (grand ? Math.max(grand - itemTotal - shipping, 0) : 0);
    const fees =
      parseMoneyToCents(pick(row, ["Card Processing Fees"])) +
      parseMoneyToCents(pick(row, ["Transaction Fees"]));

    // Tek kalemli siparişte SKU varsa kalem açılır: maliyet ve üretici kaleme
    // bağlanır. İşlem numarası bu dosyada yoktur.
    const sku = pick(row, ["SKU"]);
    const count = parseIntLoose(pick(row, ["Number of Items"]));
    const items: MappedSale["items"] =
      sku && count === 1 && value
        ? [
            {
              etsy_transaction_id: null,
              title: sku,
              sku,
              quantity: 1,
              unit_price_cents: value,
              line_total_cents: value,
              currency,
            },
          ]
        : [];

    sales.push({
      etsy_receipt_id: parseIntLoose(orderId),
      order_no: orderId,
      buyer_name: pick(row, ["Full Name", "Buyer", "Ship Name"]) || null,
      buyer_email: pick(row, ["Buyer Email", "Email"]) || null,
      status: mapStatus(pick(row, ["Status"])),
      order_date: orderDate,
      ship_country: pick(row, ["Ship Country"]) || null,
      item_total_cents: itemTotal,
      shipping_cents: shipping,
      tax_cents: tax,
      discount_cents: discount,
      etsy_fees_cents: fees,
      grand_total_cents: grand || itemTotal + shipping + tax,
      currency,
      items,
    });
  });

  return { sales, warnings };
}
