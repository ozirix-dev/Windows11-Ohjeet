@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%SystemRoot%\System32" || exit /b 1
chcp 65001 >nul
title Roope - Windows 11
echo Hei Roope! Ladataan Microsoftin Autologon ja tarkistetaan allekirjoitus.
echo.
echo Kun automaattikirjautuminen on käytössä, kuka tahansa koneen
echo käynnistävä henkilö pääsee tilillesi.
echo.
echo 1. Tarkista, että Windows näyttää julkaisijana Microsoft Corporation.
echo 2. Hyväksy tarvittaessa käyttöehdot painamalla Agree.
echo 3. Tarkista, että Username-kentässä on oma käyttäjätunnuksesi.
echo 4. Kirjoita tilisi salasana vain Autologonin Password-kenttään.
echo    PIN-koodi ei kelpaa. Jos et tiedä salasanaa, sulje ikkuna.
echo 5. Paina Enable. Jos saat onnistumisilmoituksen, paina OK.
echo    Tallenna työt ja käynnistä tietokone itse uudelleen.
echo.
echo Voit perua asetuksen avaamalla tämän tiedoston ja valitsemalla Disable.
echo.
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; $ProgressPreference='SilentlyContinue'; $dir=Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString()); try { New-Item -ItemType Directory -Path $dir | Out-Null; $exe=Join-Path $dir 'Autologon.exe'; Invoke-WebRequest -UseBasicParsing -Uri 'https://live.sysinternals.com/Autologon.exe' -OutFile $exe -TimeoutSec 60; $sig=Get-AuthenticodeSignature -LiteralPath $exe; if ($sig.Status -ne 'Valid' -or $sig.SignerCertificate.GetNameInfo('SimpleName',$false) -ne 'Microsoft Corporation') { throw 'Microsoftin allekirjoitusta ei voitu vahvistaa.' }; Start-Process -FilePath $exe -WorkingDirectory $dir -Verb RunAs -Wait } catch { Write-Host $_.Exception.Message -ForegroundColor Yellow; exit 1 } finally { if ($exe) { Remove-Item -LiteralPath $exe -Force -ErrorAction SilentlyContinue }; [void](Remove-Item -LiteralPath $dir -ErrorAction SilentlyContinue) }"
if errorlevel 1 (
  echo Ohjelman avaaminen ei onnistunut tai se peruttiin.
  echo Tarkista verkkoyhteys. Jos ongelma jatkuu, pyydä apua.
  pause
  exit /b 1
)
exit /b 0
