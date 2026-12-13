# watch.ps1
# Kijkt elke minuut in een prive GitHub-repo of er een nieuw wake-seintje staat.
# Staat er een nieuwe waarde in wake.txt? Dan wordt het wake-pakket verstuurd.

$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$here = Split-Path -Parent $MyInvocation.MyCommand.Path
. (Join-Path $here 'wake.ps1')

$cfg = Get-Content (Join-Path $here 'config.json') -Raw | ConvertFrom-Json
$stateFile = Join-Path $here 'last-seen.txt'
$logFile = Join-Path $here 'watch.log'

function Write-Log {
    param([string]$Text)
    $line = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')  $Text"
    Add-Content -Path $logFile -Value $line
}

if ($cfg.token -like 'PLAK*') {
    Write-Log 'Geen token ingevuld in config.json. Stoppen.'
    exit 1
}

$headers = @{
    Authorization = "Bearer $($cfg.token)"
    'User-Agent'  = 'wake-pc'
    Accept        = 'application/vnd.github+json'
}

$url = "https://api.github.com/repos/$($cfg.repo)/contents/wake.txt"

Write-Log "Watcher gestart voor $($cfg.repo)."

while ($true) {
    try {
        $resp = Invoke-RestMethod -Uri $url -Headers $headers -Method Get
        $content = [System.Text.Encoding]::UTF8.GetString([Convert]::FromBase64String($resp.content)).Trim()

        $last = 'idle'
        if (Test-Path $stateFile) { $last = (Get-Content $stateFile -Raw).Trim() }

        if ($content -eq 'idle') {
            if ($last -ne 'idle') { Set-Content -Path $stateFile -Value 'idle' }
        }
        elseif ($content -ne $last) {
            Send-MagicPacket -Mac $cfg.mac
            Set-Content -Path $stateFile -Value $content
            Write-Log "Seintje $content gevonden. Wake-pakket verstuurd."
        }
    }
    catch {
        Write-Log "Fout bij ophalen: $($_.Exception.Message)"
    }

    Start-Sleep -Seconds 60
}
