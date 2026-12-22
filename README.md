<p align="center">
  <img src="assets/logo.svg" alt="HafidzDev Kit logo" width="640">
</p>

<h1 align="center">HafidzDev Kit</h1>
<p align="center"><strong>UI components and agent skills, ready to ship.</strong></p>
<p align="center">
  <img alt="Status" src="https://img.shields.io/badge/status-prototype%20wave%202-111827">
  <img alt="Founder" src="https://img.shields.io/badge/founder-Abdulloh%20Hafidz-111827">
</p>

## Status

**Prototype in development — Wave 2.** Katalog komponen dan skills sedang dibangun dan di-QA. Belum masuk registry publik mana pun, belum ada angka download/star yang diklaim.

Kode prototipe ada di `index.html` — satu file mandiri, buka langsung di browser, tanpa backend dan tanpa API key.

## Masalah

Komponen UI dan skills untuk coding agents tersebar dengan kualitas tidak konsisten, sehingga agent dan developer menghasilkan UI generik berulang kali.

## Untuk siapa

Developer dan pengguna coding agents yang butuh komponen siap pakai dan skills yang bisa dipasang cepat.

## Flow MVP

1. Jelajahi katalog komponen React dan agent skills.
2. Preview tiap item sebelum memasang.
3. Pasang satu perintah dari registry (target registry ala shadcn).
4. Dokumentasi singkat per komponen/skill.

## Fitur & arah produk

- Komponen UI original, sedikit tapi premium — bukan rebrand repo orang.
- Design/agent skills untuk hasil UI yang tidak generik.
- Dokumentasi dan contoh pakai per item.

## Roadmap

- [ ] Rilis pertama: 10 komponen + 5 skills berkualitas.
- [ ] Situs katalog dengan preview dan snippet instalasi.
- [ ] Pengajuan ke registry publik setelah QA.

## Catatan stack produk ini

Sedang dibangun sebagai katalog web. Target: React + TypeScript + Tailwind/shadcn-style registry, skills sebagai file markdown terstruktur.

## Tech Stack & Architecture

> Status jujur: bagian ini adalah **arsitektur target / rencana integrasi**. Kode di repo ini belum tentu sudah memakai stack di bawah — lihat bagian Status untuk kondisi sebenarnya. Tidak ada klaim integrasi yang belum terjadi.

| Lapisan | Pilihan target | Catatan |
|---|---|---|
| Frontend | Next.js + TypeScript | App Router, server components bila cocok |
| UI | shadcn/ui + Tailwind CSS | Komponen dimiliki sendiri di repo, bukan black box |
| Autentikasi | Better Auth (pilihan utama) | Clerk dicatat sebagai alternatif bila kebutuhan berubah |
| Backend & data | Supabase (Postgres + Storage) | Row Level Security wajib aktif di semua tabel user |
| Deploy | Vercel dan/atau Cloudflare | Dipilih per produk berdasarkan kebutuhan edge/storage |
| Email transaksional | Resend (rencana) | Hanya setelah domain pengirim terverifikasi |

Kode integrasi Supabase sudah ada di repo ini dan siap dihubungkan nanti: `src/lib/supabase/client.ts` (browser client, anon key, aman mode demo tanpa env), `src/lib/supabase/server.ts` (server client, service role hanya di server), `src/lib/env.ts` (validasi env: demo vs production), dan `supabase/migrations/0001_init.sql` (tabel inti produk ini + `owner_id` + RLS default-deny + policy owner-only). Langkah menghubungkan project ada di [docs/SUPABASE.md](docs/SUPABASE.md). **Belum ada project Supabase live yang terhubung ke repo ini.**

Prinsip: rahasia hanya lewat environment variables (lihat `.env.example`, tanpa nilai), tidak ada secret di repo, dan setiap tabel Supabase yang menyimpan data user wajib RLS sebelum dipakai produksi.

## Brand

| Elemen | Detail |
|---|---|
| Nama | HafidzDev Kit (working title — menunggu cek brand/trademark final sebelum peluncuran komersial) |
| Tagline | UI components and agent skills, ready to ship. |
| Logo | `assets/logo.svg` — mark geometris original + wordmark, terbaca di ukuran kecil |
| Warna utama | `#111827` |
| Warna aksen | `#F97316` |
| Warna latar lembut | `#FFF7ED` |
| Tipografi | Headline: Inter/Geist-style sans tebal. Kode: JetBrains Mono. Wordmark monospace-accent untuk rasa developer. |
| Voice/tone | English-first, teknis, ringkas. Tunjukkan kode dan preview, bukan janji marketing. |

## Founder

Dibangun oleh **Abdulloh Hafidz** (Hafidz Dev) — full-stack developer & SEO dari Indonesia.
Portfolio: [abdullohhafidz.web.id](https://abdullohhafidz.web.id)

Produk ini bagian dari portofolio 10 produk yang dibangun bertahap dengan prinsip:
produk benar-benar dipakai user nyata dulu, baru fitur dan credit menyusul.
Angka user/penjualan hanya dilaporkan apa adanya — nol disebut nol.

## Lisensi

MIT — lihat [LICENSE](LICENSE). Komponen dan skills di repo ini open source.
