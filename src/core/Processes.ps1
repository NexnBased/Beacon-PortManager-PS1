function Get-PortProcessInfo {
  param(
    [Parameter(Mandatory)]
    [int]$processId
  )

  try {
    $process = Get-Process -Id $processId -ErrorAction Stop
    $commandLine = "Unavailable"

    try {
      $processInfo = Get-CimInstance Win32_Process -Filter "ProcessId = $processId" -ErrorAction Stop
      if ($processInfo.CommandLine) {
        $commandLine = $processInfo.CommandLine
      }
    }
    catch {
      <#Do this if a terminating exception happens#>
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
      PID         = $processId
      CommandLine = "Unavailable"
    }
  }
}