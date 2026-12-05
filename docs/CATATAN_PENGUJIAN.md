# Catatan Pengujian - Vector Valley

| Atribut | Isian |
| --- | --- |
| Penguji | Febiana Afra Nabila Rachman (251524099) |
| Kelas / Kelompok | 2D D4 / Kelompok 2 |
| Tanggal uji | 5 Desember 2026 |
| Sistem operasi | macOS (MacBook Air) |
| Peramban | Safari |
| Akun uji | `099` (ID pengguna 2) |

---

## 1. Persiapan

| Langkah | Perintah | Hasil | Berhasil? |
| --- | --- | --- | --- |
| Uji unit | `cd game_wasm` lalu `cargo test` | `test result: ok. 3 passed; 0 failed; 0 ignored` | Ya |
| Build WASM | `wasm-pack build --target web --out-dir ../public/pkg` | `Done in 52.95s`, "Your wasm pkg is ready to publish" di `public/pkg` | Ya |
| Jalankan server | `cd ../server` lalu `cargo run` | `Server berjalan di http://localhost:3000` | Ya |
| Buka game | `http://localhost:3000` | Game tampil di browser, topbar menampilkan ID pengguna dan posisi | Ya |

Waktu kompilasi pertama (`cargo run`): 21,37 detik (`Finished dev profile ... in 21.37s`)

Versi toolchain: rustc 1.100.1, cargo 1.100.1, wasm-pack 0.15.1, git 2.39.5 (Apple Git-154), target `wasm32-unknown-unknown` terpasang.

---

## 2. Pengujian Gameplay

| No. | Skenario | Langkah | Yang Diharapkan | Yang Kamu Amati | Berhasil? |
| --- | --- | --- | --- | --- | --- |
| 1 | Gerak dan sliding dinding | Tekan dua arah sekaligus (misal W+D) menabrak dinding hijau tua | Karakter meluncur menyusuri dinding, tidak menempel | Karakter tidak menembus dinding dan meluncur menyusuri dinding. Komponen yang menembus dinding dibuang oleh `slide_along_wall`, sisanya v_slide = (0; −1,06) | Ya |
| 2 | Lantai es | Masuk area biru muda, lepas semua tombol, lalu ubah arah | Karakter tetap meluncur setelah tombol dilepas, dan belokan terjadi bertahap | Karakter terus meluncur saat tombol dilepas. Saat arah diubah, kecepatan berubah bertahap, tidak seketika. Begitu keluar dari es ke rumput, karakter berhenti | Ya |
| 3 | Line-of-sight Trainer | Berdiri di sisi kiri Trainer biru pada jarak 72 px atau kurang | Tanda `!` merah muncul, teks HUD berubah, angka Terdeteksi bertambah | Tanda `!` merah muncul di atas Trainer, HUD berubah menjadi "TERDETEKSI OLEH TRAINER!", angka Terdeteksi bertambah | Ya |
| 5 | Zona angin | Masuk area ungu, lepas semua tombol | Karakter terdorong ke kanan, teks HUD menampilkan "Zona angin" | Karakter terdorong ke kanan walau tidak menekan tombol. HUD menampilkan "Zona angin: v baru = v + w (penjumlahan vektor)" | Ya |
| 6 | Melawan angin | Di area ungu, tahan tombol kiri | Karakter bergerak lebih lambat ke kiri | Karakter masih bisa melawan angin dengan menekan tombol kiri | Ya |

---

## 3. Pengujian Save dan Load

| Langkah | Hasil |
| --- | --- |
| Server dihentikan lalu dijalankan lagi (`cargo run`) | Server berjalan normal kembali |
| Login ulang sebagai `099` | Berhasil login dan mendapat sesi baru |
| Apakah nilainya sama dengan sebelum Simpan? | Ya |

---

## 4. Pemeriksaan Database

Pemeriksaan lewat `sqlite3 game.db` di terminal.

| Pemeriksaan | Hasil |
| --- | --- |
| Kolom `spotted_count` ada di tabel `player_saves` | Ya (INTEGER, NOT NULL, default `'0'`) |
| Nilai `spotted_count` untuk akun `099` (user_id 2) | 6 |
| Nilai `pos_x` dan `pos_y` untuk akun `099` (user_id 2) | 147.99870300292969 dan 99.403282165527344 |

---

## 5. Temuan dan Saran

Masalah yang ditemukan:
1. Saat build WASM muncul pemberitahuan bahwa `Cargo.toml` belum memuat `description`, `repository`, dan `license`. Ini tidak menghambat build.

Saran perbaikan:
1. Lengkapi `description`, `repository`, dan `license` di `game_wasm/Cargo.toml` agar pemberitahuan tersebut hilang.

---

## 6. Kesimpulan

Secara keseluruhan proyek **berjalan** di laptop saya, dengan alasan: `cargo test` lulus 3 dari 3, build WASM berhasil, server berjalan di `localhost:3000`, semua skenario gameplay yang diuji sesuai harapan, dan data posisi serta `spotted_count` tersimpan di SQLite.
