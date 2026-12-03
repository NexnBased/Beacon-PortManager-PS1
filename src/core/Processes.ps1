function Get-PortProcessInfo {
  param(
    [Parameter(Mandatory)]
    [Alias('PID')]
    [int]$processId
  )

  try {
    $process = Get-Process -Id $PID -ErrorAction Stop
    $commandLine = $null

    try {
      $processInfo = Get-CimInstance Win32_Process -Filter "ProcessId = $PID" -ErrorAction Stop
      $commandLine = $processInfo.CommandLine
    }
    catch {
      $commandLine = "Unavailable"
    }

    return [PSCustomObject]@{
      Name        = $process.ProcessName
      PID         = $process.Id
      CommandLine = $commandLine
    }
  }
  catch {
    <#Do this if a terminating exception happens#>
    return [PSCustomObject]@{
      Name        = "Unknown"
      PID         = $PID
      CommandLine = "Unavailable"
    }
  }
}