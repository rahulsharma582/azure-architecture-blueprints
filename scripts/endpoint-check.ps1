[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [uri[]]$Uri,

    [ValidateRange(1, 120)]
    [int]$TimeoutSeconds = 5
)

$ErrorActionPreference = "Stop"

foreach ($Target in $Uri) {
    if (-not $Target.IsAbsoluteUri -or $Target.Scheme -notin @("http", "https")) {
        Write-Warning "Skipping invalid HTTP(S) URI: $Target"
        continue
    }

    $Port = if ($Target.IsDefaultPort) {
        if ($Target.Scheme -eq "https") { 443 } else { 80 }
    } else {
        $Target.Port
    }

    $Client = [System.Net.Sockets.TcpClient]::new()
    try {
        $Async = $Client.BeginConnect($Target.DnsSafeHost, $Port, $null, $null)
        $Connected = $Async.AsyncWaitHandle.WaitOne([TimeSpan]::FromSeconds($TimeoutSeconds))
        if ($Connected -and $Client.Connected) {
            $Client.EndConnect($Async)
            $Reachable = $true
        } else {
            $Reachable = $false
        }

        [pscustomobject]@{
            Uri       = $Target.AbsoluteUri
            Host      = $Target.DnsSafeHost
            Port      = $Port
            Reachable = $Reachable
        }
    }
    catch {
        [pscustomobject]@{
            Uri       = $Target.AbsoluteUri
            Host      = $Target.DnsSafeHost
            Port      = $Port
            Reachable = $false
            Error     = $_.Exception.Message
        }
    }
    finally {
        $Client.Dispose()
    }
}
