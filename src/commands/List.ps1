function Invoke-ListCommand {
  param(
    [string[]]$Arguments
  )

  $protocol = "ALL"
  $portFilter = $null

  for ($i = 0; $i -lt $Arguments.Count; $i++) {
    switch ($Arguments[$i]) {
      "--tcp" {
        $protocol = "TCP"
      }

      "--udp" {
        $protocol = "UDP"
      }

      "--all" {
        $protocol = "ALL"
      }

      "--port" {
        if (($i + 1) -ge $Arguments.Count) {
          throw "Missing port after --port."
        }

        $i++

        if (-not (Test-Port $Arguments[$i])) {
          throw "Invalid port: $($Arguments[$i])"
        }

        $portFilter = [int]$Arguments[$i]
      }

      default {
        throw "Unknown option: $($Arguments[$i])"
      }
    }
  }

  Write-Header "LISTENING PORTS"
  $ports = @(Get-ListeningPorts -Protocol $protocol)

  if ($null -ne $portFilter) {
    $ports = @($ports | Where-Object {
        $_.LocalPort -eq $portFilter
      })
  }

  if ($ports.Count -eq 0) {
    Write-WarningMessage "No matching ports found."
    return
  }

  $output = foreach ($port in $ports) {
    $process = Get-PortProcessInfo -ProcessId $port.PID

    [PSCustomObject]@{
      Protocol = $port.Protocol
      Address  = $port.LocalAddress
      Port     = $port.LocalPort
      PID      = $port.PID
      Process  = $process.Name
      State    = $port.State
    }
  }

  $output | Sort-Object Port, Protocol | Format-Table -AutoSize
}