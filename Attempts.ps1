# --- [ 0x00: Admin Elevation ] ---
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process powershell.exe -ArgumentList ("-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"") -Verb RunAs; Exit
}

# --- [ 0x01: Deep Obfuscation Matrix ] ---
$l1l1 = [char[]](68,101,98,117,103,103,101,114) -join ''
$l1l2 = [char[]](68,105,115,97,108,108,111,119,82,117,110) -join ''
$x001 = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options"
$x002 = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer\DisallowRun"
$z99 = [char[]](82,101,100) -join ''; $z98 = [char[]](87,104,105,116,101) -join ''; $z97 = [char[]](71,114,97,121) -join ''

function _I1 {
    Clear-Host; Write-Host ""
    $m = @"
 █████╗ ████████╗████████╗███████╗███╗   ███╗██████╗ ████████╗███████╗
██╔══██╗╚══██╔══╝╚══██╔══╝██╔════╝████╗ ████║██╔══██╗╚══██╔══╝██╔════╝
███████║   ██║      ██║   █████╗  ██╔████╔██║██████╔╝   ██║   ███████╗
██╔══██║   ██║      ██║   ██╔══╝  ██║╚██╔╝██║██╔═══╝    ██║   ╚════██║
██║  ██║   ██║      ██║   ███████╗██║ ╚═╝ ██║██║        ██║   ███████║
╚═╝  ╚═╝   ╚═╝      ╚═╝   ╚══════╝╚═╝     ╚═╝╚═╝        ╚═╝   ╚══════╝
"@
    Write-Host $m -F $z99; Write-Host "                                  made by rel" -F $z99
    Write-Host ("-" * 70) -F $z97
}

function _I2 {
    $e = Get-Process ([char[]](101,120,112,108,111,114,101,114) -join '') -EA 0 | Select -F 1
    if ($e) { Write-Host "    User Logon Time: " -NoNewline -F $z98; Write-Host $e.StartTime -F Magenta }
    Write-Host ""
}

function _I3 {
    Write-Host "[>] Scanning..." -F Cyan; $f = 0
    foreach($p in @($x001,$x002)){ if(Test-Path $p){ Get-ChildItem $p -EA 0 | %{ $v = Get-ItemProperty $_.PSPath -EA 0; if($v.$l1l1 -or $v.$l1l2 -or $p -match $l1l2){ Write-Host "    [!] ALERT: $($_.PSChildName)" -F Red; $f++ } } } }
    if($f -eq 0){ Write-Host "    [+] No suspicious blocks." -F Green }
}

function _I4 {
    Write-Host "[*] Purging..." -F Cyan
    if(Test-Path $x001){ Get-ChildItem $x001 | %{ Remove-ItemProperty $_.PSPath -Name $l1l1 -Force -EA 0; Remove-ItemProperty $_.PSPath -Name $l1l2 -Force -EA 0 } }
    if(Test-Path $x002){ $o = Get-ItemProperty $x002; $o.PSObject.Properties | ?{ $_.Name -notmatch "PS" } | %{ Remove-ItemProperty $x002 -Name $_.Name -Force -EA 0 } }
    Start-Sleep -s 1
}

function _I5($t) {
    Stop-Process -Name ([char[]](114,101,103,101,100,105,116) -join '') -F -EA 0; Start-Sleep -m 250
    $v = if($t -eq "A"){ $x001.Replace("HKLM:","HKEY_LOCAL_MACHINE") } else { if(!(Test-Path $x002)){ New-Item $x002 -Force | Out-Null }; $x002.Replace("HKLM:","HKEY_LOCAL_MACHINE") }
    Set-ItemProperty ("HKCU:\Software\Microsoft\Windows\CurrentVersion\Applets\"+([char[]](82,101,103,101,100,105,116) -join '')) "LastKey" $v -EA 0; Start-Process ([char[]](114,101,103,101,100,105,116) -join '')
}

# --- [ 0x02: Execution Loop ] ---
_I1; _I2; _I3
Write-Host "1. Clean | 2. Registry | 3. Hosts | 4. Refresh | 5. Exit" -F $z97
while($true){
    $k = Read-Host "`nAttempts > "
    switch($k){
        "1" { _I4; _I1; _I2; _I3 }
        "2" { Write-Host "    A. IFEO | B. DisallowRun" -F Cyan; $s = Read-Host "    Selection"; if($s -match "A"){_I5 "A"} elseif($s -match "B"){_I5 "B"} }
        "3" { Start-Process ([char[]](110,111,116,101,112,97,100) -join '') "C:\Windows\System32\drivers\etc\hosts" }
        "4" { _I1; _I2; _I3 }
        "5" { exit }
    }
}