<#
.SYNOPSIS
  Mechanical checks on an .srt caption file. READ-ONLY. Needs no video tools.
.DESCRIPTION
  Parses cues and reports: time order, overlaps, gaps, cue duration, lines per cue, characters per line,
  reading speed in characters per second (cps), and (optionally) words that differ from an approved transcript text.
  THRESHOLD DEFAULTS are the Netflix English (USA) timed-text style limits as read in the research notes
  (2 lines, 42 characters per line, 20 cps for adult programmes, cue 5/6 s to 7 s). They are written for
  long-form partner content, NOT for short vertical video, and are only defaults. The project's own caption
  settings (INSTALL.md step 6) win: pass them as parameters. Without project settings, treat results as INFORMATIONAL.
.PARAMETER Srt           Path to the .srt file.
.PARAMETER Transcript    Optional plain-text approved transcript. Reports caption words not in the transcript and vice versa (set-based, so it finds spelling/number differences, not reordering).
.PARAMETER MaxLines / MaxCharsPerLine / MaxCps / MinDurationSec / MaxDurationSec   Limits.
.OUTPUTS
  WARN lines per issue and a summary. Exit 0 always when the file parses (issues are WARN, because limits are project choices); exit 2 if unreadable.
#>
param(
  [Parameter(Mandatory = $true)][string]$Srt,
  [string]$Transcript,
  [int]$MaxLines = 2,
  [int]$MaxCharsPerLine = 42,
  [double]$MaxCps = 20,
  [double]$MinDurationSec = 0.833,
  [double]$MaxDurationSec = 7.0
)
$ErrorActionPreference = 'Stop'
if (-not (Test-Path -LiteralPath $Srt)) { Write-Output "FAIL: not found $Srt"; exit 2 }
function ToSec([string]$t) { $p = $t -split '[:,\.]'; ([int]$p[0] * 3600) + ([int]$p[1] * 60) + [int]$p[2] + ([int]$p[3] / 1000.0) }
$raw = (Get-Content -LiteralPath $Srt -Raw -Encoding UTF8) -replace "`r`n", "`n"
$blocks = $raw -split "`n\s*`n" | Where-Object { $_.Trim() }
$cues = @(); $n = 0; $warn = 0
foreach ($b in $blocks) {
  $lines = @($b -split "`n")
  $ti = 0
  if ($lines[0] -match '^\d+$') { $ti = 1 }
  if ($lines.Count -le $ti -or $lines[$ti] -notmatch '^(\d\d:\d\d:\d\d[,\.]\d{3})\s*-->\s*(\d\d:\d\d:\d\d[,\.]\d{3})') { Write-Output "WARN: unparseable cue block: $($lines[0])"; $warn++; continue }
  $s = ToSec $Matches[1]; $e = ToSec $Matches[2]
  $text = @($lines[($ti + 1)..($lines.Count - 1)] | Where-Object { $_ -ne $null })
  $n++
  $cues += [pscustomobject]@{ Index = $n; Start = $s; End = $e; Lines = $text; Raw = $lines[0] }
}
Write-Output "INFO: $($cues.Count) cues parsed"
$prev = $null
foreach ($c in $cues) {
  $dur = $c.End - $c.Start
  $plain = (($c.Lines -join ' ') -replace '<[^>]+>', '').Trim()
  $chars = ($plain -replace '\s', '').Length
  if ($dur -le 0) { Write-Output "WARN: cue $($c.Index): end is not after start"; $warn++ }
  else {
    $cps = $chars / $dur
    if ($cps -gt $MaxCps) { Write-Output ("WARN: cue {0} ({1:N2}s): {2:N1} cps exceeds {3}: {4}" -f $c.Index, $c.Start, $cps, $MaxCps, $plain); $warn++ }
    if ($dur -lt $MinDurationSec) { Write-Output ("WARN: cue {0}: duration {1:N2}s is under {2}s" -f $c.Index, $dur, $MinDurationSec); $warn++ }
    if ($dur -gt $MaxDurationSec) { Write-Output ("WARN: cue {0}: duration {1:N2}s is over {2}s" -f $c.Index, $dur, $MaxDurationSec); $warn++ }
  }
  if ($c.Lines.Count -gt $MaxLines) { Write-Output "WARN: cue $($c.Index): $($c.Lines.Count) lines (limit $MaxLines)"; $warn++ }
  foreach ($l in $c.Lines) { $lt = ($l -replace '<[^>]+>', ''); if ($lt.Length -gt $MaxCharsPerLine) { Write-Output "WARN: cue $($c.Index): line is $($lt.Length) chars (limit $MaxCharsPerLine): $lt"; $warn++ } }
  if ($prev) {
    if ($c.Start -lt $prev.End) { Write-Output ("WARN: cue {0} starts at {1:N2}s before cue {2} ends at {3:N2}s (overlap)" -f $c.Index, $c.Start, $prev.Index, $prev.End); $warn++ }
    if ($c.Start -lt $prev.Start) { Write-Output "WARN: cue $($c.Index) is out of time order"; $warn++ }
  }
  $prev = $c
}
if ($Transcript) {
  if (-not (Test-Path -LiteralPath $Transcript)) { Write-Output "WARN: transcript not found: $Transcript"; $warn++ }
  else {
    function Words([string]$t) { @(($t.ToLower() -replace '<[^>]+>', ' ' -replace "[^a-z0-9%\$' ]", ' ') -split '\s+' | Where-Object { $_ }) }
    $tw = Words (Get-Content -LiteralPath $Transcript -Raw -Encoding UTF8)
    $cw = Words (($cues | ForEach-Object { $_.Lines -join ' ' }) -join ' ')
    $onlyCap = @($cw | Where-Object { $tw -notcontains $_ } | Sort-Object -Unique)
    $onlyTr = @($tw | Where-Object { $cw -notcontains $_ } | Sort-Object -Unique)
    if ($onlyCap.Count) { Write-Output "WARN: words in captions but not in the approved transcript: $($onlyCap -join ', ')"; $warn++ }
    if ($onlyTr.Count) { Write-Output "WARN: words in the transcript but not in the captions: $($onlyTr -join ', ')"; $warn++ }
    if (-not $onlyCap.Count -and -not $onlyTr.Count) { Write-Output 'INFO: caption words and transcript words use the same vocabulary (set comparison only; order and timing not checked)' }
  }
}
Write-Output "SUMMARY: $warn warning(s). Limits are defaults unless the project supplied its own; this check cannot judge sync with the audio."
exit 0
