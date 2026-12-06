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

    try {
        $Result = Test-NetConnection -ComputerName $Target.DnsSafeHost -Port $Port -InformationLevel Quiet -WarningAction SilentlyContinue
        [pscustomobject]@{
            Uri       = $Target.AbsoluteUri
            Host      = $Target.DnsSafeHost
            Port      = $Port
            Reachable = [bool]$Result
        }
    }
    catch {
        Write-Warning "Connectivity check failed for $($Target.AbsoluteUri): $($_.Exception.Message)"
    }
}
