@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
chcp 65001 >nul
echo Avaa Tiedostohistoria
echo Tämä apuri avaa vain ikkunan. Tee valinnat itse ohjeen mukaan.
start "" "%SystemRoot%\System32\control.exe" /name Microsoft.FileHistory
if errorlevel 1 (
  echo Avaaminen epäonnistui. Käytä kuvaohjetta.
  pause
  exit /b 1
)
exit /b 0
