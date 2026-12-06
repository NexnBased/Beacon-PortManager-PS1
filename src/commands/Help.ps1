function Show-Help {
  Write-Host ""

  Write-Host " BEACON" -ForegroundColor Cyan
  Write-Host " Windows Port Inspector"
  Write-Host ""

  Write-Host " USAGE" -ForegroundColor Yellow
  Write-Host "   .\Beacon.ps1 <command> [arguments]"
  Write-Host ""

  Write-Host " COMMANDS" -ForegroundColor Yellow
  Write-Host "   list                  List listening ports"
  Write-Host "   check <port>          Check a port"
  Write-Host "   process <port>        Inspect associated processes"
  Write-Host "   help                  Display help"
  Write-Host "   version               Display version"
  Write-Host ""

  Write-Host " OPTIONS" -ForegroundColor Yellow
  Write-Host "   --tcp                 Show TCP ports"
  Write-Host "   --udp                 Show UDP ports"
  Write-Host "   --all                 Show TCP and UDP ports"
  Write-Host "   --port <port>         Filter by port"
  Write-Host ""

  Write-Host " EXAMPLES" -ForegroundColor Yellow
  Write-Host "   .\Beacon.ps1 list"
  Write-Host "   .\Beacon.ps1 list --tcp"
  Write-Host "   .\Beacon.ps1 list --port 3000"
  Write-Host "   .\Beacon.ps1 check 8080"
  Write-Host "   .\Beacon.ps1 process 3000"
  Write-Host ""
}