# AutoLight derleme: exe + kurulum dosyası (Output\AutoLight-Setup.exe). Windows + Python 3.10+ ve Inno Setup 6 gerekir.
# OpenRGB motoru otomatik indirilir (resmi 1.1 portable). Elinizde varsa vendor\OpenRGB klasörüne koyarsanız indirmez.
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
$url = if ($env:OPENRGB_URL) { $env:OPENRGB_URL } else { "https://codeberg.org/OpenRGB/OpenRGB/releases/download/release_1.1/OpenRGB_1.1_Windows_64_8e16de2.zip" }
$ver = (Select-String -Path AutoLight.py -Pattern '^APP_VERSION\s*=\s*"(.+)"').Matches[0].Groups[1].Value
python -m pip install -r requirements.txt pyinstaller
if ($LASTEXITCODE -ne 0) { throw "pip kurulumu başarısız" }
python -m PyInstaller --noconfirm --clean --windowed --name AutoLight --hidden-import pystray._win32 `
  --collect-submodules openrgb --collect-submodules pycaw --collect-submodules comtypes AutoLight.py
if ($LASTEXITCODE -ne 0) { throw "PyInstaller başarısız" }
if (-not (Test-Path "vendor\OpenRGB\OpenRGB.exe")) {
  Invoke-WebRequest $url -OutFile openrgb.zip -UserAgent "Mozilla/5.0"
  Expand-Archive openrgb.zip -DestinationPath vendor\_tmp -Force
  $exe = Get-ChildItem vendor\_tmp -Recurse -Filter OpenRGB.exe | Select-Object -First 1
  if (-not $exe) { throw "İndirilen zip içinde OpenRGB.exe bulunamadı" }
  New-Item -ItemType Directory -Force vendor\OpenRGB | Out-Null
  Copy-Item "$($exe.DirectoryName)\*" vendor\OpenRGB -Recurse -Force
}
Copy-Item vendor\OpenRGB dist\AutoLight\OpenRGB -Recurse -Force
$iscc = @("${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe", "$env:ProgramFiles\Inno Setup 6\ISCC.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $iscc) { throw "Inno Setup 6 kurulu değil (jrsoftware.org)." }
& $iscc "/DAppVer=$ver" installer.iss
if ($LASTEXITCODE -ne 0) { throw "Inno Setup başarısız" }
Write-Host "Hazır: Output\AutoLight-Setup.exe"
