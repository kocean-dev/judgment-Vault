# Home — `judgment-vault` 나침반 & 현황 대시보드

> **역할**: 이 볼트의 최종 목표(North Star), 제외 범위, 활성 프로젝트 목록, 다음 1순위 행동을 한눈에 보는 단일 진입점입니다.  
> **운영 규범**: [AGENTS.md](../AGENTS.md) · [_Constitution/LOCAL_POLICY.md](../_Constitution/LOCAL_POLICY.md)

---

## 1. North Star (5줄 목표 선언 — 처음 시작할 때 여기를 채우세요)

- **핵심 프로젝트 / 주제**: *(예: 장편 소설 세계관 및 초고 / 1인 앱 설계 및 개발 / 독립 연구 보고서)*
- **최종 목표 (What)**: *(이 볼트를 통해 실제로 꺼내고 싶은 결과물 1줄)*
- **제외 범위 (Non-Goals)**: *(지금은 의도적으로 하지 않을 것 — 과설계·무한 유예 방지)*
- **1차 출하 목표일 (Ship Date)**: `YYYY-MM-DD` *(초안·시제품·1장 등 첫 현실 산출물 기준일)*
- **현재 단계 & 다음 1순위**: `v1.1 5폴더 캡슐화 완료` → `02_SOURCES/에 자료 투입 후 첫 초안 작성`

---

## 2. 볼트 지도 (바로가기)

| 구역 | 파일 / 폴더 | 역할 | AI 권한 |
| :--- | :--- | :--- | :--- |
| **쉬운 해설** | [plain-notes.md](./plain-notes.md) | 복잡한 결정을 일상 비유로 풀어 적는 큰 그림 복귀 노트 | ✏️ 2단계 갱신 |
| **시스템 ADR** | [adr-vault-system.md](./adr-vault-system.md) | 볼트 구조·헌법·검증기 변경 원장 (`S-001~`) | 📜 역순 누적 |
| **1등급 정본** | [00_CANON_INDEX.md](../01_CANON/00_CANON_INDEX.md) | 프로젝트별 정본 + 전용 `adr-*.md` 캡슐화 (`01_CANON/<프로젝트>/`) | 🛡️ 승인+ADR 필수 |
| **2·3a 원천** | [02_SOURCES/README.md](../02_SOURCES/README.md) | 참고 자료·원본 데이터·인간 날것의 메모 | 🔒 AI Read-Only |
| **3b 작업대** | [03_WORKBENCH/_Drafts/README.md](../03_WORKBENCH/_Drafts/README.md) | AI 초안 · 산출물(`Outputs/`) · `DRIFT_LOG.md` | ✏️ 자유 쓰기 |
| **동결 보관** | [99_ARCHIVE/README.md](../99_ARCHIVE/README.md) | 완료·폐기·동결 아카이브 (종료 프로젝트 통째 이동) | 🔒 Read-Only |

---

> **최근 변경 이력 (`Delta`)** *(상세: `00_HOME/adr-vault-system.md`)*
> - `2026-11-30` (`S-003`): 안 B 적용 완료 — 최상위 5폴더 축소, `00_HOME/adr-vault-system.md` 이관, `01_CANON/sample-project/` 정본+ADR 캡슐화 완료
> - `2026-11-29` (`S-001 ~ S-002`): `judgment-vault` v1.0 표준 3단 권한 골격 구축 및 보호 구역 Diff 가드 우선 보류 확정
