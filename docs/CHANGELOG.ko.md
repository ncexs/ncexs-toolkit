# 🚀 ncexs Toolkit v4.0.0 New Year 2027 Edition

🌐 [English](../CHANGELOG.md) | [Bahasa Indonesia](CHANGELOG.id.md) | [Basa Jawa](CHANGELOG.jv.md) | [Basa Sunda](CHANGELOG.su.md) | [हिन्दी](CHANGELOG.hi.md) | [Русский](CHANGELOG.ru.md) | [日本語](CHANGELOG.ja.md) | **한국어** | [中文](CHANGELOG.zh.md) | [العربية](CHANGELOG.ar.md)

## 🎉 ncexs Toolkit – 2027 새해 스페셜 에디션 (v4.0.0)

### ✨ 새로운 기능
- **중복 파일 찾기 및 정리 (`[22]`)**: 2단계 정밀 감지(바이트 크기 + **SHA-256** 해시)로 휴지통 이동, 오래된/최신 파일 유지, 시스템 폴더 보호, CSV 내보내기 지원.
- **대용량 파일 찾기 (`[23]`)**: 폴더 또는 `C:\` 드라이브에서 가장 큰 20개 파일(≥50 MB~≥1 GB)을 찾아 휴지통 이동, Explorer 열기, CSV 내보내기 지원.
- **디스크 상태 / S.M.A.R.T. (`[5]`)**: 물리 디스크 모델, 미디어 유형(SSD/HDD/NVMe), 상태, 온도(°C), 마모도(%) 표시.
- **시스템 복원 지점 생성 (`[6]`)**: Windows 24시간 제한 자동 처리가 포함된 원클릭 복원 지점 생성.
- **개인정보 및 원격 측정 설정 (`[11]`)**: Telemetry, 광고 ID, 시작 메뉴 추천 항목의 되돌리기 가능한 토글.
- **시작 프로그램 관리자 (`[13]`)**: 레지스트리(`HKCU`/`HKLM`) 및 Startup 폴더 항목 ON/OFF 전환.
- **상위 RAM/CPU 프로세스 모니터 (`[14]`)**: 보호된 PID 종료 기능과 함께 메모리 상위 12개 프로세스 표시.
- **Ping 및 지연 시간 테스트 (`[27]`)**: Gateway, Cloudflare(`1.1.1.1`), Google(`8.8.8.8`), Quad9(`9.9.9.9`) 대상 지연 시간/패킷 손실 측정.

### 🎨 모던 터미널 UI/UX
- **대칭 2열 메뉴**: 6개 카테고리, 순차 번호 `1`–`28`(좌 14 / 우 14), 상단 바 `[L]` 및 `[29]`.
- **애니메이션 `ncexs` 배너 및 실시간 시계**: 부드러운 시머 효과 ASCII 로고와 실시간 날짜/시간 및 시스템 상태.

### 🐛 수정 및 개선
- **브라우저 캐시 클리너 확장**: Chrome/Edge 모든 프로필 및 Brave, Vivaldi, Opera/GX, Firefox 캐시 전용 정리(쿠키/로그인 유지).
- **정크 클리너 및 전원 메뉴 업그레이드**: `Remove-PathItemsSafely`, Delivery Optimization, CrashDumps, 셰이더 캐시, **Power Saver** 및 **Ultimate Performance** 추가.

---

# 🚀 ncexs Toolkit v3.5.1 Hotfix

🌐 [English](../CHANGELOG.md) | [Bahasa Indonesia](CHANGELOG.id.md) | [Basa Jawa](CHANGELOG.jv.md) | [Basa Sunda](CHANGELOG.su.md) | [हिन्दी](CHANGELOG.hi.md) | [Русский](CHANGELOG.ru.md) | [日本語](CHANGELOG.ja.md) | **한국어** | [中文](CHANGELOG.zh.md) | [العربية](CHANGELOG.ar.md)

## 🧰 ncexs Toolkit – v3.5.1 핫픽스 업데이트

### 🐛 버그 수정 및 리팩토링
- **RAM 최적화 도구 수정**: C# 문자열 내의 `Write-Debug` 및 PowerShell 스타일 catch 블록으로 인해 발생하던 동적 C# 컴파일 구문 오류를 해결하여 메뉴 5(메모리 최적화)의 실행 시 크래시 현상을 수정했습니다.
- **번역 폴백 시스템**: 번역 함수 `Get-Translation`을 개선하여 선택한 언어 사전에서 키를 찾을 수 없는 경우 자동으로 영어(EN) 번역으로 대체되도록 했습니다.
- **DNS 변경 도구 타이틀 수정**: DNS 변경 메뉴에서 타이틀이 '앱 캐시 클리너'로 잘못 표시되던 문제를 수정했습니다.
- **WiFi SSID / 비밀번호 콜론 지원**: Wi-Fi 비밀번호 복구 도구에서 콜론(`:`)이 포함된 WiFi 이름 또는 비밀번호가 잘리는 현상을 수정했습니다.
- **정확한 정리 용량 표시**: 잠긴 파일 등으로 인해 삭제에 실패한 파일 용량은 제외하고, 실제로 삭제가 성공한 파일의 용량만 집계하도록 정리 로직을 개선했습니다.
- **언인스톨러 인덱스 예외 처리**: 범위를 벗어난 인덱스 선택 시 오작동을 방지하기 위해 검증 로직을 추가했습니다.

---

# 🚀 ncexs Toolkit v3.5

🌐 [English](../CHANGELOG.md) | [Bahasa Indonesia](CHANGELOG.id.md) | [Basa Jawa](CHANGELOG.jv.md) | [Basa Sunda](CHANGELOG.su.md) | [हिन्दी](CHANGELOG.hi.md) | [Русский](CHANGELOG.ru.md) | [日本語](CHANGELOG.ja.md) | **한국어** | [中文](CHANGELOG.zh.md) | [العربية](CHANGELOG.ar.md)

## 🎓 ncexs Toolkit – v3.5 UAS Freedom Update

### ✨ 기능 및 개선 사항
- **시스템 및 앱 정밀 정리기 (Deep Cleaner)**: 시스템 정크, 앱 캐시(Teams, Zoom, Skype, Epic Games, GOG, WhatsApp, Discord, Spotify, Steam, Telegram 지원) 및 Windows 이벤트 로그를 하나의 정밀 정리 유틸리티(`[11]`)로 통합. '원클릭 유지 관리' 내 무인(silent) 실행 지원.
- **시스템 진단 및 보고서 메뉴**: PC 감사 HTML 내보내기, 배터리 상태 보고서, 라이선스 정품 인증 확인, Windows 11 호환성 검사를 포함하는 전용 진단 하위 메뉴(`[19]`) 생성.
- **Windows 11 호환성 검사기**: UEFI 부트 모드, 보안 부팅(Secure Boot) 상태 및 TPM 2.0 사양을 검증하는 핵심 하드웨어 호환성 검사기를 통합하고 상세 권장 가이드 제공.
- **시작 프로그램 관리자 통합**: 레지스트리 및 폴더 시작 프로그램을 나열, 활성화 또는 비활성화할 수 있는 대화형 관리자(`[18]`) 추가.
- **논리적으로 분류된 그리드 UI**: 2열 메뉴 레이아웃을 체계적인 섹션으로 재구성: 왼쪽 열은 진단 및 시스템 유틸리티, 오른쪽 열은 성능, 정리 및 최적화.
- **CI/CD 및 보안 파이프라인**: 정적 코드 분석을 위한 PSScriptAnalyzer, 샌드박스 단위 테스트를 위한 Pester, 매 코드 푸시 시 자동 맬웨어 검사를 위한 VirusTotal CLI Action을 통합했습니다.

---

# 🚀 ncexs Toolkit v3.4

🌐 [English](../CHANGELOG.md) | [Bahasa Indonesia](CHANGELOG.id.md) | [Basa Jawa](CHANGELOG.jv.md) | [Basa Sunda](CHANGELOG.su.md) | [हिन्दी](CHANGELOG.hi.md) | [Русский](CHANGELOG.ru.md) | [日本語](CHANGELOG.ja.md) | **한국어** | [中文](CHANGELOG.zh.md) | [العربية](CHANGELOG.ar.md)

## 🧰 ncexs Toolkit – v3.4 메뉴 구조 재조정

### ✨ 기능 및 개선 사항
- **대칭형 2열 UI**: TUI (Terminal User Interface) 메인 메뉴를 정확히 20개의 옵션(10행, 2열)을 가진 완전히 대칭적인 2열 레이아웃으로 재구성했습니다.
- **적색 종료 옵션**: 우측 하단 슬롯에 있는 툴킷 종료 옵션 `[20]`(Keluar Aplikasi / Exit Toolkit)을 재매핑하고, 빠른 식별이 가능하도록 선명한 빨간색(`$global:Theme.Exit`)으로 표시했습니다.
- **최적화된 메뉴 라우팅**: 20개의 옵션을 지원하도록 입력 처리 로직(`switch ($choice)`)을 업데이트하고, 입력 `"20"` 시 툴킷을 깔끔하게 종료하도록 라우팅했습니다.

---

# 🚀 ncexs Toolkit v3.3

🌐 [English](../CHANGELOG.md) | [Bahasa Indonesia](CHANGELOG.id.md) | [Basa Jawa](CHANGELOG.jv.md) | [Basa Sunda](CHANGELOG.su.md) | [हिन्दी](CHANGELOG.hi.md) | [Русский](CHANGELOG.ru.md) | [日本語](CHANGELOG.ja.md) | **한국어** | [中文](CHANGELOG.zh.md) | [العربية](CHANGELOG.ar.md)

## 🧰 ncexs Toolkit – v3.3 성능 및 진단 업데이트

### ✨ 기능 및 개선 사항
- **WinSAT 성능 점수**: Windows 시스템 평가 도구(WinSAT) 메트릭을 시스템 정보 CLI 화면 및 대화형 HTML PC 감사 보고서에 통합했습니다. 하위 시스템 성능(CPU, RAM, GPU, 게임 그래픽, 디스크)을 나타내는 시각적 컬러 평가 표시줄(`█` 및 `░`)을 제공합니다。
- **시스템 정보의 배터리 수명/성능**: 실시간 배터리 성능 메트릭(마모율, 설계 용량 대 완충 용량)을 시스템 정보 CLI 화면에 직접 포함했습니다(노트북 자동 감지)。
- **대규모 성능 최적화**:
  - **초고속 브라우저 캐시 클리너**: 개별 파일을 스캔하는 대신 폴더 수준에서 실행되도록 경로 정리를 최적화했습니다. 딥 레벨 캐시를 최대 100배 빠르게 정리합니다。
  - **RAM 클리어 컴파일 바이패스**: 후속 RAM 정리 시 C# 컴파일을 건너뛰는 활성 유형 검사를 구현하여 실행 지연을 제거했습니다。

### 🐛 버그 수정 및 리팩토링
- **최적화된 배터리 보고서 파서**: 정규식 패턴(`DESIGN CAPACITY.*?>\s*([\d,.]+)\s*mWh`)을 업그레이드하여 최신 Windows 11 HTML 보고서를 안전하게 지원하고 천 단위 구분 기호를 동적으로 처리하도록 했습니다。
- **PowerShell 3.0 호환성**: 이전 환경을 지원하기 위해 모든 README 문서의 빠른 실행 명령에서 .NET 유형 가속기 호출(`[System.Net.ServicePointManager]`)을 수정했습니다.

---

# 🚀 ncexs Toolkit v3.2

## 🧰 ncexs Toolkit – v3.2 시스템 유지 관리 및 감사 업데이트

### ✨ 기능 및 개선 사항
- **PC 유지 관리 제품군**: 새로운 포괄적 하위 메뉴 (메뉴 17) 추가:
  - **PC 감사 보고서 (HTML)**: 바탕 화면에 세련된 대화형 HTML 사양 보고서를 생성합니다. CPU, RAM, OS, 메인보드 및 **활성 Windows 계정** 권한 등급(관리자/표준)을 감사합니다.
  - **원클릭 유지 관리**: 휴지통을 안전하게 보존하면서 시스템 자동 유지 관리(정리, DNS 플러시, SFC/DISM)를 실행합니다.
  - **배터리 수명 분석기**: 실시간 배터리 성능 저하율을 측정하거나 데스크톱 PC를 자동으로 감지합니다.
  - **원격 데스크톱 (RDP) 관리**: RDP를 즉시 활성화/비활성화하고 방화벽 규칙을 적용합니다.
  - **브라우저 캐시 클리너**: Chrome, Edge, Firefox 캐시를 안전하게 삭제합니다.
- **.NET 기반 초고속 이벤트 로그 삭제**: .NET API를 직접 조회하여 1초 이내에 모든 이벤트 로그를 즉시 비웁니다.
- **멀티 어댑터 DNS**: DNS 설정을 활성화된 모든 물리 네트워크 어댑터에 동시에 적용합니다.
- **양방향 Compact OS**: 시스템 파일 압축 (`/CompactOS:always`) 및 해제 (`/CompactOS:never`) 지원.

### 🐛 버그 수정 및 다국어화
- **다국어 및 보안**: Compact OS의 언어 혼동 오류를 수정하고 번역 시스템에 완벽하게 통합했습니다.
- **사용자 파일 보호**: 자동 유지 관리 시 중요 파일 유실을 방지하기 위해 휴지통 비우기 작업을 프로세스에서 제외하였습니다.

---

# 🚀 ncexs Toolkit v3.1

## 🧰 ncexs Toolkit – v3.1 시스템 마스터리 업데이트

### ✨ 기능 및 개선 사항
- **향상된 시스템 정보**: 마더보드 세부 정보, OS 빌드, 가동 시간 및 일련 번호를 추가했습니다.
- **강력한 정크 클리너**: Windows Update 캐시, CrashDumps, WER 및 CBS 로그 정리를 추가했습니다.
- **앱 캐시 클리너**: Discord, Spotify, Steam, Telegram 및 WhatsApp 캐시를 안전하게 삭제합니다.
- **이벤트 로그 클리너**: Windows 이벤트 로그를 지우는 새 메뉴 (16)가 추가되었습니다.
- **라이브 통계**: 이제 정리 도구에서 확보된 MB를 표시합니다.
- **안전한 상태 검사**: SFC 및 DISM과 함께 `chkdsk C: /scan`을 추가했습니다.

### 🎨 UI 및 UX
- **17-메뉴 그리드**: 홀수 (17) 메뉴에 맞게 완벽하게 정렬된 인터페이스.
- **기본 언어**: 영어(EN)로 설정되었습니다.
- **기능 제거**: 시스템 안전을 최우선으로 하기 위해 Windows Update 재설정 기능이 삭제되었습니다.

---

# 🚀 ncexs Toolkit v3.0.1

## 🧰 ncexs Toolkit – v3.0.1 안전성 및 UX 개선

### ✨ 기능 및 개선 사항
- **UX 안전성 개선**: 비기술 사용자가 터미널 창을 강제로 닫지 않고도 안전하게 작업을 취소할 수 있도록 명확하고 동적인 다국어 취소 안내를 추가했습니다.
- **Ctrl+C의 안정적인 처리**: 메인 루프 내에 전역 예외 처리기(`trap [PipelineStoppedException]`)를 구현했습니다. 실행 중인 작업을 취소하기 위해 `Ctrl+C`를 눌러도 툴킷이 셸로 종료되지 않습니다. 스크립트는 중단 신호를 부드럽게 포착하여 취소 메시지를 출력한 후 명령을 다시 실행할 필요 없이 메인 메뉴로 돌아갑니다.
- **다국어 지원**: 영어("EN") 및 인도네시아어("ID")를 위한 새로운 `"Process_Cancel"` 및 `"Process_Aborted"` 번역 문자열을 적용하여 언제든지 `Ctrl+C`를 사용하여 프로세스를 취소할 수 있도록 안내합니다.
- **상황별 경고 프롬프트**: 정크 클리너, 조각 모음, Compact OS 등의 프로세스를 실행하기 전과 `winget` 업데이트 및 드라이버 백업을 시작하기 직전에 표시되는 표준 확인 프롬프트에 취소 경고를 통합했습니다.

---

# 🚀 ncexs Toolkit v3.0

## 🎓 ncexs Toolkit – v3.0 중간고사 이후 빌드

### ⚡ 직접 실행 (릴리스 파일 불필요)
- **다운로드 불필요**: v3.0부터 릴리스 페이지에서 `.ps1` 파일을 수동으로 다운로드할 필요가 없어졌습니다. 툴킷은 단일 PowerShell 명령을 통해 `main` 브랜치에서 직접 실행됩니다.

### ✨ 기능 및 개선 사항
- **UI 및 디자인**: 메인 ASCII 아트를 굵은 3D 'Big Money' 디자인으로 변경하고 파란색 테마를 적용했습니다. '언어 변경' 옵션의 가시성을 높이기 위해 노란색으로 변경했습니다.
- **현지화**: 영어 및 인도네시아어 번역을 완벽하게 지원합니다. 하드코딩된 문자열을 `Get-Translation`으로 교체했습니다.
- **언어 전환**: [L] 키를 통해 영어와 인도네시아어 간에 빠르게 전환할 수 있습니다.
- **DNS 변경기**: 5개 주요 공급자를 포함하는 대화형 DNS 변경기 하위 메뉴를 추가했습니다.
- **상세 최적화 지표**: 정크 클리너 및 메모리 최적화 도구에 '정리 전/후' MB 통계를 추가했습니다.
- **네트워크 복구**: 단계별 진행률 알림을 추가했습니다.

### 🐛 버그 수정 및 리팩토링
- **메뉴 루프**: switch 문에 Clear-Host 및 default 케이스를 추가하여 무한 루프를 수정했습니다.
- **고급 제거 프로그램**: 결과 출력 후 누락된 일시 중지(pause)를 추가했습니다.
- **문자열 추상화**: 하드코딩된 문자열을 전역 번역 사전에 통합했습니다.

---

# 🚀 ncexs Toolkit v2.6

## 🎂 ncexs Toolkit – v2.6 개발자 생일 기념 빌드

### ✨ 추가된 기능
- ⚡ **빠른 수정 (Quick Fix)**: 3가지 필수 작업(정크 정리, 네트워크 복구, 메모리 최적화)을 연속으로 실행하는 원클릭 기능(메뉴 Q).
- 📐 **대칭 2열 UI** – 완벽하게 정렬된 메인 메뉴 레이아춤.
- 📊 **동적 진행률 통합** – 빠른 수정 기능에 실시간 백분율 진행 표시줄 추가.

### 🔧 버그 수정
- 메뉴 텍스트 길이에 따른 테두리 어긋남 문제를 수정했습니다.
- PowerShell Write-Host의 다색 출력 시 발생하는 불필요한 공백을 수정했습니다.

---

# 🚀 ncexs Toolkit v2.5 ~ v2.0

이전 릴리스에는 정리 시스템, 드라이버 관리, 네트워크 복구 및 모듈식 PowerShell 아키텍처로의 완벽한 마이그레이션 등 다양한 주요 개선 사항이 포함되어 있습니다.
