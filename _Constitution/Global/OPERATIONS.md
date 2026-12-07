# Common Operations Manual (`OPERATIONS.md` v2.1)

<!-- READ-ONLY MIRROR: DO NOT EDIT HERE WHEN DEPLOYED AS A ONE-WAY COPY -->
> **Document Status**: Standard operating manual for enforcing `CONSTITUTION.md` (Layer 1) across local folders, Living Canon baselines, Git, and multi-AI workflows (`Layer 2-A · Common Operations`)  
> **Amendment Rule**: When tools, thresholds, or workflow mechanics evolve, update this manual without altering the immutable Constitution (the Constitution always prevails on conflict).  
> **Version**: `v2.1` (2026-12-07)

---

## Chapter 1. Two-Stage Deployment & One-Way Master Distribution

Scale governance gradually (`pay-as-you-grow`) to avoid Day-1 over-engineering.

### 1. Stage 1 — Lightweight Start (Day 1 · Single Project)
- Start with just **2 governance files**: `CONSTITUTION.md` + root `AGENTS.md`.
- Put vault-specific folder paths and 5–10 lines of local rules directly inside root `AGENTS.md` *(avoid broken links to non-existent files that trigger `Fail-Closed`)*.

### 2. Stage 2 — Multi-Vault Expansion (Isolated Master + One-Way Copy)
- Once multiple vaults (research, development, writing, etc.) share governance, keep a master source repo outside your vaults and deploy **only `CONSTITUTION.md` and `OPERATIONS.md`** as Read-Only one-way copies into each vault's `_Constitution/Global/`.
- Never mirror domain preset libraries into a vault's `Global/`; copy one preset into `_Constitution/LOCAL_POLICY.md` when initializing a vault and tailor it there.

```text
[Vault Root — Stage 2 Standard]
├── AGENTS.md                        # Layer 3: <=25-line bootstrap adapter
└── _Constitution/
    ├── Global/                      # [One-Way Copy · Read-Only · Max 2 Files]
    │   ├── CONSTITUTION.md
    │   └── OPERATIONS.md
    └── LOCAL_POLICY.md              # Layer 2-B: Vault-specific binding slots & domain rules
```

### 3. Safe Copy Practices
- Avoid blind directory mirroring (`Robocopy /MIR`) over `_Constitution/` root so vault-local `LOCAL_POLICY.md` is never wiped; target `_Constitution/Global/` only.
- Prefer real file copies over OS symlinks/junctions (which some agent loaders skip) and keep the `READ-ONLY MIRROR` header at the top.

---

## Chapter 2. Living Canon Lifecycle & Quantitative Thresholds

### 1. Canon Lifecycle SOP (Build · Promote · Consolidate · Retire)
1. **Single Entry Index**: Keep one index (`01_CANON/00_CANON_INDEX.md`) tracking active projects and status pointers.
2. **Promotion Gate (`Tier-3b Draft → Tier-1 Canon`) — 4 Checks**:
   - ① Designated `Tier 0` deterministic verifier passes (`0 issues`).
   - ② Cross-checked against active Canon and the ADR Rejection Graveyard for contradictions.
   - ③ Draft banner (`Tier-3b AI Draft`) removed and source/decision ID recorded.
   - ④ Explicit human approval granted, Canon updated, and committed.
3. **Overlap-Free Consolidation**: If two Canon files duplicate the same rule or metric, keep one canonical body and replace the duplicate with a pointer.
4. **Retirement (`Tier-1 → Archive`)**: Never silently delete superseded Canon documents; add a `[Superseded → new path / ADR ID]` banner at the top and move to `99_ARCHIVE/`.

### 2. Write Modes & Quantitative Escalation Thresholds
- **Write Modes**:
  - **`Isolation Mode` (Conservative Default)**: AI writes only inside designated workbench folders (`03_WORKBENCH/_Drafts/`, `Outputs/`, `DRIFT_LOG.md`).
  - **`Whitelist Mode` (Productivity)**: `LOCAL_POLICY.md` permits direct edits in specified active working folders while keeping protected/frozen zones behind synchronous human approval.
- **Default Escalation Thresholds** *(tunable in `LOCAL_POLICY.md`)*:
  - **Cumulative Risk Gate**: Escalate to Tier 3 once a single flow modifies **`3+` files** or edits the **same target `3+` times** (counter resets per human check-in).
  - **2-Strike Stop**: If the same error, check failure, or premise conflict goes unresolved **`2` times in a row**, halt before a third ad-hoc patch and report the root conflict.

---

## Chapter 3. Decision Ledgers (ADR) & Token-Efficient Maintenance

1. **Three-Stage Zoom-In Top Layout**: ① `Active Snapshot` (current direction · constraints / Graveyard · next priority) → ② `Turning Points Table` (`ID · Date · Type [🌱 Init / 🔄 Pivot / ⛔ Rejected] · Before → Trigger → After · Status`) → ③ optional vertical flowchart (`flowchart TB`, 5–7 nodes max, standard `id["..."]` boxes only, updated only on major pivots).
2. **Reverse-Chronological Order · Top-First Loading · Lossless Archiving**:
   - Insert new detail blocks (`- **Date**: YYYY-MM-DD | **Status**: Active`) **newest-first** right below the table/diagram.
   - New sessions load only the **top `~200 lines`** first and search older entries on demand. Once a single ADR exceeds **`15 entries` or `50 KB`**, offload older blocks losslessly into `archive/adr-<topic>-001-015.md`.
3. **Rolling 3–5 Line Delta Pointer**: Keep only the 3–5 most recent changes at the bottom of active Canon files to prevent unbounded bloat.
4. **`1-2-5` Scaled Updates · Lazy Lookup · 3-Line Evidence Receipt**:
   - Minor patch = `1` file / structural decision = `ADR + 1 Canon` (`2` files) / milestone close = full sync (`~5` files).
   - **Lazy Lookup**: Routine Tier 1–2 work runs from the auto-loaded root `AGENTS.md` alone; open `CONSTITUTION.md` and `OPERATIONS.md` only on Tier-3 boundary conflicts, exceptions, or amendments.
   - On **Tier 2–3 completion**, skip verbose re-summaries and report a **3-line evidence receipt** (`check-constitution.ps1 -Quiet -WithDiff`):
     - **`Changed`**: modified file links and actual `+added / -deleted` line counts
     - **`Verified`**: exact `Tier 0` command executed and pass/scan summary
     - **`Unverified`**: any boundary not directly inspected or executed (`None` if fully verified)

---

## Chapter 4. Four-Tier Tool & Model Routing (`Tier 0–3`)

| Tier | Assigned Tool / Model | Primary Role | Hard Boundary |
| :--- | :--- | :--- | :--- |
| **`Tier 0`** *(0 tokens)* | Deterministic scripts · compilers · tests | Secret scan, counts, link/schema checks, guard tests, builds | Never burn probabilistic LLM tokens on mechanical checks |
| **`Tier 1`** *(Lightweight)* | Fast, low-cost model | Typos, table formatting, status sync, running `Tier 0` checks | **Never assign core architecture or first-draft chapter writing** |
| **`Tier 2`** *(Primary)* | Capable primary model | Structure/TOC design, drafting, implementation, synthesis | Run `Tier 0` verifier immediately after completion |
| **`Tier 3`** *(Audit)* | Top reasoning / different model | Cross-document stress tests, adversarial edge-case audits | **Run in a clean session** separate from the drafting session |

- **Cross-Model Triangulation**:
  - *Internal design/code audits*: Discard misunderstandings caused by missing context (information asymmetry); absorb genuine structural flaws or `Fail-Open` gaps.
  - *Public writing/docs audits*: First-time readers share that same information asymmetry—treat an outside model's confusion as a signal of missing reader context.

---

## Chapter 5. Security Enforcement · Cloud/Git Hygiene · Session Close

1. **Three-Layer Defense Against Indirect Injection**: Pair text rules with ① tool approval / pre-execution hooks, ② secrets stored outside agent scope (`.env` excluded), and ③ `_Quarantine/` excluded from agent indexing (`.gitignore`, etc.).
2. **Safe Cleanup & Cloud + Git Hygiene**:
   - Prefer OS Recycle Bin or `99_ARCHIVE/` over permanent deletion.
   - When combining Git with cloud sync (OneDrive/Dropbox/iCloud), wait for sync completion before committing/pushing from one machine at a time, and keep editor window noise (`.obsidian/workspace*.json`) and large binaries in `.gitignore`.
3. **Session Close Routine**: Run `git status`, `git diff`, and `tools/check-constitution.ps1 -Quiet -WithDiff` to confirm protected zones remain untouched and conflict copies are zero.
