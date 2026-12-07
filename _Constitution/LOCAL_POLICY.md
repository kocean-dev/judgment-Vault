# judgment-vault Local Policy (`LOCAL_POLICY.md`)

> **Document Status**: Vault-specific policy (`Layer 2-B`) defining folder binding slots, three-tier permissions, and project encapsulation for the **`judgment-vault`** starter under [CONSTITUTION.md](./Global/CONSTITUTION.md) (Layer 1) and [OPERATIONS.md](./Global/OPERATIONS.md) (Layer 2-A).  
> **Profile**: **`[STARTER v1.1 · 5-Folder Encapsulation]`** — Customize Chapter 1 binding slots and Chapter 2 rules to match your domain (coding, writing, research, planning).  
> **System Amendment Ledger**: [adr-vault-system.md](../00_HOME/adr-vault-system.md)

---

## Chapter 1. Vault Binding Configuration

- **Vault Name & Purpose**: `judgment-vault` — A standard Obsidian + local AI workshop that prevents context rot and silent overwrites while converging human judgment (`Judgment Loop`) into a single Living Canon.
- **Final Approver**: Vault Owner (Human Approver)

| Binding Slot | Default Value *(Sync only here and root `AGENTS.md` when renaming folders)* |
| :--- | :--- |
| **1. `[Permanent / Source Read-Only]` (`🔒`)** | `_Constitution/`, `02_SOURCES/` (Tier-2 external sources · Tier-3a raw human notes), `99_ARCHIVE/` (completed / frozen archive), `.agents/`, `.claude/`, `tools/`, and all paths outside this vault |
| **2. `[Conditional Read-Only Canon]` (`🛡️`)** | `01_CANON/` (Tier-1 Living Canon `SSOT` — no direct body edits; promote only after `03_WORKBENCH/` draft review, explicit human approval, and `adr-*.md` entry; **Exception:** `01_CANON/**/adr-*.md` allows Tier-2 Append-Only updates) |
| **3. `[Decision Ledgers]` (`📜` ADR)** | `01_CANON/<project>/adr-<project>.md` (project decisions) · `00_HOME/adr-vault-system.md` (vault structure, constitution, and tool decisions) |
| **4. `[AI Free-Writing Zone]` (`✏️`)** | `03_WORKBENCH/` (`_Drafts/` Tier-3b AI drafts · `Outputs/` compiled deliverables · `DRIFT_LOG.md`), plus `00_HOME/` and `adr-*.md` after Tier-2 declaration |
| **5. `[Quarantine & Archive]`** | Quarantine: `_Quarantine/` (excluded via `.gitignore`) / Archive: `99_ARCHIVE/` (no active citation or modification without explicit request) |
| **6. `[Deterministic Verifier]` (`0-Token`)** | `powershell -NoProfile -ExecutionPolicy Bypass -File "tools\check-constitution.ps1" -Quiet -WithDiff` |

### Path-Binding Principle (Renaming Folders Safely)
- Never hard-code concrete folder names inside `_Constitution/Global/`.
- To rename `01_CANON/` to `01_WORLD/` or `01_SPECS/`: rename the folder, update **the table above and root `AGENTS.md` Section 1**, and log a 3-line delta in `00_HOME/adr-vault-system.md`.

---

## Chapter 2. Standard Operating Rules

### 1. Three-Tier Permissions Mapped to Provenance Tiers
1. **`🔒` Permanent / Source Read-Only (`_Constitution/`, `02_SOURCES/`, `99_ARCHIVE/`)**: AI reads only. Never polish or overwrite Tier-2 references or Tier-3a raw human notes inside `02_SOURCES/`; write distilled drafts into `03_WORKBENCH/_Drafts/` (Tier 3b).
2. **`🛡️` Approval-Gated Living Canon (`01_CANON/`)**: Never edit baseline bodies directly. Follow `draft in 03_WORKBENCH/_Drafts/ → explicit human approval → log in adr-<project>.md → update Canon` *(exception: `01_CANON/**/adr-*.md` allows Tier-2 Append-Only additions; past entries are immutable)*.
3. **`✏️` Free-Writing Workbench (`03_WORKBENCH/`)**: AI drafts, summarizes, compares alternatives, and compiles deliverables freely. Log any Canon-vs-reality mismatch in `03_WORKBENCH/DRIFT_LOG.md` rather than silently patching Canon.

### 2. Per-Project Encapsulation & Reverse-Chronological ADRs
- Keep each project self-contained inside `01_CANON/<project>/` (`01_core-canon.md`, `adr-<project>.md`, `archive/`). When finished or retired, move the entire folder to `99_ARCHIVE/`.
- Log vault-level structural, constitutional, or tool changes in `00_HOME/adr-vault-system.md` (`S-001~`).
- Add new ADR blocks **newest-first** immediately below the `Active Snapshot` and `Before → Trigger → After` table. Offload older blocks losslessly into `archive/` once a file exceeds `15 entries` or `50 KB`.

### 3. Friction-Driven Evolution by Subtraction
- Do not add rules or verifier checks preemptively before real friction or an accident occurs.
- If a rule creates friction for two weeks without saving time or preventing errors, retire it cleanly and log why in `00_HOME/adr-vault-system.md`.
