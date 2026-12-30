@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
cd /d "%SystemRoot%\System32" || exit /b 1
title Windows 11 - Koneen perustiedot
echo Koneen perustiedot
echo.
echo Näytetään malli, suoritin, muisti ja Windows-versio.
echo Tiedot jäävät tähän ikkunaan. Sarjanumeroa tai käyttäjänimeä ei kysytä.
echo.
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; try { $pc=Get-CimInstance Win32_ComputerSystem; $os=Get-CimInstance Win32_OperatingSystem; $cpu=Get-CimInstance Win32_Processor; $v=Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion'; if(!$pc -or !$os -or !$cpu){throw 'Kaikkia tietoja ei löytynyt.'}; Write-Host 'Valmistaja ja malli' $pc.Manufacturer $pc.Model; Write-Host 'Suoritin' $cpu.Name; Write-Host 'Muisti noin' ([math]::Round($pc.TotalPhysicalMemory/1GB,1)) 'Gt'; Write-Host $os.Caption $v.DisplayVersion $os.OSArchitecture; Write-Host ('Koontiversio {0}.{1}' -f $os.BuildNumber,$v.UBR) } catch { Write-Host $_.Exception.Message; exit 1 }"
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
