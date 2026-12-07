# judgment-vault 볼트 로컬 정책 (`LOCAL_POLICY.md`)

> **문서 지위**: [CONSTITUTION.md](./Global/CONSTITUTION.md)(1층 보편 헌법) 및 [OPERATIONS.md](./Global/OPERATIONS.md)(2층-A 공통 운영 시행령) 아래에서 **`judgment-vault` 표준 스타터 볼트의 경로 바인딩·3단 권한·프로젝트 캡슐화 기준**을 정의하는 로컬 정책 (`2층-B`)  
> **운용 상태**: **`[STARTER v1.1 · 안 B 5폴더 표준]`** — 도메인(개발·글쓰기·연구·기획)에 맞게 1장 바인딩 슬롯과 2장 규칙을 커스터마이징해 사용하세요.  
> **시스템 변경 원장**: [adr-vault-system.md](../00_HOME/adr-vault-system.md)

---

## 제1장. 볼트 바인딩 슬롯 (Vault Binding Configuration)

- **볼트 명칭 및 목적**: `judgment-vault` — AI와 장기 협업할 때 맥락 오염과 무단 덮어쓰기를 막고, 헌법 아래에서 인간의 판단(`Judgment Loop`)을 단일 정본(`Canon`)으로 수렴하는 표준 옵시디언 작업실
- **최종 승인권자**: 볼트 소유자 (인간 승인권자)

| 슬롯 항목 | 기본 바인딩 값 *(폴더명 변경 시 여기와 루트 `AGENTS.md`만 동기화)* |
| :--- | :--- |
| **1. `[영구·원본 Read-Only]` (`🔒`)** | `_Constitution/`, `02_SOURCES/`(2등급 외부 원천 · 3a등급 인간 메모), `99_ARCHIVE/`(완료·동결 보관소), 활성 볼트 외부 경로 전체 |
| **2. `[조건부 Read-Only 정본]` (`🛡️`)** | `01_CANON/` (1등급 단일 정본 `SSOT` — 기본 수정 금지, `03_WORKBENCH/` 초안 검토 후 인간 승인 + 전용 `adr-*.md` 기록 시에만 반영; **예외**: `01_CANON/**/adr-*.md`는 2단계 누적 `Append-Only` 허용) |
| **3. `[변경원장]` (`📜` ADR)** | `01_CANON/<프로젝트명>/adr-<프로젝트명>.md` (프로젝트 정본 결정) · `00_HOME/adr-vault-system.md` (볼트 구조·헌법·도구 결정) |
| **4. `[AI 자유 쓰기 구역]` (`✏️`)** | `03_WORKBENCH/` (`_Drafts/` 3b등급 AI 초안 · `Outputs/` 컴파일 산출물 · `DRIFT_LOG.md`), 및 2단계 선언 후 `00_HOME/` · `adr-*.md` 갱신 |
| **5. `[오염 격리 · 보관 구역]`** | 격리소: `_Quarantine/` (`.gitignore` 물리 제외 필수) / 보관소: `99_ARCHIVE/` (명시적 요청 없이 활성 인용·수정 금지) |
| **6. `[결정론적 검증기]` (`0-Token`)** | `powershell -NoProfile -ExecutionPolicy Bypass -File "tools\check-constitution.ps1" -Quiet -WithDiff` |

### 폴더 이름 변경 방지 원칙
- 헌법 원전(`_Constitution/Global/`)은 구체적 폴더 경로를 하드코딩하지 않는다.
- 사용자가 `01_CANON/`을 `01_세계관/`이나 `01_SPECS/` 등으로 바꾸고 싶다면, 폴더를 변경한 뒤 **위 바인딩 슬롯 표와 루트 `AGENTS.md` 1절만 함께 갱신**하고 `00_HOME/adr-vault-system.md`에 3줄 델타를 남긴다.

---

## 제2장. `judgment-vault` 표준 운영 규칙

### 1. 3단 권한과 출처 3등급 매핑
1. **`🔒` 영구·원본 Read-Only (`_Constitution/`, `02_SOURCES/`, `99_ARCHIVE/`)**: AI는 읽기만 수행한다. 인간이 `02_SOURCES/`에 넣은 참고 자료(2등급)와 날것의 메모(3a등급)를 AI가 직접 윤문·덮어쓰기하지 않고, 정리본은 `03_WORKBENCH/_Drafts/`(3b등급)에 새로 작성한다.
2. **`🛡️` 승인 관문 (`01_CANON/`)**: AI가 정본 본문을 무단으로 직접 수정하지 않는다. 초안(`03_WORKBENCH/_Drafts/`) 검토 → 인간 명시 승인 → 해당 프로젝트 `adr-<프로젝트명>.md` 기록 순서로만 정본에 반영한다 *(단, `01_CANON/**/adr-*.md`는 2단계 선언 후 신규 항목 누적 허용, 과거 기록 수정·삭제 금지)*.
3. **`✏️` 자유 작업대 (`03_WORKBENCH/`)**: AI가 초안 작성, 요약, 비교 분석, 산출물 컴파일을 자유롭게 수행한다. 정본과 현실의 불일치(`DRIFT`)를 발견하면 정본을 임의로 고치지 않고 `03_WORKBENCH/DRIFT_LOG.md`에 기록해 보고한다.

### 2. 프로젝트별 캡슐화 및 역순 연대기 ADR
- 모든 프로젝트는 `01_CANON/<프로젝트명>/` 아래에 정본(`01_core-canon.md` 등) · 전용 원장(`adr-<프로젝트명>.md`) · `archive/`를 한 폴더로 묶어 관리한다. 프로젝트 종료·중단 시 폴더 통째로 `99_ARCHIVE/`로 이동한다.
- 볼트 자체 구조·규칙·검증기 변경은 `00_HOME/adr-vault-system.md`(`S-001~`)에 별도 기록한다.
- 모든 ADR은 상단 `현재 유효 기준선` + `Before → Trigger → After` 표 바로 아래에 **최신순(역순)**으로 추가하며, 단일 파일이 `15건` 또는 `50 KB`를 초과하면 과거 상세 블록을 `archive/`로 무손실 이관한다.

### 3. 실사용 기반 뺄셈 진화 (과설계 방지)
- 실제 불편·사고가 발생하기 전에는 규칙이나 검증 항목을 미리 늘리지 않는다.
- 2주 이상 실사용하며 시간을 아끼지 못하거나 마찰만 일으키는 규칙은 `00_HOME/adr-vault-system.md`에 사유를 남기고 과감히 삭제(뺄셈 진화)한다.
