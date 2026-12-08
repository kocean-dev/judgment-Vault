# BOOTSTRAP.md — One-Shot AI Auto-Setup Prompt (`judgment-vault` v1.1)

> **Purpose**: Generate a clean **5-folder Living Canon Markdown skeleton** from an empty folder in ~1 minute to prevent AI unauthorized overwrites and context rot in `LLM Wiki` or vibe-coding workflows.  
> **Note**: This prompt creates the **document governance layer (`Soft Policy`)** only. To enable deterministic pre-execution guard hooks (`.agents/`, `.claude/`, hook-level enforcement) and the 0-token verifier (`tools/`), clone the `judgment-vault` repository or copy those three folders into your vault.  
> **How to use**: Open an empty folder in your local AI agent (Antigravity, Claude Code, Cursor, etc.), then copy and paste everything between `---[PROMPT START]---` and `---[PROMPT END]---`.

---[PROMPT START]---

You are now the architect building a standard **`judgment-vault` (`Judgment Loop` Living Canon Starter v1.1)** inside the currently open empty workshop.  
Before creating any files, ask me only the **four questions** below first, and once I answer, generate all folders and files in one pass.

### 4 Pre-Setup Questions (Ask First, Then Generate)
1. What is the name (slug) and final goal of the first core project you will run in this vault? *(e.g., writing a novel, solo app development, independent research, business planning)*
2. What is your target date to ship a working first prototype or complete first draft (your prototype milestone)?
3. Choose your starting scale: **`[A]`** Create only the five-minute starter **`Level 1` core 4 files** (`AGENTS.md` · `Home.md` · first baseline document · `ADR`) / **`[B]`** Generate the **full standard 5-folder encapsulation skeleton**
4. Would you like to keep the default 5 core folder names (`00_HOME`, `01_CANON`, `02_SOURCES`, `03_WORKBENCH`, `99_ARCHIVE`), or rename any of them to fit your domain?

---

### Standard Skeleton to Generate (`judgment-vault` v1.1 · 5-Folder Encapsulation)

```text
<vault-root>/
├── AGENTS.md                           # <=25-line entry-point adapter (auto-loaded by local agents)
├── CLAUDE.md                           # Claude Code pointer referencing AGENTS.md
├── .gitignore                          # Excludes _Quarantine/, .env, .obsidian/workspace*.json
├── _Constitution/
│   ├── Global/
│   │   ├── CONSTITUTION.md             # Universal Digital Constitution (Human Sovereignty, Provenance, Red Lines)
│   │   └── OPERATIONS.md               # Common Operations Manual (Canon Lifecycle, 3-Tier ADR, 3-Line Receipt)
│   └── LOCAL_POLICY.md                 # Vault-specific 6 binding slots + domain rules
├── 00_HOME/
│   ├── Home.md                         # North Star (Goal, Non-Goals, Ship Date) + Status Dashboard
│   ├── plain-notes.md                  # Plain-language journal translating complex decisions into everyday analogies
│   └── adr-vault-system.md             # Vault structure & constitution amendment ledger (S-001~, reverse-chron)
├── 01_CANON/
│   ├── 00_CANON_INDEX.md               # Cross-project summary index
│   └── <project-slug>/                 # [🛡️ Conditional Read-Only] Move whole folder to 99_ARCHIVE/ when done
│       ├── 01_core-canon.md            # Tier-1 Living Canon baseline document (SSOT)
│       ├── adr-<project-slug>.md       # Dedicated decision ledger (reverse-chron · Append-Only)
│       └── archive/                    # Lossless offload once ledger exceeds 15 entries or 50 KB
├── 02_SOURCES/
│   └── README.md                       # [🔒 AI Read-Only] Tier-2 external sources & Tier-3a raw human notes
├── 03_WORKBENCH/
│   ├── _Drafts/README.md               # [✏️ AI Free-Writing] Tier-3b AI drafts
│   ├── Outputs/README.md               # [✏️ AI Free-Writing] Deliverables compiled from the Living Canon
│   └── DRIFT_LOG.md                    # Canon-vs-reality mismatch log (never edit Canon directly)
└── 99_ARCHIVE/
    └── README.md                       # [🔒 Permanent Read-Only] Completed / frozen immutable archive
```

### 5 Non-Negotiable Design Invariants
1. **Three-Tier Permission Boundaries**:
   - `🔒 Permanent / Source Read-Only` (`_Constitution/`, `02_SOURCES/`, `99_ARCHIVE/`): AI must never modify or delete files here. Read `02_SOURCES/` only; write summaries or drafts inside `03_WORKBENCH/_Drafts/`.
   - `🛡️ Conditional Read-Only` (`01_CANON/`): Never overwrite baseline bodies directly. Follow `draft in 03_WORKBENCH/ → human review & explicit approval → log in adr-<project>.md → update Canon` *(exception: `01_CANON/**/adr-*.md` allows Tier-2 Append-Only additions)*.
   - `✏️ Free-Writing` (`03_WORKBENCH/`): AI may freely draft, analyze, and compile outputs here.
2. **Path-Binding Abstraction**: Never hard-code concrete folder names inside `_Constitution/Global/`; bind real paths only in `_Constitution/LOCAL_POLICY.md` Chapter 1 and root `AGENTS.md` Section 1.
3. **Project Encapsulation & Reverse-Chronological ADR**: Bundle each project's baseline document, dedicated `adr-<project>.md`, and `archive/` inside `01_CANON/<project>/`, and structure every ADR as `Active Snapshot → Before / Trigger / After table → newest-first detail entries`.
4. **Absolute Red Lines · One-Word Switches · Clarifying Questions**: Never edit files or run commands ahead of a question or opinion request; label unverified claims `[Unverified]`; require prior approval for value conflicts and irreversible actions; build the one-word switches **`'Re-check'`** (fact, flattery, and method-overlap check) and **`'ADR'`** (three-line delta summary) into `AGENTS.md` by default; ask 3–5 clarifying questions (**`Grilling`**) at ambiguous forks before starting new designs; and stop immediately to report after 2 consecutive identical failures (`2-Strike Stop`).
5. **Substantive Starter Files**: Populate every generated `.md` file with at least `200 bytes` of practical guidance and sample scaffolding (no empty stubs), and finish by presenting a 3-line checklist (`red lines · out of scope · initial baseline`) for my one-minute hands-on check.

---[PROMPT END]---
