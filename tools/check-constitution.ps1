<#
.SYNOPSIS
    보편 디지털 헌법 공통 0-토큰 결정론적 검증기 (check-constitution.ps1)
.DESCRIPTION
    어느 볼트/프로젝트에서도 단독 실행 가능하며, 오탐 0% 핵심 4대 거버넌스 불변식을 검사한다:
      1. 평문 API 키·비밀 토큰(\b 정밀 정규식) 0건 스캔 (비밀값 미출력)
      2. Git 추적 목록(git ls-files) 내 _Quarantine/ · .env · 세금/개인키 파일 혼입 0건
      3. OneDrive 충돌 복사본 및 빈 스텁(<200B, 99_완료/99_ARCHIVE/_Quarantine 제외) 0건
      4. 루트 AGENTS.md 상단 참조 링크 실존·줄 수 경고(>40줄) 및 활성 ADR Mermaid [[ 금지·50KB 경고
    옵션:
      -Quiet    : PASS 시 스캔 수량 포함 1줄 요약만 출력 (FAIL 시 상세 오류 출력)
      -WithDiff : git diff --numstat 결과를 동일 호출에 합산 출력 (3줄 실증 영수증 1턴 마감용)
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
    if ($f.BaseName -cmatch '-(DESKTOP|LAPTOP|PC|WIN|Rocky)-[A-Za-z0-9]+$' -or $f.BaseName -match '충돌 사본') {
        $conflictHits++
        Add-Issue 'ONEDRIVE-CONFLICT' "Possible OneDrive conflict copy: $rel"
    }
    if ($f.Length -lt 200 -and $rel -notlike '99_완료\*' -and $rel -notlike '99_ARCHIVE\*') {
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
    $_.Name -like 'adr-*.md' -and $rel -notlike '99_ARCHIVE\*' -and $rel -notlike '99_완료\*' -and $rel -notmatch '(^|\\)archive\\'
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
