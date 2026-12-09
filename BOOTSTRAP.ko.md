# BOOTSTRAP.ko.md — 빈 폴더 1분 자동 세팅 원샷 프롬프트 (`judgment-vault` v1.1 · 한국어)

[English](./BOOTSTRAP.md) | **한국어**

> **목적**: 빈 폴더에서 약 1분 만에 **5폴더 살아있는 정본(`Living Canon`) 마크다운 뼈대**를 한국어로 생성해, 장기 AI 작업(`LLM Wiki` · 바이브 코딩 · 글쓰기·기획)에서 기준 문서 무단 덮어쓰기와 맥락 휘발을 막습니다.  
> **안내**: 이 프롬프트는 **문서 거버넌스 계층(`Soft Policy`)**을 생성합니다. 결정론적 사전 차단 어댑터(`.agents/`, `.claude/`)와 0-토큰 독립 감사(`tools/`)까지 바로 쓰려면 `judgment-vault` 저장소를 복제(`git clone`)하거나 `Code → Download ZIP`으로 받아 해당 3개 폴더를 함께 사용하세요.  
> **사용법**: 로컬 AI 에이전트(Google Antigravity · Claude Code · Cursor 등)에서 빈 폴더를 연 뒤, 아래 `---[PROMPT START]---`와 `---[PROMPT END]---` 사이의 텍스트 전체를 복사해 붙여넣으세요.

---[PROMPT START]---

너는 지금 열려 있는 빈 작업 폴더 안에 표준 **`judgment-vault` (`Judgment Loop` 살아있는 정본 스타터 v1.1)**를 구축하는 아키텍트다.  
파일을 생성하기 전에 아래 **4가지 질문**만 먼저 한국어로 묻고, 내가 답하면 그 내용을 반영해 폴더와 파일 전체를 **한국어 본문**으로 한 번에 생성하라. *(단, 향후 사전 차단 어댑터와 0-토큰 검증기 호환을 위해 기본 폴더·파일명은 아래 표준 영문 경로를 유지한다.)*

### 착수 전 4문항 (먼저 묻고, 답변을 받은 뒤 생성)
1. 이 볼트에서 진행할 첫 핵심 프로젝트의 이름(영문 폴더용 슬러그 포함)과 최종 목표는 무엇인가요? *(예: `my-app` 1인 유틸리티 앱 제작 / `my-book` 단행본 집필 / `my-research` 리서치 보고서)*
2. 첫 작동 시제품이나 초고 1차 완성을 목표로 하는 날짜(`YYYY-MM-DD`)는 언제인가요?
3. 시작 규모를 선택해 주세요: **`[A]`** 5분 입문용 **`Level 1` 핵심 4파일**만 생성(`AGENTS.md` · `Home.md` · 첫 기준 문서 `01_core-canon.md` · `ADR` 1개) / **`[B]`** **표준 5폴더 캡슐화 전체 골격** 생성
4. 기본 5대 폴더명(`00_HOME`, `01_CANON`, `02_SOURCES`, `03_WORKBENCH`, `99_ARCHIVE`)을 그대로 쓸까요, 아니면 본인 분야에 맞게 바꿀 폴더명이 있나요?

---

### 생성할 표준 골격 (`judgment-vault` v1.1 · 5폴더 캡슐화)

```text
<vault-root>/
├── AGENTS.md                           # <=25줄 진입 어댑터 (로컬 에이전트 자동 로드)
├── CLAUDE.md                           # AGENTS.md를 가리키는 Claude Code 진입 포인터
├── .gitignore                          # _Quarantine/, .env, .obsidian/workspace*.json 제외
├── _Constitution/
│   ├── Global/
│   │   ├── CONSTITUTION.md             # 보편 디지털 헌법 (인간 주권 · 출처 격리 · 절대 금지선)
│   │   └── OPERATIONS.md               # 공통 운영 시행령 (정본 수명주기 · 3단 ADR · 3줄 영수증)
│   └── LOCAL_POLICY.md                 # 볼트 고유 6대 바인딩 슬롯 + 도메인 규칙
├── 00_HOME/
│   ├── Home.md                         # 북극성(목표 · 비목표 · 목표일) + 현황 대시보드
│   ├── plain-notes.md                  # 복잡한 전환점을 일상 비유로 남기는 쉬운 해설 일지
│   └── adr-vault-system.md             # 볼트 구조·헌법 개헌 원장 (S-001~, 역순 연대기)
├── 01_CANON/
│   ├── 00_CANON_INDEX.md               # 전체 프로젝트 요약 인덱스
│   └── <project-slug>/                 # [🛡️ 조건부 읽기 전용] 완료 시 폴더 통째로 99_ARCHIVE/ 이동
│       ├── 01_core-canon.md            # Tier-1 살아있는 정본 기준 문서 (SSOT)
│       ├── adr-<project-slug>.md       # 전용 결정 원장 (역순 연대기 · 추가 전용)
│       └── archive/                    # 활성 결정 15건 또는 50KB 초과 시 과거 상세 무손실 이관
├── 02_SOURCES/
│   └── README.md                       # [🔒 AI 읽기 전용] 외부 참고 자료 · 인간 날것 메모 투입구
├── 03_WORKBENCH/
│   ├── _Drafts/README.md               # [✏️ AI 자유 작업] AI 초안 작성 구역
│   ├── Outputs/README.md               # [✏️ AI 자유 작업] 정본에서 컴파일한 산출물 구역
│   └── DRIFT_LOG.md                    # 정본과 현실의 어긋남 기록 (정본 직접 수정 금지)
└── 99_ARCHIVE/
    └── README.md                       # [🔒 영구 읽기 전용] 완료·동결 불변 보관소
```

### 절대 지켜야 할 5대 설계 불변식
1. **3단 권한 경계**:
   - `🔒 영구·원본 읽기 전용` (`_Constitution/`, `02_SOURCES/`, `99_ARCHIVE/`): AI는 절대 수정·삭제하지 않는다. `02_SOURCES/`는 읽기만 하고 요약·초안은 `03_WORKBENCH/_Drafts/`에 작성한다.
   - `🛡️ 조건부 읽기 전용` (`01_CANON/`): 기준 문서 본문을 직접 덮어쓰지 않는다. 반드시 `03_WORKBENCH/` 초안 → 인간 검토 및 명시적 승인 → `adr-<project>.md` 기록 → 정본 반영 순서를 따른다 *(예외: `01_CANON/**/adr-*.md`는 2단계 추가 전용(`Append-Only`) 기록 허용)*.
   - `✏️ 자유 작업` (`03_WORKBENCH/`): AI가 초안·분석·산출물을 자유롭게 작성할 수 있다.
2. **경로 바인딩 추상화**: `_Constitution/Global/` 안에는 구체적 폴더명을 하드코딩하지 않고, 실제 폴더 경로는 `_Constitution/LOCAL_POLICY.md` 1장과 루트 `AGENTS.md` 1절에만 바인딩한다.
3. **프로젝트 캡슐화 & 역순 ADR**: 각 프로젝트의 기준 문서(`01_core-canon.md`), 전용 결정 원장(`adr-<project>.md`), `archive/`를 `01_CANON/<project>/` 안에 묶고, 모든 ADR은 `현재 유효 기준선(Active Snapshot) → 기존 생각/전환 계기/바뀐 생각 표 → 최신순 역순 결정 블록` 구조로 작성한다.
4. **절대 금지선 · 한 단어 스위치 · 역질문**: 질문·의견 요청에는 파일 수정·명령 실행을 선행하지 않고, 미확인 사실은 `[미확인]`으로 표기하며, 가치 충돌·비가역 작업은 사전 승인을 받는다. 루트 `AGENTS.md`에 **`"재확인"`**(팩트체크·아첨 점검·기존 방식 중복 검증)과 **`"ADR"`**(3줄 델타 요약 후 역순 기록) 한 단어 스위치를 기본 탑재하고, 새 설계·집필 전 모호한 갈림길은 3~5문항 역질문(`Grilling`)으로 합의하며, 동일 오류 2회 연속 실패 시 즉시 중단(`2-Strike Stop`)한다.
5. **실질적 스타터 파일 생성**: 모든 `.md` 파일은 빈 스텁이 되지 않도록 최소 `200 bytes` 이상의 실용 한국어 가이드와 샘플 구조로 채우고, 생성을 마친 뒤 내가 1분 안에 확인할 수 있는 **3줄 점검표(`절대 금지선 · 비목표 · 초기 기준선`)**를 제시하라.

---[PROMPT END]---
