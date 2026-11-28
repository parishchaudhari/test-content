<#
.SYNOPSIS
  Verify a folder against its CHECKSUMS.txt (lines of "<sha256> *<relative path>"). READ-ONLY.
.DESCRIPTION
  Use it on the copy of this bundle you received, and on any folder that carries a CHECKSUMS.txt.
  Reports the match count, every mismatch, every missing file, and every file not listed.
.PARAMETER Root  Folder that contains CHECKSUMS.txt.
.OUTPUTS
  OK or FAIL lines and a summary with the match count. Exit 0 = all listed files match and none is missing; 1 otherwise.
#>
param([Parameter(Mandatory = $true)][string]$Root)
$ErrorActionPreference = 'Stop'
$Root = (Resolve-Path -LiteralPath $Root).Path
$list = Join-Path $Root 'CHECKSUMS.txt'
if (-not (Test-Path -LiteralPath $list)) { Write-Output "FAIL: no CHECKSUMS.txt in $Root"; exit 1 }
$ok = 0; $bad = 0; $listed = @()
foreach ($l in (Get-Content -LiteralPath $list -Encoding UTF8 | Where-Object { $_.Trim() })) {
  $h, $f = $l -split ' \*', 2
  $listed += $f
  $p = Join-Path $Root $f
  if (-not (Test-Path -LiteralPath $p)) { Write-Output "FAIL: missing $f"; $bad++; continue }
  if ((Get-FileHash -Algorithm SHA256 -LiteralPath $p).Hash.ToLower() -eq $h.ToLower()) { $ok++ } else { Write-Output "FAIL: hash mismatch $f"; $bad++ }
}
Push-Location -LiteralPath $Root
try { $extra = Get-ChildItem -Recurse -File | ForEach-Object { (Resolve-Path -LiteralPath $_.FullName -Relative).Substring(2) } | Where-Object { $_ -ne 'CHECKSUMS.txt' -and $listed -notcontains $_ } } finally { Pop-Location }
foreach ($e in $extra) { Write-Output "INFO: not listed in CHECKSUMS.txt: $e" }
Write-Output ("SUMMARY: {0} of {1} listed files match; {2} problem(s); {3} unlisted file(s)." -f $ok, $listed.Count, $bad, @($extra).Count)
if ($bad -gt 0) { exit 1 } else { exit 0 }
