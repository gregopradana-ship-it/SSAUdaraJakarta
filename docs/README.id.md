# Suhu Udara Jakarta: Singular Spectrum Analysis

[English](../README.md) · **Bahasa Indonesia**

Dashboard interaktif yang menguraikan dan meramalkan suhu udara bulanan Jakarta (Juli 2013 sampai Juni 2023) dengan Singular Spectrum Analysis (SSA). Empat tahap SSA ditampilkan satu tab per tahap, lalu ramalan 12 bulan dan seberapa akurat metode ini pada data yang belum pernah dilihatnya.

**[Buka dashboard](https://gregopradana-ship-it.github.io/SSAUdaraJakarta/)**

## Temuan utama

- **Dua pembanding sederhana lebih akurat daripada SSA pada bulan uji.** Model dibangun dari 96 bulan pertama dan diuji pada 24 bulan terakhir (Jul 2021 sampai Jun 2023). SSA menghasilkan MAPE 3,33%, MAD 0,888 °C, dan MSE 1,251. Mengulang 12 bulan latih terakhir dan merata-ratakan tiap bulan kalender sama-sama memberi galat lebih kecil. Ketiga metode hanya memakai bulan 1–96, dan bias dihitung dari aktual dikurangi ramalan:

| Metode | Bias (°C) | MAD (°C) | MAPE |
|---|---:|---:|---:|
| SSA | −0,824 | 0,888 | 3,33% |
| Ulangi 12 bulan terakhir | −0,156 | 0,449 | 1,68% |
| Rerata per bulan kalender | −0,111 | 0,357 | 1,34% |

- **Energi, bukan varians.** Nilai eigen pertama mewakili 99,95% energi **matriks lintasan tanpa pemusatan**, yang sebagian besar berasal dari level suhu sekitar 27 °C. Jika deret latih dipusatkan, porsinya menjadi 19,33%.

- **Grup terpisah dengan bersih.** W-correlation terbesar antar grup sekitar 0,05, jadi Trend, S1, S2, dan S3 membawa sinyal yang berbeda.
- **Ramalan Jul 2023 sampai Jun 2024:** antara 26,20 dan 27,54 °C, dengan puncak pada September 2023.
- **Ramalan cenderung terlalu tinggi.** 21 dari 24 residu out-sample bernilai negatif (rata-rata −0,824 °C): ramalan cenderung di atas data aktual.

## Data dan metode

| Item | Nilai |
| --- | --- |
| Data | Suhu udara bulanan Jakarta, Jul 2013 sampai Jun 2023 (n = 120), `data/DataUdaraJakarta.csv` |
| In-sample / out-sample | 96 bulan / 24 bulan (Jul 2021 sampai Jun 2023) |
| Window length L / K | 48 / 49 |
| Grouping | Trend = komponen 1, S1 = 2–3, S2 = 4–5, S3 = 6–7; komponen 8–10 dianggap noise |
| Peramalan | 12 bulan (Jul 2023 sampai Jun 2024), recurrent forecasting dengan Linear Recurrent Formula (LRF) pada seluruh 120 bulan |
| Ukuran akurasi | MAD, MSE, MAPE pada 24 bulan out-sample |

Analisis dihitung di R dengan paket [Rssa](https://cran.r-project.org/package=Rssa) (`analysis/SSA.R`). Hasilnya ditanam di `index.html`.

## Cara membaca dashboard

Halaman dibuka dengan ringkasan, lalu deretan tab untuk tiap tahap SSA.

**Ringkasan (bagian atas halaman)**
- Pita garis di bawah judul: satu garis per bulan dari Jul 2013 sampai Jun 2023, biru untuk bulan paling sejuk, krem untuk tengah, merah untuk paling hangat. Arahkan kursor ke garis untuk membaca bulan dan suhunya.
- Baris angka: **Total observasi**, **In-sample / out-sample**, **Window L / K**, **MAPE out-sample**, **MAD (°C)**, **MSE**, **Energi tren (tanpa pemusatan)**.
- **Aktual, rekonstruksi, dan ramalan 12 bulan**: abu-abu adalah suhu teramati, biru rekonstruksi SSA, garis oranye putus-putus ramalan.
- **Temuan utama**: poin yang sama dengan di atas, dihitung dari hasil yang ditanam di halaman.

**Tab**

| Tab | Isi |
| --- | --- |
| **1 Embedding** | **Data aktual**, **Statistik deskriptif dan parameter**, dan pojok **Matriks lintasan (Hankel)**. Sel yang disorot menunjukkan bahwa satu anti-diagonal selalu bernilai sama. |
| **2 SVD** | **Scree plot eigenvalue** (skala log dengan energi kumulatif), **Tabel eigenvalue (48 komponen)**, **Eigenvector 1D**, dan **Eigenvector 2D berpasangan**. Pasangan yang membentuk lingkaran atau poligon adalah komponen periodik. |
| **3 Grouping** | **W-correlation antar grup**, **W-correlation komponen 1–10** (biru makin gelap = korelasi makin kuat), dan **Kontribusi tiap grup**. |
| **4 Diagonal averaging** | **Komponen hasil grouping**, **Diagonal averaging vs aktual**, **Residu in-sample**, dan **Tabel lengkap hasil SSA** untuk seluruh 120 bulan. |
| **Peramalan** | **Komponen ramalan 12 bulan**, tabel **Hasil peramalan**, dan **Koefisien LRF**. |
| **Akurasi** | **Aktual vs ramalan** untuk 24 bulan uji, **Residu out-sample**, dan **Rincian akurasi per bulan** (residu dan galat persentase absolut tiap bulan). |

**Kontrol**
- Tombol **matahari / bulan sabit** (kanan atas) berpindah antara tema putih dan tema biru gelap. Kunjungan pertama mengikuti pengaturan perangkat.
- **ID / EN** (kanan atas) mengganti bahasa. Kedua pilihan disimpan di browser.
- **Tampilkan seri** di setiap grafik untuk menyembunyikan atau menampilkan garis atau batang tertentu.
- **Komponen** (Eigenvector 1D) dan **Pasangan** (Eigenvector 2D berpasangan) memilih eigenvector yang digambar. Tabel di bawah grafik ikut berubah.
- Tiap tab punya alamat sendiri (misalnya `#svd`), jadi tautan bisa langsung membuka tahap tertentu. Tombol panah kiri dan kanan berpindah antar tab.

## Menjalankan di komputer sendiri

Dari folder utama repositori:

```bash
python -m http.server 8000
```

Lalu buka http://localhost:8000. Membuka `index.html` langsung juga bisa karena semua hasil ada di dalam file. Chart.js dan font Plus Jakarta Sans dimuat dari CDN, jadi grafik butuh koneksi internet.

**Mereproduksi analisis di R**

```r
install.packages("Rssa")
source("SSA.R")   # jalankan dari akar repositori
```

`analysis/SSA.R` mencetak eigenvalue, W-correlation, rekonstruksi, koefisien LRF, ramalan, serta MAD / MSE / MAPE, dan menggambar plot aktual, rekonstruksi, dan ramalan.

## Struktur repositori

```
.
├── tests/check_site.py    # membuka tiap halaman dan tab di Chrome; berjalan pada tiap push
├── index.html             # dashboard: HTML, CSS, JavaScript, dan hasil yang ditanam
├── SSA.R                  # analisis SSA di R (Rssa)
├── DataUdaraJakarta.csv   # suhu udara bulanan, Jul 2013 sampai Jun 2023
├── README.md              # English
├── README.id.md           # Bahasa Indonesia
├── CHANGELOG.md           # Catatan perubahan (English)
└── CHANGELOG.id.md        # Catatan perubahan (Bahasa Indonesia)
```

Lihat [`docs/CHANGELOG.id.md`](CHANGELOG.id.md) untuk riwayat perubahan per commit.

Hasil disimpan di objek JavaScript `D` di dalam `index.html`. Kolom utama: `x` (aktual), `fit` (rekonstruksi), `fc` (ramalan), `ev` (eigenvalue), `U` (eigenvector), `lrr` (koefisien LRF), `wg` dan `wi` (matriks W-correlation), `oos`, `oosf`, dan `res` (aktual, ramalan, dan residu out-sample). Untuk menampilkan hasil baru, ganti objek ini dengan keluaran baru dari R. Setiap periode latih (96 atau 120 bulan) menyimpan koefisien a dan deret x pasangannya per grup. Ramalan pertama adalah Σg aᵍᵀxᵍ.

## Keterbatasan

- Metode hanya diuji pada satu jendela uji 24 bulan. Ramalan berada di atas data aktual pada jendela itu, jadi ramalan Jul 2023 sampai Jun 2024 juga mungkin terlalu tinggi.
- L = 48 dipilih sebagai setengah panjang in-sample (L ≤ N/2). Window length lain belum dibandingkan di sini.
- Dashboard butuh koneksi internet untuk Chart.js dan font.

## Teknologi

- HTML, CSS, dan JavaScript tanpa framework
- [Chart.js](https://www.chartjs.org/) 4.4.1
- R dengan [Rssa](https://cran.r-project.org/package=Rssa)
