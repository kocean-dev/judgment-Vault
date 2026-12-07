# DRIFT_LOG — Canon (`01_CANON`) vs. Reality Mismatch Log

> **Role**: Whenever the AI or human spots a mismatch (`DRIFT`) between a settled Tier-1 baseline (`01_CANON/`) and real-world data, code, or compiled outputs, log it here first instead of silently editing the Canon.

---

## Core Rule
- **DRIFT is reported, never auto-patched into Canon.**
- When a mismatch appears, the AI leaves `01_CANON/` untouched, appends one row below, and alerts the human owner.
- The human then decides whether to **① amend the Canon** (with an `adr-*.md` entry) or **② bring the output/code back in line with the Canon**.

| Date Found | Target Canon (`01_CANON/`) | Canon Expectation | Observed Reality / Output | Status |
| :---: | :--- | :--- | :--- | :---: |
| `YYYY-MM-DD` | *(e.g., `sample-project/01_core-canon.md`)* | *(Rule stated in Canon)* | *(Actual divergence observed)* | 🟡 Open |
