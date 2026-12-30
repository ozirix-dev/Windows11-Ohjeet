@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
cd /d "%SystemRoot%\System32" || exit /b 1
title Windows 11 - Verkkoyhteyden tarkistus
echo Verkkoyhteyden tarkistus
echo.
echo Tarkistetaan verkko, nimipalvelu ja yhteys osoitteeseen www.microsoft.com.
echo Odota hetki. Testi ei muuta asetuksia eikä tulosta IP-osoitteita.
echo.
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; try { $net=@(Get-NetIPConfiguration | Where-Object { $_.IPv4DefaultGateway -or $_.IPv6DefaultGateway }); if($net.Count){Write-Host 'Oletusyhdyskäytävä löytyi.'}else{Write-Host 'Yhdyskäytävää ei havaittu. Tarkista Wi-Fi tai verkkokaapeli.'}; $target='www.microsoft.com'; try { $ip=[Net.Dns]::GetHostAddresses($target); if(!$ip){throw 'DNS'}; Write-Host 'Nimihaku onnistui.' }catch{throw 'Nimihaku ei onnistunut. Kokeile samaa verkkoa toisella laitteella.'}; if(Test-NetConnection -ComputerName $target -Port 443 -InformationLevel Quiet -WarningAction SilentlyContinue){ Write-Host 'Yhteys Microsoftin porttiin 443 onnistui. Kokeile nyt ongelmasivua selaimella.' }else{throw 'Yhteys porttiin 443 ei onnistunut. Myös palomuuri tai kohdepalvelu voi estää testin.'} } catch { Write-Host $_.Exception.Message; exit 1 }"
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
