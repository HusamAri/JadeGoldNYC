import { requireMembership, isManager } from "@/lib/auth";
import {
  countItemsByGroup,
  listGroups,
  listProducers,
  listStages,
} from "@/lib/db/queries/production";
import { PageHeader } from "@/components/page-header";
import { ProductionSettings } from "./production-settings";

export const metadata = { title: "Üretim ayarları" };

export default async function UretimAyarPage() {
  const m = await requireMembership();
  // Aşama ve gruplar aynı tohumlama çağrısını paylaşır: sırayla okunur.
  const stages = await listStages(m.org_id);
  const [groups, producers, counts] = await Promise.all([
    listGroups(m.org_id),
    listProducers(m.org_id),
    countItemsByGroup(m.org_id),
  ]);

  return (
    <div className="max-w-4xl pb-24">
      <PageHeader
        eyebrow="Sistem · Ayarlar"
        title="Üretim"
        size="md"
        description="Üreticiler, sipariş aşamaları ve ürün grupları. Sipariş Takibi bu listeleri kullanır."
      />
      <ProductionSettings
        canEdit={isManager(m.role)}
        producers={producers}
        stages={stages}
        groups={groups.map((g) => ({ ...g, item_count: counts.get(g.id) ?? 0 }))}
      />
    </div>
  );
}
