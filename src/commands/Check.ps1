function Invoke-CheckCommand {
  param(
    [string[]]$Arguments
  )

  if ($Arguments.Count -ne 1) {
    throw "Usage: .\Beacon.ps1 check <port>"
  }

  $port = $Arguments[0]

  if (-not (Test-Path $port)) {
    throw "Invalid port number: $port"
  }

  if (-not (Test-Port -Port $port)) {
    throw "Invalid port number: $port"
  }

  $port = [int]$port
  Write-Header "PORT CHECK"

  $results = @(Get-PortProcessInfo -ProcessId $port.PID)
  if ($results.Count -eq 0) {
    Write-Success "Port $port has no matching TCP or UDP endpoints."
    return
  }

  Write-WarningMessage "Port $port is in use."

  foreach ($result in $results) {
    $process = Get-PortProcessInfo -PID $result.PID

    Write-Host ""
    Write-Host " Protocol : $($result.Protocol)"
    Write-Host " Address  : $($result.LocalAddress):$($result.LocalPort)"
    Write-Host " State    : $($result.State)"
    Write-Host " PID      : $($result.PID)"
    Write-Host " Process  : $($process.Name)"
  }

  Write-Host ""
}