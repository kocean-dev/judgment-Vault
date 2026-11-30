# ADR-SYS: `judgment-vault` 볼트 시스템·헌법 의사결정 기록

> **역할**: 이 볼트 자체의 폴더 구조, 바인딩 슬롯, 권한 정책, 검증기 및 헌법 개정 사유(뺄셈 진화 포함)를 기록하는 시스템 전용 원장입니다.  
> **운영 규칙**: 새 결정(`## S-00N:`)은 전환점 표 바로 아래 **최신순(역순)**으로 추가합니다.

---

## 1. 현재 유효 기준선 (Active Snapshot — `S-001 ~ S-003`)

- **볼트 표준 명칭**: `judgment-vault` (`Judgment Loop` 공식 초보자 스타터 볼트 `v1.1`)
- **헌법·폴더 골격 (`S-003` 적용 완료)**: `_Constitution/`(Global + `LOCAL_POLICY.md`) + 루트 `AGENTS.md`(`CLAUDE.md` 포인터) + 바인딩 슬롯 6종 + **최상위 5폴더(`00_HOME` · `01_CANON` · `02_SOURCES` · `03_WORKBENCH` · `99_ARCHIVE`)** + **3단 권한 분리**(`🔒 Read-Only`: `_Constitution/`·`02_SOURCES/`·`99_ARCHIVE/` / `🛡️ 승인+ADR`: `01_CANON/`, 단 `adr-*.md`는 2단계 `Append-Only` 허용 / `✏️ 자유 쓰기`: `03_WORKBENCH/`).
- **ADR 배치 (`S-003`)**: 볼트 시스템·개헌 원장은 **`00_HOME/adr-vault-system.md`**, 프로젝트별 정본+ADR은 **`01_CANON/<프로젝트명>/`**(`01_core-canon.md` · `adr-<프로젝트명>.md` · `archive/`)에 자급자족 캡슐화한다.
- **검증기 및 유보 항목 (`S-002`)**: 기본 0-토큰 검증기(`tools/check-constitution.ps1` 4항목)만 탑재하고, **보호 구역 Git Diff 가드는 우선 보류(유보)** — 실사용 중 실제 위반·필요성이 확인될 때 재도입 검토.
- **영구 기각 금지선 (`Graveyard`)**: 전 문서 YAML 프론트매터 강제, KPI/환각률 점수 시스템, 3종 이상 과잉 ADR 초기 분리, `01_CANON/projects/A/` 3단계 과잉 중첩.

---

## 2. 생각의 전환점 (Before → Trigger → After)

| ID | 날짜 | 유형 | 기존 생각 (Before) | 전환 계기 (Trigger) | 바뀐 생각 (After) | 상태 |
| :---: | :---: | :---: | :--- | :--- | :--- | :---: |
| **`S-003`** | 2026-11-30 | 🔄 전환 | 최상위 `01_DECISIONS/`에 `adr-main.md`·`adr-vault-system.md`를 두고 정본(`02_CANON/`)과 분리 배치 | 복수 프로젝트 확장 시 정본+ADR 한 폴더 캡슐화 및 완료 프로젝트 통째 `99_ARCHIVE/` 이동 편의 + 최상위 폴더 단순화 필요 | **안 B 적용 완료**: `01_DECISIONS/` 폐지 → `00_HOME/adr-vault-system.md` + `01_CANON/sample-project/`(정본+ADR+`archive/` 캡슐화 · `adr-*.md` Append-Only) 5폴더 축소 | 🟢 유효 |
| **`S-002`** | 2026-11-29 | ⛔ 유보 | 초기 검증기부터 보호 구역 Git Diff 가드(`_Constitution/`·원천·`99_ARCHIVE/` 수정 시 FAIL)를 함께 탑재하려 함 | 커밋 전 정상 인간 편집에서도 `-AllowProtected` 스위치가 필요하고 Git 미초기화 볼트에선 미동작 등 초기 마찰 확인 | **보호 구역 Diff 가드는 우선 보류(유보)**하고 마스터 기본 `check-constitution.ps1` 4항목으로 실사용 후 필요 시 재평가 | 🟡 유보 |
| **`S-001`** | 2026-11-29 | 🌱 출발 | 개인용 비표준 볼트 규칙이 누적되어 타인 배포·재사용이 어려웠고, 초기 5폴더안에서 `2·3a등급` 원천 자리가 누락됨 | 아무나 5분 만에 쓰는 표준 스타터 볼트 목표 확정 + 헌법 제4·7조(3등급 출처·바인딩 슬롯) 재확인 | **`judgment-vault` v1.0 표준 골격 확정**: `_Constitution/` 바인딩 슬롯 + 3단 권한 + ADR 2종 + `BOOTSTRAP.md` | ⚪ 부분 대체 (`→ S-003`) |

```mermaid
flowchart TB
    S1["S-001 (v1.0 초기 구축)<br/>_Constitution 바인딩 · 3단 권한<br/>01_DECISIONS 분리형 6폴더"] -->|"커밋 전 인간 편집 마찰"| S2["S-002 (유보)<br/>보호 구역 Git Diff 가드 보류<br/>실사용 후 재평가"]
    S2 -->|"복수 프로젝트 캡슐화 · 5폴더 축소"| S3["S-003 (v1.1 안 B 적용 완료)<br/>00_HOME/adr-vault-system<br/>01_CANON/sample-project/ 정본+ADR 캡슐화"]
```

---

## 3. 의사결정 연대기 (최신순 · 역순)

### S-003: 안 B 적용 완료 — `01_DECISIONS/` 폐지 · 최상위 5폴더 축소 · `01_CANON/<프로젝트명>/` 정본+ADR 캡슐화
- **결정일**: 2026-11-30 | **상태**: 확정 (적용 완료)
- **기존 생각 (Before)**: 최상위 `01_DECISIONS/`에 `adr-main.md`와 `adr-vault-system.md`를 모아 두고, 정본(`02_CANON/`)과 분리 관리함 (`S-001`).
- **전환 계기 (Trigger)**: 프로젝트가 2개 이상 늘어나면 프로젝트 폴더 안에 정본과 `adr-<프로젝트명>.md`가 함께 있어야 자급자족 관리와 완료 후 `99_ARCHIVE/` 통째 이관이 훨씬 깔끔함을 확인함. 동시에 `projects/` 중간 폴더(3단계)를 생략해 2단계(`01_CANON/<프로젝트명>/`)로 줄이고 최상위 폴더도 1개 덜어낼 수 있음.
- **바뀐 생각 (After)**:
  1. **최상위 5폴더로 축소**: `01_DECISIONS/`를 폐지하고 **`00_HOME/` · `01_CANON/` · `02_SOURCES/` · `03_WORKBENCH/` · `99_ARCHIVE/`** (+ `_Constitution/` · `tools/`)로 단순화했다.
  2. **ADR 배치 및 권한 예외**: 볼트 시스템·개헌 원장은 **`00_HOME/adr-vault-system.md`**로 이관하고, 프로젝트별 정본+ADR은 **`01_CANON/sample-project/`**(`01_core-canon.md`, `adr-sample-project.md`, `archive/`)에 캡슐화했다. 바인딩 슬롯에 **`01_CANON/**/adr-*.md`는 2단계 누적(Append-Only) 허용** 예외 1줄을 명시해 정본 보호(`🛡️`)와 ADR 기록 마찰을 방지했다.
  3. **전 문서 동기화**: `AGENTS.md`, `_Constitution/LOCAL_POLICY.md`, `README.md`, `BOOTSTRAP.md`, `00_HOME/Home.md`, `plain-notes.md` 및 각 구역 안내 문서를 일괄 동기화 완료. *(기각 대안: `01_CANON/projects/<프로젝트명>/` 3단계 중첩 — 불필요한 중간 폴더 1겹 / `01_DECISIONS/` 존치 안 A — 최상위 폴더 1개 추가)*

---

### S-002: 보호 구역 Git Diff 가드 초기 탑재 보류 (실사용 후 결정)
- **결정일**: 2026-11-29 | **상태**: 유보 (재검토 조건부)
- **기존 생각 (Before)**: `tools/check-constitution.ps1`에 `git status --porcelain` 기반 보호 구역 Diff 가드(`_Constitution/`·`99_ARCHIVE/` 전 변경 차단, 원천 폴더 수정·삭제 차단)를 v1.0 초기부터 바로 탑재하려 함.
- **전환 계기 (Trigger)**: Git은 수정 주체(인간 vs AI)를 구별하지 못해 사람이 직접 개헌하거나 보관할 때도 커밋 전까지 `FAIL`과 `-AllowProtected` 수동 우회가 필요하며, 초기 실사용 전 단계에서 불필요한 번거로움이 될 수 있음을 확인함.
- **바뀐 생각 (After)**: 기본 마스터 표준 `tools/check-constitution.ps1` 4항목(비밀키·Git 민감파일·충돌사본/스텁·`AGENTS.md`/ADR 위생)만 유지하고, 보호 구역 Diff 가드는 **실제 볼트를 써보며 필요성이 체감될 때(또는 추후 사전 차단 훅/물리 관문 도입 시)** 다시 결정한다. *(재도입 트리거: 실사용 중 AI의 보호 구역 무단 변경 사고 1회 이상 발생 또는 정식 물리 가드 결합 시)*

---

### S-001: `judgment-vault` v1.0 표준 골격 · 3단 권한 · 원천 폴더 포함 · ADR 2종 확정
- **결정일**: 2026-11-29 | **상태**: 변경됨 (`→ S-003, 2026-11-30`)
- **기존 생각 (Before)**: 개인 작업 환경에 맞춰 규칙이 즉흥적으로 누적된 프로토타입 상태였고, 초기 초안에는 `2등급(외부 원천)`·`3a등급(인간 메모)`을 보호할 전용 읽기 전용 구역이 빠져 있었음.
- **전환 계기 (Trigger)**: 책(`Judgment Loop`)과 연계해 초보자 누구나 받아 5분 만에 쓸 수 있는 Clean Room 표준 볼트를 구축하고, 폴더명 변경에도 헌법이 깨지지 않는 **바인딩 슬롯** 및 헌법 제4조 3등급 체계를 정합하게 반영해야 함.
- **바뀐 생각 (After)**:
  1. **명칭 및 배포 형태**: `judgment-vault`로 확정하고, LLM Wiki식 1장 생성 매뉴얼(`BOOTSTRAP.md`)과 실제 동작하는 스타터 볼트 파일 세트를 함께 제공한다.
  2. **헌법 및 폴더명 변경 방지**: `_Constitution/Global/`(보편 헌법·시행령)에는 경로를 하드코딩하지 않고, `_Constitution/LOCAL_POLICY.md`와 루트 `AGENTS.md` 1절의 **바인딩 슬롯**에만 폴더 경로를 연결한다(`CLAUDE.md` 호환 포인터 병치).
  3. **3단 권한 & 원천 폴더 포함**: `🔒 영구·원본 Read-Only` · `🛡️ 조건부 Read-Only` · `✏️ 자유 쓰기`로 권한 경계와 폴더를 1:1 정렬한다.
  4. **ADR 2종 상한**: 작업 정본용과 볼트 시스템·개헌용 2종을 기본으로 한다 *(구체적 배치는 `S-003`에서 안 B 캡슐화로 개편)*.
