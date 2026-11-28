<#
.SYNOPSIS
  Mechanical checks on a script package (script.json + script.txt). Read-only. Writes nothing.
.DESCRIPTION
  Checks what a model can only do "by reading": JSON parses, required fields, unique segment ids,
  contiguous order, script.txt equals the spoken text of script.json, teleprompter lines equal the
  spoken text, word count, viewer-facing text that looks like a production note, numbers or
  percentages with no claim id, and (optionally) claim ids missing from the ledger.
  FIELD NAMES FOLLOW templates\script.json.example. If your real schema differs, adapt the
  field-name variables below before relying on the result.
.PARAMETER ScriptDir  Folder holding script.json and script.txt (for example reels\<id>\script\v1).
.PARAMETER Ledger     Optional path to the claims ledger (claims.md) to check claim ids against.
.PARAMETER MinWords / MaxWords   Word-count window (project setting; default none).
.PARAMETER MaxLineChars          Longest allowed teleprompter line in characters (project setting; default none).
.OUTPUTS
  Lines starting PASS, WARN or FAIL, then a summary. Exit code 0 = no FAIL, 1 = at least one FAIL, 2 = could not run.
#>
param(
  [Parameter(Mandatory = $true)][string]$ScriptDir,
  [string]$Ledger,
  [int]$MinWords = 0,
  [int]$MaxWords = 0,
  [int]$MaxLineChars = 0
)
$ErrorActionPreference = 'Stop'
$fail = 0; $warn = 0
function Say([string]$level, [string]$msg) {
  Write-Output ("{0}: {1}" -f $level, $msg)
  if ($level -eq 'FAIL') { $script:fail++ } elseif ($level -eq 'WARN') { $script:warn++ }
}
function Norm([string]$s) { (($s -replace '\s+', ' ').Trim()) }
function NormP([string]$s) { ((($s -replace '[^\w\s%$]', '') -replace '\s+', ' ').Trim().ToLower()) }

# field names (adapt here if the real schema differs)
$fSegments = 'segments'; $fId = 'id'; $fOrder = 'order'; $fSpoken = 'spoken'
$fLines = 'teleprompter_lines'; $fOnscreen = 'onscreen'; $fNote = 'production_note'; $fClaims = 'claim_ids'

$jsonPath = Join-Path $ScriptDir 'script.json'
$txtPath = Join-Path $ScriptDir 'script.txt'
foreach ($p in $jsonPath, $txtPath) { if (-not (Test-Path -LiteralPath $p)) { Write-Output "FAIL: missing $p"; exit 2 } }
try { $j = Get-Content -LiteralPath $jsonPath -Raw -Encoding UTF8 | ConvertFrom-Json } catch { Write-Output "FAIL: script.json does not parse: $($_.Exception.Message)"; exit 2 }
if (-not $j.$fSegments) { Write-Output "FAIL: no '$fSegments' array"; exit 2 }
$segs = @($j.$fSegments)
Say 'PASS' "script.json parses; $($segs.Count) segments"

# ids and order
$ids = @($segs | ForEach-Object { $_.$fId })
if (($ids | Where-Object { -not $_ }).Count -gt 0) { Say 'FAIL' 'a segment has no id' }
$dupIds = @($ids | Group-Object | Where-Object { $_.Count -gt 1 } | ForEach-Object { $_.Name })
if ($dupIds.Count) { Say 'FAIL' "duplicate segment ids: $($dupIds -join ', ')" } else { Say 'PASS' 'segment ids are unique' }
$orders = @($segs | ForEach-Object { [int]$_.$fOrder } | Sort-Object)
$expected = 1..$segs.Count
if (($orders -join ',') -ne ($expected -join ',')) { Say 'FAIL' "order values are not 1..N without gaps or repeats: $($orders -join ',')" } else { Say 'PASS' 'order is 1..N, no gaps or repeats' }
$sorted = @($segs | Sort-Object { [int]$_.$fOrder })

# script.txt versus spoken text (by order)
$txtLines = @(Get-Content -LiteralPath $txtPath -Encoding UTF8 | Where-Object { $_.Trim() -ne '' } | ForEach-Object { Norm $_ })
$spoken = @($sorted | ForEach-Object { Norm $_.$fSpoken })
if ($txtLines.Count -ne $spoken.Count) {
  Say 'FAIL' "script.txt has $($txtLines.Count) non-empty lines but script.json has $($spoken.Count) segments (compare by line may be unreliable if the writer wraps lines)"
  $a = ($txtLines -join ' '); $b = ($spoken -join ' ')
  if ($a -eq $b) { Say 'PASS' 'script.txt text equals the joined spoken text (line breaks differ only)' } else { Say 'FAIL' 'script.txt text differs from the joined spoken text' }
} else {
  $bad = 0
  for ($i = 0; $i -lt $spoken.Count; $i++) {
    if ($txtLines[$i] -ne $spoken[$i]) {
      $bad++
      $w1 = $txtLines[$i] -split ' '; $w2 = $spoken[$i] -split ' '
      $onlyTxt = @($w1 | Where-Object { $w2 -notcontains $_ }) -join ' '
      $onlyJson = @($w2 | Where-Object { $w1 -notcontains $_ }) -join ' '
      Say 'FAIL' "segment $($sorted[$i].$fId): script.txt differs from script.json (words only in txt: [$onlyTxt]; only in json: [$onlyJson])"
    }
  }
  if ($bad -eq 0) { Say 'PASS' 'script.txt matches the spoken text of every segment, exactly (whitespace-normalized)' }
}

# teleprompter lines versus spoken
foreach ($s in $sorted) {
  if ($s.$fLines) {
    $joined = Norm (@($s.$fLines) -join ' ')
    if ($joined -ne (Norm $s.$fSpoken)) {
      if ((NormP $joined) -eq (NormP $s.$fSpoken)) { Say 'WARN' "segment $($s.$fId): teleprompter_lines differ from spoken text in punctuation only" } else { Say 'FAIL' "segment $($s.$fId): teleprompter_lines do not equal spoken text" }
    }
    if ($MaxLineChars -gt 0) {
      foreach ($l in @($s.$fLines)) { if ($l.Length -gt $MaxLineChars) { Say 'WARN' "segment $($s.$fId): teleprompter line is $($l.Length) chars (limit $MaxLineChars): $l" } }
    }
  }
}

# word count
$words = ($spoken -join ' ' -split ' ' | Where-Object { $_ }).Count
Say 'PASS' "spoken word count (machine count): $words"
if ($MinWords -gt 0 -and $words -lt $MinWords) { Say 'FAIL' "word count $words is under the minimum $MinWords" }
if ($MaxWords -gt 0 -and $words -gt $MaxWords) { Say 'FAIL' "word count $words is over the maximum $MaxWords" }
Say 'PASS' ("rough read-aloud time at 2.5 words per second: about {0:N0} seconds (estimate only)" -f ($words / 2.5))

# viewer-facing text that looks like production notes
$prodPattern = '(?i)\b(NOTE|TODO|TBD|camera|take \d|pause|b-?roll|cut to|retake|prompter|beat)\b'
foreach ($s in $sorted) {
  $os = [string]$s.$fOnscreen
  if ($os -and $os -match $prodPattern) { Say 'FAIL' "segment $($s.$fId): onscreen text looks like a production note: '$os'" }
  $pn = [string]$s.$fNote
  if ($os -and $pn -and ($os -eq $pn)) { Say 'FAIL' "segment $($s.$fId): onscreen equals production_note" }
}

# numbers with no claim id
foreach ($s in $sorted) {
  $claims = @($s.$fClaims)
  $hasClaim = ($claims | Where-Object { $_ }).Count -gt 0
  $textToCheck = (([string]$s.$fSpoken) + ' ' + ([string]$s.$fOnscreen))
  if (-not $hasClaim -and $textToCheck -match '(\d|%|percent|million|billion)') { Say 'WARN' "segment $($s.$fId): contains a number or quantity but has no claim_ids" }
}

# ledger ids
if ($Ledger) {
  if (-not (Test-Path -LiteralPath $Ledger)) { Say 'FAIL' "ledger not found: $Ledger" }
  else {
    $ledgerText = Get-Content -LiteralPath $Ledger -Raw -Encoding UTF8
    $ledgerIds = @([regex]::Matches($ledgerText, 'C-\d{3}[a-z]?') | ForEach-Object { $_.Value } | Sort-Object -Unique)
    foreach ($s in $sorted) { foreach ($c in @($s.$fClaims)) { if ($c -and ($ledgerIds -notcontains $c)) { Say 'FAIL' "segment $($s.$fId): claim id $c is not in the ledger" } } }
    Say 'PASS' "ledger read; $($ledgerIds.Count) distinct claim ids found"
  }
}

Write-Output ("SUMMARY: {0} FAIL, {1} WARN. This is a mechanical check only; it says nothing about truth or quality." -f $fail, $warn)
if ($fail -gt 0) { exit 1 } else { exit 0 }
