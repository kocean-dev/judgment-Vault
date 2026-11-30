# judgment-vault

> **AI 무단 덮어쓰기(`Overwrite`)와 맥락 붕괴(`Context Rot`)를 막는 안전·정본 업그레이드 레이어**  
> `Judgment Loop` 공식 표준 골격 v1.1 · 5폴더 캡슐화 · 사전 물리 차단 훅(AGY/Claude Code) + Windows PowerShell 0-토큰 검증기

Karpathy식 **`LLM Wiki`나 바이브 코딩**으로 로컬 AI와 오래 협업하다 보면, 에이전트가 중요한 기준 문서를 슬쩍 덮어쓰거나 초기 결정이 희석됩니다. `judgment-vault`는 기존 옵시디언 작업실 위에 **3단 권한 구조 · 사전 물리 차단 훅 · 0-토큰 검증기**를 얹어 정본을 보호합니다.

| 구분 | 기존 LLM Wiki / 바이브 코딩 볼트 | **judgment-vault** |
| :--- | :--- | :--- |
| **원본·정본 보호** | 규칙 문서(`AGENTS.md`)만 있어 AI가 원본을 덮어써도 런타임 차단 없음 | **3단 권한 + 사전 물리 차단 훅(`.agents/hooks.json` · `.claude/settings.json`)**으로 Read-Only 쓰기·파괴 명령 차단 |
| **맥락·결정 유지** | 대화가 길어지면 초기 제약·결정 이유가 휘발되어 재작업 반복 | **프로젝트별 정본+ADR 캡슐화(`01_CANON/<프로젝트>/`)** 및 역순 연대기 원장으로 결정 이력 보존 |
| **마감 무결성** | 키 유출·빈 스텁·깨진 링크를 수동 확인 | **`tools/check-constitution.ps1`**로 토큰 `0`으로 1초 만에 결정론적 검증 |

---

## 1. 5분 시작 가이드

### A. 이 저장소로 바로 시작하기 *(권장 — 물리 차단 훅·검증기 포함)*
1. **폴더 열기**: 이 폴더(`judgment-vault`)를 **Obsidian**에서 볼트로 열고, 동시에 로컬 AI 에이전트(Antigravity · Claude Code · Cursor 등)의 작업 공간으로 엽니다.
2. **헌법 폴더는 그대로 두세요**: `_Constitution/` 안에 3층 헌법 원전이 들어 있으며, 평소에는 루트의 `AGENTS.md`(23줄)만 자동 로드됩니다.
3. **딱 3곳만 먼저 채우세요**:
   - [00_HOME/Home.md](./00_HOME/Home.md) — 내 프로젝트 목표 3줄과 1차 완료 목표일 작성
   - `02_SOURCES/` 폴더 *(안내: [02_SOURCES/README.md](./02_SOURCES/README.md))* — 참고 자료·내 날것의 메모 투입 *(AI Read-Only)*
   - AI에게 *"`02_SOURCES/` 자료를 읽고 `03_WORKBENCH/_Drafts/`에 초안을 써 줘"*라고 첫 작업 지시

### B. 기존 LLM Wiki / 볼트에서 넘어오기 *(마이그레이션 3단계)*
1. **원천 이관**: 기존 `.md` 파일 전체를 `02_SOURCES/_migrated_YYYYMMDD/`에 그대로 복사합니다(AI 수정 차단 구역).
2. **정본 추출**: AI에게 *"`02_SOURCES/_migrated_.../`를 읽고 유효한 기준만 추려 `03_WORKBENCH/_Drafts/`에 정본 초안을 써 줘"*라고 지시합니다.
3. **승인·정본화**: 초안을 검토해 승인한 뒤 `01_CANON/<프로젝트명>/01_core-canon.md`에 반영하고 전용 `adr-<프로젝트명>.md`에 첫 기준선(`P-001`)을 기록합니다.

> **빈 폴더에서 AI로 마크다운 뼈대만 먼저 만들고 싶다면?**  
> [BOOTSTRAP.md](./BOOTSTRAP.md) 프롬프트를 복사해 AI에게 붙여넣으세요. *(단, `BOOTSTRAP.md`는 문서 뼈대만 생성하므로 물리 차단 훅·검증기를 쓰려면 이 저장소의 `.agents/`, `.claude/`, `tools/` 폴더를 함께 복사하세요.)*

---

## 2. 한눈에 보는 5폴더 구조 & 3단 AI 권한

```text
judgment-vault/
├── AGENTS.md (+ CLAUDE.md)         # [🛡️] 23줄 진입 어댑터 (수정 시 명시 승인)
├── .gitignore                      # [🔒] _Quarantine/, .env 등 제외
├── .agents/                        # [🔒] Antigravity PreToolUse 물리 차단 훅 (hooks.json · guard-pretool.ps1)
├── .claude/                        # [🔒] Claude Code 권한 차단 설정 (settings.json)
├── _Constitution/                  # [🔒] 보편 헌법(Global/) + LOCAL_POLICY.md
├── 00_HOME/                        # [🧭] Home.md · plain-notes.md · adr-vault-system.md
├── 01_CANON/                       # [🛡️] 1등급 프로젝트별 정본 + 전용 ADR 캡슐화
│   ├── 00_CANON_INDEX.md           # 전체 프로젝트 요약 인덱스
│   └── sample-project/             # 프로젝트별 폴더 (완료 시 통째로 99_ARCHIVE/ 이동)
│       ├── 01_core-canon.md        # 1등급 정본 본체 (승인+ADR 필수)
│       ├── adr-sample-project.md   # 전용 결정 원장 (역순 연대기 · Append-Only)
│       └── archive/                # 15건·50KB 초과 시 과거 상세 이관
├── 02_SOURCES/                     # [🔒 AI Read-Only] 2·3a등급 원천·인간 메모 투입구
├── 03_WORKBENCH/                   # [✏️ AI 자유 작업대] _Drafts/ · Outputs/ · DRIFT_LOG.md
├── 99_ARCHIVE/                     # [🔒] 완료·동결 불변 보관소
└── tools/                          # [🔒] check-constitution.ps1 (0-토큰 검증) · test-guard.ps1 (10초 차단 데모)
```

---

## 3. 나중에 폴더 이름을 바꾸고 싶다면?

헌법 원전(`_Constitution/Global/`)에는 구체적 폴더명이 하드코딩되어 있지 않습니다.  
예를 들어 `01_CANON/`을 `01_세계관/`이나 `01_SPECS/`로 바꾸고 싶다면:
1. 폴더 이름을 변경합니다.
2. [_Constitution/LOCAL_POLICY.md](./_Constitution/LOCAL_POLICY.md) 1장 **바인딩 슬롯 표**와 루트 [AGENTS.md](./AGENTS.md) 1절의 경로만 함께 고칩니다.
3. [00_HOME/adr-vault-system.md](./00_HOME/adr-vault-system.md)에 변경 이유를 3줄로 남깁니다.

---

## 4. 10초 물리 차단 데모 & 0-토큰 자동 검증 (Windows PowerShell)

```powershell
# 1) 10초 사전 물리 차단 데모 (15개 공격·정상 시나리오 실증)
powershell -NoProfile -ExecutionPolicy Bypass -File "tools\test-guard.ps1"

# 2) 마감 시 0-토큰 헌법·위생 자동 검증
powershell -NoProfile -ExecutionPolicy Bypass -File "tools\check-constitution.ps1" -Quiet -WithDiff
```

- **사전 물리 차단 (`test-guard.ps1`)**: `_Constitution/`·`02_SOURCES/`·`99_ARCHIVE/` 무단 쓰기, `..` 경로 탈출, `.agents/` 자기변조, 파괴적 쉘 명령(`rm -rf`, `git reset --hard`)을 `DENY`로 차단하고, `01_CANON/` 본문은 `FORCE_ASK`, `03_WORKBENCH/`는 `ALLOW`로 판정하는 것을 즉시 확인합니다.
- **마감 위생 검증 (`check-constitution.ps1`)**: 평문 API 키 유출 `0`건, Git 민감파일/`_Quarantine/` 혼입 `0`건, 충돌 사본·빈 스텁 `0`건, `AGENTS.md` 링크·ADR 규격을 **토큰 `0`으로 1초 만에 점검**합니다.
