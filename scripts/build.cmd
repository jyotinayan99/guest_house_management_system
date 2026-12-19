@echo off
setlocal
cd /d "%~dp0.."
set "VS="
set "PATH=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer;%PATH%"
for /f "usebackq tokens=*" %%i in (`vswhere.exe -latest -products * -version "[17.0,18.0)" -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do set "VS=%%i"
if not defined VS (
 echo Install Visual Studio 2022 with Desktop development with C++.
 exit /b 1
)
call "%VS%\Common7\Tools\VsDevCmd.bat" -arch=x86 || exit /b 1
cd /d "%~dp0.."
if /i "%~1"=="desktop" goto desktop
if /i "%~1"=="demo" goto desktop
if not exist out mkdir out
pushd out
set "compiler=cl /nologo /EHsc /std:c++17 /W4 /utf-8 ..\native\application\FrontDesk.cpp"
%compiler% ..\tests\FrontDeskTests.cpp /Fe:FrontDeskTests.exe && FrontDeskTests.exe
if errorlevel 1 goto failed
%compiler% ..\native\cli\Main.cpp /Fe:GuestHouse.exe
if errorlevel 1 goto failed
popd
if /i "%~1"=="run" out\GuestHouse.exe
exit /b %errorlevel%
:failed
popd
exit /b 1
:desktop
set "targetPlatform=Win32"
if /i "%~1"=="demo" set "targetPlatform=x64"
msbuild GuestHouseManagement.sln /m /p:Configuration=Debug /p:Platform=%targetPlatform%
if errorlevel 1 exit /b 1
if /i not "%~1"=="demo" exit /b 0
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File scripts\New-DemoDatabase.ps1
if errorlevel 1 exit /b 1
start "" "out\x64\Debug\GuestHouseManagement.exe" --demo
exit /b %errorlevel%
