# Usulan Fitur Water Tracker

Daftar ide pengembangan widget. Centang `[x]` kalau sudah dibuat.

## Sudah dibuat

- [x] **Pengingat minum**: banner di widget + notifikasi Windows "Water Tracker", interval bisa diatur (Mati / 30 mnt / 1 / 1,5 / 2 / 3 jam, atau per 15 menit), jam aktif, tombol tunda 15 menit. Diatur lewat ikon lonceng.
- [x] **Kalender riwayat**: warna per tanggal sesuai progres, jumlah gelas dan jam minum per hari, koreksi hari lalu, ringkasan bulanan.
- [x] **Tema gelap/terang** dan **aksen merah OnePlus/biru**.
- [x] **Bahasa Indonesia/Inggris**: pilih lewat klik kanan; rilis dalam dua paket (`_ID` dan `_EN`).

## Paling berguna

- [ ] **Streak**: misalnya "🔥 5 hari berturut-turut target tercapai" di header atau ringkasan kalender. Datanya sudah ada di `History.txt`, jadi tinggal dihitung.
- [ ] **Ukuran gelas berbeda**: pilihan cepat 150 / 250 / 500 ml (klik kanan atau tahan tombol +). Total harian dihitung dalam ml, cocok kalau kadang minum dari botol.
  - Catatan: mengubah format `History.txt` (perlu `BREAKING CHANGE` di commit).

## Statistik dan tampilan

- [ ] **Grafik 7 hari terakhir**: grafik batang kecil gaya OxygenOS Health, di bawah kalender atau sebagai pengganti saat kalender ditutup.
- [ ] **Target pintar**: target dihitung dari berat badan (sekitar 30-35 ml per kg), tidak perlu mengisi jumlah gelas manual.
- [ ] **Mode ringkas**: versi mini berisi cincin progres + tombol + saja, untuk pojok layar. Dipilih lewat klik kanan.
- [ ] **Animasi kecil**: cincin terisi perlahan saat menambah gelas, efek kecil saat target tercapai.

## Data

- [ ] **Ekspor ke CSV**: buka riwayat di Excel. Format `History.txt` sudah hampir CSV.
- [ ] **Jenis minuman**: air putih, teh, kopi, dan lainnya, masing-masing dengan warna sendiri di detail tanggal. Lebih kompleks dan tampilan bisa jadi ramai.

## Penyempurnaan kecil (dari pemakaian)

- [ ] Dialog pengaturan ikut berganti tema saat tema widget diganti (sekarang perlu dibuka ulang).
- [ ] OnePlus Sans: kalau font-nya tersedia, taruh di `@Resources/Fonts/` lalu ubah `Font=` di `WaterTracker.ini` dan `Settings/Settings.ini`.
