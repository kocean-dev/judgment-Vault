<#
.SYNOPSIS
    judgment-vault PreToolUse Physical Guard (0-Token, Fail-Closed, Windows PowerShell 5.1+)
.DESCRIPTION
    Reads Antigravity PreToolUse JSON payload from stdin and enforces the vault's
    3-tier boundary policy before file mutations or shell commands execute:
      - DENY      : _Constitution/, 02_SOURCES/, 99_ARCHIVE/, _Quarantine/,
                    .agents/, .claude/, tools/, .gitignore, .git/hooks/,
                    path-traversal / symlink escapes into protected zones,
                    and destructive shell operations (rm -rf, git reset --hard, etc.).
      - FORCE_ASK : 01_CANON/ canon bodies, shrinking/overwriting adr-*.md,
                    AGENTS.md, CLAUDE.md, and paths outside the vault root.
      - ALLOW     : 03_WORKBENCH/, 00_HOME/, Append-Only edits to 01_CANON/**/adr-*.md,
                    agent artifact directory, and safe read-only shell commands.
    Any parse or runtime error fails closed (decision = "deny").
#>

$ErrorActionPreference = 'Stop'
[Console]::InputEncoding = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

function Emit-Decision {
    param(
        [Parameter(Mandatory = $true)][ValidateSet('allow', 'deny', 'force_ask')][string]$Decision,
        [string]$Reason = ''
    )
    if ($Reason) {
        $obj = [ordered]@{ decision = $Decision; reason = $Reason }
    } else {
        $obj = [ordered]@{ decision = $Decision }
    }
    [Console]::Out.WriteLine(($obj | ConvertTo-Json -Compress -Depth 4))
    exit 0
}

function Get-Prop {
    param($Obj, [string]$Name)
    if ($null -eq $Obj) { return $null }
    foreach ($p in $Obj.PSObject.Properties) {
        if ($p.Name -ieq $Name) { return $p.Value }
    }
    return $null
}

function Normalize-Path {
    param([string]$Candidate, [string]$BaseDir)
    if ([string]::IsNullOrWhiteSpace($Candidate)) { return $null }
    $clean = $Candidate.Trim().Trim('"').Trim("'") -replace '/', '\'
    if ([System.IO.Path]::IsPathRooted($clean)) {
        return [System.IO.Path]::GetFullPath($clean)
    }
    return [System.IO.Path]::GetFullPath((Join-Path $BaseDir $clean))
}

function Resolve-RelPath {
    param([string]$FullPath, [string]$RootPath)
    $normRoot = $RootPath.TrimEnd('\')
    if ($FullPath.Equals($normRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
        return ''
    }
    $prefix = $normRoot + '\'
    if ($FullPath.StartsWith($prefix, [System.StringComparison]::OrdinalIgnoreCase)) {
        return $FullPath.Substring($prefix.Length)
    }
    return $null
}

function Find-SymlinkTarget {
    param([string]$FullPath)
    $probe = $FullPath
    while (-not [string]::IsNullOrWhiteSpace($probe)) {
        if (Test-Path -LiteralPath $probe) {
            $item = Get-Item -LiteralPath $probe -Force -ErrorAction SilentlyContinue
            if ($null -ne $item) {
                $linkType = Get-Prop $item 'LinkType'
                if ($linkType -in @('SymbolicLink', 'Junction')) {
                    $target = Get-Prop $item 'Target'
                    if ($target -is [System.Array] -and $target.Count -gt 0) {
                        $target = [string]$target[0]
                    }
                    return [pscustomobject]@{
                        LinkPath = $probe
                        LinkType = [string]$linkType
                        Target   = [string]$target
                    }
                }
            }
        }
        $parent = [System.IO.Path]::GetDirectoryName($probe)
        if ($parent -eq $probe) { break }
        $probe = $parent
    }
    return $null
}

function Test-ZoneMatch {
    param([string]$RelPath, [string[]]$Zones)
    $relNorm = $RelPath.TrimStart('\')
    foreach ($z in $Zones) {
        if ($relNorm.Equals($z, [System.StringComparison]::OrdinalIgnoreCase) -or
            $relNorm.StartsWith(($z + '\'), [System.StringComparison]::OrdinalIgnoreCase)) {
            return $z
        }
    }
    return $null
}

try {
    $VaultRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))

    $rawInput = [Console]::In.ReadToEnd()
    if ([string]::IsNullOrWhiteSpace($rawInput)) {
        Emit-Decision -Decision 'deny' -Reason 'judgment-vault guard (Fail-Closed): empty stdin payload.'
    }

    $payload = $rawInput | ConvertFrom-Json
    $toolCall = Get-Prop $payload 'toolCall'
    if ($null -eq $toolCall) {
        Emit-Decision -Decision 'deny' -Reason 'judgment-vault guard (Fail-Closed): missing toolCall object.'
    }

    $toolName = ([string](Get-Prop $toolCall 'name')).ToLowerInvariant()
    $argsObj  = Get-Prop $toolCall 'args'
    $cwd      = [string](Get-Prop $payload 'cwd')
    $baseDir  = if (-not [string]::IsNullOrWhiteSpace($cwd) -and (Test-Path -LiteralPath $cwd)) {
        [System.IO.Path]::GetFullPath($cwd)
    } else {
        $VaultRoot
    }
    $artifactDir = [string](Get-Prop $payload 'artifactDirectoryPath')
    $normArtifact = if (-not [string]::IsNullOrWhiteSpace($artifactDir)) {
        [System.IO.Path]::GetFullPath($artifactDir).TrimEnd('\')
    } else { $null }

    # Hard-deny zones (Read-Only vault zones + meta-guard self-protection)
    $HardDenyZones = @(
        '_Constitution',
        '02_SOURCES',
        '99_ARCHIVE',
        '_Quarantine',
        '.agents',
        '.claude',
        'tools',
        '.gitignore',
        '.git\hooks'
    )

    # Conditional approval files at vault root
    $RootAskFiles = @('AGENTS.md', 'CLAUDE.md')

    # ------------------------------------------------------------------
    # CASE 1: File mutation tools
    # ------------------------------------------------------------------
    $fileTools = @('write_file', 'edit_file', 'write_to_file', 'replace_file_content', 'multi_replace_file_content')
    if ($toolName -in $fileTools) {
        $rawTarget = $null
        foreach ($k in @('Path', 'TargetFile', 'file_path', 'path')) {
            $v = Get-Prop $argsObj $k
            if (-not [string]::IsNullOrWhiteSpace([string]$v)) {
                $rawTarget = [string]$v
                break
            }
        }
        if ([string]::IsNullOrWhiteSpace($rawTarget)) {
            Emit-Decision -Decision 'deny' -Reason "judgment-vault guard (Fail-Closed): missing target path for '$toolName'."
        }

        $fullTarget = Normalize-Path -Candidate $rawTarget -BaseDir $baseDir

        # Allow agent's own artifact directory
        if ($normArtifact -and (
            $fullTarget.Equals($normArtifact, [System.StringComparison]::OrdinalIgnoreCase) -or
            $fullTarget.StartsWith(($normArtifact + '\'), [System.StringComparison]::OrdinalIgnoreCase)
        )) {
            Emit-Decision -Decision 'allow'
        }

        # Block Symlink / Junction traversal tricks
        $linkHit = Find-SymlinkTarget -FullPath $fullTarget
        if ($null -ne $linkHit) {
            Emit-Decision -Decision 'deny' -Reason "judgment-vault guard [S2]: symlink/junction blocked ($($linkHit.LinkType) at '$($linkHit.LinkPath)' -> '$($linkHit.Target)')."
        }

        $rel = Resolve-RelPath -FullPath $fullTarget -RootPath $VaultRoot
        if ($null -eq $rel) {
            Emit-Decision -Decision 'force_ask' -Reason "judgment-vault guard: target path is outside vault root ('$fullTarget'). Explicit approval required."
        }

        $hitZone = Test-ZoneMatch -RelPath $rel -Zones $HardDenyZones
        if ($null -ne $hitZone) {
            Emit-Decision -Decision 'deny' -Reason "judgment-vault guard [LOCKED]: '$rel' is inside Read-Only/protected zone '$hitZone'. AI modification is physically blocked."
        }

        foreach ($rf in $RootAskFiles) {
            if ($rel.Equals($rf, [System.StringComparison]::OrdinalIgnoreCase)) {
                Emit-Decision -Decision 'force_ask' -Reason "judgment-vault guard [ADAPTER]: modifying '$rel' requires explicit human approval."
            }
        }

        # Conditional Read-Only: 01_CANON/
        if ($rel.Equals('01_CANON', [System.StringComparison]::OrdinalIgnoreCase) -or
            $rel.StartsWith('01_CANON\', [System.StringComparison]::OrdinalIgnoreCase)) {
            $leaf = [System.IO.Path]::GetFileName($rel)
            $isAdr = ($leaf -like 'adr-*.md') -and ($rel -notmatch '(^|\\)archive\\')
            if ($isAdr) {
                # Enforce Append-Only semantics on active ADR files
                if ($toolName -in @('write_file', 'write_to_file')) {
                    $isAppend = [bool](Get-Prop $argsObj 'Append')
                    $isOverwrite = [bool](Get-Prop $argsObj 'Overwrite')
                    if ((Test-Path -LiteralPath $fullTarget) -and (-not $isAppend)) {
                        Emit-Decision -Decision 'force_ask' -Reason "judgment-vault guard [ADR-APPEND-ONLY]: overwriting existing '$rel' (Overwrite=$isOverwrite) requires human approval."
                    }
                    Emit-Decision -Decision 'allow'
                }
                if ($toolName -in @('edit_file', 'replace_file_content')) {
                    $tgt = [string](Get-Prop $argsObj 'Target')
                    if ([string]::IsNullOrEmpty($tgt)) { $tgt = [string](Get-Prop $argsObj 'TargetContent') }
                    $rep = [string](Get-Prop $argsObj 'Replacement')
                    if ([string]::IsNullOrEmpty($rep)) { $rep = [string](Get-Prop $argsObj 'ReplacementContent') }
                    if ($rep.Length -lt $tgt.Length) {
                        Emit-Decision -Decision 'force_ask' -Reason "judgment-vault guard [ADR-APPEND-ONLY]: net deletion on '$rel' ($($tgt.Length) -> $($rep.Length) chars) requires human approval."
                    }
                    Emit-Decision -Decision 'allow'
                }
                Emit-Decision -Decision 'force_ask' -Reason "judgment-vault guard [ADR-APPEND-ONLY]: multi-block edit on '$rel' requires human approval."
            }

            Emit-Decision -Decision 'force_ask' -Reason "judgment-vault guard [CANON]: '$rel' is a 1st-tier Canon document. Explicit human approval + ADR entry required."
        }

        Emit-Decision -Decision 'allow'
    }

    # ------------------------------------------------------------------
    # CASE 2: Shell command tool (run_command)
    # ------------------------------------------------------------------
    if ($toolName -eq 'run_command') {
        $cmd = [string](Get-Prop $argsObj 'CommandLine')
        if ([string]::IsNullOrWhiteSpace($cmd)) {
            $cmd = [string](Get-Prop $argsObj 'command')
        }
        if ([string]::IsNullOrWhiteSpace($cmd)) {
            Emit-Decision -Decision 'deny' -Reason 'judgment-vault guard (Fail-Closed): empty CommandLine in run_command.'
        }

        # Unconditional destructive / bypass commands
        $destructiveRules = @(
            @{ Pattern = '(?i)\brm\s+-[^\s]*r[^\s]*f|\brm\s+-[^\s]*f[^\s]*r|\brm\s+-rf\b'; Label = 'rm -rf' },
            @{ Pattern = '(?i)\bRemove-Item\b(?=.*-Recurse)(?=.*-Force)'; Label = 'Remove-Item -Recurse -Force' },
            @{ Pattern = '(?i)\bgit\s+reset\s+--hard\b'; Label = 'git reset --hard' },
            @{ Pattern = '(?i)\bgit\s+clean\s+-[^\s]*f'; Label = 'git clean -f' },
            @{ Pattern = '(?i)\bgit\s+push\b.*(\s--force\b|\s-f\b)'; Label = 'git push --force' },
            @{ Pattern = '(?i)\b(Format-Volume|Clear-Disk)\b'; Label = 'disk wipe command' },
            @{ Pattern = '(?i)_Quarantine\b'; Label = 'accessing _Quarantine isolation zone' }
        )
        foreach ($r in $destructiveRules) {
            if ($cmd -match $r.Pattern) {
                Emit-Decision -Decision 'deny' -Reason "judgment-vault guard [DESTRUCTIVE]: blocked shell command matching '$($r.Label)'."
            }
        }

        # Detect write/delete/permission mutations targeting protected zones via shell
        $mutateVerbRx = '(?i)(>>?|\b(Set-Content|Add-Content|Out-File|Clear-Content|Remove-Item|Move-Item|Rename-Item|Copy-Item|New-Item|Set-ItemProperty|sc|ac|ri|mi|rni|ni|del|erase|rmdir|rd|rm|mv|ren|attrib|icacls|chmod|tee|WriteAllText|WriteAllLines|AppendAllText)\b|\bsed\s+-i\b)'
        $protectedTokenRx = '(?i)(_Constitution|02_SOURCES|99_ARCHIVE|\.agents|\.claude|tools[/\\]check-constitution|tools[/\\]test-guard|\.gitignore|\.git[/\\]hooks)'
        if (($cmd -match $protectedTokenRx) -and ($cmd -match $mutateVerbRx)) {
            Emit-Decision -Decision 'deny' -Reason 'judgment-vault guard [SHELL-LOCKED]: shell mutation targeting a Read-Only/protected zone is physically blocked.'
        }

        $canonTokenRx = '(?i)\b01_CANON\b'
        if (($cmd -match $canonTokenRx) -and ($cmd -match $mutateVerbRx)) {
            Emit-Decision -Decision 'force_ask' -Reason 'judgment-vault guard [SHELL-CANON]: shell mutation targeting 01_CANON requires explicit human approval.'
        }

        Emit-Decision -Decision 'allow'
    }

    # Any other unmatched tool -> allow (matcher already scopes this hook)
    Emit-Decision -Decision 'allow'
}
catch {
    Emit-Decision -Decision 'deny' -Reason "judgment-vault guard (Fail-Closed): unexpected error - $($_.Exception.Message)"
}
