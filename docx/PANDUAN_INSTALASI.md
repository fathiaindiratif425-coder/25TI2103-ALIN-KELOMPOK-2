# Panduan Instalasi Prasyarat - Vector Valley

Sebelum mengerjakan **Starter Kit Bab 3 (Vector Valley)**, pastikan seluruh perangkat lunak wajib di bawah ini sudah terpasang di laptopmu. Panduan ini mencakup Windows, macOS, dan Linux.

## Ringkasan Prasyarat

| Kategori | Nama Perangkat Lunak | Status | Kegunaan |
| :--- | :--- | :--- | :--- |
| Build Tools C/C++ | MSVC Build Tools (Windows) / Xcode CLT (macOS) / `build-essential` (Linux) | Wajib | Menautkan program Rust dan mengompilasi SQLite dengan fitur `bundled` |
| Toolchain Rust | Rustup (`rustc` dan `cargo`) | Wajib | Menjalankan uji dengan `cargo test` dan server dengan `cargo run` |
| Target Kompilasi | `wasm32-unknown-unknown` (via `rustup`) | Wajib | Mengompilasi kode Rust menjadi WebAssembly (`.wasm`) |
| Pengemas WASM | `wasm-pack` | Wajib | Mengemas hasil kompilasi Rust menjadi modul JavaScript dan WASM untuk peramban |
| Kontrol Versi | Git | Wajib | `git clone`, `git pull`, dan `git push` ke repositori kelompok |
| Peramban | Chrome / Edge / Firefox / Safari versi terbaru | Wajib | Menjalankan game di `http://localhost:3000` |
| Editor | Visual Studio Code + ekstensi `rust-analyzer` | Opsional | Pelengkapan otomatis dan pemeriksaan kesalahan kode Rust |
| Viewer Database | DB Browser for SQLite / ekstensi SQLite Viewer | Opsional | Memeriksa isi `server/game.db` |

Node.js **tidak diperlukan**. SQLite dikompilasi bersama server melalui fitur `bundled` di `server/Cargo.toml`.

---

## 1. Build Tools C/C++

### Windows
1. Unduh **Microsoft C++ Build Tools** di <https://visualstudio.microsoft.com/visual-cpp-build-tools/>.
2. Jalankan installer, lalu centang beban kerja **Desktop development with C++**.
3. Selesaikan instalasi dan restart komputer bila diminta.

### macOS
```bash
xcode-select --install
```
Ikuti jendela yang muncul sampai selesai. Untuk memeriksa:
```bash
xcode-select -p
```

### Linux (Ubuntu / Debian)
```bash
sudo apt update
sudo apt install -y build-essential pkg-config curl
```

---

## 2. Rust dan Cargo

### Windows
1. Unduh `rustup-init.exe` di <https://rustup.rs/>.
2. Jalankan dan pilih opsi bawaan (**1**).
3. Tutup lalu buka ulang terminal (PowerShell atau Command Prompt).

### macOS dan Linux
```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```
Pilih opsi bawaan, lalu muat ulang lingkungan terminal:
```bash
source "$HOME/.cargo/env"
```

Periksa versinya:
```bash
rustc --version && cargo --version
```

---

## 3. Target WebAssembly

```bash
rustup target add wasm32-unknown-unknown
```

Periksa bahwa target sudah terpasang:
```bash
rustup target list --installed
```
Daftar yang muncul harus memuat `wasm32-unknown-unknown`.

---

## 4. wasm-pack

Pilih salah satu cara berikut.

**Cara 1 - Installer resmi.** Unduh `wasm-pack-init.exe` (Windows) atau jalankan skrip `init.sh` (macOS dan Linux) dari <https://wasm-bindgen.github.io/wasm-pack/installer/>.

**Cara 2 - Lewat Cargo** (semua sistem operasi, butuh waktu kompilasi beberapa menit):
```bash
cargo install wasm-pack
```

Periksa versinya:
```bash
wasm-pack --version
```

---

## 5. Git

- **Windows:** unduh di <https://git-scm.com/downloads>.
- **macOS:** biasanya sudah ada bersama Xcode Command Line Tools.
- **Linux:** `sudo apt install -y git`.

Periksa versinya:
```bash
git --version
```

Atur identitas git (gunakan nama dan email yang sama dengan akun GitHub-mu agar commit tercatat atas namamu):
```bash
git config --global user.name "Nama Lengkap"
git config --global user.email "emailgithubmu"
```

---

## 6. Verifikasi Toolchain

Jalankan seluruh perintah berikut dan ambil **satu tangkapan layar** hasilnya untuk Screenshot 1.1 pada jobsheet.

```bash
rustc --version && cargo --version
rustup target list --installed
wasm-pack --version
git --version
```

Hasil yang diharapkan:

| Perintah | Hasil yang diharapkan |
| :--- | :--- |
| `rustc --version` | Versi `rustc` tampil tanpa error |
| `cargo --version` | Versi `cargo` tampil tanpa error |
| `rustup target list --installed` | Memuat `wasm32-unknown-unknown` |
| `wasm-pack --version` | Versi `wasm-pack` tampil |
| `git --version` | Versi Git tampil |

---

## 7. Mengambil Proyek dan Menjalankan Game

### 7.1 Clone repositori
```bash
git clone https://github.com/fathiaindiratif425-coder/25TI2103-ALIN-KELOMPOK-2.git
cd 25TI2103-ALIN-KELOMPOK-2
```
Untuk repositori yang sudah pernah di-clone, cukup tarik perubahan terbaru:
```bash
git pull origin main
```

### 7.2 Uji fungsi vektor
```bash
cd game_wasm
cargo test
```
Hasil yang diharapkan: `test result: ok. 3 passed; 0 failed`.

### 7.3 Build WebAssembly
Masih di folder `game_wasm`:
```bash
wasm-pack build --target web --out-dir ../public/pkg
```
Tunggu sampai muncul `Your wasm pkg is ready to publish`. Ulangi perintah ini setiap kali kode di `game_wasm/` berubah.

### 7.4 Jalankan server
```bash
cd ../server
cargo run
```
Terminal harus menampilkan:
```
Database SQLite: game.db
Folder statis: ../public
Server berjalan di http://localhost:3000
```

### 7.5 Buka game
Buka **http://localhost:3000** di peramban, lalu login dengan username dan kata sandi akun uji. Akun dibuat otomatis saat login pertama. SQLite menyimpan hash kata sandi dengan Argon2id.

---

## 8. Pemecahan Masalah

| Gejala | Penyebab | Solusi |
| :--- | :--- | :--- |
| `Address already in use` saat `cargo run` | Server lama masih berjalan di port 3000 | macOS/Linux: `kill $(lsof -ti :3000)`, lalu `cargo run` lagi. Windows: `netstat -ano \| findstr :3000`, lalu `taskkill /PID <nomor> /F` |
| `cd: no such file or directory: game_wasm` | Terminal ada di folder yang salah | Pindah ke root repositori dulu: `cd "<path ke repo>"` |
| `crate-type must be cdylib` | `wasm-pack` dijalankan dari folder selain `game_wasm` | Jalankan dari dalam folder `game_wasm` |
| `wasm-pack` selesai dalam hitungan detik tanpa kompilasi | Cache build lama masih terpakai | Hapus cache lalu build ulang: `rm -rf target` (di `game_wasm`) |
| Error `set_spotted_count` atau tampilan game lama | Peramban memakai file `.wasm` lama dari cache | Kosongkan cache (Safari: Option + Cmd + E), tutup tab, lalu buka tab baru ke `localhost:3000`, atau pakai jendela private |
| `linker 'cc' not found` atau `link.exe not found` | Build Tools C/C++ belum terpasang | Pasang sesuai bagian 1, lalu buka ulang terminal |
| `rustc: command not found` setelah instalasi | Terminal belum memuat PATH baru | Tutup dan buka ulang terminal, atau jalankan `source "$HOME/.cargo/env"` |
| Path repositori mengandung spasi | Terminal memecah path menjadi beberapa argumen | Tulis path dengan tanda kutip, misalnya `cd "/Users/nama/folder baru/repo"` |

Jika masalah berlanjut, salin teks error lengkap dari terminal dan tanyakan ke anggota kelompok atau asisten praktikum.
