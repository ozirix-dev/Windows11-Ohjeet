@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
chcp 65001 >nul
echo Avaa mikrofonin tietosuoja
echo Tämä apuri avaa vain ikkunan. Tee valinnat itse ohjeen mukaan.
start "" "ms-settings:privacy-microphone"
if errorlevel 1 (
  echo Avaaminen epäonnistui. Käytä kuvaohjetta.
  pause
  exit /b 1
)
exit /b 0
