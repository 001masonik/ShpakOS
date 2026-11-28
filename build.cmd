@echo off
:: Builds ShpakOS_v<ver>.apbx from .\src  (AME Wizard needs a 7z archive with password "malte")
setlocal
cd /d "%~dp0"
set "VER=1.3"
set "SZ=%ProgramFiles%\7-Zip\7z.exe"
if not exist "%SZ%" ( echo 7-Zip not found: winget install 7zip.7zip & exit /b 1 )
if not exist "src\playbook.conf" ( echo src\playbook.conf missing & exit /b 1 )
:: Runtimes (DirectX, VC++, .NET) are not kept in src - take them from the released .apbx
if not exist "src\Executables\Runtimes\directx_Jun2010_redist.exe" (
  if exist "..\ShpakOS_v%VER%.apbx" (
    echo Unpacking runtimes from ..\ShpakOS_v%VER%.apbx ...
    "%SZ%" x "..\ShpakOS_v%VER%.apbx" -o"src" -pmalte "Executables\Runtimes\*" -y >nul
  ) else ( echo WARNING: src\Executables\Runtimes\*.exe missing - playbook will have no runtimes )
)
call "%~dp0tools\build-toolbox.cmd" || ( echo Toolbox build failed & exit /b 1 )
if exist "ShpakOS_v%VER%.apbx" del /q "ShpakOS_v%VER%.apbx"
pushd src
"%SZ%" a -t7z -mx=5 -mhe=on -pmalte "..\ShpakOS_v%VER%.apbx" * >nul
set "RC=%ERRORLEVEL%"
popd
if not "%RC%"=="0" ( echo 7-Zip error %RC% & exit /b 1 )
echo Built: ShpakOS_v%VER%.apbx
if /i not "%~1"=="nopause" pause
exit /b 0
