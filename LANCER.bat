@echo off
cd /d "%~dp0"
echo === 1/4 : creation des fichiers Android ===
call flutter create --org com.lawwin --project-name lawwin_coloring --platforms android .
echo === 2/4 : telechargement des paquets ===
call flutter pub get
echo === 3/4 : recherche du telephone Android ===
set DEV=
for /f "usebackq delims=" %%i in (`powershell -NoProfile -Command "$d = (flutter devices --machine 2>$null | Out-String | ConvertFrom-Json) | Where-Object { $_.targetPlatform -like 'android*' } | Select-Object -First 1; if ($d) { $d.id }"`) do set DEV=%%i
if "%DEV%"=="" (
  echo.
  echo AUCUN TELEPHONE ANDROID TROUVE.
  echo Branche le telephone en USB, active le debogage USB et accepte la fenetre sur le telephone, puis relance ce fichier.
  call flutter devices
  pause
  exit /b 1
)
echo Telephone trouve : %DEV%
echo === 4/4 : installation et lancement sur le telephone ===
call flutter run -d %DEV%
pause
