@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
cd /d "%SystemRoot%\System32" || exit /b 1
title Windows 11 - Windowsin järjestelmätiedostojen korjaus
echo Windowsin järjestelmätiedostojen korjaus
echo.
echo Tallenna työt, liitä laturi ja varmista internetyhteys.
echo Jos levy varoittaa viasta, keskeytä ja varmuuskopioi ensin.
echo DISM korjaa Windowsin komponenttivarastoa. SFC tarkistaa järjestelmätiedostot.
echo Windows voi pyytää järjestelmänvalvojan lupaa kahdesti.
echo Odota rauhassa. Älä sulje ikkunoita. Konetta ei käynnistetä uudelleen.
echo K = aloita korjaus. E = poistu tekemättä muutoksia.
echo.
"%SystemRoot%\System32\choice.exe" /C KE /N /M "Aloitetaanko korjaus? [K/E] "
if errorlevel 3 goto failed
if errorlevel 2 exit /b 0
if not errorlevel 1 exit /b 1
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; try { $sys=[Environment]::SystemDirectory; Write-Host '1/2 DISM käynnistyy. Odota.'; $d=Start-Process -FilePath (Join-Path $sys 'Dism.exe') -ArgumentList '/Online','/Cleanup-Image','/RestoreHealth' -WorkingDirectory $sys -Verb RunAs -Wait -PassThru; if($d.ExitCode -eq 3010){Write-Host 'Käynnistä kone uudelleen ja aja korjaus uudestaan. SFC jäi odottamaan.'; exit 0}; if($d.ExitCode -ne 0){throw ('DISM pysähtyi. Koodi {0}. SFC ei käynnistynyt.' -f $d.ExitCode)}; Write-Host '2/2 SFC käynnistyy. Lue tulos erillisessä ikkunassa.'; $s=Start-Process -FilePath (Join-Path $sys 'cmd.exe') -ArgumentList '/d /c sfc.exe /scannow & pause' -WorkingDirectory $sys -Verb RunAs -Wait -PassThru; if($s.ExitCode -ne 0){throw ('Tarkista SFC-ikkunan tulos. Koodi {0}.' -f $s.ExitCode)}; Write-Host 'Noudata SFC-ikkunan ilmoitusta. Ikkunan sulkeutuminen ei vahvista korjausta.' } catch { Write-Host $_.Exception.Message; exit 1 }"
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
