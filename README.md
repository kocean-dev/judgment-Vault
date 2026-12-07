# judgment-vault

**English** | [한국어](./README.ko.md)

> **A Living Canon Starter Kit Preventing AI Unauthorized Overwrites and Context Rot**  
> `Judgment Loop` Reference Skeleton v1.1 · 5-Folder Encapsulation · Zero-Install Pre-Execution Guard Hooks (Antigravity / Claude Code) + Windows PowerShell Zero-Token Verifier

When collaborating long-term with a local AI agent in an Obsidian folder, **`LLM Wiki`**, or **vibe coding** setup, agents quietly overwrite settled baseline documents and earlier constraints evaporate. **`judgment-vault`** layers **three-tier permissions, zero-install pre-execution physical block hooks, and a zero-token verifier** on top of a plain Markdown folder to protect your **Living Canon**.

This is the companion open starter repository referenced in Appendix C of [***Building a Living Canon: From Scattered Notes to Finished Work with AI***](https://www.amazon.com/dp/B0HV47C2Y7) by YL Khim.

| Aspect | Typical Notes / Vibe Coding Folder | **judgment-vault (Living Canon Starter)** |
| :--- | :--- | :--- |
| **Baseline Protection** | Prompt/rule text only; no runtime block when AI overwrites settled docs | **3-tier permissions + zero-install pre-execution hooks (`.agents/hooks.json` · `.claude/settings.json`)** block Read-Only writes and destructive shell commands |
| **Context & Decision Retention** | Long chats evaporate initial constraints and reasons for rejection | **Per-project Canon + ADR encapsulation (`01_CANON/<project>/`)** and reverse-chronological decision ledgers preserve *why* choices changed |
| **Release Hygiene** | Manual checks for leaked keys, empty stubs, and broken links | **`tools/check-constitution.ps1`** verifies deterministically in ~1 second with **0 tokens** |

---

## 1. 5-Minute Quick Start

### A. Start Directly from This Repository *(Recommended — Guard Hooks & Verifier Included)*
1. **Open Folder**: Open `judgment-vault` as an **Obsidian** vault and as the working folder for your local AI agent (Antigravity, Claude Code, Cursor, etc.).
2. **Leave `_Constitution/` Alone**: `_Constitution/` holds the layered constitutional source; during normal work, only the thin root `AGENTS.md` (~25 lines) loads automatically.
3. **Fill Just 3 Places First**:
   - [00_HOME/Home.md](./00_HOME/Home.md) — Write your 3-line project goal and first prototype target date.
   - `02_SOURCES/` *(guide: [02_SOURCES/README.md](./02_SOURCES/README.md))* — Drop reference materials and raw notes *(AI Read-Only)*.
   - Give your first instruction to the AI: *"Read `02_SOURCES/` and write a draft in `03_WORKBENCH/_Drafts/`."*

### B. Migrating an Existing Vault or LLM Wiki *(3 Steps)*
1. **Transfer Sources**: Copy your existing `.md` notes into `02_SOURCES/_migrated_YYYYMMDD/` as-is (AI Read-Only zone).
2. **Extract the Canon**: Ask the AI: *"Read `02_SOURCES/_migrated_.../`, extract only the still-valid baseline rules and core facts, and write a draft to `03_WORKBENCH/_Drafts/`."*
3. **Approve & Canonicalize**: Review and approve the draft, move it into `01_CANON/<project>/01_core-canon.md`, and log the first baseline (`P-001`) in `01_CANON/<project>/adr-<project>.md`.

> **Want an AI to generate a clean Markdown skeleton from an empty folder instead?**  
> Paste [BOOTSTRAP.md](./BOOTSTRAP.md) into your AI. *(Note: `BOOTSTRAP.md` creates only the Markdown folders and files. To enable the physical guard hooks and zero-token verifier, copy `.agents/`, `.claude/`, and `tools/` from this repository.)*

---

## 2. Standard 5-Folder Layout & 3-Tier AI Permissions

```text
judgment-vault/
├── AGENTS.md (+ CLAUDE.md)         # [Ask] ~25-line entry-point adapter (explicit approval to modify)
├── .gitignore                      # [RO]  Excludes _Quarantine/, .env, and noisy editor state
├── .agents/                        # [RO]  Zero-install PreToolUse guard (hooks.json · guard-pretool.ps1)
├── .claude/                        # [RO]  Claude Code 3-tier permission rules (settings.json)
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
└── tools/                          # [RO]  check-constitution.ps1 (0-token verify) · test-guard.ps1 (demo)
```

---

## 3. Renaming Folders to Suit Your Own Domain

The universal constitution (`_Constitution/Global/`) does **not** hard-code specific folder names. For example, to rename `01_CANON/` to `01_WORLD/` or `01_SPECS/`:
1. Rename the folder itself.
2. Update the **Binding Slot Table** in [_Constitution/LOCAL_POLICY.md](./_Constitution/LOCAL_POLICY.md) Chapter 1 and the paths in root [AGENTS.md](./AGENTS.md) Section 1 to match.
3. Log the reason in three lines inside [00_HOME/adr-vault-system.md](./00_HOME/adr-vault-system.md).

---

## 4. 10-Second Physical Block Demo & Zero-Token Check (Windows PowerShell)

```powershell
# 1) 10-second pre-execution physical block demo (15 attack & normal scenarios)
powershell -NoProfile -ExecutionPolicy Bypass -File "tools\test-guard.ps1"

# 2) Zero-token constitution & hygiene check
powershell -NoProfile -ExecutionPolicy Bypass -File "tools\check-constitution.ps1" -Quiet -WithDiff
```

- **Pre-execution guard (`test-guard.ps1`)**: Demonstrates `DENY` on unauthorized writes to `_Constitution/`, `02_SOURCES/`, `99_ARCHIVE/`, `..` path traversal, `.agents/` self-tampering, and destructive shell commands (`rm -rf`, `git reset --hard`); `FORCE_ASK` on `01_CANON/` baseline bodies; and `ALLOW` on `03_WORKBENCH/`.
- **Hygiene verifier (`check-constitution.ps1`)**: Runs in ~1 second with **0 tokens** to verify zero plaintext API keys, zero `_Quarantine/` or sensitive-file leaks, zero conflict copies or empty stubs, valid `AGENTS.md` links, and ADR size/format compliance.

---

## 5. License & Companion Books

- **Repository License**: This starter repository (templates, folder skeleton, and PowerShell scripts) is released under the [MIT License](./LICENSE).
- **Companion Books** *(All Rights Reserved — the MIT License applies strictly to this repository and does not apply to the books)*:
  - [***Building a Living Canon: From Scattered Notes to Finished Work with AI***](https://www.amazon.com/dp/B0HV47C2Y7) (YL Khim, 2026) · Kindle Edition *(Free promotion: Dec 8–10, 2026 PST)*
  - ***Judgment Computing — What Computers Execute After AI*** (YL Khim, 2026) · [Open Conceptual Manifesto](https://github.com/kocean-dev/judgment-computing)
  - ***The Delta of Thought: Thoughts Fade, Changes Remain*** (YL Khim, 2026)
