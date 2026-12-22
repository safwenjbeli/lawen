@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ==========================================================
echo  Creation de la cle de signature Google Play pour Lawwin
echo ==========================================================
echo.
if exist "android\key.properties" (
  echo Une cle existe deja ^(android\key.properties^). Rien a faire.
  pause
  exit /b 0
)
set "KEYTOOL=C:\Program Files\Android\Android Studio\jbr\bin\keytool.exe"
if not exist "%KEYTOOL%" (
  echo keytool introuvable : "%KEYTOOL%"
  pause
  exit /b 1
)
set "STORE=%USERPROFILE%\lawwin-upload-key.jks"
echo Choisis un mot de passe (6 caracteres minimum).
echo NOTE-LE et GARDE-LE : sans lui, tu ne pourras plus mettre l'app a jour.
set /p PW=Mot de passe : 
"%KEYTOOL%" -genkeypair -v -keystore "%STORE%" -storetype JKS -keyalg RSA -keysize 2048 -validity 10000 -alias upload -storepass "%PW%" -keypass "%PW%" -dname "CN=Lawwin"
if errorlevel 1 (
  echo La creation de la cle a echoue.
  pause
  exit /b 1
)
(
  echo storePassword=%PW%
  echo keyPassword=%PW%
  echo keyAlias=upload
  echo storeFile=%STORE:\=/%
) > "android\key.properties"
set PW=
echo.
echo Cle creee : %STORE%
echo FAIS UNE COPIE de ce fichier .jks (cle USB, Google Drive...) et garde ton mot de passe.
pause
