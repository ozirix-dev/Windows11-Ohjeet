@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
cd /d "%SystemRoot%\System32" || exit /b 1
title Windows 11 - Vaihda oletusselain
echo Vaihda oletusselain
echo.
echo Valitse asennettu selain, esimerkiksi Brave. Paina Aseta oletukseksi.
echo Kokeile verkkolinkkiä. Voit palauttaa aiemman selaimen samalla tavalla.
echo.
start "" "ms-settings:defaultapps"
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
