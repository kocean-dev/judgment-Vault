# ADR-P1: `sample-project` Decision Record

> **Role**: Project-specific decision ledger recording core choices, rejected alternatives, and the delta of thought (`Before → Trigger → After`) for `01_CANON/sample-project/`.  
> **Operating Rule**: Insert new entries (`### P1-00N:`) **newest-first (reverse-chronological)** right below the Turning Points table. Once this file exceeds `15 entries` or `50 KB`, offload older detail blocks losslessly into `archive/adr-sample-project-001-015.md`.  
> **Permission Exception**: While Canon bodies under `01_CANON/` require `🛡️` explicit approval, `adr-*.md` ledgers allow **Tier-2 Append-Only** entries *(never edit or delete past entries)*.

---

## 1. Active Snapshot (`P1-001`)

- **Current Direction**: Treat `01_core-canon.md` as the single source of truth (`SSOT`), running the loop `draft in 03_WORKBENCH/_Drafts/ → human approval → log here → promote to Canon`.
- **Constraints & Rejection Graveyard**: *(List discarded approaches here so AI never re-proposes them without new evidence.)*
- **Next Priority**: Rename `sample-project/` to your real project slug and fill in the initial Tier-1 baseline in `01_core-canon.md`.

---

## 2. Turning Points (`Before → Trigger → After`)

| ID | Date | Type | Before | Trigger | After | Status |
| :---: | :---: | :---: | :--- | :--- | :--- | :---: |
| **`P1-001`** | 2026-12-07 | 🌱 Init | Project decisions and specs lived scattered across long AI chats and evaporated between sessions | Adopted `judgment-vault` v1.1 (`S-001`) per-project encapsulation | Bundled Tier-1 baseline (`01_core-canon.md`), dedicated ledger (`adr-sample-project.md`), and `archive/` inside `01_CANON/sample-project/` | 🟢 Active |

---

## 3. Decision Log (Newest First)

### P1-001: Initialize `sample-project` Living Canon Capsule (Template Sample)
- **Date**: 2026-12-07 | **Status**: Active
- **Before**: Baseline documents and decision records sat in separate top-level folders or inside ephemeral chat logs, making cross-session continuity and project archiving brittle.
- **Trigger**: Initialized `judgment-vault` v1.1 (`S-001`) with per-project encapsulation.
- **After (Decision)**: Record every meaningful pivot, structural commitment, or rejected alternative at the top of this ledger as `P1-002`, `P1-003`, etc., and move the entire project folder into `99_ARCHIVE/` upon completion. *(Rejected alternative: silently overwriting the baseline doc each time — destroys the rationale behind choices and invites rejected ideas back.)*
