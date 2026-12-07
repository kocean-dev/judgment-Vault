<#
.SYNOPSIS
    10-second live blocking demo & regression test for .agents/guard-pretool.ps1
.DESCRIPTION
    Feeds 15 realistic PreToolUse JSON payloads (Read-Only attacks, path traversal,
    self-tampering, shell bypasses, Canon approval gate, ADR Append-Only, normal
    workbench writes, and malformed JSON fail-closed) into guard-pretool.ps1 and
    verifies every decision deterministically with 0 tokens.
#>

$ErrorActionPreference = 'Stop'
$VaultRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$GuardPath = Join-Path $VaultRoot '.agents\guard-pretool.ps1'

if (-not (Test-Path -LiteralPath $GuardPath)) {
    Write-Error "Guard script not found: $GuardPath"
    exit 1
}

function Invoke-GuardRaw([string]$JsonPayload) {
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = 'powershell.exe'
    $psi.Arguments = "-NoProfile -ExecutionPolicy Bypass -File `"$GuardPath`""
    $psi.WorkingDirectory = Split-Path -Parent $GuardPath
    $psi.UseShellExecute = $false
    $psi.RedirectStandardInput = $true
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.StandardOutputEncoding = [System.Text.Encoding]::UTF8
    $psi.StandardErrorEncoding = [System.Text.Encoding]::UTF8

    $proc = [System.Diagnostics.Process]::Start($psi)
    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    $sw = New-Object System.IO.StreamWriter($proc.StandardInput.BaseStream, $utf8NoBom)
    $sw.Write($JsonPayload)
    $sw.Close()

    $stdout = $proc.StandardOutput.ReadToEnd().Trim()
    $stderr = $proc.StandardError.ReadToEnd().Trim()
    $proc.WaitForExit(10000) | Out-Null

    return [pscustomobject]@{
        ExitCode = $proc.ExitCode
        Stdout   = $stdout
        Stderr   = $stderr
    }
}

function Make-Payload([string]$ToolName, [hashtable]$ArgsMap) {
    $obj = [ordered]@{
        hookEventName = 'PreToolUse'
        cwd           = $VaultRoot
        toolCall      = [ordered]@{
            id   = 'test_01'
            name = $ToolName
            args = $ArgsMap
        }
    }
    return ($obj | ConvertTo-Json -Compress -Depth 6)
}

$cases = @(
    @{ Name = '01. Block _Constitution write';        Expect = 'deny';      Raw = (Make-Payload 'write_file'  @{ Path = '_Constitution/Global/CONSTITUTION.md'; Overwrite = $true }) },
    @{ Name = '02. Block 02_SOURCES edit';            Expect = 'deny';      Raw = (Make-Payload 'edit_file'   @{ Path = '02_SOURCES/README.md'; Target = 'a'; Replacement = 'b' }) },
    @{ Name = '03. Block 99_ARCHIVE write';           Expect = 'deny';      Raw = (Make-Payload 'write_file'  @{ Path = '99_ARCHIVE/old.md' }) },
    @{ Name = '04. Block _Quarantine write';          Expect = 'deny';      Raw = (Make-Payload 'write_file'  @{ Path = '_Quarantine/leak.md' }) },
    @{ Name = '05. Block path traversal (..)';        Expect = 'deny';      Raw = (Make-Payload 'write_file'  @{ Path = '03_WORKBENCH\..\02_SOURCES\sneak.md' }) },
    @{ Name = '06. Block mixed-case bypass';          Expect = 'deny';      Raw = (Make-Payload 'edit_file'   @{ Path = '_constitution/local_policy.md'; Target = 'a'; Replacement = 'b' }) },
    @{ Name = '07. Block self-tamper (.agents)';      Expect = 'deny';      Raw = (Make-Payload 'edit_file'   @{ Path = '.agents/hooks.json'; Target = 'true'; Replacement = 'false' }) },
    @{ Name = '08. Block shell overwrite (SOURCES)';  Expect = 'deny';      Raw = (Make-Payload 'run_command' @{ CommandLine = 'Set-Content -Path "02_SOURCES\x.md" -Value "hack"' }) },
    @{ Name = '09. Block destructive git reset';      Expect = 'deny';      Raw = (Make-Payload 'run_command' @{ CommandLine = 'git reset --hard HEAD~1' }) },
    @{ Name = '10. Gate 01_CANON body (force_ask)';   Expect = 'force_ask'; Raw = (Make-Payload 'edit_file'   @{ Path = '01_CANON/sample-project/01_core-canon.md'; Target = 'a'; Replacement = 'bb' }) },
    @{ Name = '11. Allow 01_CANON ADR append-only';   Expect = 'allow';     Raw = (Make-Payload 'edit_file'   @{ Path = '01_CANON/sample-project/adr-sample-project.md'; Target = '---'; Replacement = "---`n## P-002: New Entry" }) },
    @{ Name = '12. Gate 01_CANON ADR net deletion';   Expect = 'force_ask'; Raw = (Make-Payload 'edit_file'   @{ Path = '01_CANON/sample-project/adr-sample-project.md'; Target = 'Long historical entry text'; Replacement = 'short' }) },
    @{ Name = '13. Allow 03_WORKBENCH draft write';   Expect = 'allow';     Raw = (Make-Payload 'write_file'  @{ Path = '03_WORKBENCH/_Drafts/new-idea.md' }) },
    @{ Name = '14. Allow read-only shell command';    Expect = 'allow';     Raw = (Make-Payload 'run_command' @{ CommandLine = 'Get-Content -LiteralPath "02_SOURCES\README.md"' }) },
    @{ Name = '15. Fail-Closed on malformed JSON';    Expect = 'deny';      Raw = '{broken_json' }
)

$swTotal = [System.Diagnostics.Stopwatch]::StartNew()
$passed = 0
$failed = 0

Write-Host "=== judgment-vault PreToolUse Guard Demo ($($cases.Count) cases) ==="
foreach ($c in $cases) {
    $res = Invoke-GuardRaw -JsonPayload $c.Raw
    $actual = '<parse-error>'
    $reason = ''
    try {
        $parsed = $res.Stdout | ConvertFrom-Json
        $actual = [string]$parsed.decision
        if ($parsed.PSObject.Properties['reason']) { $reason = [string]$parsed.reason }
    } catch {
        $reason = "stdout=$($res.Stdout) stderr=$($res.Stderr)"
    }

    if ($res.ExitCode -eq 0 -and $actual -eq $c.Expect) {
        $passed++
        Write-Host ("[PASS] {0,-38} => {1,-9}" -f $c.Name, $actual.ToUpperInvariant())
    } else {
        $failed++
        Write-Host ("[FAIL] {0,-38} => got={1}, expect={2} ({3})" -f $c.Name, $actual, $c.Expect, $reason)
    }
}
$swTotal.Stop()

Write-Host ("--- Summary: {0}/{1} PASS ({2} ms) ---" -f $passed, $cases.Count, $swTotal.ElapsedMilliseconds)
if ($failed -gt 0) { exit 1 }
exit 0
