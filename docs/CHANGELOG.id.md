# Catatan Perubahan

[English](CHANGELOG.md) · **Bahasa Indonesia**

Riwayat perubahan per commit beserta daftar berkas yang berubah di repositori ini (terbaru di atas).

Keterangan status: `A` Ditambahkan · `M` Diubah · `D` Dihapus · `R` Diganti nama

## Daftar Isi

- [2027-01-01: Periksa situs pada setiap push](#2027-01-01-periksa-situs-pada-setiap-push)
- [`7fc5209` (2026-12-29): Gambar ulang hanya grafik yang berubah](#7fc5209-2026-12-29-gambar-ulang-hanya-grafik-yang-berubah)
- [`35f96e4` (2026-12-16): Merapikan lokasi berkas](#35f96e4-2026-12-16-merapikan-lokasi-berkas)
- [`308827b` (2026-12-12): Mencocokkan koefisien SSA dengan periode latih](#308827b-2026-12-12-mencocokkan-koefisien-ssa-dengan-periode-latih)
- [`60ff873` · 2026-12-08 — Memperbaiki lompatan saat memuat dan cadangan Chart.js, menambahkan garis pemanasan, kursor, dan favicon](#60ff873-2026-12-08-memperbaiki-lompatan-saat-memuat-dan-cadangan-chartjs-menambahkan-garis-pemanasan-kursor-dan-favicon)
- [`5d4d6ef` · 2026-12-07 — Menggabungkan kontrol bahasa dan tema dalam kapsul frosted serta memperbarui catatan perubahan](#5d4d6ef-2026-12-07-menggabungkan-kontrol-bahasa-dan-tema-dalam-kapsul-frosted-serta-memperbarui-catatan-perubahan)
- [`b5869c1` · 2026-12-06 — Menambahkan catatan perubahan dwibahasa per commit dan tautan dari README](#b5869c1-2026-12-06-menambahkan-catatan-perubahan-dwibahasa-per-commit-dan-tautan-dari-readme)
- [`0b5454b` · 2026-11-30 — Memperbaiki salah tik Season1 dan koma ganda pada skrip R SSA serta menerjemahkan komentar](#0b5454b-2026-11-30-memperbaiki-salah-tik-season1-dan-koma-ganda-pada-skrip-r-ssa-serta-menerjemahkan-komentar)
- [`9f6a466` · 2026-11-27 — Mendesain ulang dashboard SSA dengan tab tahap, tema terang dan biru gelap, serta dukungan dwibahasa](#9f6a466-2026-11-27-mendesain-ulang-dashboard-ssa-dengan-tab-tahap-tema-terang-dan-biru-gelap-serta-dukungan-dwibahasa)
- [`9710f61` · 2026-11-06 — Memperbarui struktur README dan panduan membuka dashboard](#9710f61-2026-11-06-memperbarui-struktur-readme-dan-panduan-membuka-dashboard)
- [`05eff1a` · 2026-11-06 — Mengunggah dataset CSV suhu udara Jakarta dan skrip analisis R](#05eff1a-2026-11-06-mengunggah-dataset-csv-suhu-udara-jakarta-dan-skrip-analisis-r)
- [`0fcca71` · 2026-11-06 — Membuat README awal](#0fcca71-2026-11-06-membuat-readme-awal)
- [`1cb4ee7` · 2026-11-06 — Mengunggah dashboard HTML interaktif awal](#1cb4ee7-2026-11-06-mengunggah-dashboard-html-interaktif-awal)

---

## 2027-01-01: Periksa situs pada setiap push

GitHub kini membuka situs pada setiap push dan pull request, lalu menandai commit bila ada yang rusak.

### Ringkasan perubahan

- **Pemeriksaan situs (`tests/check_site.py`):** membuka halaman pada lebar desktop dan ponsel lalu mengeklik setiap tab. Pemeriksaan berhenti bila ada galat skrip, berkas hilang, tautan mati di dalam situs, halaman kosong, atau halaman yang bergeser ke samping.
- **Alur kerja (`.github/workflows/check.yml`):** menjalankan pemeriksaan. Cara penerbitan tidak berubah.

### Berkas berubah (6)

- `A` `.github/workflows/check.yml` — menjalankan pemeriksaan pada tiap push dan pull request
- `M` `README.md` — mencantumkan pemeriksaan situs
- `M` `docs/CHANGELOG.id.md` — entri ini, dan hash entri sebelumnya
- `M` `docs/CHANGELOG.md` — entri ini, dan hash entri sebelumnya
- `M` `docs/README.id.md` — mencantumkan pemeriksaan situs
- `A` `tests/check_site.py` — membuka halaman dan tab di Chrome lalu melaporkan yang rusak

---

## `7fc5209` (2026-12-29): Gambar ulang hanya grafik yang berubah

Memilih satu pasangan eigenvector atau satu opsi LRF menghapus dan membuat ulang ke-12 grafik.

### Ringkasan perubahan

- **Pilihan komponen, pasangan, dan LRF (`index.html`):** tiap pilihan hanya menggambar ulang grafik dan tabelnya sendiri. Grafik lain mempertahankan seri yang disembunyikan.
- **Grafik per tab (`index.html`):** grafik digambar saat tabnya dibuka. Bahasa atau tema baru menggambar ulang tab yang terbuka dulu, dan tab lain menyusul saat dibuka. Membuka tab hanya menyesuaikan ukuran grafiknya sendiri.

### Berkas berubah (3)

- `M` `index.html` — menggambar grafik menurut id dan tab
- `M` `docs/CHANGELOG.id.md` — entri ini, dan hash entri sebelumnya
- `M` `docs/CHANGELOG.md` — entri ini dalam bahasa Inggris, dan hash entri sebelumnya

---

## `35f96e4` (2026-12-16): Merapikan lokasi berkas

Merapikan berkas root ke `docs/` (`README.id.md`, catatan perubahan), `data/` (`DataUdaraJakarta.csv`), `analysis/` (`SSA.R`), dan `assets/` (`favicon.svg`), sekaligus memperbarui `index.html`, jalur baca data di `analysis/SSA.R`, serta tautan README.

### Berkas berubah (8)

- `M` `README.md` — Memperbarui tautan relatif dan struktur repositori
- `R` `SSA.R` -> `analysis/SSA.R` — Dipindahkan dari `SSA.R` ke `analysis/SSA.R`
- `R` `favicon.svg` -> `assets/favicon.svg` — Dipindahkan dari `favicon.svg` ke `assets/favicon.svg`
- `R` `DataUdaraJakarta.csv` -> `data/DataUdaraJakarta.csv` — Dipindahkan dari `DataUdaraJakarta.csv` ke `data/DataUdaraJakarta.csv`
- `R` `CHANGELOG.id.md` -> `docs/CHANGELOG.id.md` — Dipindahkan dari `CHANGELOG.id.md` ke `docs/CHANGELOG.id.md`
- `R` `CHANGELOG.md` -> `docs/CHANGELOG.md` — Dipindahkan dari `CHANGELOG.md` ke `docs/CHANGELOG.md`
- `R` `README.id.md` -> `docs/README.id.md` — Dipindahkan dari `README.id.md` ke `docs/README.id.md`
- `M` `index.html` — Memperbarui jalur aset/skrip/dokumen ke lokasi baru

---

## `308827b` (2026-12-12): Mencocokkan koefisien SSA dengan periode latih

Setiap grup memakai riwayat rekonstruksinya sendiri. Ketiga metode dinilai pada 24 bulan uji yang sama.

### Ringkasan perubahan

- **Metode (`SSA.R`)** Menghitung empat kontribusi per periode latih dan mencocokkan hasilnya dengan Rssa.
- **Interpretasi (`README.id.md`)** Membandingkan bias dan galat absolut serta menjelaskan energi tanpa pemusatan.
- **Kata akurasi (`README.id.md`, `index.html`)** Akurasi SSA tidak lagi disebut baik. Temuan pertama dan ringkasan dashboard menyebut kedua pembanding memberi galat lebih kecil.

### Berkas berubah (6)

- `M` `CHANGELOG.id.md` — Mencatat revisi ini dan menautkan commit sebelumnya.
- `M` `CHANGELOG.md` — Mencatat revisi ini dan menautkan commit sebelumnya.
- `M` `README.id.md` — Membandingkan bias dan galat absolut serta menjelaskan energi tanpa pemusatan.
- `M` `README.md` — Membandingkan bias dan galat absolut serta menjelaskan energi tanpa pemusatan.
- `M` `SSA.R` — Menghitung empat kontribusi per periode latih dan mencocokkan hasilnya dengan Rssa.
- `M` `index.html` — Menampilkan koefisien dan deret menurut grup dan periode.

## `60ff873` (2026-12-08): Memperbaiki lompatan saat memuat dan cadangan Chart.js, menambahkan garis pemanasan, kursor, dan favicon

Memperbaiki dua bug yang menyembunyikan isi (halaman melompat ke bar tab saat dimuat, dan unduhan Chart.js yang gagal mengosongkan seluruh halaman), menambahkan pita garis pemanasan dari 120 suhu bulanan, dan memberi halaman kursor serta favicon sendiri.

### Ringkasan perubahan

- **Lompatan saat memuat (`index.html`):** pemanggilan tab pertama menulis `#embedding` ke URL, lalu Chrome menggulir ke fragmen itu saat pemuatan selesai; pemanggilan pertama tidak lagi mengubah URL.
- **Cadangan Chart.js (`index.html`):** tanpa Chart.js skrip berhenti di `Chart is not defined`; KPI, tabel, dan temuan kini tetap tampil dan tiap kotak grafik menjelaskan bahwa grafik gagal dimuat.
- **Garis pemanasan (`index.html`):** satu garis per bulan di bawah judul dengan skala divergen biru, krem, merah; mengarahkan kursor ke garis menampilkan bulan dan °C.
- **Keyboard (`index.html`):** Esc menutup menu dropdown yang terbuka dan mengembalikan fokus; Home dan End lompat ke tab pertama dan terakhir.
- **Kursor kustom (`index.html`):** kursor SVG data-URI dengan varian hover untuk tautan dan tombol; kolom teks tetap memakai kursor teks dan layar sentuh tidak menampilkannya.
- **Favicon (`favicon.svg`):** ikon garis baru; sebelumnya halaman tidak punya favicon (404).
- **Dokumen (`README.md`, `README.id.md`):** bagian ringkasan menjelaskan pita garis.

### Berkas berubah (6)

- `M` `CHANGELOG.md` — Mengisi hash commit sebelumnya dan menambahkan entri ini
- `M` `CHANGELOG.id.md` — Mengisi hash commit sebelumnya dan menambahkan entri ini (bahasa Indonesia)
- `A` `favicon.svg` — Favicon garis pemanasan
- `M` `index.html` — Perbaikan lompatan, cadangan Chart.js, garis, tombol Esc dan Home/End, kursor, tautan favicon
- `M` `README.id.md` — Menjelaskan pita garis
- `M` `README.md` — Menjelaskan pita garis

---

## `5d4d6ef` (2026-12-07): Menggabungkan kontrol bahasa dan tema dalam kapsul frosted serta memperbarui catatan perubahan

Menyatukan pengalih bahasa `ID / EN` dan tombol tema bulan/matahari melingkar beranimasi ke dalam kapsul `.control-pill` frosted di `index.html`, serta memperbarui kedua catatan perubahan dengan daftar isi interaktif dan anotasi berkas.

### Ringkasan perubahan

- **Kapsul kontrol frosted terpadu (`index.html`):** Mengganti dua kotak `.lang` terpisah di dalam `.tools` menjadi `.control-pill` membulat yang memuat tombol segmen `.seg` (`ID` / `EN`) dan tombol tema melingkar `.theme-btn` dengan animasi rotasi ikon bulan/matahari, efek riak, gaya tema terang/biru gelap, serta dukungan `prefers-reduced-motion`.
- **Pembaruan catatan perubahan dwibahasa (`CHANGELOG.md`, `CHANGELOG.id.md`):** Menambahkan tautan Daftar Isi interaktif, ringkasan naratif, poin `Ringkasan perubahan`, dan keterangan singkat pada setiap berkas yang berubah.

### Berkas berubah (3)

- `M` `CHANGELOG.id.md` — Memperbarui catatan perubahan Indonesia dengan Daftar Isi, ringkasan naratif, dan penjelasan per berkas
- `M` `CHANGELOG.md` — Memperbarui catatan perubahan Inggris dengan Table of Contents, ringkasan naratif, dan penjelasan per berkas
- `M` `index.html` — Menggabungkan pengalih `ID / EN` dan tombol tema bulan/matahari beranimasi ke dalam `.control-pill`

---

## `b5869c1` (2026-12-06): Menambahkan catatan perubahan dwibahasa per commit dan tautan dari README

Membuat `CHANGELOG.md` dan `CHANGELOG.id.md` untuk mendokumentasikan keenam commit sebelumnya dan menautkannya dari kedua berkas README.

### Ringkasan perubahan

- **Catatan perubahan dwibahasa (`CHANGELOG.md`, `CHANGELOG.id.md`):** Mencatat riwayat commit repositori secara kronologis beserta daftar berkas berstatus `A`/`M`/`D`/`R` dalam bahasa Inggris dan Indonesia.
- **Integrasi README (`README.md`, `README.id.md`):** Menambahkan tautan catatan perubahan serta entri struktur repositori di kedua README.

### Berkas berubah (4)

- `A` `CHANGELOG.id.md` — Membuat catatan perubahan awal per commit berbahasa Indonesia
- `A` `CHANGELOG.md` — Membuat catatan perubahan awal per commit berbahasa Inggris
- `M` `README.id.md` — Menautkan `CHANGELOG.id.md` dari README Indonesia
- `M` `README.md` — Menautkan `CHANGELOG.md` dari README Inggris

---

## `0b5454b` (2026-11-30): Memperbaiki salah tik Season1 dan koma ganda pada skrip R SSA serta menerjemahkan komentar

Memperbaiki kesalahan ketik nama variabel `Season1` dan koma ganda pada `SSA.R`, serta menerjemahkan komentar internal skrip dari bahasa Indonesia ke bahasa Inggris.

### Berkas berubah (1)

- `M` `SSA.R` — Memperbaiki salah tik `Season1`, menghapus koma ganda, dan menerjemahkan komentar ke bahasa Inggris

---

## `9f6a466` (2026-11-27): Mendesain ulang dashboard SSA dengan tab tahap, tema terang dan biru gelap, serta dukungan dwibahasa

Mendesain ulang `index.html` menjadi dashboard Singular Spectrum Analysis interaktif per tahap dengan tema terang dan biru gelap serta pengalih bahasa `ID / EN`, sekaligus memperbarui `README.md` dan menambahkan `README.id.md`.

### Ringkasan perubahan

- **Dashboard interaktif per tahap (`index.html`):** Membangun enam tab tahap (1 Embedding, 2 SVD, 3 Pengelompokan, 4 Diagonal averaging, Peramalan, Akurasi) dengan grafik Chart.js, pemilih eigenvektor 1D/2D, navigasi keyboard, tema terang/biru gelap, dan terjemahan `ID / EN`.
- **Dokumentasi dwibahasa (`README.md`, `README.id.md`):** Memperbarui `README.md` dengan temuan utama, panduan membaca dashboard, dan langkah reproduksi R, serta menambahkan `README.id.md`.

### Berkas berubah (3)

- `A` `README.id.md` — Membuat dokumentasi lengkap berbahasa Indonesia tentang temuan SSA, tab tahap, dan reproduksi R
- `M` `README.md` — Memperbarui README Inggris dengan temuan utama, panduan dashboard per tahap, dan tautan bahasa Indonesia
- `M` `index.html` — Mendesain ulang dashboard dengan enam tab tahap SSA, tema terang/biru gelap, dan pengalih `ID / EN`

---

## `9710f61` (2026-11-06): Memperbarui struktur README dan panduan membuka dashboard

Menyederhanakan `README.md` agar berfokus pada cara membuka dan membaca berkas HTML dashboard SSA yang tertanam.

### Berkas berubah (1)

- `M` `README.md` — Menyederhanakan panduan di README untuk membuka dan membaca dashboard HTML

---

## `05eff1a` (2026-11-06): Mengunggah dataset CSV suhu udara Jakarta dan skrip analisis R

Mengunggah dataset suhu udara bulanan Jakarta selama 120 bulan (`DataUdaraJakarta.csv`, Juli 2013 – Juni 2023) dan skrip R Singular Spectrum Analysis (`SSA.R`) menggunakan paket `Rssa`.

### Ringkasan perubahan

- **Dataset suhu bulanan (`DataUdaraJakarta.csv`):** Menambahkan 120 observasi bulanan suhu udara Jakarta periode Juli 2013 hingga Juni 2023.
- **Skrip analisis R SSA (`SSA.R`):** Menambahkan skrip `Rssa` untuk embedding (`L = 48`), SVD, pengelompokan (`Trend`, `Season1`–`Season3`), diagonal averaging, peramalan LRF, dan evaluasi akurasi MAD/MSE/MAPE out-of-sample.

### Berkas berubah (2)

- `A` `DataUdaraJakarta.csv` — Menambahkan dataset CSV suhu udara Jakarta 120 bulan (Jul 2013 – Jun 2023)
- `A` `SSA.R` — Menambahkan skrip R untuk dekomposisi `Rssa`, rekonstruksi, dan peramalan LRF 12 bulan

---

## `0fcca71` (2026-11-06): Membuat README awal

Membuat berkas `README.md` awal yang mendokumentasikan proyek peramalan suhu udara Jakarta menggunakan Singular Spectrum Analysis.

### Berkas berubah (1)

- `A` `README.md` — Membuat README proyek versi awal

---

## `1cb4ee7` (2026-11-06): Mengunggah dashboard HTML interaktif awal

Mengunggah dashboard `index.html` versi awal yang menampilkan hasil analisis SSA suhu udara Jakarta.

### Berkas berubah (1)

- `A` `index.html` — Mengunggah dashboard HTML interaktif versi awal
