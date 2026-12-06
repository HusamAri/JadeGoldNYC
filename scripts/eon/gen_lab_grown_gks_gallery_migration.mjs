#!/usr/bin/env node
/**
 * EON-GKS7 galerisi → supabase/migrations/0198_eon_lab_grown_gks7_gallery.sql
 *
 * Girdi: docs/eon/lab-grown/10-greek-key-set/images/status.json (sahip kartı 2026-12-05: prompt setinden 9 Higgsfield karesi +
 * yerelde dizilmiş ölçü kartı, önce hero referans kırpımlarıyla kontrol). Hero dört çekimde tuttu (taş boyu, panel bütünlüğü,
 * anahtar deseni varyantı), 05 bir düzenlemeyle (taşlı yüzükte desen yoktu); seçilen/reddedilen çekimler gerekçeleriyle
 * status.json ve jobs.json'da. Kapılar, uygulama sırası ve SQL: scripts/eon/lab_grown_gallery.mjs.
 * ÖNCE dağıtım: 10 URL canlıda 200 dönmeden uygulanmaz.
 *
 * Kullanım: node scripts/eon/gen_lab_grown_gks_gallery_migration.mjs
 */
import { writeFile } from "node:fs/promises";
import path from "node:path";
import { fileURLToPath } from "node:url";

import { galleryMigrationSql } from "./lab_grown_gallery.mjs";

const here = path.dirname(fileURLToPath(import.meta.url));
const repoRoot = path.resolve(here, "../..");
const outFile = path.join(repoRoot, "supabase/migrations/0198_eon_lab_grown_gks7_gallery.sql");

const sql = await galleryMigrationSql({
  repoRoot,
  statusRel: "docs/eon/lab-grown/10-greek-key-set/images/status.json",
  sku: "EON-GKS7",
  folder: "lab-grown-gks7",
  count: 10,
  fileName: "0198_eon_lab_grown_gks7_gallery.sql",
  generatorScript: "scripts/eon/gen_lab_grown_gks_gallery_migration.mjs",
  tag: "gks7",
  look: "pencere gün ışığı, metalin tamamlayıcısı düşük doygun zeminler; 10. kare yerelde dizilmiş ölçü kartı",
});
await writeFile(outFile, sql);
console.log(`wrote ${path.relative(repoRoot, outFile)}: 10 images, cover https://amuletta.artifactstudio.info/eon/lab-grown-gks7/01.jpg`);
