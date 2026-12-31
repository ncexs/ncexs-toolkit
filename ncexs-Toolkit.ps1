[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

if ($MyInvocation.InvocationName -ne '.') {
    if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
        $targetScript = if ($PSCommandPath) { $PSCommandPath } elseif ($MyInvocation.MyCommand.Path) { $MyInvocation.MyCommand.Path } else { Join-Path $PSScriptRoot "ncexs-Toolkit.ps1" }
        if ($targetScript -and (Test-Path -Path $targetScript)) {
            Write-Host "Toolkit perlu dijalankan sebagai Administrator. Meminta akses..." -ForegroundColor Yellow
            try {
                Start-Process powershell.exe -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$targetScript`"" -Verb RunAs
                exit
            }
            catch {
                Write-Host "`n[!] Gagal meminta akses Administrator otomatis: $($_.Exception.Message)" -ForegroundColor Red
            }
        }
        Write-Host "`n[!] AKSES DITOLAK: Anda belum membuka PowerShell sebagai Administrator." -ForegroundColor Red
        Write-Host "Silakan klik kanan pada PowerShell dan pilih 'Run as Administrator', lalu jalankan ulang command-nya.`n" -ForegroundColor Yellow
        Read-Host "Tekan Enter untuk keluar..."
        exit
    }
}


Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process -Force -ErrorAction SilentlyContinue

$script:ToolkitVersion = "v4.0.0 New Year 2027 Edition"
$script:Language = "EN"

$script:Theme = @{
    Border = 'DarkCyan'; Title = 'Cyan'; Section = 'Yellow'
    MenuNumber = 'Cyan'; MenuText = 'White'; Special = 'Yellow'
    Highlight = 'Green'; Prompt = 'Cyan'; Success = 'Green'
    Error = 'Red'; Warning = 'Yellow'; Info = 'DarkGray'
    Exit = 'Red'; AsciiArt = 'Cyan'
}

$script:UI = @{
    HLine = [char]0x2500; VLine = [char]0x2502
    TopLeft = [char]0x256D; TopRight = [char]0x256E
    BottomLeft = [char]0x2570; BottomRight = [char]0x256F
    LeftT = [char]0x251C; RightT = [char]0x2524
    TopT = [char]0x252C; BottomT = [char]0x2534; CrossT = [char]0x253C
    Check = [char]0x2714; Cross = [char]0x2718
    RArrow = [char]0x00BB; LArrow = [char]0x00AB
    Bullet = [char]0x25B8; PromptSym = [char]0x276F
}
try { $Host.PrivateData.PromptForegroundColor = $script:Theme.Prompt } catch { Write-Debug $_.Exception.Message }

$script:Translations = @{
    "EN" = @{
        "Menu_Title" = "ncexs Toolkit $($script:ToolkitVersion)"; "Menu_Option0" = "Compact OS (Save 2-5GB Space)"
        "Menu_Option1" = "System Information"; "Menu_Option2" = "System Health Checker"
        "Menu_Option3" = "One-Click Maintenance"; "Menu_Option4" = "Updates & Drivers Center"
        "Menu_Option5" = "Disk Health (S.M.A.R.T.)"; "Menu_Option6" = "Create System Restore Point"
        "Menu_Option7" = "Memory Optimizer"; "Menu_Option8" = "Defrag & Optimize Drives"
        "Menu_Option9" = "Power & Battery Utilities"; "Menu_Option10" = "Visual FX Booster"
        "Menu_Option11" = "Privacy & Telemetry Tweaks"; "Menu_Option12" = "Smart Uninstaller"
        "Menu_Option13" = "Startup Manager"; "Menu_Option14" = "Top RAM/CPU Process Monitor"
        "Menu_Option15" = "Enhanced Junk Cleaner"; "Menu_Option16" = "Clear App Caches"
        "Menu_Option17" = "Clear Browser Caches"; "Menu_Option18" = "Empty Recycle Bin"
        "Menu_Option19" = "Open Disk Cleanup"; "Menu_Option20" = "Clear Event Logs"
        "Menu_Option21" = "Compact OS (Save 2-5GB Space)"; "Menu_Option22" = "Duplicate File Finder"
        "Menu_Option23" = "Large File Finder"; "Menu_Option24" = "Network Repair"
        "Menu_Option25" = "DNS Changer"; "Menu_Option26" = "Wi-Fi Password Recovery"
        "Menu_Option27" = "Ping & Latency Tester"; "Menu_Option28" = "Remote Desktop (RDP) Manager"
        "Menu_Option29" = "Exit Toolkit"
        "Menu_OptionL" = "Change Language"
        "DNS_Menu_Text" = "`n [1] Cloudflare (Fastest)`n [2] Google DNS (Stable)`n [3] Quad9 (Privacy)`n [4] AdGuard DNS (Block Ads)`n [5] Reset to Default (DHCP)`n [6] Back"
        "DNS_NoAdapter" = "No active internet adapter found."
        "DNS_Invalid" = "Invalid option"
        "WA_Title" = "APP CACHE CLEANER"; "WA_Confirm" = "Clear caches for Discord, Spotify, Steam, Telegram, WhatsApp?"
        "Drive_Space" = "[C: Drive Space]"; "Memory_Status" = "[Memory Status]"
        "Stats_Before" = "Before"; "Stats_After" = "After"; "Stats_Free" = "MB Free"
        "Junk_Cleared" = "Cleared {0} MB"; "RAM_Optimized" = "Memory Optimized. Freed {0} MB."
        "YesNo" = "(Y/N)"; "SelectOption" = "Select option"; "PressAnyKey" = "Press any key..."
        "Process_Cancel" = "Press Ctrl+C to cancel/abort the running process."
        "Process_Aborted" = "Process cancelled/aborted by user. Returning to main menu..."
        "Compact_Title" = "COMPACT OS"; "Compact_Confirm" = "Start compressing OS?"; "Compact_Done" = "OS Compression completed."
        "Compact_Option1" = "Compress OS (Save 2-5GB Space)"; "Compact_Option2" = "Decompress OS (Restore Default)"; "Compact_Option3" = "Back"
        "Compact_Decompress_Confirm" = "Restore OS to uncompressed state?"; "Compact_Decompress_Done" = "OS Decompression completed."
        "Compact_Compressing" = "Compressing..."; "Compact_Decompressing" = "Decompressing..."
        "System_Title" = "SYSTEM INFORMATION"; "Clean_Title" = "JUNK CLEANER"; "Clean_Confirm" = "Start scanning and cleaning junk files?"
        "Uninstall_Title" = "ADVANCED UNINSTALLER"; "Uninstall_Prompt" = "Enter application name to search:"
        "Uninstall_Search" = "Searching for installed applications..."; "Uninstall_NotFound" = "Application not found."
        "Recycle_Confirm" = "Empty Recycle Bin?"; "Recycle_Success" = "Recycle Bin Emptied."; "Recycle_Empty" = "Recycle Bin is already empty."
        "Disk_Confirm" = "Open Windows Disk Cleanup?"
        "Net_Confirm" = "Start network repair?"; "Net_Release" = "Releasing IP Address..."; "Net_Renew" = "Renewing IP Address (Renew)..."
        "Net_Flush" = "Flushing DNS Cache (Flush DNS)..."; "Net_Winsock" = "Resetting Winsock..."; "Net_TCP" = "Resetting TCP/IP..."
        "Net_Done" = "Network repair completed."
        "Invalid_Option" = "Invalid option"; "RAM_Confirm" = "Optimize memory now?"; "Defrag_Confirm" = "Optimize C: Drive?"
        "Health_Confirm" = "Scan system health? (Takes a few minutes)"; "Update_Backup" = "Backup created at"
        "Visual_Confirm" = "Boost UI now? (Explorer will restart)"; "Visual_Success" = "UI Boosted."
        "Event_Confirm" = "Clear all Windows Event Logs? (May take a minute)"; "Event_Done" = "Event Logs cleared."
        
        "SysInfo_Title" = "SYSTEM INFORMATION"
        "SysInfo_Option1" = "Export PC Audit Report (HTML)"
        "SysInfo_Option2" = "Open Detailed Battery Report (HTML)"
        "SysInfo_Option3" = "Check Windows License Activation"
        "SysInfo_Option4" = "Back to Main Menu"

        "Maint_License_Title" = "WINDOWS LICENSE STATUS"
        "Maint_Audit_Title" = "PC AUDIT REPORT"
        "Maint_Audit_Exporting" = "Gathering PC specifications and generating report..."
        "Maint_Audit_Success" = "Audit report successfully saved to Desktop: {0}"
        "Maint_Maint_Title" = "ONE-CLICK MAINTENANCE"
        "Maint_Maint_Confirm" = "Start automatic maintenance? (This will clean junk, flush DNS, and repair system health)"
        "Maint_Maint_Junk" = "Cleaning junk files..."
        "Maint_Maint_DNS" = "Flushing DNS Cache..."
        "Maint_Maint_SFC" = "Running System File Checker (SFC)..."
        "Maint_Maint_DISM" = "Running DISM System Image Repair..."
        "Maint_Maint_Done" = "One-Click Maintenance completed."
        "Maint_Battery_Title" = "BATTERY HEALTH CHECK"
        "Maint_Battery_Desktop" = "This system is running on a Desktop PC. No battery detected."
        "Maint_Battery_Wear" = "Battery Health: {0}% | Design Capacity: {1} mWh | Full Charge Capacity: {2} mWh"
        "Maint_RDP_Title" = "REMOTE DESKTOP MANAGER"
        "Maint_RDP_Status" = "Current RDP Status: {0}"
        "Maint_RDP_Enabled" = "ENABLED"
        "Maint_RDP_Disabled" = "DISABLED"
        "Maint_RDP_Enable_Prompt" = "Enable Remote Desktop (RDP)?"
        "Maint_RDP_Disable_Prompt" = "Disable Remote Desktop (RDP)?"
        "Maint_RDP_Enable_Success" = "Enable Remote Desktop (RDP) has been enabled and firewall rules configured."
        "Maint_RDP_Disable_Success" = "Remote Desktop (RDP) has been disabled."
        "Maint_Browser_Title" = "BROWSER CACHE CLEANER"
        "Maint_Browser_Confirm" = "Clear caches for Google Chrome, MS Edge, and Firefox?"
        "Maint_Browser_Cleared" = "Cleared cache folder for {0}."
        "Maint_Browser_Success" = "Browser cache cleaning completed. Freed: {0} MB"
        "Maint_Option1" = "Windows License Status"
        "Maint_Option2" = "Export PC Audit Report (HTML)"
        "Maint_Option3" = "One-Click Maintenance"
        "Maint_Option4" = "Battery Health Analyzer"
        "Maint_Option5" = "Remote Desktop (RDP) Manager"
        "Maint_Option6" = "Clear Browser Caches"
        "Maint_Option7" = "Back to Main Menu"
        "SubMenu_Power" = "POWER & BATTERY UTILITIES"
        "SubMenu_Update" = "UPDATES & DRIVERS CENTER"
        "Health_SFC" = "Running System File Checker (SFC)..."
        "Health_DISM" = "Running Deployment Image Servicing (DISM)..."
        "Health_CHKDSK" = "Scanning Drive C: for Errors (CHKDSK)..."
        "Uptime_Format" = "{0} Days, {1} Hours, {2} Minutes"
        "Power_Opt1" = "High Performance"
        "Power_Opt2" = "Balanced"
        "Power_Opt3" = "Power Saver"
        "Power_Opt4" = "Ultimate Performance (Unlock & Apply)"
        "Power_Opt5" = "Back"
        "Dup_Title" = "DUPLICATE FILE FINDER & CLEANER"
        "Dup_Folder_Prompt" = "Select folder to scan:"
        "Dup_Folder_1" = "Downloads"
        "Dup_Folder_2" = "Documents"
        "Dup_Folder_3" = "Pictures"
        "Dup_Folder_4" = "Videos"
        "Dup_Folder_5" = "Desktop"
        "Dup_Folder_6" = "Custom Folder Path"
        "Dup_Folder_7" = "Back to Main Menu"
        "Dup_Custom_Prompt" = "Enter full folder path to scan"
        "Dup_Path_Invalid" = "Folder path does not exist or is invalid."
        "Dup_Recurse_Prompt" = "Include subfolders and continue scanning? (N to go back)"
        "Dup_Size_Prompt" = "Minimum file size filter:"
        "Dup_Size_1" = "All files (> 0 bytes)"
        "Dup_Size_2" = "100 KB or larger"
        "Dup_Size_3" = "1 MB or larger (Recommended)"
        "Dup_Size_4" = "10 MB or larger"
        "Dup_Scanning" = "Scanning files in {0}..."
        "Dup_Hashing" = "Verifying {0} same-size candidates with SHA-256..."
        "Dup_None" = "No duplicate files found! Your folder is clean."
        "Dup_Summary" = "Found {0} duplicate group(s) ({1} extra file(s)) wasting {2}."
        "Dup_Keep_Label" = "[KEEP]"
        "Dup_Dup_Label" = "[DUP ]"
        "Dup_Action_Prompt" = "What would you like to do?"
        "Dup_Action_1" = "Move duplicates to Recycle Bin (Keep Oldest / Original)"
        "Dup_Action_2" = "Move duplicates to Recycle Bin (Keep Newest)"
        "Dup_Action_3" = "Permanently delete duplicates (Keep Oldest / Original)"
        "Dup_Action_4" = "Export duplicate report (CSV) to Desktop"
        "Dup_Action_5" = "Cancel / Back"
        "Dup_Confirm_Recycle" = "Move {0} duplicate file(s) ({1}) to Recycle Bin?"
        "Dup_Confirm_Perm" = "PERMANENTLY DELETE {0} duplicate file(s) ({1})? This cannot be undone!"
        "Dup_Done" = "Done! Removed: {0} | Failed/Skipped: {1} | Reclaimed: {2}"
        "Menu_Cat_System" = "SYSTEM & DIAGNOSTICS"
        "Menu_Cat_Optimize" = "OPTIMIZATION & TUNING"
        "Menu_Cat_Apps" = "APPS & PROCESSES"
        "Menu_Cat_Cleanup" = "CLEANUP TOOLS"
        "Menu_Cat_Storage" = "STORAGE & LOGS"
        "Menu_Cat_Network" = "NETWORK & REMOTE"
        "Menu_Footer_Compact" = "Compact OS (2-5GB)"
        "Menu_Footer_Lang" = "Language"
        "Menu_Footer_Exit" = "Exit"
        "Dup_Exported" = "Duplicate report saved to: {0}"
        "DiskHealth_Title" = "DISK HEALTH (S.M.A.R.T.)"
        "DiskHealth_None" = "No physical disks detected."
        "Restore_Title" = "SYSTEM RESTORE POINT"
        "Restore_Confirm" = "Create a new System Restore Point now?"
        "Restore_Creating" = "Creating System Restore Point..."
        "Restore_Done" = "System Restore Point created successfully."
        "Privacy_Title" = "PRIVACY & TELEMETRY TWEAKS"
        "Startup_Title" = "STARTUP MANAGER"
        "Startup_None" = "No startup items found."
        "Process_Title" = "TOP RAM / CPU PROCESSES"
        "Large_Title" = "LARGE FILE FINDER"
        "Large_None" = "No files matching that size filter found."
        "Ping_Title" = "PING & LATENCY TESTER"
    };
    "ID" = @{
        "Menu_Title" = "ncexs Toolkit $($script:ToolkitVersion)"; "Menu_Option0" = "Compact OS (Hemat 2-5GB Ruang)"
        "Menu_Option1" = "Informasi Sistem"; "Menu_Option2" = "Pemeriksa Kesehatan Sistem"
        "Menu_Option3" = "Pemeliharaan Satu Klik"; "Menu_Option4" = "Pusat Update & Driver"
        "Menu_Option5" = "Cek Kesehatan SSD/HDD (SMART)"; "Menu_Option6" = "Buat System Restore Point"
        "Menu_Option7" = "Optimasi Memori"; "Menu_Option8" = "Defragment & Optimasi Drive"
        "Menu_Option9" = "Utilitas Daya & Baterai"; "Menu_Option10" = "Visual FX Booster"
        "Menu_Option11" = "Privacy & Telemetry Tweaks"; "Menu_Option12" = "Smart Uninstaller"
        "Menu_Option13" = "Startup Manager"; "Menu_Option14" = "Monitor Proses RAM/CPU"
        "Menu_Option15" = "Pembersih Sampah (Enhanced)"; "Menu_Option16" = "Pembersih Cache Aplikasi"
        "Menu_Option17" = "Bersihkan Cache Browser"; "Menu_Option18" = "Kosongkan Recycle Bin"
        "Menu_Option19" = "Buka Disk Cleanup"; "Menu_Option20" = "Hapus Event Logs"
        "Menu_Option21" = "Compact OS (Hemat 2-5GB Ruang)"; "Menu_Option22" = "Pencari File Duplikat"
        "Menu_Option23" = "Pencari File Besar"; "Menu_Option24" = "Perbaikan Jaringan"
        "Menu_Option25" = "Pengubah DNS"; "Menu_Option26" = "Wi-Fi Password Recovery"
        "Menu_Option27" = "Tes Ping & Latensi"; "Menu_Option28" = "Remote Desktop (RDP) Manager"
        "Menu_Option29" = "Keluar Aplikasi"
        "Menu_OptionL" = "Ubah Bahasa"
        "DNS_Menu_Text" = "`n [1] Cloudflare (Tercepat)`n [2] Google DNS (Stabil)`n [3] Quad9 (Privasi)`n [4] AdGuard DNS (Blokir Iklan)`n [5] Reset ke Default (DHCP)`n [6] Kembali"
        "DNS_NoAdapter" = "Tidak ada adapter internet aktif."
        "DNS_Invalid" = "Pilihan tidak valid"
        "WA_Title" = "PEMBERSIH CACHE APLIKASI"; "WA_Confirm" = "Bersihkan Cache Discord, Spotify, Steam, Telegram, WhatsApp?"
        "Drive_Space" = "[Ruang Drive C:]"; "Memory_Status" = "[Status Memori]"
        "Stats_Before" = "Sebelum"; "Stats_After" = "Sesudah"; "Stats_Free" = "MB Kosong"
        "Junk_Cleared" = "Berhasil membersihkan {0} MB"; "RAM_Optimized" = "Memori Dioptimasi. Berhasil mengosongkan {0} MB."
        "YesNo" = "(Y/T)"; "SelectOption" = "Pilih opsi"; "PressAnyKey" = "Tekan sembarang tombol..."
        "Process_Cancel" = "Tekan Ctrl+C untuk membatalkan/menghentikan proses yang sedang berjalan."
        "Process_Aborted" = "Proses dibatalkan oleh pengguna. Kembali ke menu utama..."
        "Compact_Title" = "COMPACT OS"; "Compact_Confirm" = "Mulai kompresi OS?"; "Compact_Done" = "Kompresi OS selesai."
        "Compact_Option1" = "Kompres OS (Hemat 2-5GB Ruang)"; "Compact_Option2" = "Dekompres OS (Kembalikan Default)"; "Compact_Option3" = "Kembali"
        "Compact_Decompress_Confirm" = "Kembalikan OS ke kondisi tidak terkompresi?"; "Compact_Decompress_Done" = "Dekompresi OS selesai."
        "Compact_Compressing" = "Sedang mengompresi..."; "Compact_Decompressing" = "Sedang mendekampresi..."
        "System_Title" = "INFORMASI SISTEM"; "Clean_Title" = "PEMBERSIH SAMPAH"; "Clean_Confirm" = "Mulai memindai dan membersihkan file sampah?"
        "Uninstall_Title" = "ADVANCED UNINSTALLER"; "Uninstall_Prompt" = "Masukkan nama aplikasi yang dicari:"
        "Uninstall_Search" = "Mencari aplikasi terinstal..."; "Uninstall_NotFound" = "Aplikasi tidak ditemukan."
        "Recycle_Confirm" = "Kosongkan Recycle Bin?"; "Recycle_Success" = "Recycle Bin berhasil dikosongkan."; "Recycle_Empty" = "Recycle Bin sudah kosong."
        "Disk_Confirm" = "Buka Windows Disk Cleanup?"
        "Net_Confirm" = "Mulai perbaikan jaringan?"; "Net_Release" = "Melepaskan IP Address..."; "Net_Renew" = "Memperbarui IP Address (Renew)..."
        "Net_Flush" = "Membersihkan DNS Cache (Flush DNS)..."; "Net_Winsock" = "Mereset Winsock..."; "Net_TCP" = "Mereset TCP/IP..."
        "Net_Done" = "Perbaikan jaringan selesai."
        "Invalid_Option" = "Opsi tidak valid"; "RAM_Confirm" = "Optimasi memori sekarang?"; "Defrag_Confirm" = "Optimasi Drive C:?"
        "Health_Confirm" = "Scan kesehatan sistem? (Butuh beberapa menit)"; "Update_Backup" = "Backup selesai di"
        "Visual_Confirm" = "Boost UI sekarang? (Explorer akan direstart)"; "Visual_Success" = "UI Boosted."
        "Event_Confirm" = "Bersihkan semua log Windows Event Viewer? (Butuh 1 menit)"; "Event_Done" = "Event Logs berhasil dibersihkan."
        
        "SysInfo_Title" = "INFORMASI SISTEM"
        "SysInfo_Option1" = "Ekspor Laporan Audit PC (HTML)"
        "SysInfo_Option2" = "Analisis Detail Kesehatan Baterai"
        "SysInfo_Option3" = "Cek Status Lisensi Windows"
        "SysInfo_Option4" = "Kembali ke Menu Utama"
        
        "Maint_License_Title" = "STATUS LISENSI WINDOWS"
        "Maint_Audit_Title" = "LAPORAN AUDIT PC"
        "Maint_Audit_Exporting" = "Mengumpulkan spesifikasi PC dan membuat laporan..."
        "Maint_Audit_Success" = "Laporan audit berhasil disimpan ke Desktop: {0}"
        "Maint_Maint_Title" = "PEMELIHARAAN SATU KLIK"
        "Maint_Maint_Confirm" = "Mulai pemeliharaan otomatis? (Ini akan membersihkan file sampah, flush DNS, dan memperbaiki kesehatan sistem)"
        "Maint_Maint_Junk" = "Membersihkan file sampah..."
        "Maint_Maint_DNS" = "Membersihkan Cache DNS..."
        "Maint_Maint_SFC" = "Menjalankan System File Checker (SFC)..."
        "Maint_Maint_DISM" = "Menjalankan DISM System Image Repair..."
        "Maint_Maint_Done" = "Pemeliharaan Satu Klik selesai."
        "Maint_Battery_Title" = "CEK KESEHATAN BATERAI"
        "Maint_Battery_Desktop" = "Sistem ini berjalan pada PC Desktop. Tidak ada baterai yang terdeteksi."
        "Maint_Battery_Wear" = "Kesehatan Baterai: {0}% | Kapasitas Desain: {1} mWh | Kapasitas Pengisian Penuh: {2} mWh"
        "Maint_RDP_Title" = "PENGELOLA REMOTE DESKTOP"
        "Maint_RDP_Status" = "Status RDP Saat Ini: {0}"
        "Maint_RDP_Enabled" = "AKTIF"
        "Maint_RDP_Disabled" = "NONAKTIF"
        "Maint_RDP_Enable_Prompt" = "Aktifkan Remote Desktop (RDP)?"
        "Maint_RDP_Disable_Prompt" = "Nonaktifkan Remote Desktop (RDP)?"
        "Maint_RDP_Enable_Success" = "Remote Desktop (RDP) berhasil diaktifkan dan aturan firewall dikonfigurasi."
        "Maint_RDP_Disable_Success" = "Remote Desktop (RDP) berhasil dinonaktifkan."
        "Maint_Browser_Title" = "PEMBERSIH CACHE BROWSER"
        "Maint_Browser_Confirm" = "Bersihkan cache untuk Google Chrome, MS Edge, dan Firefox?"
        "Maint_Browser_Cleared" = "Membersihkan folder cache untuk {0}."
        "Maint_Browser_Success" = "Pembersihan cache browser selesai. Berhasil mengosongkan: {0} MB"
        "SubMenu_Power" = "UTILITAS DAYA & BATERAI"
        "SubMenu_Update" = "PUSAT UPDATE & DRIVER"
        "Health_SFC" = "Menjalankan System File Checker (SFC)..."
        "Health_DISM" = "Menjalankan Deployment Image Servicing (DISM)..."
        "Health_CHKDSK" = "Memindai Error pada Drive C: (CHKDSK)..."
        "Uptime_Format" = "{0} Hari, {1} Jam, {2} Menit"
        "Power_Opt1" = "High Performance (Performa Tinggi)"
        "Power_Opt2" = "Balanced (Seimbang)"
        "Power_Opt3" = "Power Saver (Hemat Daya)"
        "Power_Opt4" = "Ultimate Performance (Buka & Aktifkan)"
        "Power_Opt5" = "Kembali"
        "Dup_Title" = "PENCARI & PEMBERSIH FILE DUPLIKAT"
        "Dup_Folder_Prompt" = "Pilih folder yang ingin dipindai:"
        "Dup_Folder_1" = "Downloads"
        "Dup_Folder_2" = "Documents"
        "Dup_Folder_3" = "Pictures"
        "Dup_Folder_4" = "Videos"
        "Dup_Folder_5" = "Desktop"
        "Dup_Folder_6" = "Path Folder Kustom"
        "Dup_Folder_7" = "Kembali ke Menu Utama"
        "Dup_Custom_Prompt" = "Masukkan path lengkap folder"
        "Dup_Path_Invalid" = "Path folder tidak ditemukan atau tidak valid."
        "Dup_Recurse_Prompt" = "Sertakan subfolder dan lanjut memindai? (T untuk kembali)"
        "Dup_Size_Prompt" = "Filter ukuran file minimum:"
        "Dup_Size_1" = "Semua file (> 0 byte)"
        "Dup_Size_2" = "100 KB atau lebih"
        "Dup_Size_3" = "1 MB atau lebih (Disarankan)"
        "Dup_Size_4" = "10 MB atau lebih"
        "Dup_Scanning" = "Memindai file di {0}..."
        "Dup_Hashing" = "Memverifikasi {0} kandidat berukuran sama dengan SHA-256..."
        "Dup_None" = "Tidak ada file duplikat ditemukan! Folder sudah bersih."
        "Dup_Summary" = "Ditemukan {0} grup duplikat ({1} file berlebih) yang memakan {2}."
        "Dup_Keep_Label" = "[SIMPAN]"
        "Dup_Dup_Label" = "[DUPLIK]"
        "Dup_Action_Prompt" = "Pilih tindakan:"
        "Dup_Action_1" = "Pindahkan duplikat ke Recycle Bin (Simpan Terlama / Asli)"
        "Dup_Action_2" = "Pindahkan duplikat ke Recycle Bin (Simpan Terbaru)"
        "Dup_Action_3" = "Hapus permanen duplikat (Simpan Terlama / Asli)"
        "Dup_Action_4" = "Ekspor laporan duplikat (CSV) ke Desktop"
        "Dup_Action_5" = "Batal / Kembali"
        "Dup_Confirm_Recycle" = "Pindahkan {0} file duplikat ({1}) ke Recycle Bin?"
        "Dup_Confirm_Perm" = "HAPUS PERMANEN {0} file duplikat ({1})? Tindakan ini tidak bisa dibatalkan!"
        "Dup_Done" = "Selesai! Dihapus: {0} | Gagal/Dilewati: {1} | Ruang Lega: {2}"
        "Menu_Cat_System" = "SISTEM & DIAGNOSTIK"
        "Menu_Cat_Optimize" = "OPTIMASI & PERFORMA"
        "Menu_Cat_Apps" = "APLIKASI & PROSES"
        "Menu_Cat_Cleanup" = "PEMBERSIHAN"
        "Menu_Cat_Storage" = "PENYIMPANAN & LOG"
        "Menu_Cat_Network" = "JARINGAN & REMOTE"
        "Menu_Footer_Compact" = "Compact OS (2-5GB)"
        "Menu_Footer_Lang" = "Bahasa"
        "Menu_Footer_Exit" = "Keluar"
        "Dup_Exported" = "Laporan duplikat disimpan ke: {0}"
        "DiskHealth_Title" = "KESEHATAN SSD/HDD (S.M.A.R.T.)"
        "DiskHealth_None" = "Tidak ada disk fisik yang terdeteksi."
        "Restore_Title" = "SYSTEM RESTORE POINT"
        "Restore_Confirm" = "Buat System Restore Point baru sekarang?"
        "Restore_Creating" = "Membuat System Restore Point..."
        "Restore_Done" = "System Restore Point berhasil dibuat."
        "Privacy_Title" = "PRIVACY & TELEMETRY TWEAKS"
        "Startup_Title" = "STARTUP MANAGER"
        "Startup_None" = "Tidak ada aplikasi startup ditemukan."
        "Process_Title" = "MONITOR PROSES RAM / CPU"
        "Large_Title" = "PENCARI FILE BESAR"
        "Large_None" = "Tidak ada file yang memenuhi filter ukuran tersebut."
        "Ping_Title" = "TES PING & LATENSI"
    }
}

function Get-Translation {
    param([string]$key)
    if ($script:Translations[$script:Language].ContainsKey($key)) {
        return $script:Translations[$script:Language][$key]
    }
    if ($script:Translations["EN"].ContainsKey($key)) {
        return $script:Translations["EN"][$key]
    }
    return $key
}
function Write-Centered { param([string]$text, [string]$color = $script:Theme.Title, [int]$width = 80) $padLeft = [math]::Max(0, [math]::Floor(($width - $text.Length) / 2)); Write-Host (" " * $padLeft + $text) -ForegroundColor $color }
function Write-BoxHeader {
    param([string]$title)
    $inner = 82
    $line = [string]$script:UI.HLine * $inner
    $brand = " ncexs  $($script:UI.VLine)  "
    $clockTag = "$(Get-Date -Format 'dd MMM yyyy HH:mm:ss') "
    $maxTitle = $inner - $brand.Length - $clockTag.Length
    $cleanTitle = Format-MenuCell $title $maxTitle
    Write-Host (" {0}{1}{2}" -f $script:UI.TopLeft, $line, $script:UI.TopRight) -ForegroundColor $script:Theme.Border
    Write-Host " $($script:UI.VLine)" -NoNewline -ForegroundColor $script:Theme.Border
    Write-Host " ncexs" -NoNewline -ForegroundColor $script:Theme.Special
    Write-Host "  $($script:UI.VLine)  " -NoNewline -ForegroundColor $script:Theme.Border
    Write-Host $cleanTitle -NoNewline -ForegroundColor $script:Theme.Title
    Write-Host $clockTag -NoNewline -ForegroundColor $script:Theme.Info
    Write-Host "$($script:UI.VLine)" -ForegroundColor $script:Theme.Border
    Write-Host (" {0}{1}{2}" -f $script:UI.BottomLeft, $line, $script:UI.BottomRight) -ForegroundColor $script:Theme.Border
}
function Write-Title { param([string]$message) Write-BoxHeader $message }
function Write-CustomError { param([string]$message) Write-Host " [$($script:UI.Cross)] $message" -ForegroundColor $script:Theme.Error }
function Write-Success { param([string]$message) Write-Host " [$($script:UI.Check)] $message" -ForegroundColor $script:Theme.Success }
function Write-CustomWarning { param([string]$message) Write-Host " [!] $message" -ForegroundColor $script:Theme.Warning }
function Write-Info { param([string]$message) Write-Host " [i] $message" -ForegroundColor $script:Theme.Info }
function Request-Confirm {
    param([string]$msg)
    Write-Info (Get-Translation 'Process_Cancel')
    $yn = Get-Translation "YesNo"
    $c = Read-Host " $msg $yn"
    return $c -match '^(Y|y)$'
}

function Show-Intro {
    Clear-Host; Write-Host ""
    $w = 86
    Write-Centered ' __    __   ______   ________  __    __   ______  ' $script:Theme.AsciiArt $w
    Write-Centered '|  \  |  \ /      \ |        \|  \  /  \ /      \ ' $script:Theme.AsciiArt $w
    Write-Centered '| $$\ | $$|  $$$$$$\| $$$$$$$$ \$$\/  $$|  $$$$$$\' $script:Theme.AsciiArt $w
    Write-Centered '| $$$\| $$| $$   \$$| $$__      >$$  $$ | $$___\$$' $script:Theme.AsciiArt $w
    Write-Centered '| $$$$\ $$| $$      | $$  \    /  $$$$\  \$$    \ ' $script:Theme.AsciiArt $w
    Write-Centered '| $$\$$ $$| $$   __ | $$$$$   |  $$ \$$\ _\$$$$$$\' $script:Theme.AsciiArt $w
    Write-Centered '| $$ \$$$$| $$__/  \| $$_____ | $$  | $$|  \__| $$' $script:Theme.AsciiArt $w
    Write-Centered '| $$  \$$$ \$$    $$| $$     \| $$  | $$ \$$    $$' $script:Theme.AsciiArt $w
    Write-Centered ' \$$   \$$  \$$$$$$  \$$$$$$$$ \$$   \$$  \$$$$$$ ' $script:Theme.AsciiArt $w
    Write-Host "" ; Write-Centered "HAPPY NEW YEAR 2027  -  v4.0.0 SPECIAL EDITION" "Yellow" $w
    Write-Centered "Fresh PC. Zero Clutter. Ready for 2027." "Cyan" $w; Write-Host ""
    $modules = @("Kernel", "UI", "Network", "Disk", "Deduplicator", "Security", "Social")
    foreach ($m in $modules) { Write-Host " [INIT] Loading module: $m..." -ForegroundColor DarkGray; Start-Sleep -Milliseconds 50 }
}

function Invoke-CompactOS {
    Write-Title (Get-Translation 'Compact_Title')
    $rawStatus = compact.exe /CompactOS:query
    Write-Host " Status: $rawStatus`n"
    
    Write-Host " [1] $(Get-Translation 'Compact_Option1')"
    Write-Host " [2] $(Get-Translation 'Compact_Option2')"
    Write-Host " [3] $(Get-Translation 'Compact_Option3')"
    Write-Host ""
    
    $c = Read-Host " $(Get-Translation 'SelectOption')"
    if ($c -eq "1") {
        if (Request-Confirm (Get-Translation 'Compact_Confirm')) { 
            Write-Host " $(Get-Translation 'Compact_Compressing')" -ForegroundColor Cyan
            compact.exe /CompactOS:always
            Write-Success (Get-Translation 'Compact_Done') 
        }
    }
    elseif ($c -eq "2") {
        if (Request-Confirm (Get-Translation 'Compact_Decompress_Confirm')) {
            Write-Host " $(Get-Translation 'Compact_Decompressing')" -ForegroundColor Cyan
            compact.exe /CompactOS:never
            Write-Success (Get-Translation 'Compact_Decompress_Done')
        }
    }
    Read-Host "`n $(Get-Translation 'PressAnyKey')"
}

function Show-SystemInfo {
    do {
        Clear-Host
        Write-Title (Get-Translation 'System_Title')
        try {
            $os = Get-CimInstance Win32_OperatingSystem
            $cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
            $system = Get-CimInstance Win32_ComputerSystem
            $gpu = Get-CimInstance Win32_VideoController | Select-Object -ExpandProperty Name
            $mobo = Get-CimInstance Win32_BaseBoard
            $bios = Get-CimInstance Win32_BIOS
            
            $uptime = (Get-Date) - $os.LastBootUpTime
            $uptimeStr = (Get-Translation 'Uptime_Format') -f $uptime.Days, $uptime.Hours, $uptime.Minutes
            
            Write-Host "`n [ System Details ]" -ForegroundColor $script:Theme.Section
            Write-Host "   Hostname     : $env:COMPUTERNAME"
            Write-Host "   OS           : $($os.Caption) ($($os.OSArchitecture))"
            Write-Host "   OS Build     : $($os.Version)"
            Write-Host "   System Uptime: $uptimeStr"
            Write-Host "`n [ Hardware ]" -ForegroundColor $script:Theme.Section
            Write-Host "   Motherboard  : $($mobo.Manufacturer) $($mobo.Product)"
            Write-Host "   Serial Number: $($bios.SerialNumber)"
            Write-Host "   CPU          : $($cpu.Name.Trim())"
            Write-Host "   GPU          : $($gpu -join ' | ')"
            Write-Host "   RAM          : $([math]::Round($system.TotalPhysicalMemory / 1GB, 2)) GB Total"
            
            Write-Host "`n [ Storage (Local Drives) ]" -ForegroundColor $script:Theme.Section
            Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | ForEach-Object { 
                $total = [math]::Round($_.Size / 1GB, 2)
                $free = [math]::Round($_.FreeSpace / 1GB, 2)
                $usedPct = [math]::Round((($total - $free) / $total) * 100, 1)
                Write-Host "   $($_.DeviceID)\          : $total GB Total | $free GB Free | Used: $usedPct%" 
            }

            Write-Host "`n [ Battery Health ]" -ForegroundColor $script:Theme.Section
            try {
                $batteries = Get-CimInstance -ClassName Win32_Battery -ErrorAction SilentlyContinue
                if ($batteries) {
                    $reportPath = "$env:TEMP\battery-report-sysinfo.html"
                    powercfg /batteryreport /output $reportPath > $null
                    
                    foreach ($b in $batteries) {
                        Write-Host "   Name         : $($b.Name)"
                        Write-Host "   Chemistry    : $($b.Chemistry)"
                        Write-Host "   Status       : $($b.Status)"
                        
                        if (Test-Path $reportPath) {
                            $htmlContent = Get-Content -Path $reportPath -Raw
                            $designCapMatch = [regex]::Match($htmlContent, 'DESIGN CAPACITY.*?>\s*([\d,.]+)\s*mWh')
                            $fullCapMatch = [regex]::Match($htmlContent, 'FULL CHARGE CAPACITY.*?>\s*([\d,.]+)\s*mWh')
                            
                            if ($designCapMatch.Success -and $fullCapMatch.Success) {
                                $designCapVal = $designCapMatch.Groups[1].Value -replace '[.,\s]'
                                $fullCapVal = $fullCapMatch.Groups[1].Value -replace '[.,\s]'
                                $designCap = [double]$designCapVal
                                $fullCap = [double]$fullCapVal
                                
                                if ($designCap -gt 0) {
                                    $healthPct = [math]::Round(($fullCap / $designCap) * 100, 1)
                                    $blockFull = [char]0x2588
                                    $blockLight = [char]0x2591
                                    $filled = [math]::Min(10, [math]::Max(0, [int][math]::Round($healthPct / 10)))
                                    $empty = 10 - $filled
                                    $bar = ([string]$blockFull * $filled) + ([string]$blockLight * $empty)
                                    
                                    $color = "Green"
                                    if ($healthPct -lt 50.0) { $color = "Red" }
                                    elseif ($healthPct -lt 80.0) { $color = "Yellow" }
                                    
                                    Write-Host "   Health       : [" -NoNewline
                                    Write-Host $bar -NoNewline -ForegroundColor $color
                                    Write-Host "] $healthPct%"
                                    Write-Host "   Capacity     : $fullCap mWh / $designCap mWh"
                                }
                            }
                        }
                    }
                    Remove-Item $reportPath -Force -ErrorAction SilentlyContinue
                }
                else {
                    Write-Host "   No battery detected on this system (Desktop/Virtual Machine)." -ForegroundColor $script:Theme.Warning
                }
            }
            catch {
                Write-Host "   Unable to retrieve battery details." -ForegroundColor $script:Theme.Error
            }

            Write-Host "`n [ WinSAT Performance Scores ]" -ForegroundColor $script:Theme.Section
            try {
                $winsat = Get-CimInstance Win32_WinSAT -ErrorAction SilentlyContinue
                if ($winsat) {
                    $blockFull = [char]0x2588
                    $blockLight = [char]0x2591
                    $scores = @(
                        @{ Name = "Processor (CPU) "; Score = $winsat.CPUScore }
                        @{ Name = "Memory (RAM)    "; Score = $winsat.MemoryScore }
                        @{ Name = "Graphics (GPU)  "; Score = $winsat.GraphicsScore }
                        @{ Name = "Gaming Graphics "; Score = $winsat.D3DScore }
                        @{ Name = "Primary Disk    "; Score = $winsat.DiskScore }
                    )
                    
                    foreach ($s in $scores) {
                        $val = $s.Score
                        $filled = [math]::Min(10, [math]::Max(0, [int][math]::Round($val)))
                        $empty = 10 - $filled
                        $bar = ([string]$blockFull * $filled) + ([string]$blockLight * $empty)
                        
                        $color = "Green"
                        if ($val -lt 4.0) { $color = "Red" }
                        elseif ($val -lt 7.0) { $color = "Yellow" }
                        
                        Write-Host "   $($s.Name) : [" -NoNewline
                        Write-Host $bar -NoNewline -ForegroundColor $color
                        Write-Host "] $val"
                    }
                    
                    Write-Host "   ---------------------------------------"
                    $baseFilled = [math]::Min(10, [math]::Max(0, [int][math]::Round($winsat.WinSPRLevel)))
                    $baseEmpty = 10 - $baseFilled
                    $baseBar = ([string]$blockFull * $baseFilled) + ([string]$blockLight * $baseEmpty)
                    
                    $baseColor = "Green"
                    if ($winsat.WinSPRLevel -lt 4.0) { $baseColor = "Red" }
                    elseif ($winsat.WinSPRLevel -lt 7.0) { $baseColor = "Yellow" }
                    
                    Write-Host "   Base/Overall Score : [" -NoNewline
                    Write-Host $baseBar -NoNewline -ForegroundColor $baseColor
                    Write-Host "] $($winsat.WinSPRLevel) (Max 9.9)"
                }
                else {
                    Write-Host "   WinSAT assessment data not found." -ForegroundColor $script:Theme.Warning
                    Write-Host "   To generate scores, run 'winsat formal' in an Administrator command prompt." -ForegroundColor $script:Theme.Info
                }
            }
            catch {
                Write-Host "   Unable to retrieve WinSAT scores." -ForegroundColor $script:Theme.Error
            }
        }
        catch { Write-CustomError "Failed to load some system info." }
        
        Write-Host "`n [1] $(Get-Translation 'SysInfo_Option1')"
        Write-Host " [2] $(Get-Translation 'SysInfo_Option2')"
        Write-Host " [3] $(Get-Translation 'SysInfo_Option3')"
        Write-Host " [4] $(Get-Translation 'SysInfo_Option4')"
        Write-Host ""
        
        $c = Read-Host " $(Get-Translation 'SelectOption')"
        if ($c -eq "1") {
            Export-PCAuditReport
        }
        elseif ($c -eq "2") {
            Get-BatteryHealth
        }
        elseif ($c -eq "3") {
            Get-WindowsLicenseStatus
        }
        elseif ($c -eq "4") {
            return
        }
        else {
            Write-CustomWarning (Get-Translation 'Invalid_Option')
            Start-Sleep -Seconds 1
        }
    } while ($true)
}

function Remove-PathItemsSafely {
    param([string[]]$Targets)
    $freed = 0
    foreach ($p in $Targets) {
        $resolved = @()
        try {
            $resolved = Resolve-Path -Path $p -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Path
        }
        catch { Write-Debug $_.Exception.Message }
        if (-not $resolved -and (Test-Path -Path $p)) {
            $resolved = , $p
        }
        foreach ($rp in $resolved) {
            if (Test-Path -Path $rp) {
                $items = Get-ChildItem -Path $rp -Recurse -Force -ErrorAction SilentlyContinue
                if ($items) {
                    foreach ($item in $items) {
                        if (-not $item.PSIsContainer) {
                            try {
                                $len = $item.Length
                                $item | Remove-Item -Force -ErrorAction Stop
                                $freed += $len
                            }
                            catch {}
                        }
                    }
                    foreach ($item in $items) {
                        if ($item.PSIsContainer) {
                            try {
                                $item | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
                            }
                            catch {}
                        }
                    }
                }
            }
        }
    }
    return $freed
}

function Clear-JunkFile {
    Write-Title (Get-Translation 'Clean_Title')
    if (-not (Request-Confirm (Get-Translation 'Clean_Confirm'))) { return }
    $cDriveBefore = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"
    $freeBeforeMB = [math]::Round($cDriveBefore.FreeSpace / 1MB, 2)
    $targets = @(
        "$env:TEMP\*",
        "$env:SystemRoot\Temp\*",
        "$env:SystemRoot\Prefetch\*",
        "$env:SystemRoot\SoftwareDistribution\Download\*",
        "$env:SystemRoot\SoftwareDistribution\DeliveryOptimization\Cache\*",
        "$env:LOCALAPPDATA\CrashDumps\*",
        "$env:ProgramData\Microsoft\Windows\WER\ReportArchive\*",
        "$env:ProgramData\Microsoft\Windows\WER\ReportQueue\*",
        "$env:SystemRoot\Logs\CBS\*.log",
        "$env:LOCALAPPDATA\D3DSCache\*",
        "$env:LOCALAPPDATA\NVIDIA\DXCache\*",
        "$env:LOCALAPPDATA\NVIDIA\GLCache\*",
        "$env:LOCALAPPDATA\AMD\DxCache\*",
        "$env:LOCALAPPDATA\AMD\GLCache\*",
        "$env:LOCALAPPDATA\Intel\ShaderCache\*"
    )
    $totalFreed = Remove-PathItemsSafely -Targets $targets
    $cDriveAfter = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"
    $freeAfterMB = [math]::Round($cDriveAfter.FreeSpace / 1MB, 2)
    Write-Host "`n $(Get-Translation 'Drive_Space')" -ForegroundColor Cyan
    Write-Host ("   {0,-7} : $freeBeforeMB $(Get-Translation 'Stats_Free')" -f (Get-Translation 'Stats_Before'))
    Write-Host ("   {0,-7} : $freeAfterMB $(Get-Translation 'Stats_Free')" -f (Get-Translation 'Stats_After'))
    Write-Success ((Get-Translation 'Junk_Cleared') -f [math]::Round($totalFreed / 1MB, 2))
    Read-Host "`n $(Get-Translation 'PressAnyKey')"
}

function Clear-RecycleBin-Menu { 
    if (-not (Request-Confirm (Get-Translation 'Recycle_Confirm'))) { return }
    try { 
        $items = (New-Object -ComObject Shell.Application).NameSpace(0x0a).Items()
        $size = 0; if ($items) { foreach ($i in $items) { $size += $i.Size } }
        Clear-RecycleBin -Force -ErrorAction Stop
        Write-Success ((Get-Translation 'Recycle_Success') + " Freed: $([math]::Round($size / 1MB, 2)) MB")
    }
    catch { 
        Write-Info (Get-Translation 'Recycle_Empty') 
    }
    Read-Host "`n $(Get-Translation 'PressAnyKey')" 
}
function Open-DiskCleanup { if (Request-Confirm (Get-Translation 'Disk_Confirm')) { cleanmgr.exe /LOWDISK } }

function Show-AdvancedUninstaller {
    Write-Title (Get-Translation 'Uninstall_Title'); Write-Info (Get-Translation 'Uninstall_Search')
    $paths = @(
        'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*',
        'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*',
        'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*'
    )
    $programs = foreach ($p in $paths) { Get-ItemProperty -Path $p -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -and $_.UninstallString } }
    $programs = @($programs | Sort-Object DisplayName -Unique)
    $search = Read-Host " $(Get-Translation 'Uninstall_Prompt')"
    if ($search) {
        $found = @($programs | Where-Object { $_.DisplayName -like "*$search*" })
        if ($found.Count -gt 0) {
            $count = 1
            foreach ($item in $found) { Write-Host " [$count] $($item.DisplayName)"; $count++ }
            $sel = Read-Host " $(Get-Translation 'SelectOption')"
            if ($sel -match '^\d+$' -and [int]$sel -ge 1 -and [int]$sel -le $found.Count) {
                cmd /c $found[[int]$sel - 1].UninstallString
            }
            else {
                Write-CustomWarning (Get-Translation 'Invalid_Option')
            }
        }
        else {
            Write-CustomWarning (Get-Translation 'Uninstall_NotFound')
        }
    }
    Read-Host "`n $(Get-Translation 'PressAnyKey')"
}

function Invoke-NetworkRepair {
    if (-not (Request-Confirm (Get-Translation 'Net_Confirm'))) { return }
    Write-Info (Get-Translation 'Net_Release')
    ipconfig /release > $null
    Write-Info (Get-Translation 'Net_Renew')
    ipconfig /renew > $null
    Write-Info (Get-Translation 'Net_Flush')
    ipconfig /flushdns > $null
    Write-Info (Get-Translation 'Net_Winsock')
    netsh winsock reset > $null
    Write-Info (Get-Translation 'Net_TCP')
    netsh int ip reset > $null
    Write-Success (Get-Translation 'Net_Done')
    Read-Host "`n $(Get-Translation 'PressAnyKey')"
}

function Show-PowerMenu {
    do {
        Clear-Host
        Write-Title (Get-Translation 'SubMenu_Power')
        Write-Host "`n [1] $(Get-Translation 'Power_Opt1')"
        Write-Host " [2] $(Get-Translation 'Power_Opt2')"
        Write-Host " [3] $(Get-Translation 'Power_Opt3')"
        Write-Host " [4] $(Get-Translation 'Power_Opt4')"
        Write-Host " [5] $(Get-Translation 'Power_Opt5')`n"
        $c = Read-Host " $(Get-Translation 'SelectOption')"
        if ($c -eq "1") { powercfg /setactive SCHEME_MIN; Write-Success "Power Plan: High Performance" }
        elseif ($c -eq "2") { powercfg /setactive SCHEME_BALANCED; Write-Success "Power Plan: Balanced" }
        elseif ($c -eq "3") { powercfg /setactive SCHEME_MAX; Write-Success "Power Plan: Power Saver" }
        elseif ($c -eq "4") {
            $ultOut = powercfg /duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 2>&1 | Out-String
            if ($ultOut -match '([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})') {
                powercfg /setactive $matches[1]
                Write-Success "Power Plan: Ultimate Performance"
            }
            else {
                Write-CustomWarning "Ultimate Performance is not supported on this device."
            }
        }
        elseif ($c -eq "5") { return }
        else { Write-CustomWarning (Get-Translation 'Invalid_Option') }
        Read-Host "`n $(Get-Translation 'PressAnyKey')"
    } while ($true)
}

function Clear-RAM { 
    if (-not (Request-Confirm (Get-Translation 'RAM_Confirm'))) { return }
    $before = Get-CimInstance Win32_OperatingSystem | Select-Object -ExpandProperty FreePhysicalMemory
    
    $typeLoaded = $null -ne ('M' -as [type])
    
    if (-not $typeLoaded) {
        $code = 'using System; using System.Runtime.InteropServices; public class M { [DllImport("psapi.dll")] public static extern bool EmptyWorkingSet(IntPtr h); public static void C() { foreach(var p in System.Diagnostics.Process.GetProcesses()) try { EmptyWorkingSet(p.Handle); } catch {} } }'
        Add-Type -TypeDefinition $code -ErrorAction SilentlyContinue
    }
    
    [M]::C(); [System.GC]::Collect();
    Start-Sleep -Seconds 1
    $after = Get-CimInstance Win32_OperatingSystem | Select-Object -ExpandProperty FreePhysicalMemory
    $freed = [math]::Round(($after - $before) / 1024, 2)
    if ($freed -lt 0) { $freed = 0 }
    $beforeMB = [math]::Round($before / 1024, 2)
    $afterMB = [math]::Round($after / 1024, 2)
    Write-Host "`n $(Get-Translation 'Memory_Status')" -ForegroundColor Cyan
    Write-Host ("   {0,-7} : $beforeMB $(Get-Translation 'Stats_Free')" -f (Get-Translation 'Stats_Before'))
    Write-Host ("   {0,-7} : $afterMB $(Get-Translation 'Stats_Free')" -f (Get-Translation 'Stats_After'))
    Write-Success ((Get-Translation 'RAM_Optimized') -f $freed)
    Read-Host "`n $(Get-Translation 'PressAnyKey')"
}

function Invoke-Defragment { if (-not (Request-Confirm (Get-Translation 'Defrag_Confirm'))) { return }; Optimize-Volume -DriveLetter C -Verbose; Read-Host "`n $(Get-Translation 'PressAnyKey')" }
function Show-SystemHealthMenu { 
    if (-not (Request-Confirm (Get-Translation 'Health_Confirm'))) { return }
    Write-Host "`n [1/3] $(Get-Translation 'Health_SFC')" -ForegroundColor Cyan; sfc /scannow
    Write-Host "`n [2/3] $(Get-Translation 'Health_DISM')" -ForegroundColor Cyan; dism /online /cleanup-image /restorehealth
    Write-Host "`n [3/3] $(Get-Translation 'Health_CHKDSK')" -ForegroundColor Cyan; chkdsk C: /scan
    Read-Host "`n $(Get-Translation 'PressAnyKey')" 
}

function Show-UpdateDriverMenu {
    Write-Host ""
    Write-Title (Get-Translation 'SubMenu_Update')
    Write-Host "`n [1] Winget Update All`n [2] Backup Drivers`n [3] Back"
    $c = Read-Host " $(Get-Translation 'SelectOption')"
    if ($c -eq "1") {
        Write-Info (Get-Translation 'Process_Cancel')
        winget upgrade --all --accept-package-agreements --accept-source-agreements --silent
    }
    elseif ($c -eq "2") {
        Write-Info (Get-Translation 'Process_Cancel')
        $dest = "C:\DriversBackup"; if (!(Test-Path -Path $dest)) { New-Item -Path $dest -ItemType Directory }; Export-WindowsDriver -Online -Destination $dest; Write-Success "$(Get-Translation 'Update_Backup') $dest"
    }
    elseif ($c -eq "3") { return } else { Write-CustomWarning (Get-Translation 'Invalid_Option') }
    Read-Host "`n $(Get-Translation 'PressAnyKey')"
}

function Show-DNSMenu { 
    Write-Host ""
    Write-Title (Get-Translation 'Menu_Option25')
    Write-Host (Get-Translation 'DNS_Menu_Text')
    $c = Read-Host " $(Get-Translation 'SelectOption')"
    
    if ($c -eq "6") { return }
    
    $adapters = @(Get-NetAdapter | Where-Object { $_.Status -eq "Up" -and $_.Virtual -eq $false })
    if ($adapters.Count -eq 0 -and $c -match "^[1-5]$") { Write-CustomError (Get-Translation 'DNS_NoAdapter') }
    elseif ($c -eq "1") { foreach ($adapter in $adapters) { Set-DnsClientServerAddress -InterfaceIndex $adapter.ifIndex -ServerAddresses ("1.1.1.1", "1.0.0.1") }; Write-Success "DNS: Cloudflare (1.1.1.1)" }
    elseif ($c -eq "2") { foreach ($adapter in $adapters) { Set-DnsClientServerAddress -InterfaceIndex $adapter.ifIndex -ServerAddresses ("8.8.8.8", "8.8.4.4") }; Write-Success "DNS: Google (8.8.8.8)" }
    elseif ($c -eq "3") { foreach ($adapter in $adapters) { Set-DnsClientServerAddress -InterfaceIndex $adapter.ifIndex -ServerAddresses ("9.9.9.9", "149.112.112.112") }; Write-Success "DNS: Quad9 (9.9.9.9)" }
    elseif ($c -eq "4") { foreach ($adapter in $adapters) { Set-DnsClientServerAddress -InterfaceIndex $adapter.ifIndex -ServerAddresses ("94.140.14.14", "94.140.15.15") }; Write-Success "DNS: AdGuard (94.140.14.14)" }
    elseif ($c -eq "5") { foreach ($adapter in $adapters) { Set-DnsClientServerAddress -InterfaceIndex $adapter.ifIndex -ResetServerAddresses }; Write-Success "DNS: Default (DHCP)" }
    else { Write-CustomWarning (Get-Translation 'DNS_Invalid') }
    Read-Host "`n $(Get-Translation 'PressAnyKey')"
}

function Invoke-WifiGrabber {
    netsh wlan show profiles | Select-String "All User Profile|Profil Pengguna Semua" | ForEach-Object {
        $n = ($_.ToString() -split ':', 2)[1].Trim(); $r = netsh wlan show profile name="$n" key=clear;
        $p = $r | Select-String "Key Content|Konten Kunci"; if ($p) { Write-Host " SSID: $n -> Pass: $(($p.ToString() -split ':', 2)[1].Trim())" -ForegroundColor Yellow }
    }; Read-Host "`n $(Get-Translation 'PressAnyKey')"
}

function Invoke-VisualPerf { if (-not (Request-Confirm (Get-Translation 'Visual_Confirm'))) { return }; Set-ItemProperty -Path "HKCU:\Control Panel\Desktop" -Name "MenuShowDelay" -Value 0; Write-Success (Get-Translation 'Visual_Success'); Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue }

function Invoke-OptimizeApps {
    Write-Title (Get-Translation 'WA_Title')
    if (-not (Request-Confirm (Get-Translation 'WA_Confirm'))) { return }
    $freed = 0
    $targets = @(
        @{N = "WA Store"; P = "$env:LOCALAPPDATA\Packages\5319275A.WhatsAppDesktop_cv1g1gvanyjgm\LocalCache" },
        @{N = "WA Legacy"; P = "$env:USERPROFILE\AppData\Local\WhatsApp\cache" },
        @{N = "Discord"; P = "$env:APPDATA\discord\Cache" },
        @{N = "Discord Code"; P = "$env:APPDATA\discord\Code Cache\js" },
        @{N = "Spotify"; P = "$env:LOCALAPPDATA\Spotify\Storage" },
        @{N = "Steam Web"; P = "$env:LOCALAPPDATA\Steam\htmlcache" },
        @{N = "Telegram"; P = "$env:APPDATA\Telegram Desktop\tdata\user_data\cache" }
    )
    foreach ($t in $targets) {
        if (Test-Path -Path $t.P) {
            try {
                $f = Get-ChildItem -Path $t.P -Recurse -File -Force -ErrorAction SilentlyContinue
                if ($f) {
                    foreach ($file in $f) {
                        try {
                            $file | Remove-Item -Force -ErrorAction Stop
                            $freed += $file.Length
                        }
                        catch {}
                    }
                }
                Write-Info "Optimized: $($t.N)"
            }
            catch { Write-Debug $_.Exception.Message }
        }
    }
    Write-Success "Apps Optimized. Freed: $([math]::Round($freed / 1MB, 2)) MB"; Read-Host "`n $(Get-Translation 'PressAnyKey')"
}

function Clear-EventLogs {
    Write-Title (Get-Translation 'Menu_Option20')
    if (-not (Request-Confirm (Get-Translation 'Event_Confirm'))) { return }
    Write-Host " Clearing Event Logs (Wait a few seconds)..." -ForegroundColor Cyan
    $logPath = "$env:SystemRoot\System32\Winevt\Logs\*"
    $beforeSize = 0; try { $beforeSize = (Get-ChildItem -Path $logPath -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum } catch { Write-Debug $_.Exception.Message }
    
    # Instant Event Log clearing via .NET API for active logs
    $logs = Get-WinEvent -ListLog * -ErrorAction SilentlyContinue | Where-Object { $_.RecordCount -gt 0 }
    foreach ($log in $logs) {
        try {
            [System.Diagnostics.Eventing.Reader.EventLogSession]::GlobalSession.ClearLog($log.LogName)
        }
        catch { Write-Debug $_.Exception.Message }
    }
    
    $afterSize = 0; try { $afterSize = (Get-ChildItem -Path $logPath -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum } catch { Write-Debug $_.Exception.Message }
    $freed = $beforeSize - $afterSize; if ($freed -lt 0) { $freed = 0 }
    Write-Success ((Get-Translation 'Event_Done') + " Freed: $([math]::Round($freed / 1MB, 2)) MB")
    Read-Host "`n $(Get-Translation 'PressAnyKey')"
}

function Get-WindowsLicenseStatus {
    Write-Title (Get-Translation 'Maint_License_Title')
    Write-Host ""
    try {
        $wmi = Get-CimInstance SoftwareLicensingProduct -Filter "PartialProductKey IS NOT NULL" | Select-Object -First 1
        $statusMap = @{
            0 = "Unlicensed"
            1 = "Licensed (Activated)"
            2 = "OOBGrace"
            3 = "OOTGrace"
            4 = "NonGenuineGrace"
            5 = "Notification"
            6 = "ExtendedGrace"
        }
        $statusStr = if ($wmi -and $statusMap.ContainsKey($wmi.LicenseStatus)) { $statusMap[[int]$wmi.LicenseStatus] } else { "Unknown" }
        
        Write-Host " [ License Information ]" -ForegroundColor $script:Theme.Section
        Write-Host "   Description      : $($wmi.Description)"
        Write-Host "   License Status   : $statusStr"
        if ($wmi.LicenseStatus -eq 1) {
            Write-Success "Windows is fully activated."
        }
        else {
            Write-CustomWarning "Windows is not activated or is in grace period."
        }
        
        Write-Host "`n [ Activation Check via slmgr ]" -ForegroundColor $script:Theme.Section
        Write-Info "Running slmgr.vbs /dli to verify..."
        $slmgrOut = cscript //nologo $env:SystemRoot\System32\slmgr.vbs /dli
        if ($slmgrOut) {
            $slmgrOut | ForEach-Object { Write-Host "   $_" }
        }
    }
    catch {
        Write-CustomError "Failed to retrieve license details."
    }
    Read-Host "`n $(Get-Translation 'PressAnyKey')"
}

function Export-PCAuditReport {
    Write-Title (Get-Translation 'Maint_Audit_Title')
    Write-Info (Get-Translation 'Maint_Audit_Exporting')
    
    try {
        $computerName = $env:COMPUTERNAME
        $userName = $env:USERNAME
        
        $os = Get-CimInstance Win32_OperatingSystem
        $osName = $os.Caption
        $osVer = $os.Version
        $osArch = $os.OSArchitecture
        $installDate = $os.InstallDate.ToString("yyyy-MM-dd HH:mm:ss")
        $lastBoot = $os.LastBootUpTime.ToString("yyyy-MM-dd HH:mm:ss")
        $uptime = (Get-Date) - $os.LastBootUpTime
        $uptimeStr = "$($uptime.Days)d $($uptime.Hours)h $($uptime.Minutes)m"

        $mobo = Get-CimInstance Win32_BaseBoard
        $bios = Get-CimInstance Win32_BIOS
        $cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
        $system = Get-CimInstance Win32_ComputerSystem
        $gpu = Get-CimInstance Win32_VideoController | Select-Object -ExpandProperty Name
        
        $ramTotal = [math]::Round($system.TotalPhysicalMemory / 1GB, 2)
        $ramChips = Get-CimInstance Win32_PhysicalMemory
        $ramDetails = ""
        foreach ($chip in $ramChips) {
            $cap = [math]::Round($chip.Capacity / 1GB, 2)
            $ramDetails += "Slot: $($chip.DeviceLocator) | Speed: $($chip.Speed) MHz | Capacity: $cap GB<br>"
        }

        $disks = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"
        $diskRows = ""
        foreach ($d in $disks) {
            $total = [math]::Round($d.Size / 1GB, 2)
            $free = [math]::Round($d.FreeSpace / 1GB, 2)
            $used = [math]::Round($total - $free, 2)
            $usedPct = [math]::Round(($used / $total) * 100, 1)
            $diskRows += "<tr><td>$($d.DeviceID)</td><td>$total GB</td><td>$free GB</td><td>$used GB ($usedPct%)</td></tr>"
        }

        $adapters = Get-NetAdapter | Where-Object { $_.Status -eq "Up" }
        $netRows = ""
        foreach ($a in $adapters) {
            $ips = Get-NetIPAddress -InterfaceIndex $a.ifIndex | Where-Object { $_.AddressFamily -eq 'IPv4' } | Select-Object -ExpandProperty IPAddress
            $ipStr = $ips -join ", "
            $netRows += "<tr><td>$($a.Name)</td><td>$($a.MacAddress)</td><td>$ipStr</td><td>$($a.LinkSpeed)</td></tr>"
        }

        $userAccounts = Get-CimInstance Win32_UserAccount -Filter "LocalAccount=True" -ErrorAction SilentlyContinue
        $adminMembers = @()
        try {
            $adminGroup = Get-CimInstance Win32_Group -Filter "SID = 'S-1-5-32-544'" -ErrorAction SilentlyContinue
            if ($adminGroup) {
                $adminMembers = Get-CimInstance Win32_GroupUser -ErrorAction SilentlyContinue | 
                Where-Object { $_.GroupComponent.Name -eq $adminGroup.Name } | 
                ForEach-Object { $_.PartComponent.Name }
            }
        }
        catch { Write-Debug $_.Exception.Message }

        $userRows = ""
        if ($userAccounts) {
            foreach ($u in $userAccounts) {
                $status = if ($u.Disabled) { "Disabled" } else { "Enabled" }
                $statusColor = if ($u.Disabled) { "#ef4444" } else { "#10b981" }
                $fullName = if ($u.FullName) { $u.FullName } else { "-" }
                $description = if ($u.Description) { $u.Description } else { "-" }
                
                # Check if user is administrator
                $isAdmin = $adminMembers -contains $u.Name
                $roleText = if ($isAdmin) { "Administrator" } else { "Standard" }
                $roleColor = if ($isAdmin) { "#ec4899" } else { "#9ca3af" }
                
                $userRows += "<tr><td>$($u.Name)</td><td>$fullName</td><td><span style='color:$statusColor;font-weight:600;'>$status</span></td><td><span style='color:$roleColor;font-weight:600;'>$roleText</span></td><td>$description</td></tr>"
            }
        }
        else {
            $userRows = "<tr><td colspan='5' style='text-align:center;color:var(--text-secondary);'>No local accounts found</td></tr>"
        }

        $uninstallPaths = @(
            'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*',
            'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*',
            'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*'
        )
        $installedApps = foreach ($p in $uninstallPaths) {
            Get-ItemProperty -Path $p -ErrorAction SilentlyContinue |
            Where-Object { $_.DisplayName } |
            Select-Object DisplayName, DisplayVersion, InstallDate
        }
        $installedApps = @($installedApps | Sort-Object DisplayName -Unique)
        $appRows = ""
        foreach ($app in $installedApps) {
            $encName = [System.Net.WebUtility]::HtmlEncode([string]$app.DisplayName)
            $encVer = [System.Net.WebUtility]::HtmlEncode([string]$app.DisplayVersion)
            $encDate = [System.Net.WebUtility]::HtmlEncode([string]$app.InstallDate)
            $appRows += "<tr><td>$encName</td><td>$encVer</td><td>$encDate</td></tr>"
        }

        $wmiLicense = Get-CimInstance SoftwareLicensingProduct -Filter "PartialProductKey IS NOT NULL" | Select-Object -First 1
        $licStatus = "Unknown"
        if ($wmiLicense) {
            $statusMap = @{ 0 = "Unlicensed"; 1 = "Licensed"; 2 = "OOBGrace"; 3 = "OOTGrace"; 4 = "NonGenuineGrace"; 5 = "Notification"; 6 = "ExtendedGrace" }
            $licStatus = $statusMap[[int]$wmiLicense.LicenseStatus]
        }

        $winsat = Get-CimInstance Win32_WinSAT -ErrorAction SilentlyContinue
        $winsatCard = ""
        if ($winsat) {
            $cpuPct = [int]($winsat.CPUScore * 10)
            $memPct = [int]($winsat.MemoryScore * 10)
            $gpuPct = [int]($winsat.GraphicsScore * 10)
            $d3dPct = [int]($winsat.D3DScore * 10)
            $diskPct = [int]($winsat.DiskScore * 10)
            $basePct = [int]($winsat.WinSPRLevel * 10)
            
            $winsatCard = @"
            <div class="card">
                <h2>Performance Scores (WinSAT)</h2>
                <table class="card-table">
                    <tr>
                        <td class="label">Processor (CPU)</td>
                        <td class="value">
                            <div style="display: flex; align-items: center; justify-content: flex-end; gap: 8px;">
                                <div style="width: 100px; height: 8px; background: rgba(255,255,255,0.1); border-radius: 4px; overflow: hidden;">
                                    <div style="width: $cpuPct%; height: 100%; background: linear-gradient(90deg, #10b981, #34d399);"></div>
                                </div>
                                <span>$($winsat.CPUScore)</span>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td class="label">Memory (RAM)</td>
                        <td class="value">
                            <div style="display: flex; align-items: center; justify-content: flex-end; gap: 8px;">
                                <div style="width: 100px; height: 8px; background: rgba(255,255,255,0.1); border-radius: 4px; overflow: hidden;">
                                    <div style="width: $memPct%; height: 100%; background: linear-gradient(90deg, #10b981, #34d399);"></div>
                                </div>
                                <span>$($winsat.MemoryScore)</span>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td class="label">Graphics (GPU)</td>
                        <td class="value">
                            <div style="display: flex; align-items: center; justify-content: flex-end; gap: 8px;">
                                <div style="width: 100px; height: 8px; background: rgba(255,255,255,0.1); border-radius: 4px; overflow: hidden;">
                                    <div style="width: $gpuPct%; height: 100%; background: linear-gradient(90deg, #10b981, #34d399);"></div>
                                </div>
                                <span>$($winsat.GraphicsScore)</span>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td class="label">Gaming Graphics</td>
                        <td class="value">
                            <div style="display: flex; align-items: center; justify-content: flex-end; gap: 8px;">
                                <div style="width: 100px; height: 8px; background: rgba(255,255,255,0.1); border-radius: 4px; overflow: hidden;">
                                    <div style="width: $d3dPct%; height: 100%; background: linear-gradient(90deg, #10b981, #34d399);"></div>
                                </div>
                                <span>$($winsat.D3DScore)</span>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td class="label">Primary Disk</td>
                        <td class="value">
                            <div style="display: flex; align-items: center; justify-content: flex-end; gap: 8px;">
                                <div style="width: 100px; height: 8px; background: rgba(255,255,255,0.1); border-radius: 4px; overflow: hidden;">
                                    <div style="width: $diskPct%; height: 100%; background: linear-gradient(90deg, #10b981, #34d399);"></div>
                                </div>
                                <span>$($winsat.DiskScore)</span>
                            </div>
                        </td>
                    </tr>
                    <tr style="border-top: 1px solid var(--border-color);">
                        <td class="label" style="color: var(--accent-cyan); font-weight: 600;">Base Score</td>
                        <td class="value">
                            <div style="display: flex; align-items: center; justify-content: flex-end; gap: 8px;">
                                <div style="width: 100px; height: 8px; background: rgba(255,255,255,0.1); border-radius: 4px; overflow: hidden;">
                                    <div style="width: $basePct%; height: 100%; background: linear-gradient(90deg, var(--accent-cyan), var(--accent-pink));"></div>
                                </div>
                                <span style="color: var(--accent-cyan); font-weight: bold;">$($winsat.WinSPRLevel)</span>
                            </div>
                        </td>
                    </tr>
                </table>
            </div>
"@
        }
        else {
            $winsatCard = @"
            <div class="card">
                <h2>Performance Scores (WinSAT)</h2>
                <div style="display: flex; flex-direction: column; align-items: center; justify-content: center; height: 80%; text-align: center; color: var(--text-secondary); padding: 20px;">
                    <p style="margin: 0 0 10px 0; font-size: 0.95rem;">No WinSAT assessment data found.</p>
                    <code style="background: rgba(255,255,255,0.05); padding: 4px 8px; border-radius: 4px; font-size: 0.85rem; border: 1px solid var(--border-color); color: var(--accent-cyan);">winsat formal</code>
                    <p style="font-size: 0.8rem; margin: 10px 0 0 0; color: var(--text-secondary);">Run the command above in an Administrator command prompt to benchmark your PC performance.</p>
                </div>
            </div>
"@
        }

        $html = @"
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PC Audit Report - $computerName</title>
    <style>
        :root {
            --bg-color: #0b0f19;
            --card-bg: rgba(22, 28, 45, 0.7);
            --border-color: rgba(255, 255, 255, 0.08);
            --accent-cyan: #06b6d4;
            --accent-pink: #ec4899;
            --text-main: #f3f4f6;
            --text-secondary: #9ca3af;
        }
        body {
            font-family: 'Segoe UI', -apple-system, BlinkMacSystemFont, Roboto, sans-serif;
            background-color: var(--bg-color);
            color: var(--text-main);
            margin: 0;
            padding: 20px;
            background-image: radial-gradient(circle at 10% 20%, rgba(6, 182, 212, 0.05) 0%, transparent 40%),
                              radial-gradient(circle at 90% 80%, rgba(236, 72, 153, 0.05) 0%, transparent 40%);
            background-attachment: fixed;
        }
        .container {
            max-width: 1100px;
            margin: 0 auto;
        }
        header {
            text-align: center;
            padding: 30px 20px;
            background: var(--card-bg);
            border-radius: 16px;
            border: 1px solid var(--border-color);
            margin-bottom: 25px;
            backdrop-filter: blur(12px);
        }
        h1 {
            margin: 0 0 10px 0;
            font-size: 2.2rem;
            background: linear-gradient(135deg, var(--accent-cyan), var(--accent-pink));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        .meta {
            color: var(--text-secondary);
            font-size: 0.95rem;
        }
        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(340px, 1fr));
            gap: 20px;
            margin-bottom: 25px;
        }
        .card {
            background: var(--card-bg);
            border-radius: 12px;
            padding: 20px;
            border: 1px solid var(--border-color);
            backdrop-filter: blur(8px);
            transition: transform 0.2s;
        }
        .card:hover {
            transform: translateY(-2px);
            border-color: rgba(6, 182, 212, 0.2);
        }
        .card h2 {
            margin-top: 0;
            margin-bottom: 15px;
            font-size: 1.25rem;
            color: var(--accent-cyan);
            border-bottom: 1px solid var(--border-color);
            padding-bottom: 8px;
            display: flex;
            justify-content: space-between;
        }
        .card-table {
            width: 100%;
            border-collapse: collapse;
        }
        .card-table td {
            padding: 8px 0;
            border-bottom: 1px solid rgba(255,255,255,0.03);
            font-size: 0.92rem;
        }
        .card-table td.label {
            color: var(--text-secondary);
            width: 35%;
            font-weight: 500;
        }
        .card-table td.value {
            color: var(--text-main);
            text-align: right;
            word-break: break-word;
        }
        .section-title {
            color: var(--accent-pink);
            font-size: 1.4rem;
            margin: 30px 0 15px 0;
            padding-left: 10px;
            border-left: 4px solid var(--accent-pink);
        }
        table.data-table {
            width: 100%;
            border-collapse: collapse;
            background: var(--card-bg);
            border-radius: 12px;
            overflow: hidden;
            border: 1px solid var(--border-color);
            margin-bottom: 25px;
        }
        table.data-table th, table.data-table td {
            padding: 12px 15px;
            text-align: left;
        }
        table.data-table th {
            background-color: rgba(6, 182, 212, 0.1);
            color: var(--accent-cyan);
            font-size: 0.95rem;
            font-weight: 600;
            border-bottom: 1px solid var(--border-color);
        }
        table.data-table td {
            border-bottom: 1px solid rgba(255,255,255,0.04);
            color: var(--text-main);
            font-size: 0.9rem;
        }
        table.data-table tr:hover td {
            background-color: rgba(255,255,255,0.02);
        }
        .footer {
            text-align: center;
            padding: 30px 0;
            color: var(--text-secondary);
            font-size: 0.85rem;
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>PC AUDIT REPORT</h1>
            <div class="meta">Generated by ncexs PC Maintenance Suite on $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")</div>
        </header>

        <div class="grid">
            <div class="card">
                <h2>System Details</h2>
                <table class="card-table">
                    <tr><td class="label">Host Name</td><td class="value">$computerName</td></tr>
                    <tr><td class="label">User Name</td><td class="value">$userName</td></tr>
                    <tr><td class="label">OS Version</td><td class="value">$osName ($osArch)</td></tr>
                    <tr><td class="label">Build Version</td><td class="value">$osVer</td></tr>
                    <tr><td class="label">Installation Date</td><td class="value">$installDate</td></tr>
                    <tr><td class="label">System Uptime</td><td class="value">$uptimeStr</td></tr>
                    <tr><td class="label">Last Boot Time</td><td class="value">$lastBoot</td></tr>
                </table>
            </div>

            <div class="card">
                <h2>Hardware Specs</h2>
                <table class="card-table">
                    <tr><td class="label">Motherboard</td><td class="value">$($mobo.Manufacturer) $($mobo.Product)</td></tr>
                    <tr><td class="label">Serial Number</td><td class="value">$($bios.SerialNumber)</td></tr>
                    <tr><td class="label">BIOS Version</td><td class="value">$($bios.SMBIOSBIOSVersion)</td></tr>
                    <tr><td class="label">Processor</td><td class="value">$($cpu.Name)</td></tr>
                    <tr><td class="label">Cores / Threads</td><td class="value">$($cpu.NumberOfCores) Cores / $($cpu.NumberOfLogicalProcessors) Threads</td></tr>
                    <tr><td class="label">GPU</td><td class="value">$($gpu -join ' | ')</td></tr>
                    <tr><td class="label">RAM Size</td><td class="value">$ramTotal GB Total</td></tr>
                </table>
            </div>

            <div class="card">
                <h2>System Health & License</h2>
                <table class="card-table">
                    <tr><td class="label">Windows Activation</td><td class="value">$licStatus</td></tr>
                    <tr><td class="label">Windows Model</td><td class="value">$($os.RegisteredUser)</td></tr>
                    <tr><td class="label">Memory Modules</td><td class="value">$ramDetails</td></tr>
                </table>
            </div>
            
            $winsatCard
        </div>

        <div class="section-title">Storage Drives</div>
        <table class="data-table">
            <thead>
                <tr>
                    <th>Drive Letter</th>
                    <th>Total Capacity</th>
                    <th>Free Space</th>
                    <th>Used Space (%)</th>
                </tr>
            </thead>
            <tbody>
                $diskRows
            </tbody>
        </table>

        <div class="section-title">Network Adapters (Active)</div>
        <table class="data-table">
            <thead>
                <tr>
                    <th>Adapter Name</th>
                    <th>MAC Address</th>
                    <th>IP Address (IPv4)</th>
                    <th>Link Speed</th>
                </tr>
            </thead>
            <tbody>
                $netRows
            </tbody>
        </table>

        <div class="section-title">Windows Accounts (Local Users)</div>
        <table class="data-table">
            <thead>
                <tr>
                    <th>Account Name</th>
                    <th>Full Name</th>
                    <th>Status</th>
                    <th>Privilege</th>
                    <th>Description</th>
                </tr>
            </thead>
            <tbody>
                $userRows
            </tbody>
        </table>

        <div class="section-title">Installed Software ($($installedApps.Count) Applications)</div>
        <div style="max-height: 400px; overflow-y: auto; border: 1px solid var(--border-color); border-radius: 12px;">
            <table class="data-table" style="margin-bottom: 0;">
                <thead>
                    <tr>
                        <th>Application Name</th>
                        <th>Version</th>
                        <th>Install Date</th>
                    </tr>
                </thead>
                <tbody>
                    $appRows
                </tbody>
            </table>
        </div>

        <div class="footer">
            Report created automatically via ncexs Toolkit $($script:ToolkitVersion) &copy; $(Get-Date -Format 'yyyy'). All rights reserved.
        </div>
    </div>
</body>
</html>
"@
        
        $destPath = "$env:USERPROFILE\Desktop\Audit_Report_$computerName.html"
        $html | Out-File -FilePath $destPath -Encoding utf8 -Force
        
        Write-Success ((Get-Translation 'Maint_Audit_Success') -f $destPath)
        Start-Process $destPath
    }
    catch {
        Write-CustomError "Failed to generate PC Audit Report: $_"
    }
    Read-Host "`n $(Get-Translation 'PressAnyKey')"
}

function Invoke-OneClickMaintenance {
    Write-Title (Get-Translation 'Maint_Maint_Title')
    if (-not (Request-Confirm (Get-Translation 'Maint_Maint_Confirm'))) { return }
    
    Write-Info (Get-Translation 'Maint_Maint_Junk')
    $targets = @(
        "$env:TEMP\*", 
        "$env:SystemRoot\Temp\*", 
        "$env:SystemRoot\Prefetch\*"
    )
    $totalFreed = 0
    foreach ($p in $targets) {
        $items = Get-ChildItem -Path $p -Recurse -Force -ErrorAction SilentlyContinue
        if ($items) { 
            foreach ($item in $items) {
                if (-not $item.PSIsContainer) {
                    try {
                        $item | Remove-Item -Force -ErrorAction Stop
                        $totalFreed += $item.Length
                    }
                    catch {}
                }
            }
            foreach ($item in $items) {
                if ($item.PSIsContainer) {
                    try {
                        $item | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
                    }
                    catch {}
                }
            }
        }
    }
    $freedMB = [math]::Round($totalFreed / 1MB, 2)
    Write-Success ((Get-Translation 'Junk_Cleared') -f $freedMB)

    Write-Info (Get-Translation 'Maint_Maint_DNS')
    ipconfig /flushdns > $null
    Write-Success "DNS Cache flushed."

    Write-Info (Get-Translation 'Maint_Maint_SFC')
    sfc /scannow
    Write-Success "System File Checker scan completed."

    Write-Info (Get-Translation 'Maint_Maint_DISM')
    dism /online /cleanup-image /restorehealth
    Write-Success "DISM Image repair completed."

    Write-Success (Get-Translation 'Maint_Maint_Done')
    Read-Host "`n $(Get-Translation 'PressAnyKey')"
}

function Get-BatteryHealth {
    Write-Title (Get-Translation 'Maint_Battery_Title')
    Write-Host ""
    try {
        $batteries = Get-CimInstance -ClassName Win32_Battery
        if (-not $batteries) {
            Write-CustomWarning (Get-Translation 'Maint_Battery_Desktop')
        }
        else {
            $reportPath = "$env:TEMP\battery-report.html"
            powercfg /batteryreport /output $reportPath > $null
            
            foreach ($b in $batteries) {
                $name = $b.Name
                $status = $b.Status
                $chem = $b.Chemistry
                
                Write-Host " [ Battery details: $name ]" -ForegroundColor $script:Theme.Section
                Write-Host "   Chemistry        : $chem"
                Write-Host "   Status           : $status"
                
                if (Test-Path $reportPath) {
                    $htmlContent = Get-Content -Path $reportPath -Raw
                    $designCapMatch = [regex]::Match($htmlContent, 'DESIGN CAPACITY.*?>\s*([\d,.]+)\s*mWh')
                    $fullCapMatch = [regex]::Match($htmlContent, 'FULL CHARGE CAPACITY.*?>\s*([\d,.]+)\s*mWh')
                    
                    if ($designCapMatch.Success -and $fullCapMatch.Success) {
                        $designCapVal = $designCapMatch.Groups[1].Value -replace '[.,\s]'
                        $fullCapVal = $fullCapMatch.Groups[1].Value -replace '[.,\s]'
                        
                        $designCap = [double]$designCapVal
                        $fullCap = [double]$fullCapVal
                        
                        if ($designCap -gt 0) {
                            $healthPct = [math]::Round(($fullCap / $designCap) * 100, 1)
                            Write-Success ((Get-Translation 'Maint_Battery_Wear') -f $healthPct, $designCap, $fullCap)
                        }
                    }
                    else {
                        Write-Info "Report generated. Details can be viewed in the battery report file."
                    }
                }
            }
            
            if (Request-Confirm "Open full battery report HTML?") {
                Start-Process $reportPath
            }
        }
    }
    catch {
        Write-CustomError "Failed to retrieve battery details: $_"
    }
    Read-Host "`n $(Get-Translation 'PressAnyKey')"
}

function Set-RemoteDesktop {
    do {
        Clear-Host
        Write-Title (Get-Translation 'Maint_RDP_Title')
        Write-Host ""
        
        $rdpReg = Get-ItemProperty -Path "HKLM:\System\CurrentControlSet\Control\Terminal Server" -Name "fDenyTSConnections" -ErrorAction SilentlyContinue
        $rdpStatusVal = $rdpReg.fDenyTSConnections
        
        $statusText = if ($rdpStatusVal -eq 0) { Get-Translation 'Maint_RDP_Enabled' } else { Get-Translation 'Maint_RDP_Disabled' }
        $statusColor = if ($rdpStatusVal -eq 0) { $script:Theme.Success } else { $script:Theme.Error }
        
        Write-Host "   $(Get-Translation 'Maint_RDP_Status') : " -NoNewline
        Write-Host "$statusText" -ForegroundColor $statusColor
        Write-Host ""
        
        Write-Host " [1] Enable Remote Desktop (RDP)"
        Write-Host " [2] Disable Remote Desktop (RDP)"
        Write-Host " [3] Back"
        Write-Host ""
        
        $c = Read-Host " $(Get-Translation 'SelectOption')"
        if ($c -eq "1") {
            if (Request-Confirm (Get-Translation 'Maint_RDP_Enable_Prompt')) {
                Set-ItemProperty -Path "HKLM:\System\CurrentControlSet\Control\Terminal Server" -Name "fDenyTSConnections" -Value 0
                Enable-NetFirewallRule -DisplayGroup "Remote Desktop" -ErrorAction SilentlyContinue
                Write-Success (Get-Translation 'Maint_RDP_Enable_Success')
                Start-Sleep -Seconds 2
            }
        }
        elseif ($c -eq "2") {
            if (Request-Confirm (Get-Translation 'Maint_RDP_Disable_Prompt')) {
                Set-ItemProperty -Path "HKLM:\System\CurrentControlSet\Control\Terminal Server" -Name "fDenyTSConnections" -Value 1
                Disable-NetFirewallRule -DisplayGroup "Remote Desktop" -ErrorAction SilentlyContinue
                Write-Success (Get-Translation 'Maint_RDP_Disable_Success')
                Start-Sleep -Seconds 2
            }
        }
        elseif ($c -eq "3") {
            return
        }
        else {
            Write-CustomWarning (Get-Translation 'Invalid_Option')
            Start-Sleep -Seconds 1
        }
    } while ($true)
}

function Clear-BrowserCache {
    Write-Title (Get-Translation 'Maint_Browser_Title')
    if (-not (Request-Confirm (Get-Translation 'Maint_Browser_Confirm'))) { return }
    
    $freed = 0
    $targets = @(
        @{ N = "Google Chrome"; P = "$env:LOCALAPPDATA\Google\Chrome\User Data\*\Cache" },
        @{ N = "Google Chrome Code"; P = "$env:LOCALAPPDATA\Google\Chrome\User Data\*\Code Cache\js" },
        @{ N = "Microsoft Edge"; P = "$env:LOCALAPPDATA\Microsoft\Edge\User Data\*\Cache" },
        @{ N = "Microsoft Edge Code"; P = "$env:LOCALAPPDATA\Microsoft\Edge\User Data\*\Code Cache\js" },
        @{ N = "Brave Browser"; P = "$env:LOCALAPPDATA\BraveSoftware\Brave-Browser\User Data\*\Cache" },
        @{ N = "Brave Code"; P = "$env:LOCALAPPDATA\BraveSoftware\Brave-Browser\User Data\*\Code Cache\js" },
        @{ N = "Vivaldi"; P = "$env:LOCALAPPDATA\Vivaldi\User Data\*\Cache" },
        @{ N = "Opera / GX"; P = "$env:LOCALAPPDATA\Opera Software\*\Cache" },
        @{ N = "Mozilla Firefox"; P = "$env:LOCALAPPDATA\Mozilla\Firefox\Profiles\*\cache2" }
    )
    
    foreach ($t in $targets) {
        $pPath = $t.P
        $resolvedPaths = @()
        try {
            $resolvedPaths = Resolve-Path -Path $pPath -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Path
        }
        catch { Write-Debug $_.Exception.Message }
        
        if (-not $resolvedPaths -and (Test-Path -Path $pPath)) {
            $resolvedPaths = , $pPath
        }
        
        $clearedAny = $false
        foreach ($rp in $resolvedPaths) {
            if (Test-Path -Path $rp) {
                try {
                    $files = Get-ChildItem -Path $rp -Recurse -File -Force -ErrorAction SilentlyContinue
                    if ($files) {
                        foreach ($file in $files) {
                            try {
                                $file | Remove-Item -Force -ErrorAction Stop
                                $freed += $file.Length
                                $clearedAny = $true
                            }
                            catch {}
                        }
                    }
                }
                catch { Write-Debug $_.Exception.Message }
            }
        }
        if ($clearedAny) {
            Write-Info ((Get-Translation 'Maint_Browser_Cleared') -f $t.N)
        }
    }
    
    Write-Success ((Get-Translation 'Maint_Browser_Success') -f [math]::Round($freed / 1MB, 2))
    Read-Host "`n $(Get-Translation 'PressAnyKey')"
}


function Format-ByteSize {
    param([int64]$Bytes)
    $inv = [System.Globalization.CultureInfo]::InvariantCulture
    if ($Bytes -ge 1GB) { return [string]::Format($inv, "{0:N2} GB", ($Bytes / 1GB)) }
    if ($Bytes -ge 1MB) { return [string]::Format($inv, "{0:N2} MB", ($Bytes / 1MB)) }
    if ($Bytes -ge 1KB) { return [string]::Format($inv, "{0:N2} KB", ($Bytes / 1KB)) }
    return "$Bytes B"
}

function Find-DuplicateFiles {
    param(
        [Parameter(Mandatory = $true)][string]$Path,
        [int64]$MinSizeBytes = 1048576,
        [switch]$Recurse,
        [switch]$ExcludeSystemDirs = $true
    )

    if (-not (Test-Path -Path $Path -PathType Container)) {
        return @()
    }

    $normalizedRoot = (Resolve-Path -Path $Path).Path.TrimEnd('\')
    $protectedPrefixes = @(
        $env:SystemRoot,
        $env:ProgramFiles,
        ${env:ProgramFiles(x86)}
    ) | Where-Object { $_ } | ForEach-Object { $_.TrimEnd('\') + '\' }

    $gciParams = @{
        Path        = $normalizedRoot
        File        = $true
        ErrorAction = 'SilentlyContinue'
    }
    if ($Recurse) { $gciParams['Recurse'] = $true }

    $allFiles = @(Get-ChildItem @gciParams | Where-Object {
        if ($_.Length -le 0 -or $_.Length -lt $MinSizeBytes) { return $false }
        if ($ExcludeSystemDirs) {
            foreach ($prefix in $protectedPrefixes) {
                if ($_.FullName.StartsWith($prefix, [System.StringComparison]::OrdinalIgnoreCase)) {
                    return $false
                }
            }
        }
        return $true
    })

    if ($allFiles.Count -lt 2) { return @() }

    $sizeGroups = @($allFiles | Group-Object -Property Length | Where-Object { $_.Count -gt 1 })
    if ($sizeGroups.Count -eq 0) { return @() }

    $candidates = @($sizeGroups | ForEach-Object { $_.Group })
    Write-Info ((Get-Translation 'Dup_Hashing') -f $candidates.Count)

    $hashed = @()
    foreach ($file in $candidates) {
        try {
            $h = Get-FileHash -Path $file.FullName -Algorithm SHA256 -ErrorAction Stop
            if ($h -and $h.Hash) {
                $hashed += [PSCustomObject]@{
                    Hash          = $h.Hash
                    SizeBytes     = [int64]$file.Length
                    FullName      = $file.FullName
                    LastWriteTime = $file.LastWriteTime
                    CreationTime  = $file.CreationTime
                }
            }
        }
        catch { Write-Debug "Hash skipped for $($file.FullName): $($_.Exception.Message)" }
    }

    $dupGroups = @($hashed | Group-Object -Property Hash | Where-Object { $_.Count -gt 1 } | ForEach-Object {
        $items = @($_.Group | Sort-Object LastWriteTime)
        [PSCustomObject]@{
            Hash        = $_.Name
            SizeBytes   = [int64]$items[0].SizeBytes
            WastedBytes = [int64]($items[0].SizeBytes * ($items.Count - 1))
            Files       = $items
        }
    } | Sort-Object WastedBytes -Descending)

    return $dupGroups
}

function Remove-DuplicateFiles {
    param(
        [Parameter(Mandatory = $true)][array]$Groups,
        [ValidateSet('Oldest', 'Newest')][string]$KeepStrategy = 'Oldest',
        [ValidateSet('RecycleBin', 'Permanent')][string]$Mode = 'RecycleBin'
    )

    $deleted = 0
    $failed = 0
    $freedBytes = [int64]0

    if ($Mode -eq 'RecycleBin') {
        try {
            Add-Type -AssemblyName Microsoft.VisualBasic -ErrorAction SilentlyContinue
        }
        catch { Write-Debug $_.Exception.Message }
    }

    foreach ($group in $Groups) {
        $ordered = if ($KeepStrategy -eq 'Newest') {
            @($group.Files | Sort-Object LastWriteTime -Descending)
        }
        else {
            @($group.Files | Sort-Object LastWriteTime)
        }

        if ($ordered.Count -lt 2) { continue }
        # Never delete index 0 (always keep at least 1 copy per group)
        for ($i = 1; $i -lt $ordered.Count; $i++) {
            $target = $ordered[$i]
            try {
                if ($Mode -eq 'RecycleBin') {
                    [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteFile(
                        $target.FullName,
                        [Microsoft.VisualBasic.FileIO.UIOption]::OnlyErrorDialogs,
                        [Microsoft.VisualBasic.FileIO.RecycleOption]::SendToRecycleBin
                    )
                }
                else {
                    Remove-Item -LiteralPath $target.FullName -Force -ErrorAction Stop
                }
                $deleted++
                $freedBytes += [int64]$target.SizeBytes
            }
            catch {
                $failed++
                Write-Debug "Failed to remove $($target.FullName): $($_.Exception.Message)"
            }
        }
    }

    return [PSCustomObject]@{
        DeletedCount = $deleted
        FailedCount  = $failed
        FreedBytes   = $freedBytes
    }
}

function Show-DuplicateFinderMenu {
    do {
        Clear-Host
        Write-Title (Get-Translation 'Dup_Title')
        Write-Host "`n $(Get-Translation 'Dup_Folder_Prompt')" -ForegroundColor $script:Theme.Section
        Write-Host " [1] $(Get-Translation 'Dup_Folder_1') ($env:USERPROFILE\Downloads)"
        Write-Host " [2] $(Get-Translation 'Dup_Folder_2') ($env:USERPROFILE\Documents)"
        Write-Host " [3] $(Get-Translation 'Dup_Folder_3') ($env:USERPROFILE\Pictures)"
        Write-Host " [4] $(Get-Translation 'Dup_Folder_4') ($env:USERPROFILE\Videos)"
        Write-Host " [5] $(Get-Translation 'Dup_Folder_5') ($env:USERPROFILE\Desktop)"
        Write-Host " [6] $(Get-Translation 'Dup_Folder_6')"
        Write-Host " [7] $(Get-Translation 'Dup_Folder_7')`n"

        $folderChoice = Read-Host " $(Get-Translation 'SelectOption')"
        $scanPath = switch ($folderChoice) {
            "1" { Join-Path $env:USERPROFILE "Downloads" }
            "2" { Join-Path $env:USERPROFILE "Documents" }
            "3" { Join-Path $env:USERPROFILE "Pictures" }
            "4" { Join-Path $env:USERPROFILE "Videos" }
            "5" { Join-Path $env:USERPROFILE "Desktop" }
            "6" { (Read-Host " $(Get-Translation 'Dup_Custom_Prompt')").Trim('"') }
            "7" { return }
            default { $null }
        }

        if (-not $scanPath) {
            Write-CustomWarning (Get-Translation 'Invalid_Option')
            Start-Sleep -Seconds 1
            continue
        }
        if (-not (Test-Path -Path $scanPath -PathType Container)) {
            Write-CustomError (Get-Translation 'Dup_Path_Invalid')
            Read-Host "`n $(Get-Translation 'PressAnyKey')"
            continue
        }

        $includeSub = Request-Confirm (Get-Translation 'Dup_Recurse_Prompt')
        if (-not $includeSub) {
            continue
        }

        Write-Host "`n $(Get-Translation 'Dup_Size_Prompt')" -ForegroundColor $script:Theme.Section
        Write-Host " [1] $(Get-Translation 'Dup_Size_1')"
        Write-Host " [2] $(Get-Translation 'Dup_Size_2')"
        Write-Host " [3] $(Get-Translation 'Dup_Size_3')"
        Write-Host " [4] $(Get-Translation 'Dup_Size_4')"
        $sizeChoice = Read-Host " $(Get-Translation 'SelectOption')"
        $minBytes = switch ($sizeChoice) {
            "1" { 1 }
            "2" { 102400 }
            "4" { 10485760 }
            default { 1048576 }
        }

        Write-Host ""
        Write-Info ((Get-Translation 'Dup_Scanning') -f $scanPath)
        $groups = @(Find-DuplicateFiles -Path $scanPath -MinSizeBytes $minBytes -Recurse:$includeSub)

        if ($groups.Count -eq 0) {
            Write-Success (Get-Translation 'Dup_None')
            Read-Host "`n $(Get-Translation 'PressAnyKey')"
            continue
        }

        $extraCount = 0
        $wastedTotal = [int64]0
        foreach ($g in $groups) {
            $extraCount += ($g.Files.Count - 1)
            $wastedTotal += [int64]$g.WastedBytes
        }

        Write-Host ""
        Write-Success ((Get-Translation 'Dup_Summary') -f $groups.Count, $extraCount, (Format-ByteSize $wastedTotal))
        Write-Host ""

        $maxShow = [math]::Min(10, $groups.Count)
        for ($idx = 0; $idx -lt $maxShow; $idx++) {
            $g = $groups[$idx]
            Write-Host ("  Group #{0} - {1} each (wasted: {2})" -f ($idx + 1), (Format-ByteSize $g.SizeBytes), (Format-ByteSize $g.WastedBytes)) -ForegroundColor $script:Theme.Special
            for ($fIdx = 0; $fIdx -lt $g.Files.Count; $fIdx++) {
                $f = $g.Files[$fIdx]
                if ($fIdx -eq 0) {
                    Write-Host ("    {0} {1} ({2})" -f (Get-Translation 'Dup_Keep_Label'), $f.FullName, $f.LastWriteTime.ToString("yyyy-MM-dd HH:mm")) -ForegroundColor $script:Theme.Success
                }
                else {
                    Write-Host ("    {0} {1} ({2})" -f (Get-Translation 'Dup_Dup_Label'), $f.FullName, $f.LastWriteTime.ToString("yyyy-MM-dd HH:mm")) -ForegroundColor $script:Theme.Warning
                }
            }
        }
        if ($groups.Count -gt $maxShow) {
            Write-Info "... and $($groups.Count - $maxShow) more group(s). Export CSV to view all."
        }

        Write-Host "`n $(Get-Translation 'Dup_Action_Prompt')" -ForegroundColor $script:Theme.Section
        Write-Host " [1] $(Get-Translation 'Dup_Action_1')"
        Write-Host " [2] $(Get-Translation 'Dup_Action_2')"
        Write-Host " [3] $(Get-Translation 'Dup_Action_3')"
        Write-Host " [4] $(Get-Translation 'Dup_Action_4')"
        Write-Host " [5] $(Get-Translation 'Dup_Action_5')`n"

        $act = Read-Host " $(Get-Translation 'SelectOption')"
        if ($act -eq "1") {
            if (Request-Confirm ((Get-Translation 'Dup_Confirm_Recycle') -f $extraCount, (Format-ByteSize $wastedTotal))) {
                $res = Remove-DuplicateFiles -Groups $groups -KeepStrategy 'Oldest' -Mode 'RecycleBin'
                Write-Success ((Get-Translation 'Dup_Done') -f $res.DeletedCount, $res.FailedCount, (Format-ByteSize $res.FreedBytes))
            }
        }
        elseif ($act -eq "2") {
            if (Request-Confirm ((Get-Translation 'Dup_Confirm_Recycle') -f $extraCount, (Format-ByteSize $wastedTotal))) {
                $res = Remove-DuplicateFiles -Groups $groups -KeepStrategy 'Newest' -Mode 'RecycleBin'
                Write-Success ((Get-Translation 'Dup_Done') -f $res.DeletedCount, $res.FailedCount, (Format-ByteSize $res.FreedBytes))
            }
        }
        elseif ($act -eq "3") {
            if (Request-Confirm ((Get-Translation 'Dup_Confirm_Perm') -f $extraCount, (Format-ByteSize $wastedTotal))) {
                $res = Remove-DuplicateFiles -Groups $groups -KeepStrategy 'Oldest' -Mode 'Permanent'
                Write-Success ((Get-Translation 'Dup_Done') -f $res.DeletedCount, $res.FailedCount, (Format-ByteSize $res.FreedBytes))
            }
        }
        elseif ($act -eq "4") {
            $csvPath = Join-Path $env:USERPROFILE ("Desktop\Duplicate_Report_{0}.csv" -f (Get-Date -Format "yyyyMMdd_HHmmss"))
            $rows = foreach ($g in $groups) {
                for ($fIdx = 0; $fIdx -lt $g.Files.Count; $fIdx++) {
                    $f = $g.Files[$fIdx]
                    [PSCustomObject]@{
                        SHA256        = $g.Hash
                        Action        = if ($fIdx -eq 0) { "KEEP" } else { "DUPLICATE" }
                        SizeBytes     = $g.SizeBytes
                        LastWriteTime = $f.LastWriteTime.ToString("yyyy-MM-dd HH:mm:ss")
                        FullPath      = $f.FullName
                    }
                }
            }
            $rows | Export-Csv -Path $csvPath -NoTypeInformation -Encoding UTF8
            Write-Success ((Get-Translation 'Dup_Exported') -f $csvPath)
        }
        Read-Host "`n $(Get-Translation 'PressAnyKey')"
    } while ($true)
}


function Get-LiveSystemStatus {
    param([switch]$UseCache)
    if (-not $UseCache -or -not $script:CachedSysInfo) {
        $hostName = $env:COMPUTERNAME
        $ramText = "RAM: N/A"
        $diskText = "C: N/A"
        try {
            $os = Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue
            if ($os -and $os.TotalVisibleMemorySize -gt 0) {
                $freeGB = [math]::Round($os.FreePhysicalMemory / 1MB, 1)
                $freePct = [math]::Round(($os.FreePhysicalMemory / $os.TotalVisibleMemorySize) * 100)
                $ramText = "RAM ${freeGB}GB (${freePct}%)"
            }
        }
        catch {}
        try {
            $cDrive = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'" -ErrorAction SilentlyContinue
            if ($cDrive -and $cDrive.FreeSpace -gt 0) {
                $cFreeGB = [math]::Round($cDrive.FreeSpace / 1GB, 1)
                $diskText = "C: ${cFreeGB}GB"
            }
        }
        catch {}
        $isAdmin = $false
        try {
            $isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")
        }
        catch {}
        $roleBadge = if ($isAdmin) { "ADMIN" } else { "USER" }
        $sep = " $($script:UI.VLine) "
        $script:CachedSysInfo = "$hostName$sep$ramText$sep$diskText$sep$roleBadge"
    }
    $clock = Get-Date -Format "dd MMM yyyy HH:mm:ss"
    $sep = " $($script:UI.VLine) "
    return "$clock$sep$($script:CachedSysInfo)"
}

function Write-StatusBarLine {
    param([string]$Text, [int]$Inner = 82)
    $clipped = Format-MenuCell $Text ([math]::Min($Inner, $Text.Length))
    $sPadL = [math]::Max(0, [math]::Floor(($Inner - $clipped.Length) / 2))
    $sPadR = [math]::Max(0, $Inner - $clipped.Length - $sPadL)
    Write-Host " $($script:UI.VLine)" -NoNewline -ForegroundColor $script:Theme.Border
    Write-Host (" " * $sPadL) -NoNewline
    Write-Host $clipped -NoNewline -ForegroundColor $script:Theme.Info
    Write-Host (" " * $sPadR) -NoNewline
    Write-Host "$($script:UI.VLine)" -ForegroundColor $script:Theme.Border
}

function Format-MenuCell {
    param([string]$Text, [int]$Width)
    if ($Text.Length -gt $Width) {
        return $Text.Substring(0, $Width - 1) + [char]0x2026
    }
    return $Text.PadRight($Width)
}

function Write-MenuRow {
    param(
        [hashtable]$Left,
        [hashtable]$Right
    )
    Write-Host " $($script:UI.VLine) " -NoNewline -ForegroundColor $script:Theme.Border

    if (-not $Left) {
        Write-Host (" " * 39) -NoNewline
    }
    elseif ($Left.Type -eq 'Header') {
        $hdr = "$($script:UI.Bullet) $($Left.Text)"
        Write-Host (Format-MenuCell $hdr 39) -NoNewline -ForegroundColor $script:Theme.Section
    }
    else {
        $numColor = if ($Left.NumColor) { $Left.NumColor } else { $script:Theme.MenuNumber }
        $txtColor = if ($Left.TxtColor) { $Left.TxtColor } else { $script:Theme.MenuText }
        $numStr = ("[{0,-2}] " -f $Left.Key)
        Write-Host $numStr -NoNewline -ForegroundColor $numColor
        Write-Host (Format-MenuCell $Left.Text 34) -NoNewline -ForegroundColor $txtColor
    }

    Write-Host "$($script:UI.VLine) " -NoNewline -ForegroundColor $script:Theme.Border

    if (-not $Right) {
        Write-Host (" " * 40) -NoNewline
    }
    elseif ($Right.Type -eq 'Header') {
        $hdr = "$($script:UI.Bullet) $($Right.Text)"
        Write-Host (Format-MenuCell $hdr 40) -NoNewline -ForegroundColor $script:Theme.Section
    }
    else {
        $numColor = if ($Right.NumColor) { $Right.NumColor } else { $script:Theme.MenuNumber }
        $txtColor = if ($Right.TxtColor) { $Right.TxtColor } else { $script:Theme.MenuText }
        $numStr = ("[{0,-2}] " -f $Right.Key)
        Write-Host $numStr -NoNewline -ForegroundColor $numColor
        Write-Host (Format-MenuCell $Right.Text 35) -NoNewline -ForegroundColor $txtColor
    }

    Write-Host "$($script:UI.VLine)" -ForegroundColor $script:Theme.Border
}

$script:BannerLines = @(
    ' __    __   ______   ________  __    __   ______  '
    '|  \  |  \ /      \ |        \|  \  /  \ /      \ '
    '| $$\ | $$|  $$$$$$\| $$$$$$$$ \$$\/  $$|  $$$$$$\'
    '| $$$\| $$| $$   \$$| $$__      >$$  $$ | $$___\$$'
    '| $$$$\ $$| $$      | $$  \    /  $$$$\  \$$    \ '
    '| $$\$$ $$| $$   __ | $$$$$   |  $$ \$$\ _\$$$$$$\'
    '| $$ \$$$$| $$__/  \| $$_____ | $$  | $$|  \__| $$'
    '| $$  \$$$ \$$    $$| $$     \| $$  | $$ \$$    $$'
    ' \$$   \$$  \$$$$$$  \$$$$$$$$ \$$   \$$  \$$$$$$ '
)

function Write-BannerFrame {
    param([int]$Frame = 0, [int]$Width = 86)
    $lineCount = $script:BannerLines.Count
    $highlightPos = $Frame % ($lineCount + 6)
    for ($i = 0; $i -lt $lineCount; $i++) {
        $dist = [math]::Abs($i - $highlightPos)
        $color = if ($dist -eq 0) { 'White' } elseif ($dist -eq 1) { 'Cyan' } else { 'DarkCyan' }
        Write-Centered $script:BannerLines[$i] $color $Width
    }
}

function Start-BannerAnimation {
    param([int]$StartRow, [int]$StatusRow = -1, [int]$Width = 86)
    try {
        if ([Console]::IsInputRedirected -or [Console]::IsOutputRedirected) { return }
        $origTop = [Console]::CursorTop
        $origLeft = [Console]::CursorLeft
        $origVis = [Console]::CursorVisible
        [Console]::CursorVisible = $false
        $frame = 0
        $lastSec = -1
        try {
            while (-not [Console]::KeyAvailable) {
                [Console]::SetCursorPosition(0, $StartRow)
                Write-BannerFrame -Frame $frame -Width $Width
                $nowSec = (Get-Date).Second
                if ($StatusRow -ge 0 -and $nowSec -ne $lastSec) {
                    $lastSec = $nowSec
                    [Console]::SetCursorPosition(0, $StatusRow)
                    Write-StatusBarLine -Text (Get-LiveSystemStatus -UseCache) -Inner 82
                }
                $frame = ($frame + 1) % 15
                Start-Sleep -Milliseconds 110
            }
        }
        finally {
            [Console]::SetCursorPosition($origLeft, $origTop)
            [Console]::CursorVisible = $origVis
        }
    }
    catch {
        Write-Debug $_.Exception.Message
    }
}

function Show-DiskHealth {
    Clear-Host
    Write-Title (Get-Translation 'DiskHealth_Title')
    Write-Host ""
    try {
        $disks = @(Get-PhysicalDisk -ErrorAction Stop)
        if ($disks.Count -eq 0) {
            Write-CustomWarning (Get-Translation 'DiskHealth_None')
        }
        else {
            foreach ($d in $disks) {
                $sizeGB = [math]::Round($d.Size / 1GB, 1)
                $hColor = switch ($d.HealthStatus) {
                    'Healthy' { $script:Theme.Success }
                    'Warning' { $script:Theme.Warning }
                    default { $script:Theme.Error }
                }
                Write-Host "  $($script:UI.Bullet) $($d.FriendlyName)" -ForegroundColor $script:Theme.Title
                Write-Host "    Type / Bus : $($d.MediaType) / $($d.BusType)  |  Size: $sizeGB GB"
                Write-Host "    Health     : " -NoNewline
                Write-Host "$($d.HealthStatus)" -ForegroundColor $hColor
                try {
                    $rel = $d | Get-StorageReliabilityCounter -ErrorAction SilentlyContinue
                    if ($rel) {
                        $tempStr = if ($rel.Temperature -gt 0) { "$($rel.Temperature) C" } else { "N/A" }
                        $wearStr = if ($null -ne $rel.Wear) { "$($rel.Wear)%" } else { "N/A" }
                        Write-Host "    Temp / Wear: $tempStr  |  Wear: $wearStr" -ForegroundColor $script:Theme.Info
                    }
                }
                catch {}
                Write-Host ""
            }
        }
    }
    catch {
        Write-CustomError "Failed to read disk health: $($_.Exception.Message)"
    }
    Read-Host " $(Get-Translation 'PressAnyKey')"
}

function New-SystemRestorePoint {
    Clear-Host
    Write-Title (Get-Translation 'Restore_Title')
    Write-Host ""
    if (-not (Request-Confirm (Get-Translation 'Restore_Confirm'))) { return }
    try {
        Write-Info (Get-Translation 'Restore_Creating')
        Enable-ComputerRestore -Drive "C:\" -ErrorAction SilentlyContinue
        $desc = "ncexs Toolkit Backup $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
        Checkpoint-Computer -Description $desc -RestorePointType "MODIFY_SETTINGS" -ErrorAction Stop
        Write-Success ((Get-Translation 'Restore_Done') + " ($desc)")
    }
    catch {
        Write-CustomWarning "Could not create restore point: $($_.Exception.Message)"
        Write-Info "Note: Windows limits restore points to once every 24 hours by default."
    }
    Read-Host "`n $(Get-Translation 'PressAnyKey')"
}

function Show-PrivacyTweaksMenu {
    do {
        Clear-Host
        Write-Title (Get-Translation 'Privacy_Title')

        $telPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection"
        $adPath = "HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo"
        $cdmPath = "HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager"

        $telVal = (Get-ItemProperty -Path $telPath -Name "AllowTelemetry" -ErrorAction SilentlyContinue).AllowTelemetry
        $adVal = (Get-ItemProperty -Path $adPath -Name "Enabled" -ErrorAction SilentlyContinue).Enabled
        $cdmVal = (Get-ItemProperty -Path $cdmPath -Name "SubscribedContent-338388Enabled" -ErrorAction SilentlyContinue).'SubscribedContent-338388Enabled'

        $telState = if ($telVal -eq 0) { "OFF (Private)" } else { "DEFAULT" }
        $adState = if ($adVal -eq 0) { "OFF (Private)" } else { "ON / DEFAULT" }
        $cdmState = if ($cdmVal -eq 0) { "OFF (Private)" } else { "ON / DEFAULT" }

        Write-Host "`n  [Current Status]" -ForegroundColor $script:Theme.Section
        Write-Host "    Telemetry        : $telState"
        Write-Host "    Advertising ID   : $adState"
        Write-Host "    Start Menu Tips  : $cdmState"

        Write-Host "`n [1] Disable Telemetry (Minimal/Off)"
        Write-Host " [2] Disable Advertising ID"
        Write-Host " [3] Disable Start Menu Suggestions & Tips"
        Write-Host " [4] Apply All Privacy Tweaks" -ForegroundColor $script:Theme.Highlight
        Write-Host " [5] Restore All to Windows Default"
        Write-Host " [6] Back`n"

        $c = Read-Host " $($script:UI.PromptSym) $(Get-Translation 'SelectOption')"
        try {
            switch ($c) {
                "1" {
                    if (-not (Test-Path $telPath)) { New-Item -Path $telPath -Force | Out-Null }
                    Set-ItemProperty -Path $telPath -Name "AllowTelemetry" -Type DWord -Value 0 -ErrorAction Stop
                    Write-Success "Telemetry set to minimal/off."
                }
                "2" {
                    if (-not (Test-Path $adPath)) { New-Item -Path $adPath -Force | Out-Null }
                    Set-ItemProperty -Path $adPath -Name "Enabled" -Type DWord -Value 0 -ErrorAction Stop
                    Write-Success "Advertising ID disabled."
                }
                "3" {
                    if (-not (Test-Path $cdmPath)) { New-Item -Path $cdmPath -Force | Out-Null }
                    foreach ($name in @('SubscribedContent-338388Enabled', 'SubscribedContent-338389Enabled', 'SystemPaneSuggestionsEnabled', 'SoftLandingEnabled')) {
                        Set-ItemProperty -Path $cdmPath -Name $name -Type DWord -Value 0 -ErrorAction SilentlyContinue
                    }
                    Write-Success "Start Menu suggestions & tips disabled."
                }
                "4" {
                    if (-not (Test-Path $telPath)) { New-Item -Path $telPath -Force | Out-Null }
                    Set-ItemProperty -Path $telPath -Name "AllowTelemetry" -Type DWord -Value 0 -ErrorAction Stop
                    if (-not (Test-Path $adPath)) { New-Item -Path $adPath -Force | Out-Null }
                    Set-ItemProperty -Path $adPath -Name "Enabled" -Type DWord -Value 0 -ErrorAction Stop
                    if (-not (Test-Path $cdmPath)) { New-Item -Path $cdmPath -Force | Out-Null }
                    foreach ($name in @('SubscribedContent-338388Enabled', 'SubscribedContent-338389Enabled', 'SystemPaneSuggestionsEnabled', 'SoftLandingEnabled')) {
                        Set-ItemProperty -Path $cdmPath -Name $name -Type DWord -Value 0 -ErrorAction SilentlyContinue
                    }
                    Write-Success "All privacy tweaks applied."
                }
                "5" {
                    Remove-ItemProperty -Path $telPath -Name "AllowTelemetry" -ErrorAction SilentlyContinue
                    Set-ItemProperty -Path $adPath -Name "Enabled" -Type DWord -Value 1 -ErrorAction SilentlyContinue
                    foreach ($name in @('SubscribedContent-338388Enabled', 'SubscribedContent-338389Enabled', 'SystemPaneSuggestionsEnabled', 'SoftLandingEnabled')) {
                        Set-ItemProperty -Path $cdmPath -Name $name -Type DWord -Value 1 -ErrorAction SilentlyContinue
                    }
                    Write-Success "Restored privacy settings to Windows default."
                }
                "6" { return }
                default { Write-CustomWarning (Get-Translation 'Invalid_Option') }
            }
        }
        catch {
            Write-CustomError "Failed to update setting: $($_.Exception.Message)"
        }
        Start-Sleep -Seconds 1
    } while ($true)
}

function Get-StartupEntries {
    $entries = @()
    $regSpecs = @(
        @{ Scope = 'HKCU'; Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'; DisabledPath = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run-Disabled'; Enabled = $true },
        @{ Scope = 'HKCU'; Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run-Disabled'; DisabledPath = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'; Enabled = $false },
        @{ Scope = 'HKLM'; Path = 'HKLM:\Software\Microsoft\Windows\CurrentVersion\Run'; DisabledPath = 'HKLM:\Software\Microsoft\Windows\CurrentVersion\Run-Disabled'; Enabled = $true },
        @{ Scope = 'HKLM'; Path = 'HKLM:\Software\Microsoft\Windows\CurrentVersion\Run-Disabled'; DisabledPath = 'HKLM:\Software\Microsoft\Windows\CurrentVersion\Run'; Enabled = $false }
    )
    foreach ($spec in $regSpecs) {
        if (Test-Path $spec.Path) {
            $props = Get-ItemProperty -Path $spec.Path -ErrorAction SilentlyContinue
            if ($props) {
                foreach ($p in $props.PSObject.Properties) {
                    if ($p.Name -notmatch '^PS(Path|ParentPath|ChildName|Drive|Provider)$') {
                        $entries += [PSCustomObject]@{
                            Type        = 'Registry'
                            Scope       = $spec.Scope
                            Name        = $p.Name
                            Value       = [string]$p.Value
                            SourcePath  = $spec.Path
                            TargetPath  = $spec.DisabledPath
                            Enabled     = $spec.Enabled
                        }
                    }
                }
            }
        }
    }
    $folders = @(
        @{ Scope = 'UserFolder'; Path = [Environment]::GetFolderPath('Startup') },
        @{ Scope = 'AllFolder'; Path = [Environment]::GetFolderPath('CommonStartup') }
    )
    foreach ($f in $folders) {
        if ($f.Path -and (Test-Path $f.Path)) {
            Get-ChildItem -Path $f.Path -File -ErrorAction SilentlyContinue | ForEach-Object {
                $isDis = $_.Extension -ieq '.disabled'
                $entries += [PSCustomObject]@{
                    Type       = 'Folder'
                    Scope      = $f.Scope
                    Name       = $_.Name
                    Value      = $_.FullName
                    SourcePath = $_.FullName
                    TargetPath = ''
                    Enabled    = (-not $isDis)
                }
            }
        }
    }
    return @($entries)
}

function Show-StartupManager {
    do {
        Clear-Host
        Write-Title (Get-Translation 'Startup_Title')
        Write-Host ""
        $items = @(Get-StartupEntries)
        if ($items.Count -eq 0) {
            Write-CustomWarning (Get-Translation 'Startup_None')
            Read-Host "`n $(Get-Translation 'PressAnyKey')"
            return
        }
        for ($i = 0; $i -lt $items.Count; $i++) {
            $it = $items[$i]
            $state = if ($it.Enabled) { "[ON ]" } else { "[OFF]" }
            $color = if ($it.Enabled) { $script:Theme.Success } else { $script:Theme.Warning }
            Write-Host (" [{0,-2}] " -f ($i + 1)) -NoNewline -ForegroundColor $script:Theme.MenuNumber
            Write-Host "$state " -NoNewline -ForegroundColor $color
            Write-Host ("[{0}] {1}" -f $it.Scope, $it.Name)
        }
        Write-Host "`n Enter number to toggle ON/OFF, or [0] to Back" -ForegroundColor $script:Theme.Info
        $sel = Read-Host " $($script:UI.PromptSym) $(Get-Translation 'SelectOption')"
        if ($sel -eq "0" -or -not $sel) { return }
        if ($sel -match '^\d+$' -and [int]$sel -ge 1 -and [int]$sel -le $items.Count) {
            $it = $items[[int]$sel - 1]
            try {
                if ($it.Type -eq 'Registry') {
                    if (-not (Test-Path $it.TargetPath)) { New-Item -Path $it.TargetPath -Force | Out-Null }
                    Set-ItemProperty -Path $it.TargetPath -Name $it.Name -Value $it.Value -ErrorAction Stop
                    Remove-ItemProperty -Path $it.SourcePath -Name $it.Name -ErrorAction Stop
                }
                else {
                    if ($it.Enabled) {
                        Rename-Item -LiteralPath $it.SourcePath -NewName ($it.Name + '.disabled') -ErrorAction Stop
                    }
                    else {
                        $restored = $it.Name -replace '\.disabled$', ''
                        Rename-Item -LiteralPath $it.SourcePath -NewName $restored -ErrorAction Stop
                    }
                }
                Write-Success "Toggled: $($it.Name)"
            }
            catch {
                Write-CustomError "Failed: $($_.Exception.Message)"
            }
            Start-Sleep -Seconds 1
        }
        else {
            Write-CustomWarning (Get-Translation 'Invalid_Option')
            Start-Sleep -Seconds 1
        }
    } while ($true)
}

function Show-TopProcesses {
    $protected = @('System', 'Idle', 'csrss', 'wininit', 'winlogon', 'lsass', 'services', 'smss', 'svchost', 'explorer')
    do {
        Clear-Host
        Write-Title (Get-Translation 'Process_Title')
        Write-Host ""
        $procs = @(Get-Process -ErrorAction SilentlyContinue | Sort-Object WorkingSet64 -Descending | Select-Object -First 12)
        Write-Host ("  {0,-8} {1,-26} {2,10} {3,10}" -f "PID", "Process Name", "RAM (MB)", "CPU (s)") -ForegroundColor $script:Theme.Section
        Write-Host ("  " + ([string]$script:UI.HLine * 58)) -ForegroundColor $script:Theme.Border
        foreach ($p in $procs) {
            $ramMB = [math]::Round($p.WorkingSet64 / 1MB, 1)
            $cpuSec = if ($null -ne $p.CPU) { [math]::Round($p.CPU, 1) } else { 0 }
            $pName = Format-MenuCell $p.ProcessName 26
            Write-Host ("  {0,-8} {1} {2,10} {3,10}" -f $p.Id, $pName, $ramMB, $cpuSec)
        }
        Write-Host "`n [R] Refresh   [K] End Process by PID   [0] Back`n" -ForegroundColor $script:Theme.Info
        $c = Read-Host " $($script:UI.PromptSym) $(Get-Translation 'SelectOption')"
        if ($c -eq "0") { return }
        elseif ($c -match '^[Kk]$') {
            $pidStr = Read-Host " Enter PID to stop"
            if ($pidStr -match '^\d+$') {
                $target = Get-Process -Id ([int]$pidStr) -ErrorAction SilentlyContinue
                if (-not $target) {
                    Write-CustomWarning "PID $pidStr not found."
                }
                elseif ($protected -contains $target.ProcessName) {
                    Write-CustomError "Protected system process '$($target.ProcessName)' cannot be terminated here."
                }
                elseif (Request-Confirm "Force close '$($target.ProcessName)' (PID $pidStr)?") {
                    try {
                        Stop-Process -Id ([int]$pidStr) -Force -ErrorAction Stop
                        Write-Success "Stopped $($target.ProcessName) (PID $pidStr)."
                    }
                    catch {
                        Write-CustomError "Failed: $($_.Exception.Message)"
                    }
                }
                Start-Sleep -Seconds 1
            }
        }
    } while ($true)
}

function Show-LargeFileFinder {
    do {
        Clear-Host
        Write-Title (Get-Translation 'Large_Title')
        Write-Host "`n $(Get-Translation 'Dup_Folder_Prompt')" -ForegroundColor $script:Theme.Section
        Write-Host " [1] Downloads"
        Write-Host " [2] Documents"
        Write-Host " [3] Pictures"
        Write-Host " [4] Videos"
        Write-Host " [5] Desktop"
        Write-Host " [6] Drive C:\"
        Write-Host " [7] Custom Folder Path"
        Write-Host " [8] Back`n"

        $fc = Read-Host " $($script:UI.PromptSym) $(Get-Translation 'SelectOption')"
        $scanPath = switch ($fc) {
            "1" { Join-Path $env:USERPROFILE "Downloads" }
            "2" { Join-Path $env:USERPROFILE "Documents" }
            "3" { Join-Path $env:USERPROFILE "Pictures" }
            "4" { Join-Path $env:USERPROFILE "Videos" }
            "5" { Join-Path $env:USERPROFILE "Desktop" }
            "6" { "C:\" }
            "7" { (Read-Host " $(Get-Translation 'Dup_Custom_Prompt')").Trim('"') }
            "8" { return }
            default { $null }
        }
        if (-not $scanPath -or -not (Test-Path -Path $scanPath -PathType Container)) {
            Write-CustomWarning (Get-Translation 'Dup_Path_Invalid')
            Start-Sleep -Seconds 1
            continue
        }

        Write-Host "`n Minimum size:" -ForegroundColor $script:Theme.Section
        Write-Host " [1] 50 MB   [2] 100 MB   [3] 500 MB   [4] 1 GB"
        $sc = Read-Host " $($script:UI.PromptSym) $(Get-Translation 'SelectOption')"
        $minBytes = switch ($sc) {
            "1" { 50MB }
            "3" { 500MB }
            "4" { 1GB }
            default { 100MB }
        }

        Write-Info ((Get-Translation 'Dup_Scanning') -f $scanPath)
        $files = @(Get-ChildItem -Path $scanPath -File -Recurse -ErrorAction SilentlyContinue |
            Where-Object { $_.Length -ge $minBytes } |
            Sort-Object Length -Descending |
            Select-Object -First 20)

        if ($files.Count -eq 0) {
            Write-Success (Get-Translation 'Large_None')
            Read-Host "`n $(Get-Translation 'PressAnyKey')"
            continue
        }

        Write-Host ""
        for ($i = 0; $i -lt $files.Count; $i++) {
            $f = $files[$i]
            Write-Host (" [{0,-2}] {1,10}  {2}" -f ($i + 1), (Format-ByteSize $f.Length), $f.FullName)
        }

        Write-Host "`n [M] Move file to Recycle Bin   [O] Open in Explorer   [E] Export CSV   [0] Back`n" -ForegroundColor $script:Theme.Info
        $act = Read-Host " $($script:UI.PromptSym) $(Get-Translation 'SelectOption')"
        if ($act -match '^[Mm]$') {
            $num = Read-Host " Enter file number"
            if ($num -match '^\d+$' -and [int]$num -ge 1 -and [int]$num -le $files.Count) {
                $f = $files[[int]$num - 1]
                if (Request-Confirm "Move '$(Split-Path $f.FullName -Leaf)' ($(Format-ByteSize $f.Length)) to Recycle Bin?") {
                    try {
                        Add-Type -AssemblyName Microsoft.VisualBasic -ErrorAction SilentlyContinue
                        [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteFile(
                            $f.FullName,
                            [Microsoft.VisualBasic.FileIO.UIOption]::OnlyErrorDialogs,
                            [Microsoft.VisualBasic.FileIO.RecycleOption]::SendToRecycleBin
                        )
                        Write-Success "Moved to Recycle Bin."
                    }
                    catch { Write-CustomError "Failed: $($_.Exception.Message)" }
                }
            }
        }
        elseif ($act -match '^[Oo]$') {
            $num = Read-Host " Enter file number"
            if ($num -match '^\d+$' -and [int]$num -ge 1 -and [int]$num -le $files.Count) {
                Start-Process explorer.exe -ArgumentList "/select,`"$($files[[int]$num - 1].FullName)`""
            }
        }
        elseif ($act -match '^[Ee]$') {
            $csvPath = Join-Path $env:USERPROFILE ("Desktop\Large_Files_{0}.csv" -f (Get-Date -Format "yyyyMMdd_HHmmss"))
            $files | Select-Object @{N='Size';E={Format-ByteSize $_.Length}}, Length, LastWriteTime, FullName |
                Export-Csv -Path $csvPath -NoTypeInformation -Encoding UTF8
            Write-Success "Saved: $csvPath"
        }
        Read-Host "`n $(Get-Translation 'PressAnyKey')"
    } while ($true)
}

function Invoke-PingTest {
    Clear-Host
    Write-Title (Get-Translation 'Ping_Title')
    Write-Host ""
    $targets = @()
    try {
        $gw = (Get-NetRoute -DestinationPrefix "0.0.0.0/0" -ErrorAction SilentlyContinue |
            Sort-Object RouteMetric | Select-Object -First 1).NextHop
        if ($gw) { $targets += @{ Name = "Default Gateway"; Host = $gw } }
    }
    catch {}
    $targets += @(
        @{ Name = "Cloudflare DNS"; Host = "1.1.1.1" },
        @{ Name = "Google DNS"; Host = "8.8.8.8" },
        @{ Name = "Quad9 DNS"; Host = "9.9.9.9" }
    )

    Write-Host ("  {0,-18} {1,-16} {2,10} {3,10} {4,10}" -f "Target", "Address", "Avg (ms)", "Loss (%)", "Status") -ForegroundColor $script:Theme.Section
    Write-Host ("  " + ([string]$script:UI.HLine * 68)) -ForegroundColor $script:Theme.Border

    foreach ($t in $targets) {
        try {
            $sent = 4
            $replies = @(Test-Connection -ComputerName $t.Host -Count $sent -ErrorAction SilentlyContinue)
            $recv = $replies.Count
            $loss = [math]::Round((($sent - $recv) / $sent) * 100)
            if ($recv -gt 0) {
                $avg = [math]::Round(($replies | Measure-Object -Property ResponseTime -Average).Average, 1)
                $status = if ($avg -lt 40 -and $loss -eq 0) { "Excellent" } elseif ($avg -lt 100 -and $loss -eq 0) { "Good" } else { "Fair" }
                $color = if ($status -eq "Excellent") { $script:Theme.Success } elseif ($status -eq "Good") { $script:Theme.Title } else { $script:Theme.Warning }
                Write-Host ("  {0,-18} {1,-16} {2,10} {3,10} " -f $t.Name, $t.Host, $avg, $loss) -NoNewline
                Write-Host ("{0,10}" -f $status) -ForegroundColor $color
            }
            else {
                Write-Host ("  {0,-18} {1,-16} {2,10} {3,10} " -f $t.Name, $t.Host, "-", 100) -NoNewline
                Write-Host ("{0,10}" -f "Timeout") -ForegroundColor $script:Theme.Error
            }
        }
        catch {
            Write-Host ("  {0,-18} {1,-16} {2,10} {3,10} " -f $t.Name, $t.Host, "-", 100) -NoNewline
            Write-Host ("{0,10}" -f "Error") -ForegroundColor $script:Theme.Error
        }
    }
    Read-Host "`n $(Get-Translation 'PressAnyKey')"
}


function Show-MainMenu {
    $inner = 82
    $leftW = 40
    $rightW = 41
    $hFull = [string]$script:UI.HLine * $inner
    $hLeft = [string]$script:UI.HLine * $leftW
    $hRight = [string]$script:UI.HLine * $rightW

    $script:BannerStartRow = 0
    try {
        if (-not [Console]::IsOutputRedirected) {
            $script:BannerStartRow = [Console]::CursorTop
        }
    }
    catch {}
    Write-BannerFrame -Frame 0 -Width 86

    Write-Host (" {0}{1}{2}" -f $script:UI.TopLeft, $hFull, $script:UI.TopRight) -ForegroundColor $script:Theme.Border

    $title = "ncexs Toolkit  //  $($script:ToolkitVersion)"
    $padL = [math]::Max(0, [math]::Floor(($inner - $title.Length) / 2))
    $padR = [math]::Max(0, $inner - $title.Length - $padL)
    Write-Host " $($script:UI.VLine)" -NoNewline -ForegroundColor $script:Theme.Border
    Write-Host (" " * $padL) -NoNewline
    Write-Host $title -NoNewline -ForegroundColor $script:Theme.Special
    Write-Host (" " * $padR) -NoNewline
    Write-Host "$($script:UI.VLine)" -ForegroundColor $script:Theme.Border

    $script:StatusStartRow = -1
    try {
        if (-not [Console]::IsOutputRedirected) {
            $script:StatusStartRow = [Console]::CursorTop
        }
    }
    catch {}
    Write-StatusBarLine -Text (Get-LiveSystemStatus) -Inner $inner

    Write-Host (" {0}{1}{2}" -f $script:UI.LeftT, $hFull, $script:UI.RightT) -ForegroundColor $script:Theme.Border

    $fLang = "[L] $(Get-Translation 'Menu_Footer_Lang') ($($script:Language))"
    $fExit = "[29] $(Get-Translation 'Menu_Footer_Exit')"
    $sep = "    $($script:UI.VLine)    "
    $topBarLen = $fLang.Length + $sep.Length + $fExit.Length
    $tPadL = [math]::Max(0, [math]::Floor(($inner - $topBarLen) / 2))
    $tPadR = [math]::Max(0, $inner - $topBarLen - $tPadL)

    Write-Host " $($script:UI.VLine)" -NoNewline -ForegroundColor $script:Theme.Border
    Write-Host (" " * $tPadL) -NoNewline
    Write-Host $fLang -NoNewline -ForegroundColor $script:Theme.Special
    Write-Host $sep -NoNewline -ForegroundColor $script:Theme.Border
    Write-Host $fExit -NoNewline -ForegroundColor $script:Theme.Exit
    Write-Host (" " * $tPadR) -NoNewline
    Write-Host "$($script:UI.VLine)" -ForegroundColor $script:Theme.Border

    Write-Host (" {0}{1}{2}{3}{4}" -f $script:UI.LeftT, $hLeft, $script:UI.TopT, $hRight, $script:UI.RightT) -ForegroundColor $script:Theme.Border

    $leftRows = @(
        @{ Type = 'Header'; Text = (Get-Translation 'Menu_Cat_System') },
        @{ Key = '1'; Text = (Get-Translation 'Menu_Option1') },
        @{ Key = '2'; Text = (Get-Translation 'Menu_Option2') },
        @{ Key = '3'; Text = (Get-Translation 'Menu_Option3') },
        @{ Key = '4'; Text = (Get-Translation 'Menu_Option4') },
        @{ Key = '5'; Text = (Get-Translation 'Menu_Option5') },
        @{ Key = '6'; Text = (Get-Translation 'Menu_Option6') },
        $null,
        @{ Type = 'Header'; Text = (Get-Translation 'Menu_Cat_Optimize') },
        @{ Key = '7'; Text = (Get-Translation 'Menu_Option7') },
        @{ Key = '8'; Text = (Get-Translation 'Menu_Option8') },
        @{ Key = '9'; Text = (Get-Translation 'Menu_Option9') },
        @{ Key = '10'; Text = (Get-Translation 'Menu_Option10') },
        @{ Key = '11'; Text = (Get-Translation 'Menu_Option11') },
        $null,
        @{ Type = 'Header'; Text = (Get-Translation 'Menu_Cat_Apps') },
        @{ Key = '12'; Text = (Get-Translation 'Menu_Option12') },
        @{ Key = '13'; Text = (Get-Translation 'Menu_Option13') },
        @{ Key = '14'; Text = (Get-Translation 'Menu_Option14') }
    )

    $rightRows = @(
        @{ Type = 'Header'; Text = (Get-Translation 'Menu_Cat_Cleanup') },
        @{ Key = '15'; Text = (Get-Translation 'Menu_Option15') },
        @{ Key = '16'; Text = (Get-Translation 'Menu_Option16') },
        @{ Key = '17'; Text = (Get-Translation 'Menu_Option17') },
        @{ Key = '18'; Text = (Get-Translation 'Menu_Option18') },
        $null,
        @{ Type = 'Header'; Text = (Get-Translation 'Menu_Cat_Storage') },
        @{ Key = '19'; Text = (Get-Translation 'Menu_Option19') },
        @{ Key = '20'; Text = (Get-Translation 'Menu_Option20') },
        @{ Key = '21'; Text = (Get-Translation 'Menu_Option21'); NumColor = $script:Theme.Highlight; TxtColor = $script:Theme.Highlight },
        @{ Key = '22'; Text = (Get-Translation 'Menu_Option22'); NumColor = $script:Theme.Highlight; TxtColor = $script:Theme.Highlight },
        @{ Key = '23'; Text = (Get-Translation 'Menu_Option23'); NumColor = $script:Theme.Highlight; TxtColor = $script:Theme.Highlight },
        $null,
        @{ Type = 'Header'; Text = (Get-Translation 'Menu_Cat_Network') },
        @{ Key = '24'; Text = (Get-Translation 'Menu_Option24') },
        @{ Key = '25'; Text = (Get-Translation 'Menu_Option25') },
        @{ Key = '26'; Text = (Get-Translation 'Menu_Option26') },
        @{ Key = '27'; Text = (Get-Translation 'Menu_Option27') },
        @{ Key = '28'; Text = (Get-Translation 'Menu_Option28') }
    )

    $maxRows = [math]::Max($leftRows.Count, $rightRows.Count)
    for ($i = 0; $i -lt $maxRows; $i++) {
        $l = if ($i -lt $leftRows.Count) { $leftRows[$i] } else { $null }
        $r = if ($i -lt $rightRows.Count) { $rightRows[$i] } else { $null }
        Write-MenuRow -Left $l -Right $r
    }

    Write-Host (" {0}{1}{2}{3}{4}" -f $script:UI.BottomLeft, $hLeft, $script:UI.BottomT, $hRight, $script:UI.BottomRight) -ForegroundColor $script:Theme.Border
    Write-Host ""
}

if ($MyInvocation.InvocationName -ne '.') {
    Show-Intro
    Start-Sleep -Seconds 1
    do {
        trap [System.Management.Automation.PipelineStoppedException] {
            Write-Host "`n"
            Write-CustomWarning (Get-Translation 'Process_Aborted')
            Start-Sleep -Seconds 2
            continue
        }
        Clear-Host
        Show-MainMenu
        Write-Host " $($script:UI.PromptSym) $(Get-Translation 'SelectOption'): " -NoNewline -ForegroundColor $script:Theme.Prompt
        Start-BannerAnimation -StartRow $script:BannerStartRow -StatusRow $script:StatusStartRow -Width 86
        $choice = Read-Host
        switch ($choice) {
            "0" { Invoke-CompactOS }; "1" { Show-SystemInfo }; "2" { Show-SystemHealthMenu }
            "3" { Invoke-OneClickMaintenance }; "4" { Show-UpdateDriverMenu }; "5" { Show-DiskHealth }
            "6" { New-SystemRestorePoint }; "7" { Clear-RAM }; "8" { Invoke-Defragment }
            "9" { Show-PowerMenu }; "10" { Invoke-VisualPerf }; "11" { Show-PrivacyTweaksMenu }
            "12" { Show-AdvancedUninstaller }; "13" { Show-StartupManager }; "14" { Show-TopProcesses }
            "15" { Clear-JunkFile }; "16" { Invoke-OptimizeApps }; "17" { Clear-BrowserCache }
            "18" { Clear-RecycleBin-Menu }; "19" { Open-DiskCleanup }; "20" { Clear-EventLogs }
            "21" { Invoke-CompactOS }; "22" { Show-DuplicateFinderMenu }; "23" { Show-LargeFileFinder }
            "24" { Invoke-NetworkRepair }; "25" { Show-DNSMenu }; "26" { Invoke-WifiGrabber }
            "27" { Invoke-PingTest }; "28" { Set-RemoteDesktop }; "29" { exit }
            "L" { if ($script:Language -eq "EN") { $script:Language = "ID" } else { $script:Language = "EN" } }
            default { Write-CustomWarning (Get-Translation 'Invalid_Option'); Start-Sleep -Seconds 1 }
        }
    } while ($true)
}
