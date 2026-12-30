@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
cd /d "%SystemRoot%\System32" || exit /b 1
title Windows 11 - Windows Updaten vianmääritys
echo Windows Updaten vianmääritys
echo.
echo Avaa Muut vianmääritykset. Etsi Windows Update ja valitse Suorita.
echo Lue ehdotukset ennen hyväksymistä. Windows voi avata Ohjeita-sovelluksen.
echo Tämä tiedosto ei tyhjennä päivityshistoriaa eikä asenna päivityksiä.
echo.
start "" "ms-settings:troubleshoot"
if errorlevel 1 goto failed
echo.
echo Voit sulkea tämän ikkunan painamalla mitä tahansa näppäintä.
pause >nul
exit /b 0
:failed
echo.
echo Toiminto keskeytyi tai epäonnistui. Kirjaa mahdollinen virhekoodi.
echo Älä ohita suojausvaroituksia. Katso kuvaohjeen vaihtoehtoinen reitti.
pause
exit /b 1
