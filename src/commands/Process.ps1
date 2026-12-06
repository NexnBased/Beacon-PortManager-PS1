function Invoke-ProcessCommand {
  param(
    [string[]]$Arguments
  )

  if ($Arguments.Count -ne 1) {
    throw "Usage: .\Beacon.ps1 process <port>"
  }

  $port = $Arguments[0]
  if (-not (Test-Path $port)) {
    throw "Invalid port number: $port"
  }

  $port = [int]$port
  Write-Header "PROCESS INSPECTION"
  $connections = @(Get-PortInformation -ProcessId $port.PID)
  if ($connections.Count -eq 0) {
    Write-WarningMessage "No processes found for port $port."
    return
  }

  $processIds = @($connections | Select-Object -ExpandProperty PID -Unique)
  foreach ($processId in $processIds) {
    $process = Get-PortProcessInfo -PID $processId

    Write-Host ""
    Write-Host " PROCESS INFORMATION" -ForegroundColor Cyan
    Write-Host " ------------------------------"
    Write-Host " Name        : $($process.Name)"
    Write-Host " PID         : $($process.PID)"
    Write-Host " Command     : $($process.CommandLine)"
    Write-Host ""
    Write-Host " ASSOCIATED SOCKETS" -ForegroundColor Cyan

    $connections | Where-Object { $_.PID -eq $processId } | Format-Table Protocol, LocalAddress, LocalPort, State -AutoSize
  }
}