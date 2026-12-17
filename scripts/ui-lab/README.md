# ui-lab: gerçek bileşenleri veritabanı olmadan çiz

Next ve Supabase bu konteynerde çalışmadığı için Sipariş Takibi, Satış & Maliyet, aylık reklam ve
elle satış girişi bileşenleri örnek veriyle statik HTML'e çizilir ve Playwright ile ölçülür.
Bileşenler gerçektir (sınıf dizesi kopyası değil); yalnız `next/navigation`, `next/link` ve server
action'lar `stubs/` altındaki sahteleriyle değişir.

    npx tsx --tsconfig scripts/ui-lab/tsconfig.json scripts/ui-lab/render.tsx
    node scripts/theme-lab/compile.mjs
    node scripts/ui-lab/shoot.mjs

Çıktı: `out.html` ve `shots/` (masaüstü, koyu, telefon). `shoot.mjs` yatay taşmayı (`scrollers`,
`spill`) ve küçük dokunma hedeflerini sayar. Statik çizimdir: tıklama ve kaydetme sınanmaz.
