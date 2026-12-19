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

    { $_ -in "help", "--help", "-h" } {
      Show-Help
    }

    { $_ -in "version", "--version" } {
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
  Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
  exit 1
}
