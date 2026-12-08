@echo off
net session >nul 2>&1 || (echo Right-click this file and choose "Run as administrator". & pause & exit /b 1)
set "DIR=%ProgramFiles%\ClassicExplorer-Watercolor"
set "KEY=HKCR\CLSID\{E2A7D55E-1658-4B9E-9FCA-6ABCE8B1A2B7}\InprocServer32"
set "OLD="
for /f "tokens=2,*" %%a in ('reg query "%KEY%" /ve 2^>nul') do set "OLD=%%b"
if not defined OLD (echo Classic Explorer is not registered, so there is nothing to compare with. Nothing changed. & pause & exit /b 1)
mkdir "%DIR%" 2>nul
echo "%OLD%" | find /i "ClassicExplorer-Watercolor" >nul || (>"%DIR%\previous.txt" echo %OLD%)
rem a new folder each time: the copy Explorer has loaded cannot be overwritten
set "NEW=%DIR%\%RANDOM%%RANDOM%"
mkdir "%NEW%" 2>nul
copy /y "%~dp0ClassicExplorer.dll" "%NEW%\" >nul || (echo Could not copy the DLL. Nothing changed. & pause & exit /b 1)
regsvr32 /s "%NEW%\ClassicExplorer.dll" || (echo Could not register the test DLL. & pause & exit /b 1)
echo Test DLL registered. Your old one is still at "%OLD%".
echo Sign out and sign back in, then open a folder.
pause
