<#
.SYNOPSIS
  Compare the files in footage\working\ with the USER-made footage manifest. READ-ONLY. Writes nothing.
.DESCRIPTION
  Parses the Markdown table in the manifest (filename | size (bytes) | SHA256 | date copied),
  then hashes each file in footage\working\ and reports OK, MISSING, SIZE, HASH or EXTRA.
  It never creates, edits, repairs or re-copies anything. A hash mismatch is a hard stop.
  It cannot create a manifest: a manifest made from the working copies would not be proof of integrity.
.PARAMETER VideoDir  The video folder, for example <PROJECT_ROOT>\reels\<video-id>.
.PARAMETER Manifest  Optional manifest path. Default: <VideoDir>\footage-manifest.md
.OUTPUTS
  Lines starting OK, FAIL or INFO. Exit code 0 = all match, 1 = mismatch, missing or extra, 2 = cannot verify (no manifest, no working folder).
#>
param(
  [Parameter(Mandatory = $true)][string]$VideoDir,
  [string]$Manifest
)
$ErrorActionPreference = 'Stop'
if (-not $Manifest) { $Manifest = Join-Path $VideoDir 'footage-manifest.md' }
$work = Join-Path $VideoDir 'footage\working'
if (-not (Test-Path -LiteralPath $Manifest)) { Write-Output "FAIL: no manifest at $Manifest. Integrity cannot be verified. Do not create one from the working copies."; exit 2 }
if (-not (Test-Path -LiteralPath $work)) { Write-Output "FAIL: no working folder at $work"; exit 2 }

$rows = @()
foreach ($line in (Get-Content -LiteralPath $Manifest -Encoding UTF8)) {
  if ($line -match '^\|\s*([^|]+?)\s*\|\s*(\d+)\s*\|\s*([0-9A-Fa-f]{64})\s*\|') {
    $rows += [pscustomobject]@{ Name = $Matches[1]; Size = [int64]$Matches[2]; Hash = $Matches[3].ToLower() }
  }
}
if ($rows.Count -eq 0) { Write-Output 'FAIL: the manifest has no filled rows (filename | size | 64-hex SHA256). Integrity cannot be verified.'; exit 2 }
Write-Output "INFO: manifest rows read: $($rows.Count)"

$problems = 0
$files = @(Get-ChildItem -LiteralPath $work -File)
foreach ($r in $rows) {
  $f = $files | Where-Object { $_.Name -eq $r.Name } | Select-Object -First 1
  if (-not $f) { Write-Output "FAIL: MISSING working copy listed in manifest: $($r.Name)"; $problems++; continue }
  $h = (Get-FileHash -Algorithm SHA256 -LiteralPath $f.FullName).Hash.ToLower()
  if ($f.Length -ne $r.Size) { Write-Output "FAIL: SIZE differs for $($r.Name): manifest $($r.Size), disk $($f.Length)"; $problems++ }
  if ($h -ne $r.Hash) { Write-Output "FAIL: HASH differs for $($r.Name): manifest $($r.Hash), disk $h. HARD STOP: do not repair or re-copy; tell the user."; $problems++ }
  elseif ($f.Length -eq $r.Size) { Write-Output "OK: $($r.Name) size and SHA256 match the manifest" }
}
foreach ($f in $files) { if ($rows.Name -notcontains $f.Name) { Write-Output "FAIL: EXTRA file in working\ not listed in the manifest: $($f.Name)"; $problems++ } }
if ($problems -gt 0) { Write-Output "SUMMARY: $problems problem(s). Stop."; exit 1 }
Write-Output 'SUMMARY: every working copy matches the user-made manifest.'
exit 0
