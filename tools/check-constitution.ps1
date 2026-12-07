<#
.SYNOPSIS
    Zero-token deterministic governance & hygiene verifier (check-constitution.ps1)
.DESCRIPTION
    Standalone verifier enforcing 4 zero-false-positive governance invariants in ~1 second:
      1. Zero plaintext API keys / secret tokens (strict word-boundary regex; never prints secrets)
      2. Zero _Quarantine/, .env, or private key files tracked in Git (git ls-files)
      3. Zero cloud-sync conflict copies and zero empty stubs (<200B, excluding 99_ARCHIVE/_Quarantine)
      4. Valid root AGENTS.md header links, AGENTS.md length warning (>40 lines), ADR Mermaid [[ check, and 50 KB warning
    Options:
      -Quiet    : Print a single-line PASS summary with scan counts (prints full details on FAIL)
      -WithDiff : Append git diff --numstat output for concise evidence receipts
#>
param(
    [string]$VaultPath = (Get-Location).Path,
    [int]$MaxActiveAdrBytes = 51200,
    [int]$MaxAgentsLines = 40,
    [switch]$Quiet,
    [switch]$WithDiff
)

$ErrorActionPreference = 'Stop'
$VaultPath = (Resolve-Path -LiteralPath $VaultPath).Path
$issues = New-Object System.Collections.Generic.List[string]
$warnings = New-Object System.Collections.Generic.List[string]

function Add-Issue([string]$code, [string]$msg) { $issues.Add("[$code] $msg") }
function Add-Warning([string]$code, [string]$msg) { $warnings.Add("[$code] $msg") }

$allMd = @(Get-ChildItem -LiteralPath $VaultPath -Recurse -Filter '*.md' -File -ErrorAction SilentlyContinue |
    Where-Object { $_.FullName -notmatch '\\\.git\\' -and $_.FullName -notmatch '\\_Quarantine\\' })

# ------------------------------------------------------------------
# CHECK 1: Plaintext API Keys / Secret Tokens == 0 (word-boundary strict)
# ------------------------------------------------------------------
$secretRx = '\b(nvapi-[A-Za-z0-9_-]{15,}|sk-[A-Za-z0-9_-]{20,}|ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AIza[A-Za-z0-9_-]{20,}|AKIA[0-9A-Z]{16})\b'
$secretHits = 0
foreach ($f in $allMd) {
    $rel = $f.FullName.Substring($VaultPath.Length + 1)
    $hits = Select-String -LiteralPath $f.FullName -Pattern $secretRx -CaseSensitive
    foreach ($h in $hits) {
        $secretHits++
        Add-Issue 'SECRET-LEAK' "$rel`:$($h.LineNumber) matched plaintext API key/token pattern"
    }
}

# ------------------------------------------------------------------
# CHECK 2: Git Tracked Sensitive / Quarantine Files == 0
# ------------------------------------------------------------------
$gitTrackedHits = 0
$hasGit = Test-Path -LiteralPath (Join-Path $VaultPath '.git')
if ($hasGit) {
    $prevEap = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
    $tracked = @(git -C $VaultPath -c core.safecrlf=false ls-files 2>$null)
    $ErrorActionPreference = $prevEap
    $badTrackedRx = '(^|/)_Quarantine/|(^|/)\.env(\.|$)|Tax-interview|\.(key|pem)$'
    foreach ($t in $tracked) {
        if ($t -match $badTrackedRx) {
            $gitTrackedHits++
            Add-Issue 'GIT-SENSITIVE' "Sensitive/quarantined file tracked in Git: $t"
        }
    }
}

# ------------------------------------------------------------------
# CHECK 3: OneDrive Conflict Copies & Empty Stubs (<200B)
# ------------------------------------------------------------------
$conflictHits = 0
$stubHits = 0
foreach ($f in $allMd) {
    $rel = $f.FullName.Substring($VaultPath.Length + 1)
    if ($f.BaseName -cmatch '-(DESKTOP|LAPTOP|PC|WIN)-[A-Za-z0-9]+$' -or $f.BaseName -match 'Conflict Copy') {
        $conflictHits++
        Add-Issue 'SYNC-CONFLICT' "Possible cloud-sync conflict copy: $rel"
    }
    if ($f.Length -lt 200 -and $rel -notlike '99_ARCHIVE\*') {
        $stubHits++
        Add-Issue 'EMPTY-STUB' "$rel is suspiciously small ($($f.Length) bytes)"
    }
}

# ------------------------------------------------------------------
# CHECK 4: AGENTS.md Header Links / Length & Active ADR Hygiene
# ------------------------------------------------------------------
$agentsPath = Join-Path $VaultPath 'AGENTS.md'
if (Test-Path -LiteralPath $agentsPath) {
    $aLines = [System.IO.File]::ReadAllLines($agentsPath, [System.Text.Encoding]::UTF8)
    if ($aLines.Count -gt $MaxAgentsLines) {
        Add-Warning 'AGENTS-LENGTH' "AGENTS.md has $($aLines.Count) lines (advisory target <= $MaxAgentsLines)"
    }
    $headText = ($aLines | Select-Object -First 8) -join "`n"
    $linkMatches = [regex]::Matches($headText, '\[[^\]]+\]\((\./[^)#\s]+\.md)\)')
    foreach ($m in $linkMatches) {
        $relLink = $m.Groups[1].Value -replace '^\./', ''
        $targetPath = Join-Path $VaultPath ($relLink -replace '/', '\')
        if (-not (Test-Path -LiteralPath $targetPath)) {
            Add-Issue 'AGENTS-BROKEN-LINK' "AGENTS.md header references missing file: $($m.Groups[1].Value)"
        }
    }
}

$activeAdrs = @($allMd | Where-Object {
    $rel = $_.FullName.Substring($VaultPath.Length + 1)
    $_.Name -like 'adr-*.md' -and $rel -notlike '99_ARCHIVE\*' -and $rel -notmatch '(^|\\)archive\\'
})
foreach ($a in $activeAdrs) {
    $rel = $a.FullName.Substring($VaultPath.Length + 1)
    if ($a.Length -gt $MaxActiveAdrBytes) {
        $kb = [Math]::Round($a.Length / 1024.0, 1)
        Add-Warning 'ADR-SIZE' "$rel is ${kb} KB (>50 KB) — consider archiving older entries"
    }
    $raw = [System.IO.File]::ReadAllText($a.FullName, [System.Text.Encoding]::UTF8)
    $mermaidBlocks = [regex]::Matches($raw, '(?s)```mermaid\s*(.*?)```')
    foreach ($mb in $mermaidBlocks) {
        if ($mb.Groups[1].Value -match '\[\[') {
            Add-Issue 'ADR-MERMAID-WIKI' "$rel contains forbidden '[[' subroutine syntax inside mermaid block"
        }
    }
}

# ------------------------------------------------------------------
# Output (Quiet 1-line summary with scan counts vs verbose)
# ------------------------------------------------------------------
if ($issues.Count -eq 0) {
    if ($Quiet) {
        Write-Output "PASS | checks=4/4, md=$($allMd.Count), adrs=$($activeAdrs.Count), warnings=$($warnings.Count), issues=0"
    } else {
        Write-Output "=== Universal Constitution 0-Token Check ==="
        Write-Output "VaultPath : $VaultPath"
        Write-Output "[CHECK 1] Plaintext Secrets: $secretHits hit(s) (md=$($allMd.Count))"
        Write-Output "[CHECK 2] Git Sensitive/Quarantine Tracked: $gitTrackedHits hit(s) (git=$hasGit)"
        Write-Output "[CHECK 3] Conflicts=$conflictHits, EmptyStubs=$stubHits"
        Write-Output "[CHECK 4] Active ADRs=$($activeAdrs.Count), Warnings=$($warnings.Count)"
        Write-Output "RESULT: PASS (0 issues)"
    }
    if ($warnings.Count -gt 0 -and -not $Quiet) {
        foreach ($w in $warnings) { Write-Output "  ! $w" }
    }
} else {
    Write-Output "FAIL | checks=4/4, md=$($allMd.Count), issues=$($issues.Count), warnings=$($warnings.Count)"
    foreach ($iss in $issues) { Write-Output "  - $iss" }
    foreach ($w in $warnings) { Write-Output "  ! $w" }
}

if ($WithDiff -and $hasGit) {
    $prevEap = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
    $diffLines = @(git -C $VaultPath -c core.safecrlf=false diff --numstat 2>$null)
    $ErrorActionPreference = $prevEap
    if ($diffLines.Count -gt 0) {
        Write-Output "DIFF:"
        foreach ($dl in $diffLines) { Write-Output "  $dl" }
    } else {
        Write-Output "DIFF: (no unstaged changes)"
    }
}

if ($issues.Count -gt 0) { exit 1 } else { exit 0 }
