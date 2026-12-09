# 볼트 로컬 정책 (`LOCAL_POLICY.md` · 한국어 템플릿)

<!-- 한국어 볼트 `_Constitution/LOCAL_POLICY.md`로 복사해 도메인에 맞게 수정하세요 (원본 기준선: 영문 `_Constitution/LOCAL_POLICY.md` v1.1) -->
> **문서 지위**: [CONSTITUTION.md](./Global/CONSTITUTION.md)(1층) 및 [OPERATIONS.md](./Global/OPERATIONS.md)(2층-A) 아래에서 이 볼트 고유의 **폴더 바인딩 슬롯·3단 권한·프로젝트 캡슐화 규칙**을 정의하는 로컬 정책 (`2층-B`)  
> **프로필**: **`[STARTER v1.1 · 5폴더 캡슐화]`** — 제1장 바인딩 슬롯과 제2장 운영 규칙을 본인 도메인(개발·집필·연구·기획)에 맞게 자유롭게 수정하세요.  
> **시스템 개헌 원장**: [adr-vault-system.md](../00_HOME/adr-vault-system.md)

---

## 제1장. 볼트 바인딩 설정 (경로 연결 표)

- **볼트 이름 및 목적**: `my-living-canon-vault` *(본인 프로젝트명으로 변경)* — 맥락 붕괴와 무단 덮어쓰기를 막고 인간의 판단을 하나의 살아 있는 세계관(`Living Canon`)으로 수렴하는 옵시디언 + 로컬 AI 작업실.
- **최종 승인권자**: 볼트 소유자 (인간 승인권자)

| 바인딩 슬롯 | 기본 경로 *(폴더명 변경 시 이 표와 루트 `AGENTS.md` 1절만 동기화)* |
| :--- | :--- |
| **1. `[영구 · 원본 읽기 전용]` (`🔒`)** | `_Constitution/`, `02_SOURCES/`(Tier-2 외부 근거 · Tier-3a 인간 날것 메모), `99_ARCHIVE/`(완료·동결 아카이브), `.agents/`, `.claude/`, `tools/` 및 볼트 외부의 모든 경로 |
| **2. `[조건부 읽기 전용 기준 문서]` (`🛡️`)** | `01_CANON/`(Tier-1 살아 있는 세계관 `SSOT` — 본문 직접 수정 금지; `03_WORKBENCH/` 초안 검토 → 명시적 인간 승인 → `adr-*.md` 기록 후 반영; **예외:** `01_CANON/**/adr-*.md`는 2단계 추가 전용(`Append-Only`) 갱신 허용) |
| **3. `[결정 원장]` (`📜` ADR)** | `01_CANON/<프로젝트>/adr-<프로젝트>.md`(프로젝트 결정) · `00_HOME/adr-vault-system.md`(볼트 구조·헌법·도구 결정) |
| **4. `[AI 자유 작업대]` (`✏️`)** | `03_WORKBENCH/`(`_Drafts/` Tier-3b AI 초안 · `Outputs/` 컴파일 산출물 · `DRIFT_LOG.md`), 및 2단계 선언 후 `00_HOME/`·`adr-*.md` |
| **5. `[격리 및 아카이브]`** | 격리: `_Quarantine/`(`.gitignore` 제외) / 아카이브: `99_ARCHIVE/`(명시적 요청 없이 활성 인용·수정 금지) |
| **6. `[결정론적 검증기]` (`0-토큰`)** | `powershell -NoProfile -ExecutionPolicy Bypass -File "tools\check-constitution.ps1" -Quiet -WithDiff` |

### 경로 연결 원칙 (폴더명을 안전하게 바꾸는 3단계)
- `_Constitution/Global/` 내부 보편 헌법 원전에는 구체적 폴더 이름을 하드코딩하지 않는다.
- 예컨대 `01_CANON/`을 `01_세계관/`이나 `01_SPECS/`로 바꾸고 싶다면 ① 실제 폴더 이름을 바꾸고, ② **위 바인딩 슬롯 표와 루트 `AGENTS.md` 1절**을 새 이름으로 맞춘 뒤, ③ `00_HOME/adr-vault-system.md`에 변경 이유를 3줄로 남긴다.

---

## 제2장. 표준 운영 규칙

### 1. 출처 등급과 연결된 3단 권한 경계
1. **`🔒` 영구·원본 읽기 전용 (`_Constitution/`, `02_SOURCES/`, `99_ARCHIVE/`)**: AI는 읽기만 한다. `02_SOURCES/` 안의 Tier-2 참고 자료나 Tier-3a 인간 날것 메모를 다듬거나 덮어쓰지 말고, 정제한 초안은 반드시 `03_WORKBENCH/_Drafts/`(Tier 3b)에 작성한다.
2. **`🛡️` 승인 관문 기준 문서 (`01_CANON/`)**: 기준 문서 본문을 직접 수정하지 않는다. `03_WORKBENCH/_Drafts/ 초안 작성 → 명시적 인간 승인 → adr-<프로젝트>.md 기록 → 기준 문서 반영` 순서를 따른다 *(예외: `01_CANON/**/adr-*.md`는 2단계 추가 전용 갱신 허용, 기기록 항목 불변)*.
3. **`✏️` 자유 작업대 (`03_WORKBENCH/`)**: AI가 자유롭게 초안·요약·대안 비교·컴파일 산출물을 만든다. 기준 문서와 현실이 어긋나면 기준 문서를 몰래 고치지 말고 `03_WORKBENCH/DRIFT_LOG.md`에 기록한다.

### 2. 프로젝트별 캡슐화 및 역순 `ADR`
- 각 프로젝트는 `01_CANON/<프로젝트>/`(`01_core-canon.md`, `adr-<프로젝트>.md`, `archive/`) 한 폴더에 묶어 관리한다. 프로젝트가 끝나거나 은퇴하면 폴더 통째로 `99_ARCHIVE/`로 이동한다.
- 볼트 전체의 구조·헌법·도구 변경은 `00_HOME/adr-vault-system.md`(`S-001~`)에 기록한다.
- 신규 `ADR` 블록은 `Active Snapshot`과 `Before → Trigger → After` 표 바로 아래에 **최신순(역순)**으로 추가하고, 단일 파일이 `15건` 또는 `50 KB`를 넘으면 과거 블록을 `archive/`로 무손실 이관한다.

### 3. 실전 마찰 기반 뺄셈 진화
- 실제 마찰이나 사고가 나기 전에 상상만으로 규칙이나 검증 조건을 미리 잔뜩 쌓지 않는다.
- 2주 이상 시간 절약이나 오류 예방 효과 없이 흐름만 끊는 규칙은 미련 없이 폐기하고 그 이유를 `00_HOME/adr-vault-system.md`에 남긴다.
