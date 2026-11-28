@echo off
setlocal EnableExtensions EnableDelayedExpansion
chcp 65001 >nul
cd /d "%~dp0"
title ShpakOS - publish to GitHub
set "VER=1.3"
set "APBX_IN=%~dp0..\ShpakOS_v%VER%.apbx"

echo ==== ShpakOS publisher ====
echo.

:: ---------- tools ----------
set "NEED_RESTART=0"
where git >nul 2>&1 || ( echo Installing Git... & winget install --id Git.Git -e --silent --accept-package-agreements --accept-source-agreements & set "NEED_RESTART=1" )
where gh  >nul 2>&1 || ( echo Installing GitHub CLI... & winget install --id GitHub.cli -e --silent --accept-package-agreements --accept-source-agreements & set "NEED_RESTART=1" )
set "SZ=%ProgramFiles%\7-Zip\7z.exe"
if not exist "%SZ%" ( echo Installing 7-Zip... & winget install --id 7zip.7zip -e --silent --accept-package-agreements --accept-source-agreements )
if "%NEED_RESTART%"=="1" (
  echo.
  echo Tools were installed. Close this window and run publish.cmd again.
  pause & exit /b 0
)
if not exist "%SZ%" ( echo 7-Zip not found. & pause & exit /b 1 )

:: ---------- login ----------
gh auth status >nul 2>&1 || gh auth login --web --git-protocol https
gh auth status >nul 2>&1 || ( echo GitHub login failed. & pause & exit /b 1 )
for /f "delims=" %%u in ('gh api user --jq .login') do set "GHUSER=%%u"
echo Logged in as: %GHUSER%

set "REPO=ShpakOS"
set /p "REPO=Repository name [ShpakOS]: "
if "%REPO%"=="" set "REPO=ShpakOS"
echo Repository: %GHUSER%/%REPO%
echo.

:: ---------- sources (unpacked from the .apbx) ----------
if not exist "src\playbook.conf" (
  if not exist "%APBX_IN%" ( echo Put ShpakOS_v%VER%.apbx next to this folder: %APBX_IN% & pause & exit /b 1 )
  echo Unpacking ShpakOS_v%VER%.apbx into src ...
  "%SZ%" x "%APBX_IN%" -o"src" -pmalte -y >nul || ( echo Unpack failed & pause & exit /b 1 )
)

:: point the Toolbox update check at this repository
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\stamp-repo.ps1" -Repo "%GHUSER%/%REPO%" || ( echo Stamp failed & pause & exit /b 1 )

:: ---------- build ----------
call build.cmd nopause || ( echo Build failed & pause & exit /b 1 )

:: ---------- git ----------
if not exist ".git" (
  git init -b main >nul
  git config user.name >nul 2>&1 || git config user.name "%GHUSER%"
  git config user.email >nul 2>&1 || git config user.email "%GHUSER%@users.noreply.github.com"
)
git add -A
git commit -m "ShpakOS v%VER%" >nul 2>&1

gh repo view "%GHUSER%/%REPO%" >nul 2>&1
if errorlevel 1 (
  echo Creating repository %GHUSER%/%REPO% ...
  gh repo create "%REPO%" --public --description "ShpakOS - clean, private Windows 10/11 playbook for AME Wizard" --source . --remote origin --push || ( echo Repo creation failed & pause & exit /b 1 )
) else (
  git remote get-url origin >nul 2>&1 || git remote add origin "https://github.com/%GHUSER%/%REPO%.git"
  git push -u origin main || ( echo Push failed & pause & exit /b 1 )
)

:: ---------- release ----------
gh release view "v%VER%" -R "%GHUSER%/%REPO%" >nul 2>&1
if errorlevel 1 (
  gh release create "v%VER%" "ShpakOS_v%VER%.apbx" -R "%GHUSER%/%REPO%" --title "ShpakOS v%VER%" --notes-file RELEASE_NOTES.md
) else (
  gh release upload "v%VER%" "ShpakOS_v%VER%.apbx" -R "%GHUSER%/%REPO%" --clobber
)

echo.
echo Done: https://github.com/%GHUSER%/%REPO%
start "" "https://github.com/%GHUSER%/%REPO%/releases"
pause
