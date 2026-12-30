@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
cd /d "%SystemRoot%\System32" || exit /b 1
title Windows 11 - Levyn kunto
echo Levyn kunto
echo.
echo Näytetään fyysisten levyjen ilmoittama tila. Tietoja voi puuttua.
echo Jos levy varoittaa viasta, kopioi tärkeät tiedostot talteen heti.
echo Testi ei kirjoita levylle eikä mittaa nopeutta.
echo.
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; try { $drives=@(Get-PhysicalDisk); if(!$drives.Count){throw 'Levyjen tietoja ei saatu.'}; foreach($d in $drives){Write-Host '---'; Write-Host $d.FriendlyName $d.MediaType $d.BusType ([math]::Round($d.Size/1GB)) 'Gt'; $state=[string]$d.HealthStatus; Write-Host 'Tila' $state; if($state -eq 'Healthy'){Write-Host 'Windows ei ilmoita kuntovaroitusta. Tämä ei takaa levyn kuntoa.'}elseif($state -in 'Warning','Unhealthy'){Write-Host 'VAROITUS. Varmuuskopioi heti ennen muita toimia.'}else{Write-Host 'Kunto ei selvinnyt. Tarkista valmistajan työkalulla.'}; try{$r=Get-StorageReliabilityCounter -PhysicalDisk $d -ErrorAction Stop; if($null -ne $r.Temperature -and $r.Temperature -gt 0){Write-Host 'Lämpötila' $r.Temperature 'C'}else{Write-Host 'Lämpötilaa ei saatu.'}}catch{Write-Host 'Lisätietoja ei saatu tällä levyllä tai näillä oikeuksilla.'}} } catch { Write-Host $_.Exception.Message; exit 1 }"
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
