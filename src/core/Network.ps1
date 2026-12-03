function Get-ListeningPorts {
  param(
    [ValidateSet("TCP", "UDP", "ALL")]
    [string]$Protocol = "ALL"
  )

  $results = @()

  if ($Protocol -in @("TCP", "ALL")) {
    $tcpConnections = Get-NetTCPConnection -State Listen -ErrorAction Stop

    foreach ($connection in $tcpConnections) {
      $results += [PSCustomObject]@{
        Protocol     = "TCP"
        LocalAddress = $connection.LocalAddress
        LocalPort    = $connection.LocalPort
        PID          = $connection.OwningProcess
        State        = $connection.State
      }
    }
  }

  if ($Protocol -in @("UDP", "ALL")) {
    $udpEndpoints = Get-NetUDPEndpoint -ErrorAction Stop

    foreach ($endpoint in $udpEndpoints) {
      $results += [PSCustomObject]@{
        Protocol     = "UDP"
        LocalAddress = $endpoint.LocalAddress
        LocalPort    = $endpoint.LocalPort
        PID          = $endpoint.OwningProcess
        State        = "Bound"
      }
    }
  }

  return $results
}

function Get-PortInformation {
  param(
    [Parameter(Mandatory)]
    [int]$Port
  )

  $tcp = Get-NetTCPConnection -LocalPort $Port -ErrorAction SilentlyContinue
  $udp = Get-NetUDPEndpoint -LocalPort $Port -ErrorAction SilentlyContinue

  $results = @()

  foreach ($connection in $tcp) {
    $results += [PSCustomObject]@{
      Protocol     = "TCP"
      LocalAddress = $connection.LocalAddress
      LocalPort    = $connection.LocalPort
      PID          = $connection.OwningProcess
      State        = $connection.State
    }
  }

  foreach ($endpoint in $udp) {
    $results += [PSCustomObject]@{
      Protocol     = "UDP"
      LocalAddress = $endpoint.LocalAddress
      LocalPort    = $endpoint.LocalPort
      PID          = $endpoint.OwningProcess
      State        = "Bound"
    }
  }

  return $results
}