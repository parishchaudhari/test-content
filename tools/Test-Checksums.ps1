<#
.SYNOPSIS
  Verify a folder against its CHECKSUMS.txt (lines of "<sha256> *<relative path>"). READ-ONLY.
.DESCRIPTION
  Use it on the copy of this bundle you received, and on any folder that carries a CHECKSUMS.txt.
  SCOPE. CHECKSUMS.txt is the authoritative list. It names every file of the package except itself (a file cannot contain its own hash).
  MANIFEST.md describes each file and repeats the same hashes. It is itself listed in CHECKSUMS.txt and does not list its own hash.
  So the only file that is not hashed anywhere is CHECKSUMS.txt, and anything in the folder that CHECKSUMS.txt does not name is reported below.
  The script reports the match count, every mismatch, every missing file, every duplicate or malformed line in the list, and every file that is not listed.
  HIDDEN ENTRIES ARE INSPECTED, NOT IGNORED. Hidden files and folders are enumerated and reported as HIDDEN. A .git folder is reported once, with its file count, as
  version-control data: it is not package content, CHECKSUMS.txt does not cover it, and it is not hashed or checked. The script never deletes, edits or
  creates anything, and never treats a hidden entry as ordinary package content.
.PARAMETER Root  Folder that contains CHECKSUMS.txt.
.OUTPUTS
  OK-style summary lines and FAIL, UNLISTED or HIDDEN lines. Exit 0 = every listed file matches and none is missing, duplicated or malformed. Exit 1 otherwise.
  Unlisted and hidden entries are reported but do not change the exit code, so read the SUMMARY line.
  STATUS: changed on 2026-11-28 (hidden-entry reporting, duplicate and malformed-line checks). Parsed but not executed after that change.
#>
param([Parameter(Mandatory = $true)][string]$Root)
$ErrorActionPreference = 'Stop'
$Root = (Resolve-Path -LiteralPath $Root).Path
$list = Join-Path $Root 'CHECKSUMS.txt'
if (-not (Test-Path -LiteralPath $list)) { Write-Output "FAIL: no CHECKSUMS.txt in $Root"; exit 1 }
$ok = 0; $bad = 0; $listed = New-Object System.Collections.Generic.List[string]
foreach ($l in (Get-Content -LiteralPath $list -Encoding UTF8 | Where-Object { $_.Trim() })) {
  if ($l -match '^([0-9A-Fa-f]{64}) \*(.+)$') { $h = $Matches[1]; $f = $Matches[2] }
  else { Write-Output "FAIL: malformed line in CHECKSUMS.txt: $l"; $bad++; continue }
  if ($listed -contains $f) { Write-Output "FAIL: duplicate path in CHECKSUMS.txt: $f"; $bad++; continue }
  $listed.Add($f)
  $p = Join-Path $Root $f
  if (-not (Test-Path -LiteralPath $p)) { Write-Output "FAIL: missing $f"; $bad++; continue }
  if ((Get-FileHash -Algorithm SHA256 -LiteralPath $p).Hash.ToLower() -eq $h.ToLower()) { $ok++ } else { Write-Output "FAIL: hash mismatch $f"; $bad++ }
}
$extra = @(); $hidden = @(); $gitCount = 0
Push-Location -LiteralPath $Root
try {
  foreach ($f in (Get-ChildItem -Recurse -File -Force)) {
    $rel = (Resolve-Path -LiteralPath $f.FullName -Relative).Substring(2)
    if ($rel -eq 'CHECKSUMS.txt' -or $listed -contains $rel) { continue }
    if ($rel -match '^\.git(\\|$)') { $gitCount++; continue }
    if (($f.Attributes -band 6) -ne 0 -or $rel -match '(^|\\)\.') { $hidden += $rel } else { $extra += $rel }
  }
} finally { Pop-Location }
foreach ($e in $extra) { Write-Output "UNLISTED: not in CHECKSUMS.txt: $e" }
foreach ($e in $hidden) { Write-Output "HIDDEN: hidden entry, not in CHECKSUMS.txt and not checked: $e" }
if ($gitCount -gt 0) { Write-Output "HIDDEN: a .git folder with $gitCount file(s) is version-control data, not package content. It was not hashed or checked, and CHECKSUMS.txt does not cover it." }
Write-Output ("SUMMARY: {0} of {1} listed files match; {2} problem(s); {3} unlisted visible file(s); {4} hidden file(s) outside .git and {5} file(s) inside .git, none of the hidden ones checked." -f $ok, $listed.Count, $bad, @($extra).Count, @($hidden).Count, $gitCount)
if ($bad -gt 0) { exit 1 } else { exit 0 }
