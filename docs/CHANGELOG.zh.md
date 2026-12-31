# 🚀 ncexs Toolkit v4.0.0 New Year 2027 Edition

🌐 [English](../CHANGELOG.md) | [Bahasa Indonesia](CHANGELOG.id.md) | [Basa Jawa](CHANGELOG.jv.md) | [Basa Sunda](CHANGELOG.su.md) | [हिन्दी](CHANGELOG.hi.md) | [Русский](CHANGELOG.ru.md) | [日本語](CHANGELOG.ja.md) | [한국어](CHANGELOG.ko.md) | **中文** | [العربية](CHANGELOG.ar.md)

## 🎉 ncexs Toolkit – 2027 新年特别版 (v4.0.0)

### ✨ 新功能
- **重复文件查找与清理 (`[22]`)**: 两阶段精确检测（字节大小 + **SHA-256** 校验），支持移至回收站、保留最旧/最新、系统目录保护和 CSV 导出。
- **大文件查找器 (`[23]`)**: 扫描文件夹或 `C:\` 盘，列出最大的 20 个文件（≥50 MB 至 ≥1 GB），支持移至回收站、在资源管理器中打开和 CSV 导出。
- **磁盘健康 / S.M.A.R.T. (`[5]`)**: 显示物理磁盘型号、介质类型（SSD/HDD/NVMe）、健康状态、温度（°C）及磨损度（%）。
- **创建系统还原点 (`[6]`)**: 一键创建 Windows 还原点，自动处理 24 小时频率限制。
- **隐私与遥测调整 (`[11]`)**: 可逆开关控制 Telemetry、广告 ID 和开始菜单推荐。
- **启动项管理器 (`[13]`)**: 交互式查看和开关注册表（`HKCU`/`HKLM`）及 Startup 文件夹启动项。
- **RAM/CPU 进程监控 (`[14]`)**: 显示内存占用前 12 个进程，支持受保护的 PID 结束操作。
- **Ping 与延迟测试 (`[27]`)**: 测试到网关、Cloudflare（`1.1.1.1`）、Google（`8.8.8.8`）和 Quad9（`9.9.9.9`）的延迟和丢包率。

### 🎨 现代化终端 UI/UX
- **对称双栏菜单**: 6 大分类、顺序编号 `1`–`28`（左 14 / 右 14），顶部栏提供 `[L]` 与 `[29]`。
- **动态 `ncexs` 横幅与实时时钟**: 柔和流光效果 ASCII 标志，实时显示日期时间与系统状态。

### 🐛 修复与改进
- **增强型浏览器缓存清理**: 支持 Chrome/Edge 所有配置档及 Brave、Vivaldi、Opera/GX 和 Firefox，仅清理缓存不碰 Cookie 与登录信息。
- **垃圾清理与电源菜单升级**: 新增 `Remove-PathItemsSafely`、Delivery Optimization、CrashDumps、着色器缓存，以及 **Power Saver** 和 **Ultimate Performance** 模式。

---

# 🚀 ncexs Toolkit v3.5.1 Hotfix

🌐 [English](../CHANGELOG.md) | [Bahasa Indonesia](CHANGELOG.id.md) | [Basa Jawa](CHANGELOG.jv.md) | [Basa Sunda](CHANGELOG.su.md) | [हिन्दी](CHANGELOG.hi.md) | [Русский](CHANGELOG.ru.md) | [日本語](CHANGELOG.ja.md) | [한국어](CHANGELOG.ko.md) | **中文** | [العربية](CHANGELOG.ar.md)

## 🧰 ncexs Toolkit – v3.5.1 热修复更新

### 🐛 Bug 修复与重构
- **内存优化器修复**: 解决了 C# 字符串中包含 PowerShell 风格的 catch 块及 `Write-Debug` 导致的动态 C# 编译语法错误，该错误曾导致菜单 5（内存优化）在运行时崩溃。
- **语言翻译备用机制**: 改进了 `Get-Translation` 函数，当在所选语言字典中找不到对应翻译键时，将自动降级使用英文（EN）显示。
- **DNS 切换器标题修正**: 修正了 DNS 切换器菜单的标题错误显示为“应用缓存清理器”的问题。
- **WiFi SSID / 密码冒号支持**: 修复了 Wi-Fi 密码恢复工具中，当 WiFi 名称或密码包含冒号（`:`）时被截断的问题。
- **精确的清理统计**: 优化了清理逻辑，只统计实际成功删除的文件大小，避免将因被占用而无法删除的锁死文件计入清理额度。
- **卸载程序范围验证**: 在交互式卸载程序中加入了索引边界检查，以防止超出数组范围的操作。

---

# 🚀 ncexs Toolkit v3.5

🌐 [English](../CHANGELOG.md) | [Bahasa Indonesia](CHANGELOG.id.md) | [Basa Jawa](CHANGELOG.jv.md) | [Basa Sunda](CHANGELOG.su.md) | [हिन्दी](CHANGELOG.hi.md) | [Русский](CHANGELOG.ru.md) | [日本語](CHANGELOG.ja.md) | [한국어](CHANGELOG.ko.md) | **中文** | [العربية](CHANGELOG.ar.md)

## 🎓 ncexs Toolkit – v3.5 UAS Freedom Update

### ✨ 功能与改进
- **系统与应用深度清理**: 将系统垃圾、应用缓存（支持 Teams、Zoom、Skype、Epic Games、GOG、WhatsApp、Discord、Spotify、Steam、Telegram）以及 Windows 事件日志整合为单个深度清理工具（`[11]`）。支持在“一键维护”中静默运行。
- **系统诊断与报告菜单**: 创建了专门的诊断子菜单（`[19]`），容纳 PC 审计 HTML 导出、电池健康报告、许可证激活检查以及 Windows 11 兼容性检查。
- **Windows 11 兼容性检查器**: 集成了核心硬件兼容性检查器，验证 UEFI 启动模式、安全启动 (Secure Boot) 状态和 TPM 2.0 规范，并附带详细的建议指南。
- **启动管理器集成**: 添加了交互式启动管理器（`[18]`），用于列出、启用或禁用注册表 and 文件夹中的自启动应用程序。
- **逻辑分类网格 UI**: 将双列菜单布局重构为有组织的分区：左列为诊断与系统工具，右列为性能、清理与优化。
- **CI/CD 与安全流水线**: 集成了用于静态代码分析的 PSScriptAnalyzer、用于沙箱单元测试的 Pester，以及用于在每次代码推送时自动进行恶意软件扫描的 VirusTotal CLI Action。

---

# 🚀 ncexs Toolkit v3.4

🌐 [English](../CHANGELOG.md) | [Bahasa Indonesia](CHANGELOG.id.md) | [Basa Jawa](CHANGELOG.jv.md) | [Basa Sunda](CHANGELOG.su.md) | [हिन्दी](CHANGELOG.hi.md) | [Русский](CHANGELOG.ru.md) | [日本語](CHANGELOG.ja.md) | [한국어](CHANGELOG.ko.md) | **中文** | [العربية](CHANGELOG.ar.md)

## 🧰 ncexs Toolkit – v3.4 菜单重构

### ✨ 功能与改进
- **对称双列 UI**: 重构了 TUI (Terminal User Interface) 主菜单，将其调整为完全对称的双列排版，正好包含 20 个选项（10 行，2 列）。
- **红色退出选项**: 将右下角的选项 `[20]` 重新映射为退出工具箱（Keluar Aplikasi / Exit Toolkit），并使用醒目的红色 (`$global:Theme.Exit`) 标注，以便快速识别。
- **优化的菜单路由**: 更新了选择逻辑 (`switch ($choice)`) 以支持 20 个选项，并将输入 `"20"` 清洁地路由到退出程序。

---

# 🚀 ncexs Toolkit v3.3

🌐 [English](../CHANGELOG.md) | [Bahasa Indonesia](docs/CHANGELOG.id.md) | [Basa Jawa](CHANGELOG.jv.md) | [Basa Sunda](CHANGELOG.su.md) | [हिन्दी](CHANGELOG.hi.md) | [Русский](CHANGELOG.ru.md) | [日本語](CHANGELOG.ja.md) | [한국어](CHANGELOG.ko.md) | **中文** | [العربية](CHANGELOG.ar.md)

## 🧰 ncexs Toolkit – v3.3 性能与诊断更新

### ✨ 功能与改进
- **WinSAT 性能分数**: 将 Windows 系统评估工具 (WinSAT) 指标集成到系统信息 CLI 界面和交互式 HTML PC 审计报告中。采用直观的彩色分级栏 (`█` 和 `░`) 显示各子系统（CPU、内存、显卡、游戏图形、硬盘）的性能。
- **系统信息中的电池健康**: 在系统信息 CLI 界面中直接嵌入实时电池健康指标（磨损率、设计容量与满电容量）（笔记本电脑自动检测）。
- **重大性能优化**:
  - **极速浏览器缓存清理**: 优化路径解析以在文件夹级别执行，而不是扫描单个文件。深层缓存清理速度提升高达 100 倍。
  - **内存释放编译绕过**: 引入活动类型检查以在后续的内存释放操作中跳过 C# 编译，彻底消除执行延迟。

### 🐛 缺陷修复与重构
- **高鲁棒性电池报告解析器**: 升级正则表达式模式 (`DESIGN CAPACITY.*?>\s*([\d,.]+)\s*mWh`)，以安全支持现代 Windows 11 HTML 报告并动态处理千位分隔符。
- **PowerShell 3.0 兼容性**: 修正所有 README 文档中快速启动命令的 .NET 类型加速器调用 (`[System.Net.ServicePointManager]`)，以支持旧版系统环境。

---

# 🚀 ncexs Toolkit v3.2

## 🧰 ncexs Toolkit – v3.2 系统维护与审计版

### ✨ 功能与改进
- **PC 维护套件**: 新增全新综合子菜单（菜单 17）：
  - **PC 审计报告 (HTML)**: 在桌面生成精美的交互式 HTML 系统规格报告。审计 CPU、内存、系统、主板及**活跃 Windows 账户**权限级别（管理员与标准）。
  - **一键维护**: 自动进行系统维护（清理垃圾、刷新 DNS、SFC/DISM 扫描），同时安全保留回收站以防文件丢失。
  - **电池健康分析**: 实时计算电池损耗或自动识别台式机。
  - **远程桌面 (RDP) 管理**: 快速启用/禁用 RDP 并自动配置防火墙规则。
  - **浏览器缓存清理**: 清除 Google Chrome、Edge 和 Firefox 的缓存。
- **.NET 高速事件日志清理**: 升级为直接使用 .NET API 查询清理事件查看器日志，1 秒内瞬间完成。
- **多网卡 DNS**: DNS 更改功能现已支持同时应用到所有处于活跃状态的物理网卡。
- **双向 Compact OS**: 支持系统文件的压缩（`/CompactOS:always`）与解压缩（`/CompactOS:never`）。

### 🐛 缺陷修复与本地化
- **本地化与安全**: 修复了 Compact OS 中的语言混合 Bug，并完善了翻译映射。
- **保护用户文件**: 一键维护中排除了清空回收站操作，以防用户的重要文件被意外删除。

---

# 🚀 ncexs Toolkit v3.1

## 🧰 ncexs Toolkit – v3.1 系统精通更新

### ✨ 功能与增强
- **增强的系统信息**: 增加了主板详细信息、操作系统版本、运行时间和序列号。
- **更强的垃圾清理**: 新增清理 Windows Update 缓存、CrashDumps、WER 和 CBS 日志。
- **应用缓存清理**: 安全清除 Discord、Spotify、Steam、Telegram 和 WhatsApp 的缓存。
- **事件日志清理**: 新增菜单 (16) 以清除所有 Windows 事件日志。
- **实时指标**: 清理工具现在显示释放的具体 MB。
- **更安全的健康检查**: 在 SFC 和 DISM 旁添加了无损的 `chkdsk C: /scan`。

### 🎨 UI 和 UX
- **17 菜单网格**: 完美支持奇数 (17) 菜单项目的布局。
- **默认语言**: 默认语言现已设置为英语 (EN)。
- **已弃用**: 为确保最高级别的系统安全性，已完全删除重置 Windows Update 的功能。

---

# 🚀 ncexs Toolkit v3.0.1

## 🧰 ncexs Toolkit – v3.0.1 安全性与用户体验优化

### ✨ 功能与增强
- **用户体验安全优化**: 添加了清晰、动态的多语言取消说明，以帮助非技术人员理解如何安全地取消任务，而无需强行关闭终端窗口。
- **优雅捕获 Ctrl+C 中断**: 在主循环中实现了全局异常捕获器 (`trap [PipelineStoppedException]`)。按下 `Ctrl+C` 取消正在运行的任务，将不再退出工具箱。脚本现在会优雅地捕获中断信号，输出多语言提示信息，并将用户带回主菜单，无需重新运行执行命令。
- **多语言支持**: 为英语 ("EN") 和印尼语 ("ID") 实现了新的 `"Process_Cancel"` 和 `"Process_Aborted"` 翻译文本，指导用户在任何时候通过 `Ctrl+C` 安全中断任务。
- **上下文警告提示**: 将取消警告整合到标准确认提示中，因此在运行垃圾清理、磁盘整理、Compact OS、软件升级和驱动备份之前会自动显示。

---

# 🚀 ncexs Toolkit v3.0

## 🎓 ncexs Toolkit – v3.0 期中考试后版本

### ⚡ 直接执行 (无需下载发布包)
- **零下载**: 从 v3.0 开始，消除了手动下载 `.ps1` 文件的需求。工具箱现通过一条 PowerShell 命令从 `main` 分支直接运行，确保始终执行最新代码。

### ✨ 功能与增强
- **界面与设计**: 将主菜单的 ASCII 艺术字替换为醒目的 3D 'Big Money' 样式，并采用蓝色主题。将“切换语言”选项更改为黄色以提高可见度。
- **本地化支持**: 全面覆盖英语和印尼语翻译。将脚本中硬编码的字符串全部替换为 `Get-Translation`。
- **语言切换**: 实现了英语和印尼语之间的快速切换 [L]。修复了不区分大小写的切换逻辑导致重复切换的 Bug。
- **DNS 切换器**: 新增包含 5 大主流 DNS 供应商的交互式切换子菜单。
- **详细优化指标**: 为垃圾清理和内存优化添加了“清理前/后”的 MB 统计数据。
- **网络修复**: 增加了分步进度通知。

### 🐛 错误修复与重构
- **菜单循环**: 通过在 switch 语句中加入 Clear-Host 和 default 处理，修复了菜单无限循环的问题。
- **高级卸载程序**: 为高级卸载程序的执行结果添加了缺失的暂停 (pause)。
- **字符串抽象**: 将硬编码字符串提取至全局翻译词典。

---

# 🚀 ncexs Toolkit v2.6

## 🎂 ncexs Toolkit – v2.6 开发者生日纪念版

### ✨ 新增功能
- ⚡ **快速修复 (Quick Fix)**: 自动化依次执行垃圾清理、网络修复和内存优化的“一键维护”功能 (菜单 Q)。
- 📐 **对称双列排版** – 完全对称且对齐的主菜单排版。
- 📊 **动态进度集成** – 为快速修复功能添加了实时百分比进度条。

### 🔧 错误修复
- 修复了不同菜单文本长度导致的边框错位问题。
- 修复了多色输出时 PowerShell Write-Host 产生的多余空格。

---

# 🚀 ncexs Toolkit v2.5 至 v2.0

以往版本包括了对清理逻辑、卸载管理、网络修复的重大升级，以及全面迁移至模块化的 PowerShell 架构。
