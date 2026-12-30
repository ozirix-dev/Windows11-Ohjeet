@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
cd /d "%SystemRoot%\System32" || exit /b 1
title Windows 11 - Käynnistyvät sovellukset
echo Käynnistyvät sovellukset
echo.
echo Katso, mitkä sovellukset käynnistyvät kirjautuessa.
echo Muuta vain yhtä tuntemaasi sovellusta kerrallaan. Jätä tietoturva ennalleen.
echo Voit palauttaa sovelluksen samasta kytkimestä.
echo.
start "" "ms-settings:startupapps"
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
