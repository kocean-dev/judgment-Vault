# Vault System & Constitution Amendment Ledger (`adr-vault-system.md`)

> **Purpose**: Record structural decisions, folder renames, and constitution amendments for this Living Canon vault in reverse-chronological order. Project-level content decisions belong inside each project's own capsule (`01_CANON/<project>/adr-<project>.md`).

---

## Active Snapshot (Currently Valid Baseline)
- **Vault Architecture (`S-001`)**: 5-folder encapsulation (`00_HOME/` · `01_CANON/` · `02_SOURCES/` · `03_WORKBENCH/` · `99_ARCHIVE/`) + `_Constitution/` (3-layer constitutional text) + `AGENTS.md` (23-line entry-point adapter).
- **Physical Guard (`S-001`)**: Zero-install pre-execution guard (`.agents/hooks.json` → `.agents/guard-pretool.ps1` + `.claude/settings.json`) and 0-token release verifier (`tools/check-constitution.ps1`).
- **Retention Rule**: Archive older detailed blocks into `00_HOME/archive/` once this ledger exceeds `15 entries` or `50 KB`.

---

## Turning Points (Before → Trigger → After)

| ID | Date | Type | Before | Trigger | After | Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **`S-001`** | 2026-12-07 | 🌱 Init | Scattered notes and prompt-only rules vulnerable to silent overwrites and context rot | Need a portable, zero-install Living Canon starter skeleton with deterministic guardrails | Adopted 5-folder encapsulation, 3-tier AI permissions, zero-install `PreToolUse` PowerShell guard, and 0-token verifier | 🟢 Active |

---

## Decision Log (Newest First)

### S-001: Initialize Living Canon Starter Skeleton (`v1.1`)
- **Date**: 2026-12-07 | **Status**: Active
- **Before**: Rules lived only inside ad-hoc prompts or bloated instruction files with no physical boundary between reference sources, project baselines, and AI drafts.
- **Trigger**: Repeated long-horizon AI collaboration accidents (silent memory rot, smooth overwrites of settled decisions, and unauthorized edits to completed archives).
- **After (Decision)**:
  1. Separate the vault into three clear permission zones: permanent Read-Only (`_Constitution/`, `02_SOURCES/`, `99_ARCHIVE/`, `.agents/`, `.claude/`, `tools/`), approval-gated Living Canon capsules (`01_CANON/<project>/`), and an AI free-writing workbench (`03_WORKBENCH/`).
  2. Enforce boundaries deterministically using the zero-install `PreToolUse` PowerShell hook (`.agents/guard-pretool.ps1`), `.claude/settings.json` permission rules, and the 0-token verifier (`tools/check-constitution.ps1`).
  3. Keep folder paths decoupled from `_Constitution/Global/` so users can rename folders by updating only `_Constitution/LOCAL_POLICY.md`, root `AGENTS.md`, and a 3-line entry in this ledger.
- **Consequences**: Ready to open directly in Obsidian and connect to a local AI agent without external runtime dependencies.

---

> **Recent Delta (Rolling 3–5 lines)**
> - `2026-12-07` (`S-001`): Initialized clean `v1.1` Living Canon starter baseline with zero-install `PreToolUse` guard and 0-token verifier.
