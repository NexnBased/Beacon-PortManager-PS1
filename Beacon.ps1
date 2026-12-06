$ErrorActionPreference = 'Stop'

$Script:BeaconPortManagerVersion = "1.0"
$Script:Root = $PSScriptRoot

$CoreModules = @(
  "Output.ps1",
  "Validation.ps1",
  "Network.ps1",
  "Processes.ps1"
)

foreach ($module in $CoreModules) {
  . (Join-Path $Root "src/core/$module")
}

$commandModules = @(
  "List.ps1",
  "Check.ps1",
  "Process.ps1",
  "Help.ps1"
)

foreach ($module in $commandModules) {
  . (Join-Path $Root "src/commands/$module")
}

$Command = $args[0]
$Arguments = @()

if ($args.Count -gt 1) {
  $Arguments = $args[1..($args.Count - 1)]
}

try {
  switch ($Command) {
    "list" {
      Invoke-ListCommand -Arguments $Arguments
    }

    "check" {
      Invoke-CheckCommand -Arguments $Arguments
    }

    "process" {
      Invoke-ProcessCommand -Arguments $Arguments
    }

    "help" {
      Show-Help
    }

    "--help" {
      Show-Help
    }

    "-h" {
      Show-Help
    }

    "version" {
      Write-Host "Beacon v$Script:BeaconPortManagerVersion"
    }

    "--version" {
      Write-Host "Beacon v$Script:BeaconPortManagerVersion"
    }

    default {
      if (-not $Command) {
        Show-Help
      }
      else {
        Write-Host "Unknown command: $Command" -ForegroundColor Red
        Write-Host "Run 'help' to see available commands."
        exit 2
      }
    }
  }
}
catch {
  <#Do this if a terminating exception happens#>
  Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
  exit 1
}