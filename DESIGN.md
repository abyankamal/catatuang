# UI/UX DESIGN SYSTEM & INTERACTION GUIDELINES

> **Tujuan Dokumen:** Dokumen ini merupakan acuan utama (knowledge base) untuk AI agent dan developer yang mengatur standarisasi antarmuka pengguna (UI), pengalaman pengguna (UX), dan sistem desain aplikasi **catatuang**. Patuhi aturan ini agar tampilan konsisten, berkarakter, bebas dari pola generik, dan memberikan umpan balik yang jelas.

## 0. ARAH DESAIN & DIALS (ANTI-SLOP DIRECTION)
- **Design Read:** Aplikasi keuangan pribadi offline-first untuk pengguna harian di Indonesia, dengan gaya *Modern Ledger* yang tegas, mudah dipindai, dan kontras.
- **Dial:** `ENERGY 2 / RHYTHM 2 / MOTION 1`
  - **ENERGY 2 (Balanced & Kontras):** Kartu ringkasan utama tampil tegas dengan permukaan gelap berdimensi (`#1D2220` ke `#121615`) di atas latar kertas hangat (`#F6F5F1`), sementara daftar transaksi duduk lapang tanpa banyak kotak pembungkus.
  - **RHYTHM 2 (Konsisten dengan Variasi Terarah):** Struktur layar mengikuti hierarki keputusan pengguna (ringkasan utama -> aksi/progres -> daftar kronologis), bukan grid kartu yang seragam.
  - **MOTION 1 (Fungsional Saja):** Tidak ada animasi loop, pulse, atau dekorasi mengambang. Transisi hanya dipakai untuk umpan balik interaksi (buka/tutup `ModalBottomSheet`, perubahan progress bar, dan loading tombol).
- **Focal Point:** Setiap layar hanya memiliki **1 titik fokus utama** (misal: di Dashboard adalah Kartu Saldo Utama; di Transaksi adalah daftar kronologis dengan filter aktif).
- **Identity Motif:** Estetika buku kas modern (*Modern Ledger*): latar kertas hangat, kartu datar ber-border tipis tanpa bayangan berlebihan, dan angka nominal sejajar vertikal (`tabular-nums`).

## 1. TEMA & IDENTITAS VISUAL (COLOR & TYPOGRAPHY)
- **Color Palette (Maksimal 2 Core + 1 Accent + Semantic):**
  - **Background (Neutral Base):** `#F6F5F1` (Kertas hangat, mengurangi silau putih murni dan membedakan latar dari kartu).
  - **Surface (Card / Sheet):** `#FFFFFF` dengan border `1px` `#E5E4DE` (Memberi batas tegas tanpa bergantung pada bayangan tebal).
  - **Core 1 (Ink / Primary Surface):** `#141817` (Teks judul utama dan latar kartu saldo hero untuk kontras kuat `ENERGY 2`).
  - **Core 2 (Brand Identity):** `#0D6E52` (Hijau zamrud gelap: identitas brand keuangan yang tenang, dipakai untuk FAB, tombol CTA utama, dan indikator tab aktif).
  - **Accent (1 Momen Khusus):** `#D97706` (Amber hangat: **hanya** digunakan untuk penanda sorotan khusus seperti progres mendekati target atau status peringatan ringan, tidak boleh disebar ke semua tombol/ikon).
  - **Muted Text:** `#5C6360` (Untuk label sekunder, tanggal, dan deskripsi; rasio kontras terjaga di atas `#FFFFFF` dan `#F6F5F1` minimal `4.5:1`).
  - **Semantic Colors (Khusus Status Transaksi, Bukan Dekorasi):**
    - **Income (Pemasukan):** `#15803D` (Hijau tegas, kontras >= `4.5:1`).
    - **Expense (Pengeluaran):** `#B91C1C` (Merah tegas, kontras >= `4.5:1`).
    - **Transfer:** `#1D4ED8` (Biru tegas, terpisah dari warna Brand `#0D6E52` agar perpindahan dana mudah dibedakan).
    - **Negative Balance Card:** Latar `#FEF2F2`, border `1px` `#FECACA`, teks `#991B1B` (Menjamin keterbacaan WCAG AA di atas latar tint merah).
- **Typography:**
  - **Font Tunggal:** `Plus Jakarta Sans` via `google_fonts` (Dipilih karena keterbacaan tinggi untuk teks bahasa Indonesia dan dukungan bobot yang tegas untuk hierarki angka).
  - **Hierarki Ukuran & Bobot:**
    - Saldo Utama / Hero: `28sp - 32sp`, `FontWeight.w700` / `w800`.
    - Judul Bagian: `16sp - 18sp`, `FontWeight.w700`.
    - Isi / Nama Kategori: `14sp - 15sp`, `FontWeight.w500`.
    - Metadata / Tanggal: `12sp`, `FontWeight.w400` dengan warna `#5C6360`.
  - **Angka Tabular (Wajib):** Semua nominal uang dan tanggal wajib mengaktifkan `FontFeature.tabularFigures()` agar kolom angka sejajar vertikal dan tidak bergeser saat mengetik.
  - **Format Nominal:** Wajib menggunakan pemisah ribuan titik (contoh: `Rp 1.500.000`).

## 2. SISTEM TATA LETAK, ELEVASI & SPASI (LAYOUT & SPACING)
- **Aturan Kelipatan 8 (8pt Grid System):** Semua padding, margin, dan jarak antar elemen menggunakan kelipatan 8 (`8, 16, 24, 32`), dengan pengecualian `12px` untuk jarak antar item daftar yang rapat.
  - Padding horizontal standar layar: `16px`.
  - Jarak antar bagian berbeda: `24px` (lebih renggang dari jarak antar item `8px - 12px` untuk menciptakan ritme visual).
- **Border Radius (Konsisten & Tidak Serba Pill):**
  - **Hero Card:** `20px` (Memberi kesan kartu fisik yang lebih lembut dan berwibawa).
  - **Card & ModalBottomSheet:** `16px`.
  - **Button & Input Field:** `14px` (Ramah disentuh, namun tetap konsisten kotak-membulat dan tidak serba kapsul/pill).
  - **Badge / Filter Chip:** `10px` (atau kapsul hanya untuk status chip kecil yang butuh pembeda jelas dari tombol).
- **Elevation & Shadow (Hierarki Berdimensi Tanpa Slop):**
  - **Hero Card:** Boleh menggunakan gradasi tonal satu warna yang halus (`#1D2220` ke `#121615`) dan bayangan netral lembut (`opacity 8-10%`, `blur 20`, `offset Y: 8`) agar terasa terangkat sebagai titik fokus utama.
  - **Kartu Ringkasan (Target / Chart):** Gunakan permukaan `#FFFFFF` dengan bayangan netral sangat halus (`opacity 4%`, `blur 12`) tanpa perlu border `1px` di sekelilingnya, sehingga tidak terasa seperti kotak form yang kaku.
  - **Daftar Transaksi:** Tidak perlu dibungkus kotak ber-border; biarkan item duduk langsung di atas latar `#F6F5F1` (atau permukaan putih tanpa border) dengan garis pemisah tipis `#E5E4DE` antar baris agar layar terasa lega.
  - **Elemen Melayang:** `FloatingActionButton` dan `ModalBottomSheet` tetap menggunakan bayangan standar untuk memisahkan lapisan.
  - **Dilarang** menggunakan *glow* berwarna, *glassmorphism/blur* berlapis, atau garis aksen warna di sisi kiri kartu (*colored left stripe*) hanya sebagai hiasan.

## 3. PANDUAN KOMPONEN (COMPONENT GUIDELINES)
- **Tombol (Buttons):**
  - **Primary:** Latar solid `#0D6E52`, teks `#FFFFFF`, radius `12px`, tinggi minimal `48px` (memenuhi target sentuh >= `44px`).
  - **Secondary:** Latar `#EAE8E1`, teks `#141817`, radius `12px`.
  - **Inverted (Di atas kartu gelap):** Latar `#FFFFFF`, teks `#141817`, radius `12px`.
  - **Outlined:** Latar transparan, border `1.5px` `#141817` atau `#0D6E52`, radius `12px`.
  - Hindari menaruh ikon panah (`->`) di setiap tombol; gunakan ikon hanya jika memang memperjelas aksi (misal `+ Catat`).
- **Progress Bar (Savings Goal):**
  - Wajib digunakan pada fitur *Tujuan Tabungan (Savings Goal)*.
  - Gunakan warna Brand `#0D6E52` di atas track `#E5E4DE`, dan gunakan warna Accent `#D97706` hanya jika target hampir tercapai atau melewati tenggat sebagai sinyal visual.
- **Input Transaksi (Form):**
  - Gunakan `ModalBottomSheet` yang dapat digeser (*scrollable*) dari bawah untuk input transaksi baru, alih-alih berpindah ke halaman (`Route`) baru, guna menjaga konteks layar dan kenyamanan satu tangan.
  - Input nominal wajib menggunakan *auto-formatting* ribuan secara *real-time* saat pengguna mengetik.
- **Kartu / Baris Transaksi (Transaction Item):**
  - Komponen wajib memuat: Ikon Kategori (relevan dengan kategori), Nama Kategori, Tanggal, dan Nominal (`tabular-nums`).
  - Nominal wajib menggunakan warna semantik (`#15803D` Pemasukan, `#B91C1C` Pengeluaran, `#1D4ED8` Transfer).
- **Indikator "Tutup Buku" (Locked Period):**
  - Transaksi pada periode terkunci wajib menampilkan ikon Gembok (`Icons.lock_outline`) kecil yang jelas di sudut item.
  - Jika pengguna menggeser (*swipe*) atau menekan transaksi terkunci untuk menghapus/mengedit, sistem wajib menolak aksi dan menampilkan `SnackBar` peringatan berbahasa Indonesia.
- **Kategori & Kantong Tidak Aktif (Soft Deleted):**
  - Entitas dengan `isActive == false` tidak boleh muncul di pilihan dropdown form input.
  - Di halaman Riwayat, entitas tetap dirender dengan teks diredam (`#5C6360`) atau penanda arsip agar pengguna tahu itu adalah data historis.

## 4. PENANGANAN STATE & UMPAN BALIK (STATE & FEEDBACK UX)
- **Empty States (Keadaan Kosong):**
  - DILARANG menampilkan layar kosong tanpa penjelasan. Selalu sertakan penyebab dan 1 aksi berikutnya yang jelas. Contoh: *"Belum ada pengeluaran bulan ini. Ketuk tombol + untuk mencatat."*
- **Loading States:**
  - Patuhi aturan `skipLoadingOnReload: true` pada `AsyncValue` Riverpod agar UI tidak berkedip saat data dihitung ulang di `Isolate`.
  - DILARANG menggunakan *full-screen loading spinner* saat me-refresh data setelah menambah/menghapus transaksi.
  - Saat tombol "Simpan" ditekan, ubah teks tombol menjadi `CircularProgressIndicator` kecil di dalam tombol untuk mencegah *double-submit*.
- **Error States:**
  - Tangkap exception logika bisnis dari Repository (misal `LockedPeriodException`) dan tampilkan melalui `ScaffoldMessenger.showSnackBar()` dengan pesan ringkas, jelas, dan berbahasa Indonesia.

## 5. NAVIGASI & FOKUS LAYAR (ROUTING & SCREEN JOBS)
- Gunakan paket `GoRouter` untuk manajemen rute.
- **Main Layout:** Gunakan **Docked Bottom Navigation Bar** (`#FFFFFF`, border atas `1px` `#E5E4DE`, tanpa efek mengambang/pill) agar tidak bertabrakan ruang dengan FAB dan menjaga kestabilan pijakan layar.
- **4 Tab Utama & Fokus Keputusan Masing-Masing:**
  1. **Dashboard:** Fokus menjawab *"Berapa total saldo bersih dan arus kas bulan ini?"* melalui 1 Kartu Saldo Utama (`#141817`), ringkasan kantong/target aktif, dan 5 transaksi terakhir.
  2. **Transaksi:** Daftar riwayat kronologis lengkap dengan filter (Bulan / Jenis / Kantong) untuk menelusuri dan mengedit catatan.
  3. **Laporan:** Rendering agregasi Chart (menggunakan *Isolate*). Setiap chart wajib memiliki judul yang menjawab pertanyaan spesifik (misal: *"Distribusi Pengeluaran Bulan Ini"*), dengan kontras antar segmen minimal `3:1`.
  4. **Pengaturan:** Manajemen entitas (Kantong, Kategori), fitur Tutup Buku, dan (kelak) Sinkronisasi. Fitur yang belum tersedia tidak boleh ditampilkan sebagai tombol mati.
