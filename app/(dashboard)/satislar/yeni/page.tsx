import { requireMembership } from "@/lib/auth";
import { createClient } from "@/lib/supabase/server";
import { dayKeyNY } from "@/lib/period";
import { PageHeader } from "@/components/page-header";
import { ManualSaleSheet } from "@/components/sales/manual-sale-sheet";

export const metadata = { title: "Yeni Satış" };

/**
 * Elle satış girişi: sipariş başlığı + kalem tablosu. Kalemler olmadan satış
 * kâr hesabına ve sipariş takibine giremez (0206), bu yüzden form kalem ister.
 */
export default async function YeniSatisPage() {
  const m = await requireMembership();
  const supabase = await createClient();
  const { data, error } = await supabase
    .from("organizations")
    .select("default_currency")
    .eq("id", m.org_id)
    .maybeSingle();
  if (error) console.error("[satislar/yeni] organizations:", error.message);
  const currency = ((data?.default_currency as string | null) ?? "USD").toUpperCase();

  return (
    <div>
      <PageHeader
        eyebrow="01 · Satış & Kâr"
        title="Yeni satış"
        size="md"
        description="Etsy dışından gelen ya da senkronun getirmediği satışı elle gir. Her satır bir kalem; altın, gümüş, işçilik ve diğer maliyetleri aynı satıra yaz."
      />
      <ManualSaleSheet today={dayKeyNY(new Date().toISOString())} currency={currency} />
    </div>
  );
}
