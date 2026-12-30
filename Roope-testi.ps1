#requires -Version 5.1
<#
Roope-testi 3.1 | Windows11-Ohjeet v1.1.1
Käyttö tavallisessa PowerShellissä: .\Roope-testi.ps1
-Repo voi osoittaa myös purettuun 1.1.1-pakettiin.
Perustesti ei suorita alkuperäisiä CMD-tiedostoja.
Windowsissa cmd.exe suorittaa ainoastaan rajattuja kopioita. Muualla käytetään mallia.
-Hiekkalaatikko käynnistää lisäksi erillisen Windows Sandboxin, jos se on jo asennettu.
Vain siellä ajetaan 8 uutta alkuperäistä apuria. Tarkista ikkunat itse yksi kerrallaan.
Hiekkalaatikosta voi puuttua Windows-toimintoja. Älä ohita suojausvaroituksia.
#>
[CmdletBinding()]
param([string]$Repo=$PSScriptRoot,[switch]$Hiekkalaatikko)
$ErrorActionPreference='Stop'
$onWin=[Environment]::OSVersion.Platform -eq [PlatformID]::Win32NT
$manifest=@'
104afc0eebbeb453d4a9f7983742fa3ae247c426a17d93c34c193f369e4cff68  01-Hitaus.cmd
7bab8d0cd5fdf318fe6c546011f873aff4aca7b910f8962ec0eb0018e4443eb1  02-Kaynnistys.cmd
7221ef7fdb39cc4793da689406f394a41fcfe529508b423c7057aa48a1729645  03-Levytila.cmd
4e96c7a42d86c5d96d142258048689fccfca3dbb8a32f3b28dfe9320a6a1db1d  04-Korjaus.cmd
5acf25524362ecb87357014ae16d882d8c43a0092c9f4c63facdca1411469ea8  05-Paivitykset.cmd
c05aa9a2c3dacda7ba1a0e09cc0f1b2de69b22e3cfa9b7d3d7b9e3b08744f0e7  06-Verkko.cmd
37c212baf85db36e848b349d84af6a892233b05f01a883d2c75fdc4b63ca4a26  07-Laitetiedot.cmd
b0154fd318c2127f924d9f2cc0f6ca69ac9a4f4a9f4ca9f90c1d32cbc682207a  08-Selain.cmd
a30d21e3e2c7257294eee4f6fa839e57741e31995373fa8ec18213dac61f9bb4  09-Palautuspiste.cmd
03aab00f6cd6fc166b0fb38a6224958942cdd53a2a4e92f2acfd35b1faf7be91  10-SSD.cmd
2e32cb44bb8e014e9555103b7c0e05ad9571139b337ee802e966c3fd6ef35e9c  11-Tulostin.cmd
92e2394cd28776046650c172b369235d8c5dbd92bdace562ee40098c593333e9  12-Bluetooth.cmd
3e5826deb20a55137ae8fc7a3b57565facb52670e4ba8fdbe98917a3aad6d142  13-Aani.cmd
5f267d991fbed1e6b1af8f20c35d61910af5a6d134fbdad1f36a6731416af12d  14-Kamera.cmd
edbf7b778fdb0ed6b91ec315ab7c5e824d49addd5b3a5ebd6fc082aec6ffc0a3  16-Varmistus.cmd
22da15ca7452fbffb7e526d1ca3f1b09d139ffe7259c407a92bf203db5297a38  17-Kuvat.cmd
42e01a5f72dc285843266c8aac515ec9790c5f231f129c1d1f61acc2d3c76947  19-Virustorjunta.cmd
abfc8175422dd5ae86e138db5c97f3c5266b9e78f61fde70296a81edc2a90f36  20-Palautus.cmd
86eddcb6ae218f76b42f8c3d0e01fc7a13369556a3ce28a7e7dd9625a00d785f  Roope-Autologin.cmd
'@
function Get-BytesHash([byte[]]$bytes) {
    $sha=[Security.Cryptography.SHA256]::Create()
    try { [BitConverter]::ToString($sha.ComputeHash($bytes)).Replace('-','') }
    finally { $sha.Dispose() }
}
$root=(Get-Item -LiteralPath $Repo).FullName
$sub=Join-Path $root 'cmd'
if (![IO.Directory]::Exists($sub)) { $sub=$root }
$originals=[ordered]@{}
$psParts=@{}
$commands=@{}
$utf8=[Text.UTF8Encoding]::new($false,$true)
Write-Host 'ROOPE-TESTI 3.1 | v1.1.1 | Kuivaharjoitus'
foreach ($row in ($manifest -split '\r?\n')) {
    $hash,$name=$row -split '  ',2
    $parent=if ($name -eq 'Roope-Autologin.cmd') {$root} else {$sub}
    $file=Join-Path $parent $name
    if (![IO.File]::Exists($file)) {throw "Puuttuu $file. Tarvitset version 1.1.1."}
    $bytes=[IO.File]::ReadAllBytes($file)
    if ((Get-BytesHash $bytes) -ne $hash) {throw "SHA-256 poikkeaa versiosta 1.1.1 ($name). Testaus keskeytetty."}
    $originals[$name]=@{Path=$file;Hash=$hash;Body=$utf8.GetString($bytes)}
}
if ($originals.Count -ne 19) {throw 'Virheellinen tiedostoluettelo'}
Write-Host 'SHA-256 19/19'
# Testikopioihin pääsee vain sallittuja haaroja ja kiinteitä merkkijonoja.
function ConvertTo-Probe($name,$text) {
    foreach ($raw in ($text -split '\r?\n')) {
        $line=$raw.Trim()
        switch -Regex -CaseSensitive ($line) {
            '^(?:@echo off|setlocal(?: EnableExtensions DisableDelayedExpansion)?|exit /b [01]|\))$' {$line;break}
            '^if (?:not )?errorlevel [123] (?:goto failed|exit /b [01]|\()$' {
                $line
                if ($line.EndsWith('(')) {'echo F'}
                break
            }
            '^:failed$' {':failed';'echo F';break}
            '^cd /d "%SystemRoot%\\System32" \|\| exit /b 1$' {'call :mock D @D@ || exit /b 1';break}
            '^start "" "' {'call :mock S @S@';break}
            '^"%SystemRoot%\\System32\\choice\.exe" /C KE ' {'call :mock C @C@';break}
            '^"%SystemRoot%\\System32\\WindowsPowerShell\\v1\.0\\powershell\.exe" -NoLogo -NoProfile -NonInteractive -Command "([^"]+)"$' {
                $src=$Matches[1]
                $errors=$null
                $null=[Management.Automation.Language.Parser]::ParseInput($src,[ref]$null,[ref]$errors)
                if ($errors.Count -or $psParts.ContainsKey($name.Substring(0,2))) {throw "PowerShell-virhe $name"}
                $psParts[$name.Substring(0,2)]=$src
                'call :mock P @P@'
                break
            }
            '^(?:$|echo[ .]|title |chcp 65001 >nul$|pause(?: >nul)?$)' {break}
            default {throw "Tuntematon rivi tiedostossa $name ($line)"}
        }
    }
    'exit /b 99'
}
foreach ($name in $originals.Keys) {
    if ($name -eq 'Roope-Autologin.cmd') {
        $prefix=($originals[$name].Body -split '\r?\n')[0..2]
        if ($prefix[0] -cne '@echo off' -or $prefix[1] -cne 'setlocal EnableExtensions DisableDelayedExpansion' -or
            $prefix[2] -cne 'cd /d "%SystemRoot%\System32" || exit /b 1') {
            throw 'Autologinin on pysähdyttävä ennen muita toimintoja, jos System32 ei avaudu.'
        }
    }
    $commands[$name]=@(ConvertTo-Probe $name $originals[$name].Body)
}
if ($psParts.Count -ne 6) {throw 'PowerShell-osia puuttuu'}
function Invoke-BranchModel([string[]]$lines) {
    $rc=0
    $trace=''
    for ($i=0;$i -lt $lines.Count;$i++) {
        $line=$lines[$i]
        if ($line -match '^call :mock ([DSCP]) (\d+)(.*)$') {
            $trace+=$Matches[1]
            $rc=[int]$Matches[2]
            if ($Matches[3] -eq ' || exit /b 1' -and $rc -ne 0) {return "$trace/1"}
        } elseif ($line -match '^if (not )?errorlevel (\d+) (.+)$') {
            $take=($rc -ge [int]$Matches[2]) -xor [bool]$Matches[1]
            $action=$Matches[3]
            if ($action -eq '(') {
                if (!$take) {$i=[array]::IndexOf($lines,')',$i+1);if($i -lt 0){throw 'Sulku puuttuu'}}
            } elseif ($take) {
                if ($action -eq 'goto failed') {
                    $i=[array]::IndexOf($lines,':failed',$i+1)
                    if ($i -lt 0) {throw 'Virhepolku puuttuu'}
                } elseif ($action -match '^exit /b ([01])$') {return "$trace/$($Matches[1])"}
                else {throw "Tuntematon ehto $action"}
            }
        } elseif ($line -eq 'echo F') {$trace+='F'}
        elseif ($line -match '^exit /b (\d+)$') {return "$trace/$($Matches[1])"}
        elseif ($line -notmatch '^(?:@echo off|setlocal.*|:failed|\))$') {throw "Tuntematon toiminto $line"}
    }
    throw 'Paluukoodi puuttuu'
}
function Invoke-WindowsProbe([string[]]$lines) {
    $probe=Join-Path $work 'koe.cmd'
    $content=($lines + @(':mock','echo %1','exit /b %2','')) -join "`r`n"
    foreach ($row in $lines) {
        if ($row -cnotmatch '^(?:@echo off|setlocal EnableExtensions DisableDelayedExpansion|:failed|echo F|exit /b (?:[01]|99)|call :mock [DSCP] (?:[0123]|255)(?: \|\| exit /b 1)?|if (?:not )?errorlevel [123] (?:goto failed|exit /b [01]|\()|\)|cd /d "(?:missing|existing)" 2>nul \|\| exit /b 1|echo OK)$') {
            throw 'Kopio hylätty'
        }
    }
    $stream=[IO.File]::Open($probe,'CreateNew','Write','Read')
    $p=[Diagnostics.Process]::new()
    try {
        $encoded=[Text.Encoding]::ASCII.GetBytes($content)
        $stream.Write($encoded,0,$encoded.Length)
        $stream.Flush()
        $stream.Dispose()
        $guard=[IO.File]::Open($probe,'Open','Read','Read')
        try {
            if ([IO.File]::ReadAllText($probe) -cne $content) {throw 'Kopio muuttui'}
            $si=$p.StartInfo
            $si.FileName=Join-Path ([Environment]::SystemDirectory) 'cmd.exe'
            $si.Arguments='/d /q /e:on /v:off /c .\koe.cmd'
            $si.WorkingDirectory=$work
            $si.UseShellExecute=$false
            $si.CreateNoWindow=$true
            $si.RedirectStandardOutput=$true
            $si.RedirectStandardError=$true
            $null=$p.Start()
            $out=$p.StandardOutput.ReadToEndAsync()
            $err=$p.StandardError.ReadToEndAsync()
            if (!$p.WaitForExit(8000)) {$p.Kill();$p.WaitForExit();throw 'Aikakatkaisu'}
            if ($err.Result) {throw $err.Result}
            return (($out.Result -replace '\s','') + '/' + $p.ExitCode)
        } finally {$guard.Dispose()}
    } finally {
        $p.Dispose()
        $stream.Dispose()
        [IO.File]::Delete($probe)
    }
}
# Koodit D = järjestelmäkansio, S = avaus, C = valinta, P = PowerShell, F = virheilmoitus.
$results=[Collections.Generic.List[object]]::new()
$work=$null
try {
    if ($onWin) {
        $work=Join-Path ([IO.Path]::GetTempPath()) ('Roope-'+[guid]::NewGuid().ToString('N'))
        $null=[IO.Directory]::CreateDirectory($work)
        # Oikea cd onnistuu tai epäonnistuu vain lapsiprosessin omassa testikansiossa.
        $existing=Join-Path $work 'existing'
        $null=[IO.Directory]::CreateDirectory($existing)
        try {
            foreach ($target in 'missing','existing') {
                $guardLine=$prefix[2].Replace('%SystemRoot%\System32',$target).Replace(' ||',' 2>nul ||')
                $want=if ($target -eq 'missing') {'/1'} else {'OK/0'}
                $got=Invoke-WindowsProbe @($prefix[0],$prefix[1],$guardLine,'echo OK','exit /b 0')
                if ($got -cne $want) {throw "cd /d $target antoi $got, odotus $want"}
            }
            Write-Host 'Autologin: cmd.exe ja oikea kansionvaihto 2/2.'
        } finally {[IO.Directory]::Delete($existing,$false)}
    }
    foreach ($name in $originals.Keys) {
        $id=$name.Substring(0,2)
        # Järjestys D,S,C,P. Viimeisenä odotettu kutsujärjestys ja paluukoodi.
        $cases=switch ($id) {
            '01' {'0,0,1,0:DSP/0','0,1,1,0:DSF/1','0,0,1,1:DSPF/1','0,255,1,0:DSF/1','0,0,1,255:DSPF/1'}
            '04' {'0,0,1,0:DCP/0','0,0,1,1:DCPF/1','0,0,2,0:DC/0','0,0,3,0:DCF/1','0,0,0,0:DC/1','0,0,255,0:DCF/1','0,0,1,255:DCPF/1'}
            {$_ -in '06','07','10','Ro'} {'0,0,1,0:DP/0','0,0,1,1:DPF/1','0,0,1,255:DPF/1'}
            default {'0,0,1,0:DS/0','0,1,1,0:DSF/1','0,255,1,0:DSF/1'}
        }
        $cases+='1,0,1,0:D/1'
        foreach ($case in $cases) {
            $codes,$expected=$case.Split(':')
            $d,$s,$c,$pcode=$codes.Split(',')
            $lines=@(foreach($line in $commands[$name]){
                $line.Replace('@D@',$d).Replace('@S@',$s).Replace('@C@',$c).Replace('@P@',$pcode)
            })
            $actual=Invoke-BranchModel $lines
            if ($actual -cne $expected) {throw "$name $codes malli $actual, odotus $expected"}
            if ($onWin) {
                $actual=Invoke-WindowsProbe $lines
                if ($actual -cne $expected) {throw "$name $codes cmd.exe $actual, odotus $expected"}
            }
            $results.Add([pscustomobject]@{CMD=$name;Case=$codes;Trace=$actual})
        }
    }
} finally {
    if ($work) {[IO.Directory]::Delete($work,$false)}
}
if ($results.Count -ne 82) {throw "Haaroja $($results.Count)/82"}
$results | Group-Object CMD | Select-Object Name,Count | Format-Table -AutoSize
if ($onWin) {Write-Host 'cmd.exe 82/82 testikopiota. Testikansio poistettu.'}
else {Write-Host 'Haaramalli 82/82. Windowsin cmd.exe jäi testaamatta.'}
# PowerShell-osien testit käyttävät vain muistissa olevia testitietoja.
# Kaikki ulkoiset toiminnot korvataan nimetyillä testifunktioilla.
$stubs=@'
param([string]$mode)
$ErrorActionPreference='Stop'
function Test-Log { Write-Output ($args -join ' ')}
function Test-Wait {param($Seconds)}
function Test-Cim {
    param($ClassName,$Filter)
    if ($mode -eq 'noPC') {return}
    if ($mode -eq 'noCPU' -and $ClassName -like '*PerfOS_Processor') {return}
    if ($mode -eq 'badRAM') {return @{TotalVisibleMemorySize=0}}
    if ($ClassName -like '*PerfOS_Processor' -and $Filter -ne "Name='_Total'") {throw 'filter'}
    [pscustomobject]@{TotalVisibleMemorySize=100;FreePhysicalMemory=35;PercentProcessorTime=24;Manufacturer='TEST';Model='pc';TotalPhysicalMemory=16GB;Name='cpu';Caption='Windows';OSArchitecture='64bit';BuildNumber=123}
}
function Test-Registry {
    if ($mode -eq 'regError') {throw 'REGERROR'}
    @{DisplayVersion='24H2';UBR=45}
}
function Test-Network {if ($mode -ne 'noGW') {@{IPv4DefaultGateway='TEST'}}}
function Test-Port {param($ComputerName,$Port,$InformationLevel,$WarningAction)
    if ($ComputerName -ne 'www.microsoft.com' -or $Port -ne 443) {throw 'target'}
    $mode -ne 'noPort'
}
function Test-Disk {
    if ($mode -eq 'noDisk') {return}
    $state=if ($mode -in 'Warning','Unhealthy','Unknown') {$mode} else {'Healthy'}
    [pscustomobject]@{HealthStatus=$state;Size=1024GB;FriendlyName='SSD';BusType='NVMe';MediaType='SSD'}
}
function Test-Heat {
    param($PhysicalDisk,$ErrorAction)
    if ($mode -eq 'noCounter') {throw 'counter'}
    if ($mode -eq 'noTemp') {return @{Temperature=0}}
    @{Temperature=31}
}
function Test-PathJoin {param($base,$child) "$base/$child"}
function Test-Launch {
    param($FilePath,$ArgumentList,$WorkingDirectory,$Verb,[switch]$PassThru,[switch]$Wait)
    $global:events+='L'
    if ($Verb -ne 'RunAs' -or !$Wait) {throw 'unexpected launch'}
    if ($mode -eq 'cancel') {throw 'CANCELLED'}
    if ($FilePath -like '*/Autologon.exe') {
        if ($FilePath -ne "$WorkingDirectory/Autologon.exe" -or $ArgumentList) {throw 'args'}
        return
    }
    if (!$PassThru -or $WorkingDirectory -ne 'TESTSYS') {throw 'system dir'}
    if ($FilePath -eq 'TESTSYS/Dism.exe' -and ($ArgumentList -join ' ') -eq '/Online /Cleanup-Image /RestoreHealth') {
        if ($mode -eq 'reboot') {return @{ExitCode=3010}}
        if ($mode -eq 'badDism') {return @{ExitCode=5}}
    } elseif ($FilePath -eq 'TESTSYS/cmd.exe' -and $ArgumentList -eq '/d /c sfc.exe /scannow & pause') {
        if ($mode -eq 'badSfc') {return @{ExitCode=8}}
    } else {throw 'args'}
    @{ExitCode=0}
}
function Test-Make {param($ItemType,$Path)
    $global:events+='M'
    if ($mode -eq 'mkFail') {throw 'MKFAIL'}
}
function Test-Web {
    param([switch]$UseBasicParsing,$Uri,$OutFile,$TimeoutSec)
    $global:events+='W'
    if ($Uri -cne 'https://live.sysinternals.com/Autologon.exe' -or $TimeoutSec -ne 60 -or $OutFile -notlike 'TESTTEMP/*/Autologon.exe') {throw 'download args'}
    if ($mode -eq 'timeout') {throw 'TIMEOUT'}
}
function Test-Signature {
    param($LiteralPath)
    $global:events+='S'
    $cert=[pscustomobject]@{Publisher='Microsoft Corporation'}
    if ($mode -eq 'otherSigner') {$cert.Publisher='Other'}
    $cert | Add-Member -MemberType ScriptMethod -Name GetNameInfo -Value {param($kind,$issuer) if($kind -ne 'SimpleName' -or $issuer){throw 'issuer'}; $this.Publisher}
    $status=if($mode -eq 'badSig'){'NotSigned'}else{'Valid'}
    @{Status=$status;SignerCertificate=$cert}
}
function Test-Remove {param($LiteralPath,[switch]$Force,$ErrorAction)
    if ($LiteralPath -like 'TESTTEMP/*/Autologon.exe') {$global:events+='E'}
    elseif ($LiteralPath -like 'TESTTEMP/*') {$global:events+='D'}
    else {throw 'unexpected path'}
}
$global:events=''
function Invoke-Payload {
'@
$renames=@{
    'Start-Process'='Test-Launch';'Invoke-WebRequest'='Test-Web';'Get-AuthenticodeSignature'='Test-Signature'
    'Get-PhysicalDisk'='Test-Disk';'Get-StorageReliabilityCounter'='Test-Heat';'Get-CimInstance'='Test-Cim'
    'Get-NetIPConfiguration'='Test-Network';'Test-NetConnection'='Test-Port';'Get-ItemProperty'='Test-Registry'
    'New-Item'='Test-Make';'Remove-Item'='Test-Remove';'Join-Path'='Test-PathJoin';'Start-Sleep'='Test-Wait'
    'Write-Host'='Test-Log';'[Environment]::SystemDirectory'="'TESTSYS'";'[IO.Path]::GetTempPath()'="'TESTTEMP'"
    '[Net.Dns]::GetHostAddresses($target)'='$(if($mode -ne ''noDNS''){''test''})'
    'exit 1'="return 'RC1'";'exit 0'="return 'RC0'"
}
# Tarkista myös korvausten jälkeen, ettei ulkoisia komentoja jäänyt.
foreach ($key in @($psParts.Keys)) {
    $payload=$psParts[$key]
    foreach ($pair in $renames.GetEnumerator()) {$payload=$payload.Replace($pair.Key,$pair.Value)}
    $parseErrors=$null
    $ast=[Management.Automation.Language.Parser]::ParseInput($payload,[ref]$null,[ref]$parseErrors)
    if ($parseErrors.Count -or $payload -match 'Net\.Dns|::SystemDirectory|GetTempPath|\bexit\b') {throw "Testiversion virhe $key"}
    $allowed=@($renames.Values)+@('Out-Null','Where-Object','Measure-Object')
    foreach ($node in $ast.FindAll({param($n) $n -is [Management.Automation.Language.CommandAst]},$true)) {
        if ($node.GetCommandName() -notin $allowed) {throw "Odottamaton komento $node"}
    }
    $psParts[$key]=$stubs+"`n"+$payload+"`nreturn 'RC0'`n}`nInvoke-Payload`n"+'"EVENTS=$global:events"'
}
# Tunnus | tapaus | tulos | vaadittu teksti | kielletty teksti | toimintojen järjestys
$matrix=@'
01|ok|0|keskiarvo 24 prosenttia|ei saatu|
01|badRAM|1|Muistin määrää ei saatu|keskiarvo|
01|noCPU|1|Katso suorittimen|keskiarvo|
04|ok|0|Noudata SFC|pysähtyi|LL
04|cancel|1|CANCELLED|2/2|L
04|badDism|1|Koodi 5|2/2|L
04|reboot|0|SFC jäi odottamaan|2/2|L
04|badSfc|1|Koodi 8|Noudata SFC|LL
06|ok|0|443 onnistui|ei havaittu|
06|noGW|0|ei havaittu|Oletusyhdyskäytävä löytyi|
06|noDNS|1|Nimihaku ei onnistunut|443 onnistui|
06|noPort|1|443 ei onnistunut|443 onnistui|
07|ok|0|123.45|ei löytynyt|
07|noPC|1|Kaikkia tietoja ei löytynyt|Koontiversio|
07|regError|1|REGERROR|Koontiversio|
10|ok|0|31 C|Varmuuskopioi heti|
10|Warning|0|Varmuuskopioi heti|ei ilmoita|
10|Unhealthy|0|Varmuuskopioi heti|ei ilmoita|
10|Unknown|0|Kunto ei selvinnyt|ei ilmoita|
10|noDisk|1|Levyjen tietoja ei saatu|Lämpötila|
10|noCounter|0|Lisätietoja ei saatu|31 C|
10|noTemp|0|Lämpötilaa ei saatu|31 C|
Ro|ok|0|RC0|ei voitu|MWSLED
Ro|cancel|1|CANCELLED|RC0|MWSLED
Ro|timeout|1|TIMEOUT|RC0|MWED
Ro|otherSigner|1|allekirjoitusta ei voitu|RC0|MWSED
Ro|badSig|1|allekirjoitusta ei voitu|RC0|MWSED
Ro|mkFail|1|MKFAIL|RC0|MD
'@
$checks=0
foreach ($case in ($matrix -split '\r?\n')) {
    $key,$mode,$rc,$must,$never,$events=$case.Split('|')
    $shell=[powershell]::Create()
    try {
        $null=$shell.AddScript($psParts[$key]).AddArgument($mode)
        $task=$shell.BeginInvoke()
        if (!$task.AsyncWaitHandle.WaitOne(10000)) {$shell.Stop();throw "PS-aikakatkaisu $key $mode"}
        $output=@($shell.EndInvoke($task))
        $msg=$output -join ' '
        if ($shell.HadErrors -or $output[-2] -cne "RC$rc" -or $output[-1] -cne "EVENTS=$events" -or !$msg.Contains($must) -or $msg.Contains($never)) {
            throw "Testivirhe $key $mode ($msg) $($shell.Streams.Error)"
        }
        $checks++
    } finally {$shell.Dispose()}
}
if ($checks -ne 28) {throw "PowerShell-testit $checks/28"}
foreach ($item in $originals.Values) {
    if ((Get-BytesHash ([IO.File]::ReadAllBytes($item.Path))) -ne $item.Hash) {throw "Tiedosto muuttui $($item.Path)"}
}
Write-Host 'PowerShell testitiedoilla 28/28. Alkuperäiset 19/19 ennallaan.'
if ($onWin) {Write-Host 'PASS | 19 CMD | 2 kansionvaihtoa + 82 cmd.exe-simulaatiota + 28 PowerShell-koetta' -ForegroundColor Green}
else {Write-Host 'PASS | 19 CMD | 82 haaramallin koetta + 28 PowerShell-koetta. Ei Windows-ajoa.'}
# Valinnainen osuus. Näitä kahdeksaa tiedostoa ei käynnistetä isäntäkoneella.
function New-SandboxInputs([string]$stage) {
    $labels=[ordered]@{
        '11-Tulostin.cmd'='Tulostimet ja skannerit'
        '12-Bluetooth.cmd'='Bluetooth ja laitteet'
        '13-Aani.cmd'='Ääni'
        '14-Kamera.cmd'='Mikrofonin tietosuoja'
        '16-Varmistus.cmd'='Tiedostohistoria'
        '17-Kuvat.cmd'='Tämä tietokone'
        '19-Virustorjunta.cmd'='Windowsin suojaus'
        '20-Palautus.cmd'='Palautus'
    }
    $share=Join-Path $stage 'apurit'
    $null=[IO.Directory]::CreateDirectory($share)
    $runner=@(
        '@echo off'
        'setlocal EnableExtensions DisableDelayedExpansion'
        'if /i not "%USERNAME%"=="WDAGUtilityAccount" exit /b 1'
        'cd /d "%SystemRoot%\System32" || exit /b 1'
        'chcp 65001 >nul'
        'title Roope-testi 3.1 - Windows Sandbox'
        'echo Älä muuta asetuksia. Tarkista vain, avautuuko oikea näkymä.'
        'echo Sulje avautunut ikkuna ja palaa aina tähän ikkunaan.'
        'echo K = kyllä, E = ei tai epäselvä. Lopeta sulkemalla hiekkalaatikko.'
        'set /a oikein=0 >nul'
        'set "puuttuu="'
    )
    foreach ($n in $labels.Keys) {
        $path=Join-Path $share $n
        $data=$utf8.GetBytes($originals[$n].Body)
        if ((Get-BytesHash $data) -ne $originals[$n].Hash) {throw "Väärä tiedosto $n"}
        [IO.File]::WriteAllBytes($path,$data)
        $id=$n.Substring(0,2)
        $runner+=@(
            'echo.'
            "echo $n - $($labels[$n])"
            'pause'
            ('"%SystemRoot%\System32\cmd.exe" /d /e:on /v:off /c C:\Roope\'+$n)
            "if errorlevel 1 goto fail$id"
            ('"%SystemRoot%\System32\choice.exe" /C KE /M "Avautuiko '+$labels[$n]+'?"')
            "if errorlevel 2 goto fail$id"
            "if not errorlevel 1 goto fail$id"
            'set /a oikein+=1 >nul'
            "goto done$id"
            ":fail$id"
            ('set "puuttuu=%puuttuu% '+$n+'"')
            ":done$id"
        )
    }
    $runner+=@('echo.','echo Vahvistettu %oikein%/8','if defined puuttuu echo Tarkista vielä %puuttuu%',
        'echo Ota tulos talteen ennen hiekkalaatikon sulkemista.','pause','exit /b 0','')
    [IO.File]::WriteAllText((Join-Path $share 'Koe.cmd'),($runner -join "`r`n"),$utf8)
    $safePath=[Security.SecurityElement]::Escape($share)
    $xml=@"
<Configuration>
  <vGPU>Disable</vGPU>
  <Networking>Disable</Networking>
  <AudioInput>Disable</AudioInput>
  <VideoInput>Disable</VideoInput>
  <PrinterRedirection>Disable</PrinterRedirection>
  <ClipboardRedirection>Disable</ClipboardRedirection>
  <MappedFolders>
    <MappedFolder>
      <HostFolder>$safePath</HostFolder>
      <SandboxFolder>C:\Roope</SandboxFolder>
      <ReadOnly>true</ReadOnly>
    </MappedFolder>
  </MappedFolders>
  <LogonCommand><Command>C:\Windows\System32\cmd.exe /d /c C:\Roope\Koe.cmd</Command></LogonCommand>
</Configuration>
"@
    $wsb=Join-Path $stage 'Roope.wsb'
    [IO.File]::WriteAllText($wsb,$xml,$utf8)
    return $wsb
}
if ($Hiekkalaatikko) {
    if (!$onWin) {throw 'Hiekkalaatikko vaatii Windowsin. Alkuperäisiä apureita ei käynnistetty.'}
    $exe=Join-Path ([Environment]::SystemDirectory) 'WindowsSandbox.exe'
    if (![IO.File]::Exists($exe)) {
        throw 'Windows Sandbox ei ole käytettävissä. Mitään ei asennettu. Perustesti on valmis.'
    }
    $stage=Join-Path ([IO.Path]::GetTempPath()) ('RoopeWSB-'+[guid]::NewGuid().ToString('N'))
    $null=[IO.Directory]::CreateDirectory($stage)
    try {
        $config=New-SandboxInputs $stage
        Write-Host 'Valinnainen käyttöliittymätesti 0/8. Vahvista tulokset hiekkalaatikon sisällä.'
        Write-Host 'Ellei hiekkalaatikko käynnisty, jätä koe väliin. Älä ohita suojausvaroituksia.'
        $session=Start-Process -FilePath $exe -ArgumentList ('"'+$config+'"') -PassThru
        $null=Read-Host 'Kirjaa tulos, sulje Windows Sandbox ja paina vasta sitten tässä Enter'
    } finally {
        $share=Join-Path $stage 'apurit'
        if ([IO.Directory]::Exists($share)) {
            foreach ($n in @($originals.Keys)+@('Koe.cmd')) {
                [IO.File]::Delete((Join-Path $share $n))
            }
            [IO.Directory]::Delete($share,$false)
        }
        [IO.File]::Delete((Join-Path $stage 'Roope.wsb'))
        [IO.Directory]::Delete($stage,$false)
    }
    Write-Host 'Testikansio poistettu. Vain hiekkalaatikossa itse vahvistamasi tulokset lasketaan.'
}
