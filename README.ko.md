# judgment-vault

[English](./README.md) | **한국어**

> **장기 AI 마크다운 프로젝트를 위한 최소 결정 거버넌스(`Decision Governance`) 스타터 키트**  
> 5폴더 `Living Canon` 골격 v1.1 · 역순 연대기 `ADR` · Claude Code 권한 규칙 + 무설치 `PreToolUse` 가드(PowerShell) + 0-토큰 독립 감사

이 키트는 일상 메모 정리(PKM)용이 아니라, **확실한 최종 목표가 있는 장기 프로젝트**(1인 앱·서비스 개발, 단행본 집필, 리서치 보고서, 사업 기획서 등)를 위한 스타터입니다. AI를 브레인스토밍·설계 파트너로 두고 논의하되, **인간이 승인한 판단만 살아있는 정본(`Living Canon`)으로 축적·진화시켜 최종 결과물을 컴파일**하는 흐름을 지키는 데 초점을 맞췄습니다.

대부분의 에이전트 하네스와 샌드박스는 **도구 수준 권한**(에이전트가 어떤 명령이나 경로에 접근할 수 있는가)에 집중합니다. 하지만 옵시디언, **`LLM Wiki`**, **바이브 코딩**을 몇 주 이상 이어 가다 보면, 기술적으로 허용된 쓰기(`allowed write`) 안에서 참고 자료·승인된 기준 결정·임시 초안의 경계가 무너집니다. **`judgment-vault`**는 평범한 마크다운 폴더 위에 **3단 권한 구역 · 역순 결정 원장(`ADR`) · 결정론적 사전 차단 어댑터** *(OS 커널 샌드박스가 아닌 훅 레벨 집행)* **· 0-토큰 독립 감사 스크립트**를 얹어 프로젝트의 결정과 기준선(**Living Canon**)을 보호합니다.

*(글로벌 호환성을 위해 루트·`_Constitution/` 기본 원전은 영문으로 표준화되어 있으며, 바로 복사해 쓸 수 있는 **한국어 기초 템플릿 4종**은 [`templates/ko/`](./templates/ko/) 폴더에 별도 제공합니다.)*

| 구분 | 기존 메모 / 바이브 코딩 폴더 | **judgment-vault (결정 거버넌스 스타터)** |
| :--- | :--- | :--- |
| **기준·원본 보호** | 규칙 문서(`AGENTS.md`)만 있어 허용된 쓰기 안에서 기준 문서가 조용히 덮어써짐 | **3단 구역 + 사전 차단 어댑터(`.agents/hooks.json` Google Antigravity `PreToolUse` 훅 · Claude Code 스펙 기준 `.claude/settings.json` 동봉)**로 Read-Only 쓰기·파괴 명령 차단 |
| **맥락·결정 유지** | 대화가 길어지면 초기 제약·기각 이유가 휘발되어 버린 안을 재제안 | **프로젝트별 기준+ADR 캡슐화(`01_CANON/<프로젝트>/`)** 및 역순 연대기 원장으로 *왜 이전 안을 기각했는지* 보존 |
| **독립 감사** | 키 유출·빈 스텁·깨진 링크·ADR 비대화를 수동 확인 | **`tools/check-constitution.ps1`**로 토큰 `0`으로 ~1초 만에 결정론적 감사 |

---

## 1. 한눈에 보는 5폴더 구조 & 3단 AI 권한

```text
judgment-vault/
├── AGENTS.md (+ CLAUDE.md)         # [Ask] ~25줄 진입 어댑터 (수정 시 명시 승인)
├── .gitignore                      # [RO]  _Quarantine/, .env 등 제외
├── .agents/                        # [RO]  Google Antigravity PreToolUse 가드 (hooks.json · guard-pretool.ps1; 타 에이전트 조정 가능)
├── .claude/                        # [RO]  Claude Code 3단 권한 설정 템플릿 (settings.json; 공식 스펙 기준 동봉, 실구동 미검증)
├── _Constitution/                  # [RO]  보편 기초 헌법(Global/) + 볼트 하위법(LOCAL_POLICY.md)
├── 00_HOME/                        # [Hub] Home.md · plain-notes.md · adr-vault-system.md
├── 01_CANON/                       # [Ask] 프로젝트별 기준 문서(Living Canon) + 전용 ADR 캡슐화
│   ├── 00_CANON_INDEX.md           # 전체 프로젝트 요약 인덱스
│   └── sample-project/             # 프로젝트별 폴더 (완료 시 통째로 99_ARCHIVE/ 이동)
│       ├── 01_core-canon.md        # 기준 문서 본체 (승인+ADR 필수)
│       ├── adr-sample-project.md   # 전용 결정 원장 (역순 연대기 · Append-Only)
│       └── archive/                # 15건·50KB 초과 시 과거 상세 무손실 이관
├── 02_SOURCES/                     # [RO]  외부 참고 자료·인간 날것 메모 투입구
├── 03_WORKBENCH/                   # [RW]  AI 자유 작업대 (_Drafts/ · Outputs/ · DRIFT_LOG.md)
├── 99_ARCHIVE/                     # [RO]  완료·동결 불변 보관소 (OS 읽기 전용 권장)
├── templates/ko/                   # [Opt] 한국어 기초 템플릿 4종 (AGENTS · CONSTITUTION · OPERATIONS · LOCAL_POLICY; 선택 복사용)
└── tools/                          # [RO]  check-constitution.ps1 (0-토큰 감사) · test-guard.ps1 (10초 데모)
```

---

## 2. 10초 결정론적 사전 차단 데모 & 0-토큰 독립 감사

> **적용 범위 안내**: 이 키트는 **프로젝트 정책(`Policy`)**(Living Canon · 역순 ADR · 3단 권한 구역), **실행 통제 메커니즘(`Mechanism`)**(교체 가능한 훅/하네스/OS 제어 계층), **독립 0-토큰 감사(`Audit`)**(`tools/check-constitution.ps1`)를 분리합니다. 이상적으로는 정책과 실행 통제 모두 개별 AI 모델·앱보다 상위 계층에 위치하되, **프로젝트 규칙(`Policy`) 자체는 특정 하네스·실행 도구로부터 독립 분리**되어야 합니다. 현재 동봉된 가드는 **OS 커널 샌드박스가 아닌 현실적 훅 레벨 참조 어댑터**입니다. 5폴더 구조와 3층 마크다운 헌법은 OS·에이전트와 무관하게 쓸 수 있으며, `CLAUDE.md`와 `.claude/settings.json`은 공식 Claude Code 스펙 기준으로 동봉해 두었습니다 *(호환 가능할 것으로 예상하나 저자 직접 실구동 검증 전)*. 저자의 실제 검증 환경은 **Windows + Google Antigravity + PowerShell**(`.agents/hooks.json` · `tools/*.ps1`)입니다.

```powershell
# 1) 10초 결정론적 사전 차단 데모 (15개 공격·정상 시나리오)
powershell -NoProfile -ExecutionPolicy Bypass -File "tools\test-guard.ps1"

# 2) 마감 시 0-토큰 헌법·위생 독립 감사
powershell -NoProfile -ExecutionPolicy Bypass -File "tools\check-constitution.ps1" -Quiet -WithDiff
```

실제 실행 출력 예시 (`tools\test-guard.ps1`, 15개 테스트 케이스 중 발췌):

```text
=== judgment-vault PreToolUse Guard Demo (15 cases) ===
[PASS] 01. Block _Constitution write          => DENY
[PASS] 05. Block path traversal (..)          => DENY
[PASS] 07. Block self-tamper (.agents)        => DENY
[PASS] 09. Block destructive git reset        => DENY
[PASS] 10. Gate 01_CANON body (force_ask)     => FORCE_ASK
[PASS] 12. Gate 01_CANON ADR net deletion     => FORCE_ASK
[PASS] 13. Allow 03_WORKBENCH draft write     => ALLOW
[PASS] 15. Fail-Closed on malformed JSON      => DENY
--- Summary: 15/15 PASS ---
```

- **사전 차단 어댑터 (`test-guard.ps1`)**: `_Constitution/`·`02_SOURCES/`·`99_ARCHIVE/` 무단 쓰기, `..` 경로 탈출, `.agents/` 자기변조, 파괴적 쉘 명령(`rm -rf`, `git reset --hard`), 깨진 JSON(`Fail-Closed`)을 `DENY`로 차단하고, `01_CANON/` 본문과 ADR 순삭제는 `FORCE_ASK`, `03_WORKBENCH/`는 `ALLOW`로 판정하는 것을 즉시 확인합니다.
- **0-토큰 독립 감사 (`check-constitution.ps1`)**: 평문 API 키 유출 `0`건, Git 민감파일/`_Quarantine/` 혼입 `0`건, 충돌 사본·빈 스텁 `0`건, `AGENTS.md` 링크·ADR 크기/규격을 **토큰 `0`으로 ~1초 만에 점검**합니다.

---

## 3. 5분 시작 가이드

### A. 이 저장소로 바로 시작하기 *(권장 — 사전 차단 어댑터·0-토큰 감사 포함)*
1. **내 PC로 저장소 받기**: 터미널에서 `git clone https://github.com/kocean-dev/judgment-vault.git`을 실행하거나, GitHub 저장소 우측 상단 초록색 **`<> Code` → `Download ZIP`**을 눌러 압축을 풉니다.
2. **폴더 열기**: 내려받은 `judgment-vault` 폴더를 **Obsidian**에서 볼트로 열고, 동시에 로컬 AI 에이전트(저자 검증 환경: Google Antigravity · `AGENTS.md` / `CLAUDE.md` 등 타 에이전트 호환 예상)의 작업 폴더로 엽니다. *(별도 Obsidian 커뮤니티 플러그인은 필요하지 않습니다.)*
3. **헌법 폴더는 그대로 두세요**: `_Constitution/` 안에 3층 헌법 원전이 들어 있으며, 평소에는 루트의 `AGENTS.md`(~25줄)만 자동 로드됩니다. 한국어 스위치(`"재확인"` · `"ADR"`)로 바로 쓰려면 아래 `templates/ko/` 4개 파일을 먼저 덮어쓰세요.
4. **딱 3곳만 먼저 채우세요**:
   - [00_HOME/Home.md](./00_HOME/Home.md) — 내 프로젝트 목표 3줄과 첫 시제품 목표일 작성
   - `02_SOURCES/` 폴더 *(안내: [02_SOURCES/README.md](./02_SOURCES/README.md))* — 참고 자료·내 날것의 메모 투입 *(AI Read-Only)*
   - AI에게 *"`02_SOURCES/` 자료를 읽고 `03_WORKBENCH/_Drafts/`에 초안을 써 줘"*라고 첫 작업 지시

### B. 기존 LLM Wiki / 볼트에서 넘어오기 *(마이그레이션 3단계)*
1. **원천 이관**: 기존 `.md` 파일 전체를 `02_SOURCES/_migrated_YYYYMMDD/`에 그대로 복사합니다(AI 수정 차단 구역).
2. **기준 추출**: AI에게 *"`02_SOURCES/_migrated_.../`를 읽고 유효한 기준만 추려 `03_WORKBENCH/_Drafts/`에 초안을 써 줘"*라고 지시합니다.
3. **승인·반영**: 초안을 검토해 승인한 뒤 `01_CANON/<프로젝트명>/01_core-canon.md`에 반영하고 전용 `adr-<프로젝트명>.md`에 첫 기준선(`P-001`)을 기록합니다.

> **빈 폴더에서 4개 파일(`Level 1`)이나 마크다운 뼈대만 1분 만에 한국어로 생성하고 싶다면?**  
> **[BOOTSTRAP.ko.md](./BOOTSTRAP.ko.md)** *(영문판: [BOOTSTRAP.md](./BOOTSTRAP.md))* 프롬프트를 복사해 AI에게 붙여넣으세요. *(단, 부트스트랩 프롬프트는 문서 뼈대만 생성하므로 결정론적 사전 차단 훅·0-토큰 감사를 쓰려면 이 저장소의 `.agents/`, `.claude/`, `tools/` 폴더를 함께 복사하세요.)*

> **한국어 헌법·로컬 정책 기초 문구로 교체해 쓰고 싶다면? (`templates/ko/` · 영문 `v2.1`/`v1.1` 1:1 대응)**  
> 아래 4개 파일을 지정 위치에 복사해 덮어쓴 뒤 사용하세요 *(내부 상대 링크는 대상 위치에 복사한 뒤 정상 동작합니다)*:  
> [AGENTS.md](./templates/ko/AGENTS.md) → 루트 `AGENTS.md` · [CONSTITUTION.md](./templates/ko/CONSTITUTION.md) → `_Constitution/Global/CONSTITUTION.md` · [OPERATIONS.md](./templates/ko/OPERATIONS.md) → `_Constitution/Global/OPERATIONS.md` · [LOCAL_POLICY.md](./templates/ko/LOCAL_POLICY.md) → `_Constitution/LOCAL_POLICY.md`

---

## 4. 나중에 폴더 이름을 바꾸고 싶다면?

헌법 원전(`_Constitution/Global/`)에는 구체적 폴더명이 하드코딩되어 있지 않습니다.  
예를 들어 `01_CANON/`을 `01_세계관/`이나 `01_SPECS/`로 바꾸고 싶다면:
1. 폴더 이름을 변경합니다.
2. [_Constitution/LOCAL_POLICY.md](./_Constitution/LOCAL_POLICY.md) 1장 **바인딩 슬롯 표**와 루트 [AGENTS.md](./AGENTS.md) 1절의 경로만 함께 고칩니다.
3. [00_HOME/adr-vault-system.md](./00_HOME/adr-vault-system.md)에 변경 이유를 3줄로 남깁니다.

---

## 5. 라이선스 및 동반 도서

- **저장소 라이선스**: 본 스타터 저장소(템플릿·폴더 골격·PowerShell 스크립트)는 [MIT License](./LICENSE)로 공개됩니다.
- **동반 단행본** *(All Rights Reserved — MIT 라이선스는 본 저장소에만 적용되며 단행본 본문에는 적용되지 않습니다. 3권 부록 C에서 본 오픈 스타터를 안내합니다)*:
  - [***Building a Living Canon: From Scattered Notes to Finished Work with AI***](https://www.amazon.com/dp/B0HV47C2Y7) (YL Khim, 2026) · 영문 Kindle *(무료 프로모션: 2026-12-08 ~ 12-10 PST / 한국시간 12-08 17:00 ~ 12-11 16:59)*
  - ***Judgment Computing — What Computers Execute After AI*** (YL Khim, 2026) · [공개 개념 선언문](https://github.com/kocean-dev/judgment-computing)
  - ***The Delta of Thought: Thoughts Fade, Changes Remain*** (YL Khim, 2026)
