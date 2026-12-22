@echo off
cd /d "%~dp0"
if not exist "android\key.properties" (
  echo Lance d'abord CREER-CLE-PLAY.bat pour creer la cle de signature.
  pause
  exit /b 1
)
echo === Construction du fichier pour Google Play (.aab) ===
call flutter build appbundle --release
if errorlevel 1 (
  echo La construction a echoue. Envoie une capture de cette fenetre a Claude.
  pause
  exit /b 1
)
echo.
echo Fichier pret : build\app\outputs\bundle\release\app-release.aab
explorer "build\app\outputs\bundle\release"
pause
