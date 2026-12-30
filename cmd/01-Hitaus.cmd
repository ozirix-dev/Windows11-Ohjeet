@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
cd /d "%SystemRoot%\System32" || exit /b 1
title Windows 11 - Miksi kone hidastelee?
echo Miksi kone hidastelee?
echo.
echo Avataan Tehtävienhallinta. Mitataan kuormitusta noin 10 sekuntia.
echo Ohjelmia ei suljeta. Seuraa Suorituskyky-näkymää vielä minuutin ajan.
echo.
start "" "%SystemRoot%\System32\Taskmgr.exe"
if errorlevel 1 goto failed
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; try { $os=Get-CimInstance Win32_OperatingSystem; if (!$os.TotalVisibleMemorySize) { throw 'Muistin määrää ei saatu.' }; Write-Host ('Muistia käytössä noin {0} prosenttia.' -f [math]::Round(100*(1-$os.FreePhysicalMemory/$os.TotalVisibleMemorySize))); $samples=foreach($i in 1..5){ Start-Sleep -Seconds 2; $v=(Get-CimInstance Win32_PerfFormattedData_PerfOS_Processor -Filter 'Name=''_Total''').PercentProcessorTime; if($null -eq $v){throw 'Katso suorittimen kuormitus Tehtävienhallinnasta.'}; [int]$v }; Write-Host ('Suorittimen kuormitus, viiden näytteen keskiarvo {0} prosenttia.' -f [math]::Round(($samples | Measure-Object -Average).Average)); Write-Host 'Yksi mittaus ei vielä kerro hidastelun syytä.' } catch { Write-Host $_.Exception.Message; exit 1 }"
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
