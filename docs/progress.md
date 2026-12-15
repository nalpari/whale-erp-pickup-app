# 진행 현황 — 계획 대비 분석

계획: 명세 보관소 「WHALE ERP PICKUP」. 화면 퍼블리싱: `nalpari/whale-erp-pickup-app-pub`.

상태: ✅ 완료 · 🟡 일부 · ❌ 안 함 · ⏸ 보류

## 1. 기본 설정 (직원 앱 `whale-erp-staff-mobile-app`과 같은 틀, 2026-12-15)

| 항목 | 지금 값 | 상태 · 할 일 |
| --- | --- | --- |
| 앱 형태 | 정하지 않음 (PRD 위험 「앱 형태」 — 설치형 앱 / 웹뷰 껍데기) | ⏸ 정해지면 이 저장소의 구조를 그에 맞춘다 |
| 번들 ID / 패키지명 | `kr.co.whaleerp.pickup` (로컬에서만 사용, 임시) | ⏸ Apple · Firebase · Play 에 등록하기 전에 확정한다 |
| 앱 이름 | 「웨일ERP 픽업」 (임시) | ⏸ 확정 필요 |
| 기기 범위 | 휴대전화 전용(`TARGETED_DEVICE_FAMILY = "1"`) · 세로 고정 | ✅ 직원 앱과 같다 |
| 최소 OS | iOS 15.4 이상 · Android 7(API 24) 이상(`minSdk = 24` 못박음) | ✅ 직원 앱과 같다. 앱 형태가 정해지면 다시 본다 |
| 릴리즈 서명 | `android/key.properties`가 있으면 그 키, 없으면 debug 키 + 경고(`warnDebugSignedRelease`) | 🟡 실제 업로드 키와 보관자는 정하지 않았다. iOS 서명은 회사 Apple 계정이 생긴 뒤 |
| 정적 분석 | `flutter_lints` + `analysis_options.yaml`(build · android · ios 제외) | ✅ |
| PR 리뷰 | `.github/workflows/pr-agent.yml`(pr-agent 한국어 리뷰 → Buzz) | 🟡 저장소 시크릿 `OPENROUTER_KEY` · `BUZZ_PRIVATE_KEY`를 넣어야 돈다 |
| 커밋 훅 | `.githooks/pre-commit`(앱 코드 커밋에 이 문서 갱신 강제) | ✅ 클론마다 `git config core.hooksPath .githooks` |
| 아이콘 · 스플래시 | Flutter 기본 | ❌ 시안이 나오면 넣는다 |

## 2. 다음에 할 일

1. 앱 형태(설치형 / 웹뷰) 결정을 기다린다 — 정해지면 그에 맞춘 구조와 계획을 이 문서에 적는다
2. 번들 ID · 앱 이름 확정 (외부 등록 전)
3. 저장소 시크릿(`OPENROUTER_KEY` · `BUZZ_PRIVATE_KEY`) 등록 — pr-agent 리뷰가 돌게
4. 아이콘 · 스플래시 시안

## 분석 기록

커밋마다 한 줄씩 추가한다. 형식: `날짜 · 분석 시점 HEAD · 바뀐 점 요약`

- 2026-12-15 · (첫 커밋) · `flutter create`(org `kr.co.whaleerp`, Android · iOS)로 시작하고 직원 앱의 기본 설정(서명 · 최소 OS · 휴대전화 전용 · 세로 고정 · lint · .gitignore · pre-commit · pr-agent)을 옮김. 앱 코드는 빈 화면 하나
