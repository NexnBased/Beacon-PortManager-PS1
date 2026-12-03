function Test-Port {
  param(
    [Parameter(Mandatory)]
    [string]$Port
  )

  if ($Port -notmatch '^\d{1,5}$') {
    return $false
  }

  $number = [int]$Port
  return ($number -ge 1 -and $number -le 65535)
}