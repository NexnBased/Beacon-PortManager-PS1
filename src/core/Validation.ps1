function Test-Port {
  param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Port
  )

  if ([string]::IsNullOrWhiteSpace($Port)) {
    return $false
  }

  if ($Port -notmatch '^[0-9]+$') {
    return $false
  }

  $number = 0

  if (-not [int]::TryParse($Port, [ref]$number)) {
    return $false
  }

  return ($number -ge 1 -and $number -le 65535)
}