# Competitor Report Skill for Claude Code

Claude Code에서 **"경쟁사 분석 보고서 만들어줘"** 한마디면, AI 팀이 6단계에 걸쳐 전문 보고서를 만들어주는 스킬입니다.

---

## 어떻게 동작하나요?

스킬을 설치하면 Claude Code가 아래 6단계 파이프라인을 자동으로 실행합니다.  
**각 단계마다 중간 결과를 보여주고, 승인 후 다음 단계로 넘어갑니다.**

```
[Stage 0] 요구사항 접수        →  PM이 분석 대상, 경쟁사, 목적 등을 질문
    ↓ (사용자 승인)
[Stage 1] 데이터 정제 + 리서치  →  원시 데이터 정제 & 경쟁사 웹 리서치 (병렬)
    ↓ (사용자 승인)
[Stage 2] 경쟁 분석            →  기능 비교, SWOT, 포지셔닝, 가격 분석
    ↓ (사용자 승인)
[Stage 3] 시각화 + 보고서 작성  →  차트/테이블 디자인 → 최종 보고서 문서화
    ↓ (사용자 승인)
[Stage 4] 엑셀 출력            →  분석 데이터를 시트별로 정리한 엑셀 파일
    ↓
[Stage 5] 최종 전달            →  보고서 + 엑셀 + 핵심 요약 패키지
```

## 최종 산출물

| 산출물 | 형식 |
|--------|------|
| 경쟁사 분석 보고서 | Google Docs / Markdown / DOCX 중 선택 |
| 데이터 엑셀 | Google Sheets / XLSX 중 선택 |
| 핵심 인사이트 요약 | 채팅으로 바로 전달 |

---

## 설치 방법

### 필수 조건

시작하기 전에 아래가 준비되어 있어야 합니다:

- [x] **Claude Code** 설치됨 (`~/.claude/` 폴더가 존재)
- [x] **Web Search가 가능한 MCP** 설정됨 (경쟁사 리서치에 필요)

> Google Docs/Sheets 형식으로 출력하려면 해당 MCP도 필요합니다.  
> Markdown/로컬 파일 출력만 쓸 거라면 없어도 됩니다.

### Step 1. 이 레포 클론

```bash
git clone https://github.com/junghwaYang/competitor-report-skill.git
```

### Step 2. 설치 스크립트 실행

```bash
cd competitor-report-skill
bash install.sh
```

이 스크립트가 하는 일:
- `skills/competitor-report/` → `~/.claude/skills/competitor-report/` 복사
- `skills/xlsx/` → `~/.claude/skills/xlsx/` 복사
- `skills/docx/` → `~/.claude/skills/docx/` 복사

> 이미 같은 이름의 스킬이 있으면 덮어쓸지 물어봅니다.

### Step 3. Claude Code 재시작

터미널에서 Claude Code를 종료했다가 다시 실행합니다.

```bash
claude
```

### Step 4. 사용하기

```
경쟁사 분석 보고서 만들어줘
```

이게 끝입니다!

---

## 사용 예시

### 기본 사용 (전체 파이프라인)

```
"Notion의 경쟁사 분석 보고서 만들어줘"
```
→ PM이 경쟁사 목록, 분석 목적, 보고서 형식 등을 질문한 뒤 전체 파이프라인 실행

### 데이터가 있을 때

```
"이 데이터(./data/competitors.csv)로 경쟁사 분석 보고서 만들어줘"
```
→ 데이터 정제 단계부터 바로 시작

### 빠르게

```
"Figma 경쟁사 분석 빠르게 해줘"
```
→ 검수 게이트 최소화, 자동으로 쭉 진행

### 리서치만

```
"Slack의 경쟁사 리서치만 해줘"
```
→ Stage 1(리서치)만 실행하고 결과 전달

---

## 수동 설치 (설치 스크립트 없이)

스크립트 대신 직접 복사해도 됩니다:

```bash
cp -r skills/competitor-report ~/.claude/skills/
cp -r skills/xlsx ~/.claude/skills/
cp -r skills/docx ~/.claude/skills/
```

그리고 Claude Code를 재시작하면 됩니다.

---

## 포함된 스킬

이 번들에는 3개의 스킬이 포함되어 있습니다:

| 스킬 | 역할 | 설명 |
|------|------|------|
| `competitor-report` | 메인 파이프라인 | 6단계 경쟁사 분석 보고서 오케스트레이션 |
| `xlsx` | 엑셀 출력 | 스프레드시트 생성, 수식, 서식 지원 |
| `docx` | Word 출력 | DOCX 문서 생성, 서식, 템플릿 지원 |

---

## 파일 구조

```
competitor-report-skill/
├── README.md                        ← 지금 읽고 있는 파일
├── install.sh                       ← 설치 스크립트
└── skills/
    ├── competitor-report/
    │   └── SKILL.md                 ← 파이프라인 정의
    ├── xlsx/
    │   ├── SKILL.md                 ← 엑셀 스킬 정의
    │   └── recalc.py                ← 수식 재계산 스크립트
    └── docx/
        ├── SKILL.md                 ← Word 스킬 정의
        ├── docx-js.md               ← docx-js 라이브러리 레퍼런스
        ├── ooxml.md                 ← OOXML 스펙 레퍼런스
        ├── ooxml/                   ← XML 스키마 + 유틸 스크립트
        └── scripts/                 ← 문서 생성 Python 스크립트
```

---

## 자주 묻는 질문

### Q. 설치 후 스킬이 인식 안 돼요
Claude Code를 완전히 종료하고 다시 시작해주세요. `~/.claude/skills/competitor-report/SKILL.md` 파일이 존재하는지 확인해주세요.

### Q. Google Docs로 출력하고 싶은데 안 돼요
Google Docs MCP 서버가 설정되어 있어야 합니다. `~/.claude/mcp.json` 또는 프로젝트의 `.mcp.json`에 Google Docs MCP가 등록되어 있는지 확인해주세요.

### Q. 경쟁사를 자동으로 찾아주나요?
네. Stage 0에서 "자동으로 경쟁사 탐색해주세요" 옵션을 선택하면, Stage 1에서 웹 리서치를 통해 경쟁사를 자동으로 찾아줍니다.

### Q. 영어로도 되나요?
스킬 자체는 한국어로 작성되어 있지만, Claude에게 영어로 요청하면 영어로 보고서를 생성합니다.

### Q. 기존에 xlsx/docx 스킬이 이미 있는데요?
설치 스크립트가 덮어쓸지 물어봅니다. 기존 스킬을 유지하려면 `competitor-report`만 수동으로 복사하세요:
```bash
cp -r skills/competitor-report ~/.claude/skills/
```

---

## License

For personal and team use.
