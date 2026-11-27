$ErrorActionPreference = 'Stop'
$ProjectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$GradleVersion = '9.6.0'
$ToolsDir = Join-Path $ProjectRoot '.build-tools'
$GradleHome = Join-Path $ToolsDir "gradle-$GradleVersion"
$GradleZip = Join-Path $ToolsDir "gradle-$GradleVersion-bin.zip"
$GradleBat = Join-Path $GradleHome 'bin\gradle.bat'

function Stop-Build([string]$Message) {
    Write-Host "`n[LOI] $Message" -ForegroundColor Red
    Read-Host 'Nhan Enter de dong'
    exit 1
}

Write-Host '=== LIFEOS: TAO DEBUG APK ===' -ForegroundColor Cyan
Write-Host "Thu muc du an: $ProjectRoot"

# Locate Java. Android Studio normally bundles a suitable JDK (JBR).
if (-not (Get-Command java -ErrorAction SilentlyContinue)) {
    $JbrCandidates = @(
        (Join-Path $env:ProgramFiles 'Android\Android Studio\jbr'),
        (Join-Path $env:LOCALAPPDATA 'Programs\Android Studio\jbr')
    )
    foreach ($Candidate in $JbrCandidates) {
        if (Test-Path (Join-Path $Candidate 'bin\java.exe')) {
            $env:JAVA_HOME = $Candidate
            $env:Path = (Join-Path $Candidate 'bin') + ';' + $env:Path
            break
        }
    }
}
if (-not (Get-Command java -ErrorAction SilentlyContinue)) {
    Stop-Build 'Khong tim thay Java. Hay cai Android Studio/JDK 17 tro len, sau do chay lai.'
}
$JavaVersionText = (& java -version 2>&1 | Out-String)
if ($JavaVersionText -match 'version "(\d+)') {
    $JavaMajor = [int]$Matches[1]
    if ($JavaMajor -lt 17) {
        Stop-Build "Java $JavaMajor qua cu. Can JDK 17 tro len (khuyen nghi JDK 21)."
    }
}
Write-Host 'Java: OK' -ForegroundColor Green

# Locate Android SDK and validate the required platform/build-tools.
$Sdk = $env:ANDROID_HOME
if (-not $Sdk) { $Sdk = $env:ANDROID_SDK_ROOT }
if (-not $Sdk) {
    $DefaultSdk = Join-Path $env:LOCALAPPDATA 'Android\Sdk'
    if (Test-Path $DefaultSdk) { $Sdk = $DefaultSdk }
}
if (-not $Sdk -or -not (Test-Path (Join-Path $Sdk 'platforms\android-36\android.jar'))) {
    Stop-Build 'Chua tim thay Android SDK Platform 36. Mo Android Studio > Tools > SDK Manager, cai Android SDK Platform 36 va Build-Tools 36.0.0. Neu SDK nam o vi tri khac, dat bien ANDROID_HOME den thu muc SDK.'
}
if (-not (Test-Path (Join-Path $Sdk 'build-tools\36.0.0\aapt.exe'))) {
    Stop-Build 'Thieu Android SDK Build-Tools 36.0.0. Hay cai trong Android Studio > Tools > SDK Manager > SDK Tools.'
}
$env:ANDROID_HOME = $Sdk
$env:ANDROID_SDK_ROOT = $Sdk
Write-Host "Android SDK: $Sdk" -ForegroundColor Green

# Download the exact Gradle version required by Android Gradle Plugin 9.4.0.
New-Item -ItemType Directory -Force -Path $ToolsDir | Out-Null
if (-not (Test-Path $GradleBat)) {
    if (-not (Test-Path $GradleZip)) {
        Write-Host "Dang tai Gradle $GradleVersion tu may chu chinh thuc..." -ForegroundColor Yellow
        try {
            [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
            Invoke-WebRequest -Uri "https://services.gradle.org/distributions/gradle-$GradleVersion-bin.zip" -OutFile $GradleZip
        } catch {
            Stop-Build "Khong tai duoc Gradle. Kiem tra ket noi Internet roi chay lai. Chi tiet: $($_.Exception.Message)"
        }
    }

    # Verify the archive against Gradle's published SHA-256 checksum.
    try {
        $ExpectedHash = (Invoke-RestMethod -Uri "https://services.gradle.org/distributions/gradle-$GradleVersion-bin.zip.sha256").Trim().ToLowerInvariant()
        $ActualHash = (Get-FileHash -Algorithm SHA256 -Path $GradleZip).Hash.ToLowerInvariant()
        if ($ExpectedHash -ne $ActualHash) {
            Remove-Item $GradleZip -Force
            Stop-Build 'Ma SHA-256 cua goi Gradle khong khop. Da xoa file tai ve de tranh su dung goi hong.'
        }
    } catch {
        Stop-Build "Khong the xac minh goi Gradle: $($_.Exception.Message)"
    }

    Write-Host 'Dang giai nen Gradle...' -ForegroundColor Yellow
    Expand-Archive -Path $GradleZip -DestinationPath $ToolsDir -Force
}
if (-not (Test-Path $GradleBat)) {
    Stop-Build 'Khong tim thay gradle.bat sau khi giai nen. Hay xoa thu muc .build-tools va chay lai.'
}

Write-Host 'Dang bien dich LIFEOS. Lan dau co the mat nhieu thoi gian vi can tai thu vien...' -ForegroundColor Cyan
Push-Location $ProjectRoot
try {
    & $GradleBat --no-daemon --stacktrace :app:assembleDebug
    if ($LASTEXITCODE -ne 0) {
        Stop-Build 'Gradle build that bai. Hay gui toan bo noi dung loi phia tren de kiem tra.'
    }
} finally {
    Pop-Location
}

$BuiltApk = Join-Path $ProjectRoot 'app\build\outputs\apk\debug\app-debug.apk'
if (-not (Test-Path $BuiltApk)) {
    Stop-Build 'Gradle bao thanh cong nhung khong tim thay app-debug.apk.'
}
$OutputApk = Join-Path $ProjectRoot 'LIFEOS-debug.apk'
Copy-Item $BuiltApk $OutputApk -Force
Write-Host "`nTHANH CONG! APK da tao: $OutputApk" -ForegroundColor Green
Write-Host 'Chep LIFEOS-debug.apk sang dien thoai Android va mo file de cai dat.'
Read-Host 'Nhan Enter de dong'
