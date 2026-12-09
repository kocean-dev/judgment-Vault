# judgment-vault

**English** | [한국어](./README.ko.md)

> **A Minimal Decision-Governance Starter Kit for Long-Running AI Markdown Projects**  
> 5-Folder Living Canon Skeleton v1.1 · Reverse-Chronological ADRs · Claude Code Rules + Zero-Install PreToolUse Guard (PowerShell) + 0-Token Verifier

This kit is **not** for casual note-taking (PKM). It is built for **goal-driven, multi-week projects** (solo apps, books, research reports, business specs) where you brainstorm and design with AI, promote only human-approved decisions into a **Living Canon**, and compile finished deliverables from that baseline.

Most agent harnesses and sandboxes focus on **tool-level permissions** (which commands or paths an agent may touch). On multi-week Obsidian, **`LLM Wiki`**, or **vibe coding** projects, technically allowed writes still blur the line between reference sources, approved baseline decisions, and scratch drafts. **`judgment-vault`** adds a lightweight **decision-governance layer** on top of plain Markdown folders: three permission zones, reverse-chronological decision ledgers (ADRs), deterministic pre-execution guard adapters *(hook-level enforcement, not an OS sandbox)*, and a zero-token verifier.

| Aspect | Typical Notes / Vibe Coding Folder | **judgment-vault (Decision-Governance Starter)** |
| :--- | :--- | :--- |
| **Baseline Protection** | Prompt/rule text only; technically allowed writes silently overwrite settled docs | **3-tier zones + guard adapters (`.agents/hooks.json` Antigravity `PreToolUse` hook · `.claude/settings.json` bundled per Claude Code spec)** block Read-Only writes and destructive shell commands |
| **Context & Decision Retention** | Long chats evaporate initial constraints and reasons for rejection | **Per-project Canon + ADR encapsulation (`01_CANON/<project>/`)** and reverse-chronological decision ledgers preserve *why* earlier options were rejected |
| **Release Hygiene** | Manual checks for leaked keys, empty stubs, and broken links | **`tools/check-constitution.ps1`** verifies deterministically in ~1 second with **0 tokens** |

---

## 1. Standard 5-Folder Layout & 3-Tier AI Permissions

```text
judgment-vault/
├── AGENTS.md (+ CLAUDE.md)         # [Ask] ~25-line entry-point adapter (explicit approval to modify)
├── .gitignore                      # [RO]  Excludes _Quarantine/, .env, and noisy editor state
├── .agents/                        # [RO]  Antigravity PreToolUse guard (hooks.json · guard-pretool.ps1; adaptable)
├── .claude/                        # [RO]  Claude Code 3-tier permission template (settings.json; spec-based, untested live)
├── _Constitution/                  # [RO]  Universal constitution (Global/) + LOCAL_POLICY.md
├── 00_HOME/                        # [Hub] Home.md · plain-notes.md · adr-vault-system.md
├── 01_CANON/                       # [Ask] Per-project Living Canon + Dedicated ADR encapsulation
│   ├── 00_CANON_INDEX.md           # Summary index across projects
│   └── sample-project/             # Single-project capsule (move whole to 99_ARCHIVE/ when finished)
│       ├── 01_core-canon.md        # Baseline document (approval + ADR required to modify)
│       ├── adr-sample-project.md   # Dedicated decision ledger (reverse-chron · Append-Only)
│       └── archive/                # Offload older entries once >15 entries or >50 KB
├── 02_SOURCES/                     # [RO]  External references & raw human notes inbox
├── 03_WORKBENCH/                   # [RW]  AI free-writing workbench (_Drafts/ · Outputs/ · DRIFT_LOG.md)
├── 99_ARCHIVE/                     # [RO]  Completed / frozen immutable archive (OS read-only recommended)
├── templates/ko/                   # [Opt] Korean starter templates (AGENTS · CONSTITUTION · OPERATIONS · LOCAL_POLICY; optional copy)
└── tools/                          # [RO]  check-constitution.ps1 (0-token verify) · test-guard.ps1 (demo)
```

---

## 2. 10-Second Deterministic Pre-Execution Guard Demo & Zero-Token Check

> **Scope note**: This kit separates **project-level policy** (Living Canon, reverse-chronological ADRs, 3 permission zones), **enforcement mechanism** (replaceable hook/harness/OS control layer), and **independent 0-token audit** (`tools/check-constitution.ps1`). Ideally, both policy and enforcement sit above individual AI models and apps, while **project policy stays decoupled from any specific harness or execution tool**. Today, the bundled guard is a pragmatic **hook-level reference adapter, not an OS kernel sandbox**. The 5-folder layout and layered Markdown rules work on any OS or agent; `CLAUDE.md` and `.claude/settings.json` are bundled per the official Claude Code spec (expected to be compatible, not yet live-tested by the author). The author's tested environment is **Windows + Google Antigravity + PowerShell** (`.agents/hooks.json` and `tools/*.ps1`).

```powershell
# 1) 10-second deterministic pre-execution guard demo (15 attack & normal scenarios)
powershell -NoProfile -ExecutionPolicy Bypass -File "tools\test-guard.ps1"

# 2) Zero-token constitution & hygiene check
powershell -NoProfile -ExecutionPolicy Bypass -File "tools\check-constitution.ps1" -Quiet -WithDiff
```

Sample output (`tools\test-guard.ps1`, excerpt from 15 test cases):

```text
=== judgment-vault PreToolUse Guard Demo (15 cases) ===
[PASS] 01. Block _Constitution write          => DENY
[PASS] 05. Block path traversal (..)          => DENY
[PASS] 07. Block self-tamper (.agents)        => DENY
[PASS] 09. Block destructive git reset        => DENY
[PASS] 10. Gate 01_CANON body (force_ask)     => FORCE_ASK
[PASS] 12. Gate 01_CANON ADR net deletion     => FORCE_ASK
[PASS] 13. Allow 03_WORKBENCH draft write     => ALLOW
[PASS] 15. Fail-Closed on malformed JSON      => DENY
--- Summary: 15/15 PASS ---
```

- **Pre-execution guard (`test-guard.ps1`)**: Demonstrates `DENY` on unauthorized writes to `_Constitution/`, `02_SOURCES/`, `99_ARCHIVE/`, `..` path traversal, `.agents/` self-tampering, destructive shell commands (`rm -rf`, `git reset --hard`), and malformed JSON (`Fail-Closed`); `FORCE_ASK` on `01_CANON/` baseline bodies and net ADR deletions; and `ALLOW` on `03_WORKBENCH/`.
- **Hygiene verifier (`check-constitution.ps1`)**: Runs in ~1 second with **0 tokens** to verify zero plaintext API keys, zero `_Quarantine/` or sensitive-file leaks, zero conflict copies or empty stubs, valid `AGENTS.md` links, and ADR size/format compliance.

---

## 3. 5-Minute Quick Start

### A. Start Directly from This Repository *(Recommended — Guard Hooks & Verifier Included)*
1. **Get the Repository**: Run `git clone https://github.com/kocean-dev/judgment-vault.git` or click the green **`<> Code` → `Download ZIP`** button on GitHub and extract it.
2. **Open Folder**: Open `judgment-vault` as an **Obsidian** vault and as the working folder for your local AI agent (tested on Google Antigravity; expected to work with other local agents via `AGENTS.md` / `CLAUDE.md`). No Obsidian community plugins are required.
3. **Leave `_Constitution/` Alone**: `_Constitution/` holds the layered constitutional source; during normal work, only the thin root `AGENTS.md` (~25 lines) loads automatically.
4. **Fill Just 3 Places First**:
   - [00_HOME/Home.md](./00_HOME/Home.md) — Write your 3-line project goal and first prototype target date.
   - `02_SOURCES/` *(guide: [02_SOURCES/README.md](./02_SOURCES/README.md))* — Drop reference materials and raw notes *(AI Read-Only)*.
   - Give your first instruction to the AI: *"Read `02_SOURCES/` and write a draft in `03_WORKBENCH/_Drafts/`."*

### B. Migrating an Existing Vault or LLM Wiki *(3 Steps)*
1. **Transfer Sources**: Copy your existing `.md` notes into `02_SOURCES/_migrated_YYYYMMDD/` as-is (AI Read-Only zone).
2. **Extract the Canon**: Ask the AI: *"Read `02_SOURCES/_migrated_.../`, extract only the still-valid baseline rules and core facts, and write a draft to `03_WORKBENCH/_Drafts/`."*
3. **Approve & Canonicalize**: Review and approve the draft, move it into `01_CANON/<project>/01_core-canon.md`, and log the first baseline (`P-001`) in `01_CANON/<project>/adr-<project>.md`.

> **Want an AI to generate a clean Markdown skeleton from an empty folder instead?**  
> Paste [BOOTSTRAP.md](./BOOTSTRAP.md) *(Korean: [BOOTSTRAP.ko.md](./BOOTSTRAP.ko.md))* into your AI. *(Note: `BOOTSTRAP.md` creates only the Markdown folders and files. To enable the deterministic pre-execution guard hooks and zero-token verifier, copy `.agents/`, `.claude/`, and `tools/` from this repository.)*

---

## 4. Renaming Folders to Suit Your Own Domain

The universal constitution (`_Constitution/Global/`) does **not** hard-code specific folder names. For example, to rename `01_CANON/` to `01_WORLD/` or `01_SPECS/`:
1. Rename the folder itself.
2. Update the **Binding Slot Table** in [_Constitution/LOCAL_POLICY.md](./_Constitution/LOCAL_POLICY.md) Chapter 1 and the paths in root [AGENTS.md](./AGENTS.md) Section 1 to match.
3. Log the reason in three lines inside [00_HOME/adr-vault-system.md](./00_HOME/adr-vault-system.md).

---

## 5. License & Companion Books

- **Repository License**: This starter repository (templates, folder skeleton, and PowerShell scripts) is released under the [MIT License](./LICENSE).
- **Companion Books** *(All Rights Reserved — the MIT License applies strictly to this repository and does not apply to the books; Appendix C of Book 3 references this open starter)*:
  - [***Building a Living Canon: From Scattered Notes to Finished Work with AI***](https://www.amazon.com/dp/B0HV47C2Y7) (YL Khim, 2026) · Kindle Edition *(Free promotion: Dec 8–10, 2026 PST)*
  - ***Judgment Computing — What Computers Execute After AI*** (YL Khim, 2026) · [Open Conceptual Manifesto](https://github.com/kocean-dev/judgment-computing)
  - ***The Delta of Thought: Thoughts Fade, Changes Remain*** (YL Khim, 2026)
