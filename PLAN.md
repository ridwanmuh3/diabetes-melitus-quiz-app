# PLAN — Diabetes Melitus Quiz App: UI/UX Polish + Supabase Persistence

> Stack: Vue 3 + Vite + Tailwind v4 (mobile-first 360–430px).
> Prinsip: fully usable (a11y, persistensi) namun performant (target Lighthouse mobile >90).
> Backend: Supabase (Postgres + REST via supabase-js). localStorage tetap untuk progress mid-quiz.
> Leaderboard: Top 10 inline di ScorePage saja, tanpa halaman terpisah.

## 0. Fondasi (kecil, dampak besar)

- [x] `index.html`: `lang="id"`, `meta description`, `theme-color`, favicon,
      batasi font Plus Jakarta Sans ke `400;500;600;700;800` + `display=swap`.
- [x] `src/style.css`: token shadow tombol tunggal, satu radius, ganti
      `text-justify` → `text-left`/`text-pretty`, tambah `prefers-reduced-motion`.
- [x] Gambar: kompres `logo_poltek.png` (184KB → <30KB WebP), `width/height`
      eksplisit semua `<img>`, `loading="lazy"` kecuali hero.
- [x] Copy: hapus emoji di teks (👌😉👋, unicode di ScorePage), perbaiki typo,
      kapitalisasi konsisten.

## 1. UX Core — terasa smooth (prioritas)

- [x] Progress bar di `QuizPage`: bar + "Soal X/10", transisi width 300ms.
- [x] Hilangkan layout shift: tombol "Jawab Sekarang" selalu render
      (disabled state, bukan `v-if`) atau sticky bottom bar mobile.
- [x] Sederhanakan transisi 400ms `translate-x out-in` → fade/slide ≤200ms;
      hapus `scrollTo(top)` menyentak, scroll ke anchor pembahasan saja.
- [x] Sticky action "Lanjut" di tampilan solusi (selalu terlihat).
- [x] Popup nama: inline error (ganti `alert()`), autofocus, tutup via `ESC`,
      validasi min 2 char, max 50 (sudah ada slice di store).
- [x] ScorePage: `Math.round` skor, kartu statistik tidak `nowrap`
      (stack vertikal di 360px), samakan gaya tombol antar halaman.

## 2. Fully usable — persistensi lokal + aksesibilitas

- [x] `stores/quiz.js`: simpan `{ username, index, benar, salah, status }`
      ke localStorage setiap mutasi + `restore()` saat boot.
      Refresh mid-quiz → lanjut soal terakhir. Sediakan reset eksplisit.
- [x] Aksesibilitas: opsi jadi `radiogroup`/`radio` + `aria-checked` +
      keyboard (arrows + Enter/Space), `aria-live="polite"` untuk benar/salah,
      focus ke heading tiap pindah soal, `fieldset`/`legend`.
- [x] Rapikan HTML `explanation` di questions (konsisten list class)
      atau bungkus komponen `Prose`.

## 3. Supabase — bank soal + skor & leaderboard

### 3a. Setup (satu kali, di dashboard Supabase)

- [ ] Buat project + 2 tabel:
      `questions(id, text, answers jsonb, correct_answer_index, explanation, image_url, order)`
      `scores(id, username, score, correct_count, wrong_count, total, created_at)`.
- [ ] RLS: `questions` SELECT public; `scores` INSERT public + SELECT public
      (limit 10, order score desc) untuk leaderboard. Validasi skor di DB
      (CHECK 0–100, username length) karena anon key terlihat di frontend.
- [ ] Isi `questions` dengan migrasi sekali dari `src/data/questions.js`.

### 3b. Integrasi frontend

- [x] Tambah `@supabase/supabase-js`, file `src/lib/supabase.js`
      (env: `VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY`), `.env.example`.
- [x] `HomePage/QuizPage`: fetch soal dari Supabase saat mulai kuis;
      **fallback ke `questions.js` lokal** bila gagal/offline (kuis tetap jalan).
- [x] `ScorePage`: submit skor sekali saat completed (idempotency guard agar
      tidak dobel saat navigasi ulang) + tampilkan leaderboard Top 10 inline
      di bawah statistik (fetch ringan, cache singkat).
      Tanpa halaman leaderboard terpisah. Loading + error state eksplisit.
- [x] Jangan simpan progress per-soal ke Supabase (boros request);
      progress mid-quiz tetap localStorage (Fase 2).

## 4. Polish visual + audit akhir

- [x] Satu komponen `BaseButton` (primary/ghost, press-shadow,
      `active:scale`, disabled). Unifikasi card jawaban/benar/salah.
- [x] Hapus aset tak terpakai (`cofetti.svg`, `gold-cup.png`, `arrow.png`,
      `test_q1.png`) atau pakai di ScorePage. Audit Lighthouse >90,
      uji 360px + keyboard-only + refresh mid-quiz + mode offline.

## Non-goals (fase ini)

Timer, acak soal/jawaban, review per-soal, riwayat per-user login,
share, dark mode, PWA offline penuh, auth user (anon + nama saja cukup).

## Urutan eksekusi

Fase 0 → 1 (langsung terasa) → 2 (lokal + a11y) → 3a (dashboard)
→ 3b (integrasi) → 4 (audit). Verifikasi tiap fase: mainkan 1 kuis penuh
di 360px, refresh di tengah, ulangi via keyboard saja.
