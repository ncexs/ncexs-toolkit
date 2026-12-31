# Ncexs-Toolkit.Tests.ps1

$ToolkitPath = Join-Path $PSScriptRoot "../ncexs-Toolkit.ps1"
if (-not (Test-Path $ToolkitPath)) {
    $ToolkitPath = "./ncexs-Toolkit.ps1"
}

Describe "ncexs-Toolkit Tests" {
    # 1. Mock destructive / system-level cmdlets
    Mock Set-ItemProperty {}
    Mock Get-ItemProperty {
        return [PSCustomObject]@{ fDenyTSConnections = 1 }
    }
    Mock Enable-NetFirewallRule {}
    Mock Disable-NetFirewallRule {}
    Mock Remove-Item {}
    Mock Get-ChildItem { return @() }
    Mock Set-DnsClientServerAddress {}
    Mock Optimize-Volume {}
    Mock Export-WindowsDriver {}
    Mock Stop-Process {}
    Mock Start-Process {}
    Mock Start-Sleep {}
    Mock Clear-Host {}

    # Mock CIM/WMI queries for system diagnostics
    Mock Get-CimInstance {
        param($ClassName, $Filter)
        if ($ClassName -eq 'Win32_OperatingSystem') {
            return [PSCustomObject]@{
                Caption = "Microsoft Windows 11 Pro"
                OSArchitecture = "64-bit"
                Version = "10.0.22000"
            }
        }
        elseif ($ClassName -eq 'Win32_ComputerSystem') {
            return [PSCustomObject]@{
                Manufacturer = "TestManufacturer"
                Model = "TestModel"
                TotalPhysicalMemory = 16GB
            }
        }
        elseif ($ClassName -eq 'Win32_Processor') {
            return [PSCustomObject]@{
                Name = "Intel Core i7"
            }
        }
        return @()
    }

    # Mock external executables using local functions
    function cleanmgr.exe { }
    function powercfg { }

    Write-Host "DIAGNOSTIC: ToolkitPath is '$ToolkitPath'"
    Write-Host "DIAGNOSTIC: File exists: $(Test-Path $ToolkitPath)"
    try {
        . $ToolkitPath
        Write-Host "DIAGNOSTIC: Dot-sourcing completed successfully."
        Write-Host "DIAGNOSTIC: Get-Translation exists: $((Get-Command Get-Translation -ErrorAction SilentlyContinue) -ne $null)"
    }
    catch {
        Write-Host "DIAGNOSTIC: Dot-sourcing failed: $_"
        Write-Host "DIAGNOSTIC: Exception Details: $($_.Exception.Message)"
    }

    Context "Translation Tests" {
        It "Should translate standard English menu titles correctly" {
            $script:Language = "EN"
            $translation = Get-Translation "Menu_Title"
            $translation | Should Be "ncexs Toolkit v4.0.0 New Year 2027 Edition"
        }

        It "Should translate standard Indonesian menu titles correctly" {
            $script:Language = "ID"
            $translation = Get-Translation "Menu_Title"
            $translation | Should Be "ncexs Toolkit v4.0.0 New Year 2027 Edition"
        }
    }

    Context "Confirmation Tests" {
        It "Should return true when user inputs y" {
            Mock Read-Host { return "y" }
            $res = Request-Confirm "Test Message"
            $res | Should Be $true
        }

        It "Should return false when user inputs n" {
            Mock Read-Host { return "n" }
            $res = Request-Confirm "Test Message"
            $res | Should Be $false
        }
    }

    Context "Remote Desktop (RDP) Controller" {
        It "Should configure RDP status and execute registry and firewall updates cleanly" {
            # Setup choice progression for RDP Menu loop (Choice '1' to Enable, then Choice '3' to Exit)
            $script:choiceIndex = 0
            $mockChoices = @("1", "3")
            Mock Read-Host {
                $c = $mockChoices[$script:choiceIndex]
                $script:choiceIndex++
                return $c
            }
            Mock Request-Confirm { return $true }
            
            # Verify that Set-ItemProperty is called when enabling RDP
            Mock Set-ItemProperty {} -Verifiable
            
            Set-RemoteDesktop
            
            Assert-VerifiableMocks
        }
    }
}

Describe "Duplicate File Finder Tests" {
    . $ToolkitPath

    It "Should format byte sizes cleanly" {
        Format-ByteSize 512 | Should Be "512 B"
        Format-ByteSize 2048 | Should Be "2.00 KB"
        Format-ByteSize 1048576 | Should Be "1.00 MB"
        Format-ByteSize 1073741824 | Should Be "1.00 GB"
    }

    It "Should detect identical files by SHA-256 and remove only duplicates" {
        $tmpDir = Join-Path $env:TEMP ("ncexs_duptest_" + [guid]::NewGuid().ToString("N"))
        New-Item -ItemType Directory -Path $tmpDir -Force | Out-Null
        try {
            $contentA = "hello duplicate world 2027"
            $contentB = "different unique file 2027"
            $file1 = Join-Path $tmpDir "original.txt"
            $file2 = Join-Path $tmpDir "copy1.txt"
            $file3 = Join-Path $tmpDir "unique.txt"

            Set-Content -Path $file1 -Value $contentA -NoNewline
            Set-Content -Path $file2 -Value $contentA -NoNewline
            Set-Content -Path $file3 -Value $contentB -NoNewline

            (Get-Item $file1).LastWriteTime = (Get-Date).AddMinutes(-10)
            (Get-Item $file2).LastWriteTime = (Get-Date)

            $groups = @(Find-DuplicateFiles -Path $tmpDir -MinSizeBytes 1 -ExcludeSystemDirs:$false)
            $groups.Count | Should Be 1
            $groups[0].Files.Count | Should Be 2

            $res = Remove-DuplicateFiles -Groups $groups -KeepStrategy 'Oldest' -Mode 'Permanent'
            $res.DeletedCount | Should Be 1
            $res.FailedCount | Should Be 0
            (Test-Path $file1) | Should Be $true
            (Test-Path $file2) | Should Be $false
            (Test-Path $file3) | Should Be $true
        }
        finally {
            Remove-Item -Path $tmpDir -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}

Describe "v4.0.0 UI & Translation Completeness Tests" {
    . $ToolkitPath

    It "Should define all Menu_Option1..29 keys in both EN and ID" {
        foreach ($lang in @("EN", "ID")) {
            $script:Language = $lang
            for ($i = 1; $i -le 29; $i++) {
                $key = "Menu_Option$i"
                $val = Get-Translation $key
                $val | Should Not Be $key
                ($val.Length -gt 0) | Should Be $true
            }
        }
    }

    It "Should pad and truncate menu cells accurately" {
        (Format-MenuCell "Hello" 10).Length | Should Be 10
        $trunc = Format-MenuCell "Very Long Menu Title Here" 10
        $trunc.Length | Should Be 10
        $trunc.EndsWith([char]0x2026) | Should Be $true
    }

    It "Should build a live system status string containing date and role" {
        $status = Get-LiveSystemStatus
        ($status.Length -gt 10) | Should Be $true
        ($status -match "ADMIN|USER") | Should Be $true
    }
}
