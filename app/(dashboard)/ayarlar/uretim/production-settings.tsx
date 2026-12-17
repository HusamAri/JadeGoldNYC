"use client";

import { useState, useTransition, type ReactNode } from "react";
import { useRouter } from "next/navigation";
import { ArrowDown, ArrowUp, Check, Plus, Trash2 } from "lucide-react";
import { toast } from "sonner";

import type { Producer, ProducerRole, ProductGroup, ProductionStage, StageKind } from "@/lib/types";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import {
  deleteGroup,
  deleteStage,
  moveStage,
  saveGroup,
  saveProducer,
  saveStage,
  type ProductionActionResult,
} from "./actions";

const ROLE_OPTIONS: { value: ProducerRole; label: string }[] = [
  { value: "maker", label: "Üretim" },
  { value: "shipper", label: "Kargo" },
  { value: "both", label: "Üretim + kargo" },
];

const KIND_OPTIONS: { value: StageKind; label: string }[] = [
  { value: "todo", label: "Bekliyor" },
  { value: "doing", label: "Sürüyor" },
  { value: "done", label: "Bitti" },
  { value: "cancelled", label: "İptal" },
];

const SELECT_CLASS =
  "jg-focus-outline h-9 rounded-md border border-[color:var(--rule)] bg-transparent px-2 text-sm disabled:opacity-60";

type GroupRow = ProductGroup & { item_count: number };

/** Sunucu action'ını çalıştırır, sonucu bildirir, listeyi tazeler. */
function useRun() {
  const [pending, startTransition] = useTransition();
  const router = useRouter();
  function run(fn: () => Promise<ProductionActionResult>, okMessage: string, after?: () => void) {
    startTransition(async () => {
      const res = await fn();
      if (res?.error) {
        toast.error(res.error);
        return;
      }
      toast.success(okMessage);
      after?.();
      router.refresh();
    });
  }
  return { pending, run };
}

function Section({ title, hint, children }: { title: string; hint: string; children: ReactNode }) {
  return (
    <section className="border-t border-[color:var(--rule)] pt-6">
      <h2 className="text-base font-semibold">{title}</h2>
      <p className="mt-1 mb-4 max-w-2xl text-sm text-muted-foreground">{hint}</p>
      <div className="flex flex-col divide-y divide-[color:var(--rule)]">{children}</div>
    </section>
  );
}

// ── Üreticiler ─────────────────────────────────────────────────────────────

function ProducerRowForm({ row, canEdit }: { row?: Producer; canEdit: boolean }) {
  const [name, setName] = useState(row?.name ?? "");
  const [role, setRole] = useState<ProducerRole>(row?.role ?? "maker");
  const [phone, setPhone] = useState(row?.phone ?? "");
  const { pending, run } = useRun();
  const dirty = !row || name !== row.name || role !== row.role || phone !== (row.phone ?? "");

  function save(active: boolean) {
    run(
      () => saveProducer({ id: row?.id, name, role, phone, note: row?.note ?? "", active }),
      row ? "Üretici güncellendi" : "Üretici eklendi",
      () => {
        if (!row) {
          setName("");
          setPhone("");
        }
      },
    );
  }

  return (
    <form
      className="flex flex-wrap items-center gap-2 py-2.5"
      onSubmit={(e) => {
        e.preventDefault();
        if (name.trim()) save(row?.active ?? true);
      }}
    >
      <Input
        aria-label="Üretici adı"
        placeholder={row ? "" : "Yeni üretici adı"}
        value={name}
        onChange={(e) => setName(e.target.value)}
        disabled={!canEdit || pending}
        className={`min-w-40 flex-1 ${row && !row.active ? "text-muted-foreground line-through" : ""}`}
      />
      <select
        aria-label="Görev"
        value={role}
        onChange={(e) => setRole(e.target.value as ProducerRole)}
        disabled={!canEdit || pending}
        className={SELECT_CLASS}
      >
        {ROLE_OPTIONS.map((o) => (
          <option key={o.value} value={o.value}>
            {o.label}
          </option>
        ))}
      </select>
      <Input
        aria-label="Telefon"
        placeholder="Telefon (isteğe bağlı)"
        value={phone}
        onChange={(e) => setPhone(e.target.value)}
        disabled={!canEdit || pending}
        className="w-44"
      />
      {canEdit && (
        <>
          <Button type="submit" size="sm" disabled={pending || !dirty || !name.trim()}>
            {row ? <Check className="size-4" /> : <Plus className="size-4" />}
            {row ? "Kaydet" : "Ekle"}
          </Button>
          {row && (
            <Button
              type="button"
              size="sm"
              variant="ghost"
              disabled={pending}
              onClick={() => save(!row.active)}
            >
              {row.active ? "Pasife al" : "Etkinleştir"}
            </Button>
          )}
        </>
      )}
    </form>
  );
}

// ── Aşamalar ───────────────────────────────────────────────────────────────

function StageRowForm({
  row,
  canEdit,
  first,
  last,
}: {
  row?: ProductionStage;
  canEdit: boolean;
  first?: boolean;
  last?: boolean;
}) {
  const [label, setLabel] = useState(row?.label ?? "");
  const [kind, setKind] = useState<StageKind>(row?.kind ?? "doing");
  const { pending, run } = useRun();
  const dirty = !row || label !== row.label || kind !== row.kind;

  return (
    <form
      className="flex flex-wrap items-center gap-2 py-2.5"
      onSubmit={(e) => {
        e.preventDefault();
        if (!label.trim()) return;
        run(
          () => saveStage({ id: row?.id, label, kind }),
          row ? "Aşama güncellendi" : "Aşama eklendi",
          () => {
            if (!row) setLabel("");
          },
        );
      }}
    >
      <Input
        aria-label="Aşama adı"
        placeholder={row ? "" : "Yeni aşama adı"}
        value={label}
        onChange={(e) => setLabel(e.target.value)}
        disabled={!canEdit || pending}
        className="min-w-40 flex-1"
      />
      <select
        aria-label="Aşama türü"
        value={kind}
        onChange={(e) => setKind(e.target.value as StageKind)}
        disabled={!canEdit || pending}
        className={SELECT_CLASS}
      >
        {KIND_OPTIONS.map((o) => (
          <option key={o.value} value={o.value}>
            {o.label}
          </option>
        ))}
      </select>
      {canEdit && (
        <>
          <Button type="submit" size="sm" disabled={pending || !dirty || !label.trim()}>
            {row ? <Check className="size-4" /> : <Plus className="size-4" />}
            {row ? "Kaydet" : "Ekle"}
          </Button>
          {row && (
            <>
              <Button
                type="button"
                size="sm"
                variant="ghost"
                aria-label="Yukarı taşı"
                disabled={pending || first}
                onClick={() => run(() => moveStage(row.id, "up"), "Sıra güncellendi")}
              >
                <ArrowUp className="size-4" />
              </Button>
              <Button
                type="button"
                size="sm"
                variant="ghost"
                aria-label="Aşağı taşı"
                disabled={pending || last}
                onClick={() => run(() => moveStage(row.id, "down"), "Sıra güncellendi")}
              >
                <ArrowDown className="size-4" />
              </Button>
              <Button
                type="button"
                size="sm"
                variant="ghost"
                aria-label="Aşamayı sil"
                disabled={pending}
                onClick={() => {
                  if (window.confirm(`"${row.label}" aşaması silinsin mi?`))
                    run(() => deleteStage(row.id), "Aşama silindi");
                }}
              >
                <Trash2 className="size-4" />
              </Button>
            </>
          )}
        </>
      )}
    </form>
  );
}

// ── Gruplar ────────────────────────────────────────────────────────────────

function GroupRowForm({ row, canEdit }: { row?: GroupRow; canEdit: boolean }) {
  const initialInclude = row?.include_keywords.join(", ") ?? "";
  const initialExclude = row?.exclude_keywords.join(", ") ?? "";
  const [name, setName] = useState(row?.name ?? "");
  const [include, setInclude] = useState(initialInclude);
  const [exclude, setExclude] = useState(initialExclude);
  const [fallback, setFallback] = useState(row?.is_fallback ?? false);
  const { pending, run } = useRun();
  const dirty =
    !row ||
    name !== row.name ||
    include !== initialInclude ||
    exclude !== initialExclude ||
    fallback !== row.is_fallback;

  return (
    <form
      className="grid gap-2 py-3 sm:grid-cols-[minmax(8rem,12rem)_1fr_1fr_auto] sm:items-center"
      onSubmit={(e) => {
        e.preventDefault();
        if (!name.trim()) return;
        run(
          () => saveGroup({ id: row?.id, name, include, exclude, is_fallback: fallback }),
          row ? "Grup güncellendi" : "Grup eklendi",
          () => {
            if (!row) {
              setName("");
              setInclude("");
              setExclude("");
              setFallback(false);
            }
          },
        );
      }}
    >
      <div className="flex items-center gap-2">
        <Input
          aria-label="Grup adı"
          placeholder={row ? "" : "Yeni grup adı"}
          value={name}
          onChange={(e) => setName(e.target.value)}
          disabled={!canEdit || pending}
        />
        {row && (
          <span className="mono-label shrink-0 tabular-nums" title="Bu gruba düşen satılmış kalem">
            {row.item_count.toLocaleString("tr-TR")}
          </span>
        )}
      </div>
      <Input
        aria-label="İçeren kelimeler"
        placeholder="İçerirse: 14k, solid gold"
        value={include}
        onChange={(e) => setInclude(e.target.value)}
        disabled={!canEdit || pending || fallback}
      />
      <Input
        aria-label="Hariç kelimeler"
        placeholder="İçermezse: plated, filled"
        value={exclude}
        onChange={(e) => setExclude(e.target.value)}
        disabled={!canEdit || pending || fallback}
      />
      <div className="flex items-center gap-2">
        <label className="flex items-center gap-1.5 text-xs text-muted-foreground">
          <input
            type="checkbox"
            checked={fallback}
            onChange={(e) => setFallback(e.target.checked)}
            disabled={!canEdit || pending}
          />
          Yedek
        </label>
        {canEdit && (
          <>
            <Button type="submit" size="sm" disabled={pending || !dirty || !name.trim()}>
              {row ? <Check className="size-4" /> : <Plus className="size-4" />}
              {row ? "Kaydet" : "Ekle"}
            </Button>
            {row && !row.is_fallback && (
              <Button
                type="button"
                size="sm"
                variant="ghost"
                aria-label="Grubu sil"
                disabled={pending}
                onClick={() => {
                  if (window.confirm(`"${row.name}" grubu silinsin mi? Kalemleri kurala göre yeniden dağılır.`))
                    run(() => deleteGroup(row.id), "Grup silindi");
                }}
              >
                <Trash2 className="size-4" />
              </Button>
            )}
          </>
        )}
      </div>
    </form>
  );
}

// ── Sayfa gövdesi ──────────────────────────────────────────────────────────

export function ProductionSettings({
  canEdit,
  producers,
  stages,
  groups,
}: {
  canEdit: boolean;
  producers: Producer[];
  stages: ProductionStage[];
  groups: GroupRow[];
}) {
  return (
    <div className="flex flex-col gap-10">
      {!canEdit && (
        <p className="text-sm text-muted-foreground">
          Bu listeleri yalnız sahip ve yöneticiler değiştirebilir.
        </p>
      )}

      <Section
        title="Üreticiler"
        hint="Siparişi yapan ve gönderen kişiler. Yalnız isimdir, panele giriş yapmazlar. Pasife alınan üretici geçmiş siparişlerde görünmeye devam eder."
      >
        {producers.map((p) => (
          <ProducerRowForm key={`${p.id}:${p.name}:${p.role}:${p.phone}:${p.active}`} row={p} canEdit={canEdit} />
        ))}
        {producers.length === 0 && !canEdit && (
          <p className="py-3 text-sm text-muted-foreground">Henüz üretici eklenmedi.</p>
        )}
        {canEdit && <ProducerRowForm canEdit />}
      </Section>

      <Section
        title="Aşamalar"
        hint="Bir siparişin geçtiği adımlar, sırayla. Tür, gecikme ve açık iş sayımını belirler: Bitti ve İptal türündeki kalem açık sayılmaz. Etsy kargolandı ya da iptal derse o bilgi elle seçilen açık aşamanın önüne geçer."
      >
        {stages.map((s, i) => (
          <StageRowForm
            key={`${s.id}:${s.label}:${s.kind}`}
            row={s}
            canEdit={canEdit}
            first={i === 0}
            last={i === stages.length - 1}
          />
        ))}
        {canEdit && <StageRowForm canEdit />}
      </Section>

      <Section
        title="Ürün grupları"
        hint="Satışları mağaza içinde süzmek için. Kalemin başlığı, SKU'su ya da malzemesi içeren kelimelerden birini taşıyıp hariç kelimelerin hiçbirini taşımıyorsa o gruba girer; liste sırasıyla ilk eşleşen kazanır. Hiçbirine uymayan kalem yedek gruba düşer. Kelimeleri virgülle ayırın; kelimenin önüne fazladan bir boşluk koyarsanız yalnız kelime başında aranır. Sayı, o gruba düşen satılmış kalemdir."
      >
        {groups.map((g) => (
          <GroupRowForm
            key={`${g.id}:${g.name}:${g.include_keywords.join("|")}:${g.exclude_keywords.join("|")}:${g.is_fallback}`}
            row={g}
            canEdit={canEdit}
          />
        ))}
        {canEdit && <GroupRowForm canEdit />}
      </Section>
    </div>
  );
}
