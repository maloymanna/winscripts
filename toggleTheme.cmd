@echo off
REM Toggle Windows Theme
setlocal

REM === Windows Theme ===
echo "Checking current Windows theme..."

REM LINT:IGNORE S020
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v AppsUseLightTheme | find "0x1" >nul
REM Detect LIGHT(0x1)
if "%errorlevel%"=="0" (
	echo "Windows: LIGHT -> DARK"
	REM LINT:IGNORE S020
	reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v AppsUseLightTheme /t REG_DWORD /d 0 /f >nul
	if errorlevel 1 (
		echo Failed to set Dark theme
		exit /b 1
	)
	REM LINT:IGNORE S020
	reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v SystemUsesLightTheme /t REG_DWORD /d 0 /f >nul
	if errorlevel 1 (
		echo Failed to set Dark theme
		exit /b 1
	)
	goto done
)

REM LINT:IGNORE S020
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v SystemUsesLightTheme | find "0x0" >nul

REM Detect DARK(1x0)
if "%errorlevel%"=="0" (
	echo "Windows: DARK -> LIGHT"
	REM LINT:IGNORE S020
	reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v AppsUseLightTheme /t REG_DWORD /d 1 /f >nul
	if errorlevel 1 (
		echo Failed to set Light theme
		exit /b 1
	)
	REM LINT:IGNORE S020
	reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v SystemUsesLightTheme /t REG_DWORD /d 1 /f >nul
	if errorlevel 1 (
		echo Failed to set Light theme
		exit /b 1
	)
	goto done
)
echo "Windows theme: UNKNOWN (no change)"

:done
REM Restart explorer to repaint
tasklist /FI "IMAGENAME eq explorer.exe" 2>NUL | find /I "explorer.exe" >NUL
if "%ERRORLEVEL%"=="0" (
	taskkill /IM explorer.exe /FI "USERNAME eq %USERNAME%" /F >nul
	timeout /t 2 /nobreak >nul
)
start explorer.exe

echo "Done."

REM Call the PowerShell script to update the icon
REM powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0toggleThemeIcon.ps1"

REM Check if Notepad++ is running
tasklist /FI "IMAGENAME eq notepad++.exe" /NH | find /I "notepad++.exe" >nul
set "notepadRunning=%ERRORLEVEL%"

REM If it was running, restart it after theme change
if "%notepadRunning%"=="0" (
	echo Notepad++ is running. Restarting it after theme change.
	tasklist /FI "IMAGENAME eq notepad++.exe" 2>NUL | find /I "notepad++.exe" >NUL
	if not errorlevel 1 (
		taskkill /IM notepad++.exe /FI "USERNAME eq %USERNAME%" /F >nul
		timeout /t 2 /nobreak >nul
		start "" "%ProgramFiles%\Notepad++\notepad++.exe"
	)

) else (
	echo Notepad++ is not running. No restart needed.
)
exit /b 0
endlocal