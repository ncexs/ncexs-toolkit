# 🧰 ncexs Toolkit (NT)

🌐 [English](../README.md) | **Bahasa Indonesia** | [Basa Jawa](README.jv.md) | [Basa Sunda](README.su.md) | [हिन्दी](README.hi.md) | [Русский](README.ru.md) | [日本語](README.ja.md) | [한국어](README.ko.md) | [中文](README.zh.md) | [العربية](README.ar.md)

[![GitHub Release](https://img.shields.io/github/v/release/ncexs/ncexs-toolkit?style=flat&logo=github)](https://github.com/ncexs/ncexs-toolkit/releases/latest)
[![Website](https://img.shields.io/badge/Website-ncexs.github.io-blueviolet?style=flat&logo=github&logoColor=white)](https://ncexs.github.io/)
[![VirusTotal](https://img.shields.io/badge/VirusTotal-0%2F70%20Detections-brightgreen?style=flat&logo=virustotal&logoColor=white)](https://www.virustotal.com/gui/file/your-new-file-hash-here/detection)
[![Windows](https://img.shields.io/badge/Windows-7%2B-0078D4?style=flat&logo=windows)](#)
[![PowerShell](https://img.shields.io/badge/PowerShell-3.0%2B-5D2D8C?style=flat&logo=powershell)](#)

✨ **All-in-One Windows Toolkit (v4.0.0 New Year 2027 Edition)** – Alat pembersih, pencari duplikat, optimasi, dan pemeliharaan PC Windows dalam satu dashboard terminal modern dengan jam real-time dan status sistem langsung.

---

## 🔥 Fitur Unggulan & Modul

### ⚡ Quick Fix & Diagnostik
* **Cek Kesehatan SSD/HDD (S.M.A.R.T.):** Menampilkan model disk fisik, tipe media, status kesehatan, suhu, dan tingkat *wear*.
* **System Restore Point Creator:** Buat titik pemulihan Windows satu klik sebelum melakukan optimasi besar.
* **Pemeriksa Kesehatan Sistem:** Memanggil SFC, DISM bawaan, dan pemindaian non-destruktif `chkdsk /scan`.
* **Laporan Audit PC & Lisensi:** Ekspor laporan Audit PC HTML (termasuk aplikasi `HKLM` & `HKCU` dan skor WinSAT), laporan kesehatan baterai, dan cek status aktivasi Windows.

### 🧹 Penyimpanan & Pembersihan
* **Pencari & Pembersih File Duplikat:** Deteksi akurat 2 tahap (ukuran byte + hash **SHA-256**) dengan opsi Recycle Bin, simpan file terlama/terbaru, proteksi folder sistem, dan ekspor CSV.
* **Pencari File Besar:** Menemukan 20 file terbesar (≥50 MB hingga ≥1 GB) dengan opsi pindah ke Recycle Bin, buka di Explorer, dan ekspor CSV.
* **Kompresi Compact OS:** **Dua arah** (kompres & dekompres ke default), menghemat **2GB – 5GB** ruang penyimpanan.
* **Junk & App Cleaner (Enhanced):** Membersihkan file temp, Delivery Optimization, CrashDumps/WER, shader cache GPU (DirectX/NVIDIA/AMD/Intel), cache aplikasi, Recycle Bin, dan Event Logs.
* **Smart App Uninstaller:** Pencarian cepat di registri `HKLM` dan `HKCU` untuk menjalankan uninstaller.

### 🛠️ Pemeliharaan & Aplikasi
* **Pemeliharaan Satu Klik:** Pembersihan sampah otomatis, flush DNS, dan scan SFC/DISM dengan tetap menjaga Recycle Bin.
* **Startup Manager:** Melihat dan mengatur ON/OFF entri startup Registry (`HKCU`/`HKLM`) dan folder Startup secara *reversible*.
* **Monitor Proses RAM/CPU:** Menampilkan 12 proses pemakan RAM terbesar dengan penutupan proses berproteksi sistem.
* **Pembersih Cache Browser:** Pembersihan khusus cache lintas profil untuk Chrome, Edge, Brave, Vivaldi, Opera/GX, dan Firefox (tidak menyentuh cookies atau login).

### ⚡ Performa, Privasi & Optimasi
* **Optimasi Memori:** Mengosongkan *working set* RAM dengan statistik "Sebelum & Sesudah".
* **Visual FX Booster:** Mempercepat delay transisi menu (`MenuShowDelay`).
* **Skema Daya Pintar:** Pilihan High Performance, Balanced, Power Saver, dan **Ultimate Performance**.
* **Privacy & Telemetry Tweaks:** Toggle *reversible* untuk Telemetry, Advertising ID, dan saran/tips Start Menu.
* **Optimasi Drive:** Rutinitas defrag/TRIM cerdas untuk Drive `C:`.

### 🌐 Jaringan & Remote Tools
* **Perbaikan Jaringan:** Mengotomatiskan IP release/renew, flush DNS, reset Winsock, dan reset TCP/IP.
* **Pengubah DNS:** Beralih cepat ke Cloudflare (1.1.1.1), Google (8.8.8.8), Quad9, AdGuard, atau DHCP pada semua adapter fisik aktif.
* **Wi-Fi Password Recovery:** Menampilkan kunci keamanan jaringan Wi-Fi yang tersimpan.
* **Tes Ping & Latensi:** Menguji latensi dan *packet loss* ke Gateway, Cloudflare, Google, dan Quad9.
* **Remote Desktop (RDP) Manager:** Mengaktifkan/menonaktifkan RDP dan aturan Firewall secara instan.
* **Update & Backup Driver:** Update massal aplikasi via `winget` dan backup driver aktif ke `C:\DriversBackup`.

---

## 🚀 Mulai Cepat (Rilis Stabil)

Untuk menjalankan rilis stabil terbaru dari ncexs Toolkit secara langsung tanpa perlu mengunduh file secara manual:

1. Buka **Start Menu** Anda, cari **`powershell`**, klik kanan, lalu pilih **Run as Administrator**.
2. Salin dan tempel perintah di bawah ini, lalu tekan **Enter**:

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12; irm "https://raw.githubusercontent.com/ncexs/ncexs-toolkit/main/ncexs-Toolkit.ps1" | iex
```

> [!TIP]
> Jalankan toolkit ini setiap sebulan sekali untuk menjaga PC Anda tetap bersih, sehat, dan berperforma optimal!

👉 **[Lihat Panduan Lengkap & Dokumentasi di ncexs.github.io](https://ncexs.github.io/)**

---

## ⚙️ Panduan Lanjutan & FAQ

<details>
<summary><b>🛡️ Klik untuk melihat Fitur Keamanan & Transparansi</b></summary>

* **Terverifikasi VirusTotal:** Skrip sepenuhnya diaudit, dikonfirmasi 100% bebas dari malware/virus berbahaya, dan otomatis dipindai oleh VirusTotal pada setiap push kode.
* **Open Source & Transparan:** Tinjau setiap baris PowerShell sendiri—sama sekali tidak ada enkripsi, dependensi tersembunyi, atau file binary eksternal.
* **Aman & Sopan:** Meminta hak akses administrator secara transparan dan keluar secara bersih tanpa memblokir sesi Windows Anda jika akses ditolak.
* **Proteksi Sesi Aktif:** Kami mengecualikan folder kritis agar sesi aktif di browser dan Discord Anda tidak keluar secara mendadak.

</details>

<details>
<summary><b>🔹 Apakah Pembersih Sampah akan me-logout akun browser saya?</b></summary>

**Tidak.** Pembersih Sampah (Enhanced Junk Cleaner) dirancang secara khusus hanya untuk menghapus **Cache, Code Cache, dan GPU Cache**. Skrip **TIDAK AKAN PERNAH** menyentuh cookies, password tersimpan, riwayat pencarian, atau basis data sesi aktif Anda.

</details>

<details>
<summary><b>🔹 Apakah fitur "Compact OS" akan memperlambat komputer saya?</b></summary>

**Tidak.** Compact OS adalah algoritma kompresi bawaan Windows yang dirancang optimal untuk SSD/HDD. Pada prosesor multi-core modern, efek kinerjanya hampir tidak terasa (0%), sementara ruang penyimpanan berharga Anda akan bertambah secara instan.

</details>

<details>
<summary><b>🔹 Mengapa Pemeriksa Kesehatan (DISM) tampak berhenti/macet?</b></summary>

Perintah bawaan sistem seperti `DISM /RestoreHealth` sering kali terlihat tertahan di persentase tertentu (misalnya, 62.3%) ketika sedang mengunduh atau memverifikasi berkas dari server Microsoft. Ini adalah perilaku bawaan sistem yang normal. Silakan biarkan prosesnya berjalan hingga selesai.

</details>

---

## 💻 Persyaratan Sistem

* **Sistem Operasi:** Windows 7, 8, 8.1, 10, 11 (Mendukung arsitektur 32-bit dan 64-bit)
* **PowerShell:** Versi 3.0 atau yang lebih baru
* **Hak Akses:** Administrator (diperlukan untuk pembersihan sistem, pencadangan driver, dan reset jaringan)

---

## 📜 Lisensi

Didistribusikan di bawah **MIT License**. Lihat berkas [LICENSE](../LICENSE) untuk detail lisensi lengkap.  
*Selalu lakukan pencadangan data penting sebelum menjalankan pemeliharaan sistem.* ⚠️

---

## ☕ Dukungan & Hubungi kami

Jika Anda merasa toolkit ini bermanfaat, pertimbangkan untuk mendukung kelangsungan pengembangannya:

[![Saweria](https://img.shields.io/badge/Saweria-Dukung%20Kopi%20Saya-orange?style=flat&logo=buymeacoffee&logoColor=white)](https://saweria.co/ncexs)
[![GitHub Star](https://img.shields.io/badge/GitHub-Star%20Proyek-blue?style=flat&logo=github)](https://github.com/ncexs/ncexs-toolkit)
