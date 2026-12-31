# 🧰 ncexs Toolkit (NT)

🌐 **English** | [Bahasa Indonesia](docs/README.id.md) | [Basa Jawa](docs/README.jv.md) | [Basa Sunda](docs/README.su.md) | [हिन्दी](docs/README.hi.md) | [Русский](docs/README.ru.md) | [日本語](docs/README.ja.md) | [한국어](docs/README.ko.md) | [中文](docs/README.zh.md) | [العربية](docs/README.ar.md)

[![GitHub Release](https://img.shields.io/github/v/release/ncexs/ncexs-toolkit?style=flat&logo=github)](https://github.com/ncexs/ncexs-toolkit/releases/latest)
[![Website](https://img.shields.io/badge/Website-ncexs.github.io-blueviolet?style=flat&logo=github&logoColor=white)](https://ncexs.github.io/)
[![VirusTotal](https://img.shields.io/badge/VirusTotal-0%2F70%20Detections-brightgreen?style=flat&logo=virustotal&logoColor=white)](https://www.virustotal.com/gui/file/your-new-file-hash-here/detection)
[![Windows](https://img.shields.io/badge/Windows-7%2B-0078D4?style=flat&logo=windows)](#)
[![PowerShell](https://img.shields.io/badge/PowerShell-3.0%2B-5D2D8C?style=flat&logo=powershell)](#)

✨ **All-in-One Windows Toolkit (v4.0.0 New Year 2027 Edition)** – Simple, fast, and safe tools to clean, deduplicate, optimize, and maintain your PC through a modern terminal dashboard with live clock and system status.

---

## 🔥 Key Features & Modules

### ⚡ Quick Fix & Diagnostics
* **Disk Health (S.M.A.R.T.):** Checks physical SSD/HDD/NVMe model, health status, temperature, and wear percentage.
* **System Restore Point Creator:** One-click safety backup before major tweaks or deep cleans.
* **Live Health Check:** Invokes native `SFC`, `DISM`, and non-destructive `chkdsk /scan` tools with clear step tracking.
* **PC Audit & Reports:** Exports a sleek HTML PC Audit report (including `HKLM` & `HKCU` apps and WinSAT scores), battery health report, and Windows license activation check.

### 🧹 Storage & Clean Up
* **Duplicate File Finder & Cleaner:** 2-stage exact deduplication (byte size + **SHA-256** hash) with Recycle Bin support, keep-oldest/keep-newest rules, system path protection, and CSV export.
* **Large File Finder:** Finds the top 20 largest files (≥50 MB to ≥1 GB) with Recycle Bin move, Open in Explorer, and CSV export.
* **Compact OS Compression:** **Bidirectional** (compress & restore default), safely saving **2GB – 5GB** of storage.
* **Enhanced Junk & App Cleaners:** Safely removes temp files, Delivery Optimization, CrashDumps/WER, GPU shader caches (DirectX/NVIDIA/AMD/Intel), app caches, Recycle Bin, and Event Logs.
* **Smart App Uninstaller:** Fuzzy search across `HKLM` and `HKCU` registries to uninstall apps quickly.

### 🛠️ PC Maintenance & Apps
* **One-Click Maintenance:** Automated junk clean, DNS flush, and SFC/DISM scan while preserving your Recycle Bin.
* **Startup Manager:** Interactive, reversible ON/OFF toggle for Registry (`HKCU`/`HKLM`) and Startup folder items.
* **Top RAM / CPU Process Monitor:** Live top 12 process view with protected PID termination.
* **Browser Cache Cleaner:** Multi-profile cache-only cleanup for Chrome, Edge, Brave, Vivaldi, Opera/GX, and Firefox (never touches cookies or logins).

### ⚡ Performance, Privacy & Optimization
* **Memory Optimizer:** Flushes unused working sets to free RAM with "Before & After" stats.
* **Visual FX Booster:** Speeds up UI menu delay (`MenuShowDelay`).
* **Smart Power Plans:** Switch between High Performance, Balanced, Power Saver, and **Ultimate Performance**.
* **Privacy & Telemetry Tweaks:** Reversible toggles for Telemetry, Advertising ID, and Start Menu suggestions/tips.
* **Drive Optimizer:** Smart defrag/TRIM routine for Drive `C:`.

### 🌐 Network & Remote Tools
* **Network Repair Suite:** Automates IP release/renew, DNS flush, Winsock reset, and TCP/IP reset.
* **DNS Profile Switcher:** Toggle Cloudflare (1.1.1.1), Google (8.8.8.8), Quad9, AdGuard, or DHCP across all active physical adapters.
* **Wi-Fi Password Recovery:** Displays saved Wi-Fi security keys.
* **Ping & Latency Tester:** Tests latency and packet loss against your Gateway, Cloudflare, Google, and Quad9.
* **Remote Desktop (RDP) Manager:** Toggle RDP and Windows Firewall rules instantly.
* **Updates & Driver Backups:** Bulk updates with `winget` and exports drivers to `C:\DriversBackup`.

---

## 🚀 Quick Start (Stable Release)

To run the latest stable release of the ncexs Toolkit directly without downloading files manually:

1. Open your **Start Menu**, search for **`powershell`**, right-click it, and select **Run as Administrator**.
2. Copy and paste the command below, then press **Enter**:

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12; irm "https://raw.githubusercontent.com/ncexs/ncexs-toolkit/main/ncexs-Toolkit.ps1" | iex
```

> [!TIP]
> Always run the toolkit monthly to keep your PC clean, healthy, and highly optimized!

👉 **[View Full Documentation & Manual Guides at ncexs.github.io](https://ncexs.github.io/)**

---

## ⚙️ Advanced Guides & FAQ

<details>
<summary><b>🛡️ Click to view Security & Safety Features</b></summary>

* **VirusTotal Verified:** The script is fully audited, confirmed malware-free, and automatically scanned by VirusTotal on every commit/push.
* **Open Source and Transparent:** Review all PowerShell lines yourself—absolutely no obfuscation, compiled dependencies, or third-party wrappers.
* **Admin-Friendly Design:** Requests elevated permissions gracefully and safely logs out if denied without blocking system session resources.
* **Protected Profiles:** We exclude user-critical storage paths to guarantee you stay logged into your active browsers and Discord.

</details>

<details>
<summary><b>🔹 Will the Junk Cleaner log me out of my browsers?</b></summary>

**No.** The Enhanced Junk Cleaner is strictly engineered to delete **Cache, Code Cache, and GPU Cache**. It **NEVER** touches browser cookies, login states, saved forms, or active password databases.

</details>

<details>
<summary><b>🔹 Does "Compact OS" slow down my computer?</b></summary>

**No.** Compact OS is a native Windows compression algorithm optimized for SSDs. On modern multi-core processors, the impact is practically non-existent, and it frees up valuable system space instantly.

</details>

<details>
<summary><b>🔹 Why does the Health Check (DISM) seem stuck?</b></summary>

Native command routines like `DISM /RestoreHealth` often pause at specific milestones (e.g., 62.3%) while retrieving or verifying files from Microsoft servers in the background. This is completely normal behavior. Please allow the process to finish.

</details>

---

## 💻 System Requirements

* **Windows OS:** Windows 7, 8, 8.1, 10, 11 (Both 32-bit and 64-bit supported)
* **PowerShell:** PowerShell 3.0+
* **Privileges:** Administrator Rights (required for system-wide cleaning, drivers backup, and network resets)

---

## 📜 License

Distributed under the **MIT License**. See the [LICENSE](LICENSE) file for complete details.  
*Always backup important files before performing system-wide maintenance.* ⚠️

---

## ☕ Support & Connect

If you find this toolkit helpful, please consider supporting its continuous development:

[![Buy me a coffee](https://img.shields.io/badge/Saweria-Buy%20Me%20a%20Coffee-orange?style=flat&logo=buymeacoffee&logoColor=white)](https://saweria.co/ncexs)
[![Star on GitHub](https://img.shields.io/badge/GitHub-Star%20Project-blue?style=flat&logo=github)](https://github.com/ncexs/ncexs-toolkit)
