# 00. Canon Index (`01_CANON/` — Tier-1 Living Canon SSOT)

> **Permission Tier**: `🛡️ Conditional Read-Only` — Every baseline document in this folder is a human-approved **Tier-1 Single Source of Truth (`SSOT`)**.  
> **Project Encapsulation Rule**: Each independent project lives self-contained inside `01_CANON/<project-slug>/`, bundling its **Tier-1 baseline document + dedicated decision ledger (`adr-<project-slug>.md`) + `archive/`**. When finished or retired, move the entire project folder into `99_ARCHIVE/`.  
> **Update Protocol**: AI must never overwrite baseline bodies directly. Always follow **`03_WORKBENCH/_Drafts/` draft → human review & explicit approval → delta entry in `adr-<project>.md` → Canon update** *(exception: `01_CANON/**/adr-*.md` allows Tier-2 Append-Only additions)*.

---

## Active Projects

| No. | Project Capsule | Tier-1 Baseline | Dedicated Decision Ledger (`ADR`) | Status |
| :---: | :--- | :--- | :--- | :---: |
| `01` | [`sample-project/`](./sample-project/) | [01_core-canon.md](./sample-project/01_core-canon.md) | [adr-sample-project.md](./sample-project/adr-sample-project.md) (`P1-001`) | 🌱 Sample |

---

## Pre-Promotion Checklist (3 Checks Before Moving a Draft into Canon)
1. Was the `Tier-3b AI Draft` banner removed and the source (`02_SOURCES/`) or decision ID recorded?
2. Does the update stay consistent with existing Canon rules and the Rejection Graveyard in `adr-<project>.md`?
3. When a project ends or a baseline is superseded, was it moved to `99_ARCHIVE/` with a `[Superseded → new path]` banner instead of being silently deleted?
