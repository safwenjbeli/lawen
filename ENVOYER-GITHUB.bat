@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ==========================================================
echo   Envoi de l'app Lawwin sur GitHub
echo ==========================================================
echo.

where git >nul 2>nul
if errorlevel 1 (
  echo Git n'est pas installe.
  echo Installe-le depuis https://git-scm.com/download/win puis relance ce fichier.
  pause
  exit /b 1
)

rem --- 1. identite Git (une seule fois sur ce PC) ---
for /f "delims=" %%a in ('git config --global user.name 2^>nul') do set "GNAME=%%a"
if not defined GNAME (
  set /p GNAME=Ton nom pour GitHub : 
  call git config --global user.name "%%GNAME%%"
)
for /f "delims=" %%a in ('git config --global user.email 2^>nul') do set "GMAIL=%%a"
if not defined GMAIL (
  set /p GMAIL=Ton e-mail GitHub : 
  call git config --global user.email "%%GMAIL%%"
)

rem --- 2. depot local ---
if not exist ".git" (
  git init
  git branch -M main
)

rem --- 3. adresse du depot GitHub ---
set "URL="
for /f "delims=" %%a in ('git remote get-url origin 2^>nul') do set "URL=%%a"
if not defined URL (
  echo.
  echo Cree d'abord un depot VIDE sur https://github.com/new
  echo ^(sans README, sans .gitignore^), puis copie son adresse.
  echo Exemple : https://github.com/ton-compte/lawwin.git
  echo.
  set /p URL=Colle l'adresse du depot : 
  call git remote add origin "%%URL%%"
)
echo Depot : %URL%

rem --- 4. securite : jamais la cle de signature ---
if exist "android\key.properties" (
  git check-ignore -q "android\key.properties" || (
    echo ATTENTION : android\key.properties n'est pas ignore. Envoi annule.
    pause
    exit /b 1
  )
)

rem --- 5. envoi ---
git add -A
git commit -m "Lawwin - mise a jour du %date%" || echo (rien de nouveau a enregistrer)
git branch -M main
echo.
echo Envoi en cours... Une fenetre GitHub peut s'ouvrir pour te connecter.
git push -u origin main
if errorlevel 1 (
  echo.
  echo L'envoi a echoue. Verifie l'adresse du depot et ta connexion GitHub,
  echo ou envoie une capture de cette fenetre a Claude.
  pause
  exit /b 1
)
echo.
echo C'est envoye ! Pour ajouter ton ami : sur github.com, ouvre le depot,
echo Settings ^> Collaborators ^> Add people.
pause
