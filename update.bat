@echo off
setlocal
chcp 65001 >nul
title Bloody Roar 2 Reborn - Tự Động Cập Nhật
set "BR2_APP_DIR=%~dp0"
set "BR2_SELF_BAT=%~f0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$raw = [System.IO.File]::ReadAllText($env:BR2_SELF_BAT, [System.Text.UTF8Encoding]::new($false)); $marker = '#___PS_UPDATER_BEGIN___'; $idx = $raw.LastIndexOf($marker); if ($idx -lt 0) { Write-Host 'Lỗi: Tệp update.bat bị hỏng.'; exit 1 }; $code = $raw.Substring($idx + $marker.Length); & ([ScriptBlock]::Create($code))"
set "RC=%ERRORLEVEL%"
if exist "%~dp0update.bat.new" (
  set "BR2_NEW_BAT=%~dp0update.bat.new"
  start "" /b powershell.exe -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Milliseconds 800; Move-Item -LiteralPath $env:BR2_NEW_BAT -Destination $env:BR2_SELF_BAT -Force"
)
exit /b %RC%
#___PS_UPDATER_BEGIN___
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$Repo = 'SQKhanh/br2-reborn-release'
$ApiUrl = "https://api.github.com/repos/$Repo/releases/latest"
$LatestWebUrl = "https://github.com/$Repo/releases/latest"
$AppDir = $env:BR2_APP_DIR
if ($AppDir.Length -gt 3) { $AppDir = $AppDir.TrimEnd('\') }
$SelfBat = $env:BR2_SELF_BAT
$TargetExe = Join-Path $AppDir 'br2_app.exe'
$BackupExe = Join-Path $AppDir 'br2_app.exe.bak'
$TargetReadme = Join-Path $AppDir 'README.txt'
$NoPrompt = ($env:BR2_UPDATER_NO_PROMPT -eq '1')
$ForceFallback = ($env:BR2_UPDATER_FORCE_FALLBACK -eq '1')
$script:TempDir = $null

function Cleanup-Temp {
    if ($script:TempDir -and (Test-Path -LiteralPath $script:TempDir)) {
        Remove-Item -LiteralPath $script:TempDir -Recurse -Force -ErrorAction SilentlyContinue
        $script:TempDir = $null
    }
}

function Wait-Exit([int]$Code, [bool]$AskLaunch = $false) {
    Cleanup-Temp
    if ($NoPrompt) { exit $Code }
    Write-Host ''
    if ($AskLaunch -and (Test-Path -LiteralPath $TargetExe)) {
        $ans = Read-Host 'Bạn có muốn mở br2_app.exe ngay bây giờ không? (Y/N)'
        if ($ans -match '^(y|Y|c|C)$') {
            Start-Process -FilePath $TargetExe -WorkingDirectory $AppDir
        }
    } else {
        Read-Host 'Nhấn Enter để thoát' | Out-Null
    }
    exit $Code
}

function Get-Sha256([string]$Path) {
    return (Get-FileHash -Algorithm SHA256 -LiteralPath $Path).Hash.ToUpperInvariant()
}

function Resolve-LatestRelease {
    $tag = $null
    $zipUrl = $null
    $expectedSha = $null
    $source = 'api'

    if (-not $ForceFallback) {
        try {
            $headers = @{
                'User-Agent' = 'BR2-Reborn-Updater'
                'Accept'     = 'application/vnd.github+json'
            }
            $rel = Invoke-RestMethod -Uri $ApiUrl -Headers $headers -TimeoutSec 20
            $tag = [string]$rel.tag_name
            $asset = $rel.assets | Where-Object { $_.name -like 'br2-reborn-*-win64.zip' } | Select-Object -First 1
            if ($asset) { $zipUrl = [string]$asset.browser_download_url }
            $body = [string]$rel.body
            if ($body -match 'br2_app\.exe[^\r\n]*?([0-9A-Fa-f]{64})') {
                $expectedSha = $Matches[1].ToUpperInvariant()
            }
        } catch {
            Write-Host '[!] GitHub API tạm thời bận hoặc giới hạn lượt gọi, chuyển sang kênh dự phòng...' -ForegroundColor Yellow
        }
    }

    if ([string]::IsNullOrWhiteSpace($tag) -or [string]::IsNullOrWhiteSpace($zipUrl)) {
        $source = 'redirect'
        $req = [System.Net.HttpWebRequest]::Create($LatestWebUrl)
        $req.Method = 'GET'
        $req.UserAgent = 'BR2-Reborn-Updater'
        $req.AllowAutoRedirect = $true
        $req.Timeout = 20000
        $resp = $req.GetResponse()
        try {
            $finalUrl = $resp.ResponseUri.AbsoluteUri
        } finally {
            $resp.Close()
        }
        if ($finalUrl -match '/releases/tag/([^/?#]+)') {
            $tag = $Matches[1]
            $zipUrl = "https://github.com/$Repo/releases/download/$tag/br2-reborn-$tag-win64.zip"
        } else {
            throw "Không thể xác định phiên bản mới nhất từ $finalUrl"
        }
    }

    return [PSCustomObject]@{
        Tag         = $tag
        ZipUrl      = $zipUrl
        ExpectedSha = $expectedSha
        Source      = $source
    }
}

function Stop-RunningGame([string]$ExePath) {
    $normTarget = [System.IO.Path]::GetFullPath($ExePath).ToLowerInvariant()
    $procs = Get-Process -Name 'br2_app' -ErrorAction SilentlyContinue | Where-Object {
        try {
            $p = $_.Path
            $p -and ([System.IO.Path]::GetFullPath($p).ToLowerInvariant() -eq $normTarget)
        } catch { $false }
    }
    if (-not $procs) { return }

    Write-Host '[*] Phát hiện br2_app.exe đang chạy trong thư mục này, đang đóng an toàn...' -ForegroundColor Yellow
    foreach ($proc in $procs) {
        try { $null = $proc.CloseMainWindow() } catch {}
    }
    Start-Sleep -Milliseconds 700
    foreach ($proc in $procs) {
        if (-not $proc.HasExited) {
            try { Stop-Process -Id $proc.Id -Force -ErrorAction Stop } catch {}
        }
    }

    $deadline = (Get-Date).AddSeconds(5)
    while ((Get-Date) -lt $deadline) {
        try {
            $fs = [System.IO.File]::Open($ExePath, [System.IO.FileMode]::Open, [System.IO.FileAccess]::ReadWrite, [System.IO.FileShare]::None)
            $fs.Close()
            return
        } catch {
            Start-Sleep -Milliseconds 250
        }
    }
    throw 'Không thể đóng hoặc mở khóa br2_app.exe sau 5 giây. Vui lòng tắt game thủ công rồi chạy lại update.bat.'
}

Write-Host '============================================================' -ForegroundColor Cyan
Write-Host '        BLOODY ROAR 2 REBORN - TỰ ĐỘNG CẬP NHẬT' -ForegroundColor Cyan
Write-Host '============================================================' -ForegroundColor Cyan
Write-Host "[*] Thư mục game: $AppDir"
Write-Host '[*] Đang kiểm tra phiên bản mới nhất trên GitHub...'

try {
    $info = Resolve-LatestRelease
    Write-Host "[*] Phiên bản mới nhất: $($info.Tag) (kênh: $($info.Source))" -ForegroundColor Green

    if ((Test-Path -LiteralPath $TargetExe) -and $info.ExpectedSha) {
        $curSha = Get-Sha256 $TargetExe
        if ($curSha -eq $info.ExpectedSha) {
            Write-Host "[OK] Bạn đang dùng phiên bản mới nhất ($($info.Tag)), không cần cập nhật!" -ForegroundColor Green
            Wait-Exit 0 $false
        }
    }

    $rand = [System.Guid]::NewGuid().ToString('N').Substring(0, 8)
    $script:TempDir = Join-Path $env:TEMP "br2_reborn_update_$rand"
    $zipPath = Join-Path $script:TempDir 'release.zip'
    $extractDir = Join-Path $script:TempDir 'extract'
    New-Item -ItemType Directory -Force -Path $extractDir | Out-Null

    Write-Host "[*] Đang tải gói cập nhật $($info.Tag)..."
    Invoke-WebRequest -Uri $info.ZipUrl -OutFile $zipPath -Headers @{ 'User-Agent' = 'BR2-Reborn-Updater' } -UseBasicParsing -TimeoutSec 120

    Write-Host '[*] Đang giải nén và kiểm tra tính toàn vẹn tệp...'
    Expand-Archive -LiteralPath $zipPath -DestinationPath $extractDir -Force

    $newExe = Join-Path $extractDir 'br2_app.exe'
    if (-not (Test-Path -LiteralPath $newExe)) {
        throw 'Gói cập nhật không chứa br2_app.exe.'
    }

    $newExeInfo = Get-Item -LiteralPath $newExe
    if ($newExeInfo.Length -le 1048576) {
        throw "Tệp br2_app.exe tải về có kích thước bất thường ($($newExeInfo.Length) bytes)."
    }

    $hdr = New-Object byte[] 2
    $fsHdr = [System.IO.File]::OpenRead($newExe)
    try { $null = $fsHdr.Read($hdr, 0, 2) } finally { $fsHdr.Close() }
    if ($hdr[0] -ne 0x4D -or $hdr[1] -ne 0x5A) {
        throw 'Tệp br2_app.exe tải về không đúng định dạng thực thi Windows (MZ).'
    }

    $newExeSha = Get-Sha256 $newExe
    if ($info.ExpectedSha -and ($newExeSha -ne $info.ExpectedSha)) {
        throw "Sai mã kiểm tra SHA-256 của br2_app.exe! Mong đợi: $($info.ExpectedSha), thực tế: $newExeSha"
    }

    if (Test-Path -LiteralPath $TargetExe) {
        $curSha2 = Get-Sha256 $TargetExe
        if ($curSha2 -eq $newExeSha) {
            Write-Host "[OK] Bạn đang dùng phiên bản mới nhất ($($info.Tag)), không cần cập nhật!" -ForegroundColor Green
            Wait-Exit 0 $false
        }
        Stop-RunningGame $TargetExe
    }

    Write-Host '[*] Đang thay thế br2_app.exe (có sao lưu & khôi phục an toàn)...'
    $hadBackup = $false
    try {
        if (Test-Path -LiteralPath $BackupExe) { Remove-Item -LiteralPath $BackupExe -Force }
        if (Test-Path -LiteralPath $TargetExe) {
            Move-Item -LiteralPath $TargetExe -Destination $BackupExe -Force
            $hadBackup = $true
        }
        Copy-Item -LiteralPath $newExe -Destination $TargetExe -Force
        try { Unblock-File -LiteralPath $TargetExe -ErrorAction SilentlyContinue } catch {}

        $newReadme = Join-Path $extractDir 'README.txt'
        if (Test-Path -LiteralPath $newReadme) {
            Copy-Item -LiteralPath $newReadme -Destination $TargetReadme -Force
            try { Unblock-File -LiteralPath $TargetReadme -ErrorAction SilentlyContinue } catch {}
        }

        if ($hadBackup -and (Test-Path -LiteralPath $BackupExe)) {
            Remove-Item -LiteralPath $BackupExe -Force
        }
    } catch {
        Write-Host '[!] Gặp lỗi khi ghi tệp mới, đang khôi phục bản cũ...' -ForegroundColor Red
        if ($hadBackup -and (Test-Path -LiteralPath $BackupExe)) {
            Move-Item -LiteralPath $BackupExe -Destination $TargetExe -Force
        }
        throw
    }

    $newBat = Join-Path $extractDir 'update.bat'
    if ((Test-Path -LiteralPath $newBat) -and (Test-Path -LiteralPath $SelfBat)) {
        if ((Get-Sha256 $newBat) -ne (Get-Sha256 $SelfBat)) {
            $pendingBat = Join-Path $AppDir 'update.bat.new'
            Copy-Item -LiteralPath $newBat -Destination $pendingBat -Force
            try { Unblock-File -LiteralPath $pendingBat -ErrorAction SilentlyContinue } catch {}
            Write-Host '[*] Đã lên lịch cập nhật tự động cho chính update.bat khi thoát.' -ForegroundColor Cyan
        }
    }

    Write-Host ''
    Write-Host "[OK] Cập nhật thành công lên Bloody Roar 2 Reborn $($info.Tag)!" -ForegroundColor Green
    Write-Host '     Toàn bộ đĩa game (BR2RIP.bin), cấu hình (.ini), Save và Replay đều được giữ nguyên.' -ForegroundColor Green
    Wait-Exit 0 $true
} catch {
    Write-Host ''
    Write-Host "[LỖI] Cập nhật thất bại: $($_.Exception.Message)" -ForegroundColor Red
    Wait-Exit 1 $false
} finally {
    Cleanup-Temp
}
