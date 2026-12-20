@echo off
setlocal
cd /d "%~dp0"
echo [1/3] Ghep cac phan (co the mat vai phut)...
if exist HermesBundled-win-x64.msixbundle del HermesBundled-win-x64.msixbundle
copy /b HermesBundled-win-x64.msixbundle.part* HermesBundled-win-x64.msixbundle >nul
echo [2/3] Kiem tra sha256...
powershell -NoProfile -Command "$h=(Get-FileHash HermesBundled-win-x64.msixbundle -Algorithm SHA256).Hash.ToLower(); if($h -ne '7b4657cdd9f1f25d765135d4b6855abe0c5e91b2e4f4023d5d700f516fa1d5a6'){Write-Host 'SAI HASH' -ForegroundColor Red; exit 1}else{Write-Host 'Hash OK' -ForegroundColor Green}"
if errorlevel 1 exit /b 1
echo [3/3] Cai dat (App Installer)...
powershell -NoProfile -Command "Add-AppxPackage -Path '%CD%\HermesBundled-win-x64.msixbundle'"
echo Neu bao loi chu ky/khong tin cay: xem README.md
