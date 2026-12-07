---
name: CatatUang
description: Aplikasi pencatat keuangan pribadi offline-first dengan gaya Modern Ledger yang hangat, tegas, dan mudah dipindai.
colors:
  primary: "#0D6E52"
  secondary: "#141817"
  accent: "#D97706"
  warm-paper: "#F6F5F1"
  surface: "#FFFFFF"
  hairline: "#E5E4DE"
  muted-text: "#5C6360"
  secondary-btn: "#EAE8E1"
  hero-start: "#1D2220"
  hero-end: "#121615"
  income: "#15803D"
  income-light: "#DCFCE7"
  expense: "#B91C1C"
  expense-light: "#FEE2E2"
  transfer: "#1D4ED8"
  transfer-light: "#DBEAFE"
  negative-bg: "#FEF2F2"
  negative-border: "#FECACA"
  negative-text: "#991B1B"
typography:
  display:
    fontFamily: "Plus Jakarta Sans"
    fontSize: "30px"
    fontWeight: 700
    letterSpacing: "-0.02em"
    fontFeature: "tnum"
  headline:
    fontFamily: "Plus Jakarta Sans"
    fontSize: "20px"
    fontWeight: 700
  title:
    fontFamily: "Plus Jakarta Sans"
    fontSize: "16px"
    fontWeight: 600
  body:
    fontFamily: "Plus Jakarta Sans"
    fontSize: "14px"
    fontWeight: 400
  label:
    fontFamily: "Plus Jakarta Sans"
    fontSize: "12px"
    fontWeight: 500
    fontFeature: "tnum"
rounded:
  chip: "10px"
  control: "14px"
  card: "16px"
  hero: "20px"
spacing:
  xs: "4px"
  sm: "8px"
  md: "16px"
  lg: "24px"
  xl: "32px"
components:
  button-primary:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.surface}"
    rounded: "{rounded.control}"
    height: "48px"
    padding: "14px 24px"
  button-secondary:
    backgroundColor: "{colors.secondary-btn}"
    textColor: "{colors.secondary}"
    rounded: "{rounded.control}"
    height: "48px"
    padding: "14px 24px"
  hero-card:
    backgroundColor: "{colors.hero-start}"
    textColor: "{colors.surface}"
    rounded: "{rounded.hero}"
    padding: "24px"
  card-summary:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.secondary}"
    rounded: "{rounded.card}"
    padding: "16px"
  chip-filter:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.secondary}"
    rounded: "{rounded.chip}"
---

# CatatUang Design System

## Overview
**CatatUang** mengadopsi bahasa visual **Modern Ledger**: tampilan buku kas digital yang hangat, tegas, dan berfokus pada keterbacaan angka. Sistem ini menghindari pola generik AI (gradien ungu-biru, *glassmorphism* berlapis, dan kotak-kotak kaku) dan menggantinya dengan kontras yang terukur (`ENERGY 2 / RHYTHM 2 / MOTION 1`).

- **Focal Point:** Setiap layar hanya memiliki satu titik fokus utama (misalnya *Hero Balance Card* gelap di Beranda, atau *Donut Chart* dengan judul pertanyaan di Statistik).
- **Identity Motif:** Latar kertas hangat (`#F6F5F1`), angka nominal sejajar vertikal (`tabular-nums`), dan daftar transaksi terbuka tanpa kotak pembungkus kaku.
- **Sumber Token Kode:** [app_theme.dart](file:///Users/muhammadabyankamal/proyek/catatuang/lib/core/theme/app_theme.dart).

## Colors
Palet dibatasi pada **2 warna inti**, **1 warna aksen sorotan**, **netral kertas hangat**, dan **warna semantik transaksi** yang memenuhi kontras WCAG AA (`>= 4.5:1`).

| Peran | Token | Hex | Kegunaan |
|---|---|---|---|
| **Core 1 (Ink)** | `secondary` | `#141817` | Teks judul utama, angka saldo, dan dasar kartu hero |
| **Core 2 (Brand)** | `primary` | `#0D6E52` | Tombol CTA utama, tab navigasi aktif, dan indikator fokus |
| **Accent (1 Momen)** | `accent` | `#D97706` | Penanda sorotan khusus (progres >= 75%, lencana *Tutup Buku*, batas anggaran) |
| **Background** | `warm-paper` | `#F6F5F1` | Latar kanvas utama aplikasi |
| **Surface** | `surface` | `#FFFFFF` | Permukaan kartu ringkasan, *ModalBottomSheet*, dan *Docked Bottom Bar* |
| **Hairline / Muted** | `hairline` / `muted-text` | `#E5E4DE` / `#5C6360` | Garis pemisah tipis `1px` dan teks metadata/tanggal |
| **Semantic Income** | `income` | `#15803D` | Nominal pemasukan |
| **Semantic Expense** | `expense` | `#B91C1C` | Nominal pengeluaran & peringatan error |
| **Semantic Transfer** | `transfer` | `#1D4ED8` | Perpindahan dana antar dompet/tabungan (terpisah dari warna Brand) |
| **Negative Balance** | `negative-bg` / `negative-text` | `#FEF2F2` / `#991B1B` | Kartu dompet bersaldo negatif dengan border `#FECACA` |

## Typography
Aplikasi menggunakan satu keluarga font terpadu, **`Plus Jakarta Sans`** via `google_fonts`, untuk menjaga konsistensi dan efisiensi rendering di perangkat mobile.

- **Display / Saldo Utama:** `30px`, `FontWeight.w700`, `letterSpacing: -0.5`, wajib `FontFeature.tabularFigures()`.
- **Headline & Judul Bagian:** `20px–24px` (`w700`) dan `16px–18px` (`w600/w700`).
- **Body & Daftar:** `14px–15px` (`w400/w500`) dalam format *sentence case* (hindari label huruf kapital penuh dengan *tracking* lebar).
- **Metadata & Tanggal:** `12px` (`w400`), warna `#5C6360`.
- **Angka Tabular:** Seluruh nominal Rupiah (format pemisah ribuan titik: `Rp 1.500.000`) dan tanggal wajib menggunakan `AppTheme.tabularStyle()` agar kolom angka sejajar vertikal.

## Layout
- **8pt Grid System:** Seluruh spasi menggunakan kelipatan 8 (`8px`, `16px`, `24px`, `32px`), dengan `12px` sebagai pengecualian untuk celah antar elemen yang rapat.
- **Page Margin & Rhythm:** Padding horizontal standar layar `16px`; jarak antar bagian yang berbeda `24px` untuk memberi ruang bernapas.
- **Docked Bottom Navigation Bar:** Latar `#FFFFFF`, `elevation: 0`, border atas `1px #E5E4DE`, dengan 4 tab berfokus tugas:
  1. **Beranda (`/dashboard`):** Menjawab posisi saldo bersih dan arus kas bulan berjalan melalui *Hero Balance Card*, ringkasan anggaran/utang, dan 3 aktivitas terbaru.
  2. **Riwayat (`/transactions`):** Daftar kronologis bergaya buku kas dengan filter bulan, jenis transaksi, dan pencarian global.
  3. **Statistik (`/reports`):** Chart agregasi (via `Isolate`) dengan judul berbentuk pertanyaan spesifik (*"Ke mana pengeluaran bulan ini?"*) dan rincian kategori berperingkat.
  4. **Target (`/goals`):** Daftar *Savings Goal* dengan progress bar dan aksi menabung/penarikan.

## Elevation & Depth
Sistem kedalaman menghindari *box-in-box* (terlalu banyak kotak ber-border) dan memakai hierarki permukaan yang lembut:

- **Hero Card:** Menggunakan gradasi tonal gelap satu warna (`#1D2220` -> `#121615`) dan bayangan netral lembut (`Colors.black` opacity `8–10%`, `blur 20`, `offset Y: 8`) agar berdiri sebagai titik fokus utama.
- **Kartu Ringkasan (Anggaran, Utang, Chart, Target):** Permukaan `#FFFFFF` dengan bayangan netral sangat halus (`opacity 4%`, `blur 12`, `offset Y: 4`) tanpa border `1px` di sekelilingnya.
- **Daftar Transaksi (Open Ledger):** Baris transaksi duduk langsung di atas latar `#F6F5F1` (atau kartu tanpa border) dengan garis pemisah tipis `1px #E5E4DE` antar baris.
- **Lapisan Melayang:** Hanya `ModalBottomSheet` dan dialog konfirmasi yang membawa elevasi lapisan atas.

## Shapes
Geometri komponen dibuat ramah disentuh namun tetap memiliki pembeda fungsi yang jelas (tidak serba kapsul/pill):

- **Hero Card:** `20px`
- **Card & ModalBottomSheet:** `16px`
- **Button & Input Field:** `14px` (tinggi minimal tombol `48px` untuk memenuhi target sentuh `>= 44px`)
- **Filter Chip & Status Badge:** `10px`

## Components
- **Tombol (Buttons):** Primary (`#0D6E52`, teks putih), Secondary (`#EAE8E1`, teks `#141817`), Outlined (`1.5px #141817` atau `#0D6E52`). Saat proses simpan berjalan, tampilkan `CircularProgressIndicator` kecil di dalam tombol untuk mencegah *double-submit*.
- **Transaction Row (`TransactionListTile`):** Menampilkan ikon kategori (`44x44px`, radius `12px`), nama kategori, tanggal & dompet, serta nominal rata kanan berwarna semantik.
  - **Indikator Tutup Buku:** Transaksi pada periode terkunci menampilkan lencana gembok `#D97706`; upaya edit/hapus ditolak dengan `SnackBar` peringatan berbahasa Indonesia.
  - **Soft Delete (`isActive == false`):** Entitas tidak aktif disembunyikan dari dropdown input, namun tetap dirender di Riwayat dengan warna diredam (`#5C6360`) dan teks dicoret.
- **Input Transaksi:** Menggunakan `ModalBottomSheet` / form satu tangan dengan pemisah ribuan otomatis secara *real-time*.
- **State Handling:**
  - *Empty State:* Wajib menjelaskan kondisi dan 1 aksi berikutnya dalam Bahasa Indonesia.
  - *Loading State:* Wajib memakai `skipLoadingOnReload: true` pada `AsyncValue` Riverpod tanpa *full-screen spinner* saat me-refresh data.
  - *Error State:* Tangkap exception dari Repository (seperti `LockedPeriodException`) dan tampilkan melalui `ScaffoldMessenger.showSnackBar()`.

## Do's and Don'ts
- **Do:** Gunakan `AppColors` dan `AppTheme.tabularStyle()` dari [app_theme.dart](file:///Users/muhammadabyankamal/proyek/catatuang/lib/core/theme/app_theme.dart) di setiap widget baru.
- **Do:** Gunakan kalimat Bahasa Indonesia yang ringkas, jelas, dan *sentence case* untuk seluruh label UI dan pesan error.
- **Don't:** Jangan gunakan gradien ungu-biru (`#5D5CFF`), *glow* berwarna, *glassmorphism*, label kapital penuh dengan *tracking* lebar, atau emoji dekoratif di dalam UI.
- **Don't:** Jangan tampilkan kontrol mati atau tombol placeholder *"segera hadir"* di layar produksi.
- **Don't:** Jangan bungkus daftar transaksi di dalam banyak lapis kartu ber-border.
