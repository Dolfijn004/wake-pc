# wake.ps1
# Stuurt een wake-pakket naar een pc in hetzelfde netwerk.

function Send-MagicPacket {
    param(
        [Parameter(Mandatory = $true)][string]$Mac,
        [int]$Port = 9
    )

    $clean = ($Mac -replace '[-:\s]', '')
    if ($clean.Length -ne 12) { throw "Ongeldig MAC-adres: $Mac" }

    $macBytes = New-Object 'byte[]' 6
    for ($i = 0; $i -lt 6; $i++) {
        $macBytes[$i] = [Convert]::ToByte($clean.Substring($i * 2, 2), 16)
    }

    $packet = New-Object 'byte[]' (6 + (16 * 6))
    for ($i = 0; $i -lt 6; $i++) { $packet[$i] = 0xFF }
    for ($r = 0; $r -lt 16; $r++) {
        [Array]::Copy($macBytes, 0, $packet, 6 + ($r * 6), 6)
    }

    $udp = New-Object System.Net.Sockets.UdpClient
    $udp.EnableBroadcast = $true
    $udp.Connect((New-Object System.Net.IPEndPoint([System.Net.IPAddress]::Broadcast, $Port)))
    [void]$udp.Send($packet, $packet.Length)
    $udp.Close()
}

# Als je dit bestand direct start, gebruik je het adres uit config.json.
if ($MyInvocation.InvocationName -ne '.') {
    $here = Split-Path -Parent $MyInvocation.MyCommand.Path
    $cfg = Get-Content (Join-Path $here 'config.json') -Raw | ConvertFrom-Json
    Send-MagicPacket -Mac $cfg.mac
    Write-Output "Wake-pakket verstuurd naar $($cfg.mac)."
}
