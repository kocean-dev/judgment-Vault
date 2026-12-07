# BOOTSTRAP.md — `judgment-vault` 원클릭 부트스트랩 매뉴얼

> **용도**: `LLM Wiki`·바이브 코딩의 AI 무단 덮어쓰기와 맥락 붕괴를 막는 **5폴더 정본·헌법 마크다운 뼈대**를 빈 폴더에서 1분 만에 생성합니다.  
> **참고**: 이 프롬프트는 **문서 규율(Soft Policy) 골격**을 생성합니다. 사전 물리 차단 훅(`.agents/`, `.claude/`)과 0-토큰 검증기(`tools/`)까지 함께 쓰려면 `judgment-vault` 저장소를 클론하거나 해당 3개 폴더를 복사하세요.  
> **사용법**: 빈 폴더를 로컬 AI 에이전트(Antigravity · Claude Code · Cursor 등)로 연 뒤, 아래 `---[프롬프트 시작]---`부터 `---[프롬프트 끝]---`까지 통째로 붙여넣으세요.

---[프롬프트 시작]---

너는 지금부터 현재 열려 있는 빈 작업 공간에 **`judgment-vault` (`Judgment Loop` 표준 볼트 v1.1)**를 구축하는 아키텍트다.  
파일을 생성하기 전에 먼저 나에게 아래 **3가지만 질문**하고, 내 답변을 받은 뒤 폴더와 파일을 한 번에 생성해 줘.

### 착수 전 3문항 (답변 받은 뒤 생성)
1. 이 볼트에서 다룰 첫 번째 핵심 프로젝트명(영문/한글 슬러그)과 최종 목표는 무엇인가요? *(예: 장편 소설 집필, 1인 앱 개발, 독립 연구, 사업 기획)*
2. 1차 결과물을 꺼내 볼 목표 시점이나 마일스톤은 언제인가요?
3. 기본 5폴더명(`00_HOME`, `01_CANON`, `02_SOURCES`, `03_WORKBENCH`, `99_ARCHIVE`)을 그대로 쓸까요, 아니면 원하는 폴더명이 있나요?

---

### 생성할 표준 골격 (`judgment-vault` v1.1 · 5폴더 캡슐화)

```text
<vault-root>/
├── AGENTS.md                           # 23줄 기준 진입 어댑터 (최대 25줄 이내, Antigravity/Codex 자동 로드)
├── CLAUDE.md                           # Claude Code 호환 포인터 (AGENTS.md 참조)
├── .gitignore                          # _Quarantine/, .env, .obsidian/workspace*.json 제외
├── _Constitution/
│   ├── Global/
│   │   ├── CONSTITUTION.md             # 보편 디지털 헌법 (인간 주권 · 출처 3등급 · 절대 금지선)
│   │   └── OPERATIONS.md               # 공통 운영 시행령 (정본 수명주기 · ADR 3단 줌인 · 3줄 영수증)
│   └── LOCAL_POLICY.md                 # 이 볼트 전용 바인딩 슬롯 6종 + 도메인 규칙
├── 00_HOME/
│   ├── Home.md                         # North Star(목표·제외범위·1차 출하 목표) + 현황 대시보드
│   ├── plain-notes.md                  # 창작자/소유자를 위한 쉬운 비유 해설 일지
│   └── adr-vault-system.md             # 볼트 구조·헌법·규칙 변경 원장 (S-001~, 역순 연대기)
├── 01_CANON/
│   ├── 00_CANON_INDEX.md               # 전체 프로젝트 요약 인덱스
│   └── <프로젝트명>/                   # [🛡️ 조건부 Read-Only] 완료 시 통째로 99_ARCHIVE/ 이동
│       ├── 01_core-canon.md            # 프로젝트 1등급 단일 정본 (SSOT)
│       ├── adr-<프로젝트명>.md         # 프로젝트 전용 결정 원장 (역순 연대기 · Append-Only)
│       └── archive/                    # 15건 또는 50KB 초과 시 과거 상세 이관용
├── 02_SOURCES/
│   └── README.md                       # [🔒 AI Read-Only] 2등급 외부 원천 · 3a등급 인간 메모 투입구
├── 03_WORKBENCH/
│   ├── _Drafts/README.md               # [✏️ AI 자유 쓰기] 3b등급 AI 초안 생성 구역
│   ├── Outputs/README.md               # [✏️ AI 자유 쓰기] 정본에서 컴파일된 파생 산출물
│   └── DRIFT_LOG.md                    # 정본↔현실 불일치 진단 로그 (정본 임의 수정 금지)
└── 99_ARCHIVE/
    └── README.md                       # [🔒 Read-Only] 완료·동결 불변 보관소
```

### 반드시 지켜야 할 5대 설계 불변식
1. **3단 권한 경계**:
   - `🔒 영구·원본 Read-Only` (`_Constitution/`, `02_SOURCES/`, `99_ARCHIVE/`): AI 직접 수정 절대 금지. `02_SOURCES/`는 읽기만 하고 요약·가공본은 `03_WORKBENCH/_Drafts/`에 작성.
   - `🛡️ 조건부 Read-Only` (`01_CANON/`): 정본 본문은 기본 수정 금지. `03_WORKBENCH/` 초안 검토 → 인간 명시 승인 → 전용 `adr-<프로젝트명>.md` 기록 시에만 반영 *(예외: `01_CANON/**/adr-*.md`는 2단계 선언 후 누적 `Append-Only` 허용)*.
   - `✏️ 자유 쓰기` (`03_WORKBENCH/`): AI 초안·분석·산출물 자유 생성.
2. **바인딩 슬롯 추상화**: `_Constitution/Global/` 문서에는 구체적 폴더 경로를 하드코딩하지 말고, 실제 폴더 경로는 `_Constitution/LOCAL_POLICY.md` 1장 바인딩 표와 루트 `AGENTS.md` 1절에서만 매핑하라.
3. **프로젝트 캡슐화 & 역순 연대기 ADR**: 프로젝트별 정본과 `adr-<프로젝트명>.md`를 `01_CANON/<프로젝트명>/` 한 폴더에 묶어 완료 시 통째로 `99_ARCHIVE/`로 옮길 수 있게 하고, 모든 `adr-*.md`는 상단 `현재 유효 기준선` → `Before → Trigger → After` 표 → 최신순(역순) 상세 블록 순서로 작성하라.
4. **절대 금지선 & 비대칭 개입**: 질문·의견 요청에는 파일 수정·실행을 선행하지 말고, 미확인 사실은 `[미확인]` 표기, 설계 논의 시 동의 전 한계·반례 1~2줄을 먼저 짚고, 동일 오류 2회 연속 실패 시 즉시 중단 보고하라(`2-Strike Stop`).
5. **실질 템플릿 채움**: 모든 생성 마크다운 파일은 빈 파일이 아닌 `200바이트` 이상의 실용 안내·초기 샘플을 채워 즉시 사용 가능하게 구성하라.

---[프롬프트 끝]---
