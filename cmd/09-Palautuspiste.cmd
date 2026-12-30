@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
cd /d "%SystemRoot%\System32" || exit /b 1
title Windows 11 - Luo palautuspiste
echo Luo palautuspiste
echo.
echo Tarkista Windows-aseman suojaus. Kun suojaus on käytössä, valitse Luo.
echo Anna nimi ja odota vahvistusta. Pelkkä ikkunan avaus ei luo pistettä.
echo Palautuspiste ei korvaa omien tiedostojen varmuuskopiota.
echo.
start "" "%SystemRoot%\System32\SystemPropertiesProtection.exe"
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
