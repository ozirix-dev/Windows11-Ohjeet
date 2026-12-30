@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
cd /d "%SystemRoot%\System32" || exit /b 1
title Windows 11 - Vapauta levytilaa
echo Vapauta levytilaa
echo.
echo Windows näyttää tilankäytön. Valitse Väliaikaiset tiedostot.
echo Poista ensin kaikki rastit ja valitse vain kohteet, jotka tunnistat.
echo Jätä Lataukset ja Roskakori rauhaan. Tämä tiedosto ei poista mitään.
echo.
start "" "ms-settings:storagesense"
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
