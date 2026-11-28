<#
.SYNOPSIS
  List the qc\ reports of one video by series, find the highest version of each, and show its verdict line. READ-ONLY.
.DESCRIPTION
  Series: evidence-report-research, evidence-report-script, evidence-report-metadata,
  script-review, quality-report. A file with no suffix is v1; -v2, -v3 follow. The highest version governs.
  A pre-convention 'evidence-report.md' is reported as an unclassified file.
  It flags any file in qc\ that matches no series, and any highest-version report whose text does not
  contain a Verdict line.
.PARAMETER VideoDir  The video folder, for example <PROJECT_ROOT>\reels\<video-id>.
.OUTPUTS
  One INFO line per series, plus WARN lines. Exit code 0 always unless qc\ is missing (2).
#>
param([Parameter(Mandatory = $true)][string]$VideoDir)
$ErrorActionPreference = 'Stop'
$qc = Join-Path $VideoDir 'qc'
if (-not (Test-Path -LiteralPath $qc)) { Write-Output "INFO: no qc folder at $qc (no reports exist)"; exit 2 }
$series = 'evidence-report-research', 'evidence-report-script', 'evidence-report-metadata', 'script-review', 'quality-report'
$files = @(Get-ChildItem -LiteralPath $qc -Recurse -File)
$claimed = @()
foreach ($s in $series) {
  $pat = '^' + [regex]::Escape($s) + '(-v(\d+))?\.md$'
  $hits = @()
  foreach ($f in $files) {
    if ($f.Name -match $pat) {
      $v = 1; if ($Matches[2]) { $v = [int]$Matches[2] }
      $hits += [pscustomobject]@{ File = $f; Version = $v }
      $claimed += $f.FullName
    }
  }
  if ($hits.Count -eq 0) { Write-Output "INFO: $s : none"; continue }
  $dups = @($hits | Group-Object Version | Where-Object { $_.Count -gt 1 })
  if ($dups.Count) { Write-Output "WARN: $s has two files for the same version number" }
  $top = $hits | Sort-Object Version | Select-Object -Last 1
  $verdict = (Select-String -LiteralPath $top.File.FullName -Pattern '(?i)verdict' | Select-Object -First 1)
  $vtext = 'NO VERDICT LINE FOUND'
  if ($verdict) { $vtext = $verdict.Line.Trim() }
  Write-Output ("INFO: {0} : {1} report(s), highest = v{2} ({3}) : {4}" -f $s, $hits.Count, $top.Version, $top.File.Name, $vtext)
  if (-not $verdict) { Write-Output "WARN: $($top.File.Name) has no Verdict line" }
}
foreach ($f in $files) { if ($claimed -notcontains $f.FullName) { Write-Output "WARN: $($f.Name) in qc\ matches no report series (pre-convention name, a frame/measurement output, or a mistake)" } }
Write-Output 'NOTE: this lists files only. It does not check that a report names the script or render version you are using; read the report header for that.'
exit 0
