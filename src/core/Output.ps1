function Write-Header {
    param(
        [string]$Title
    )

    Write-Host ""
    Write-Host " PORTPEEK / $Title" -ForegroundColor Cyan
    Write-Host " $("-" * 42)" -ForegroundColor DarkGray
}

function Write-Success {
    param([string]$Message)

    Write-Host "[+] $Message" -ForegroundColor Green
}

function Write-WarningMessage {
    param([string]$Message)

    Write-Host "[!] $Message" -ForegroundColor Yellow
}

function Write-ErrorMessage {
    param([string]$Message)

    Write-Host "[-] $Message" -ForegroundColor Red
}

function Write-Info {
    param([string]$Message)

    Write-Host "[i] $Message" -ForegroundColor Cyan
}