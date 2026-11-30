#!/usr/bin/env bash
# AI 코딩 에이전트와 전역 CLI 도구. 다시 돌려도 안전하다(있는 건 건너뛰거나 최신으로 맞춘다).
#   bash agents/install.sh            # 설치
#   bash agents/install.sh --dry-run  # 무엇을 할지만 출력
set -uo pipefail
DRY=0; [ "${1:-}" = "--dry-run" ] && DRY=1
run() { echo "  → $*"; [ "$DRY" = 1 ] || "$@" || echo "  ! 실패: $*"; }
have() { command -v "$1" >/dev/null 2>&1; }

echo "== Claude Code"
if have claude; then echo "  ✓ 있음"; else
  echo "  → curl -fsSL https://claude.ai/install.sh | bash"
  [ "$DRY" = 1 ] || curl -fsSL https://claude.ai/install.sh | bash || echo "  ! 실패"
fi

echo "== npm 전역 도구"
if have npm; then
  for pkg in @openai/codex @google/gemini-cli @higgsfield/cli @astryxdesign/cli agent-browser agent-desktop firecrawl-cli ticktick-cli vercel; do
    if npm ls -g --depth=0 "$pkg" >/dev/null 2>&1; then echo "  ✓ $pkg"; else run npm install -g "$pkg"; fi
  done
else echo "  ! npm 없음 — 먼저 install.sh 로 Node 를 깐다"; fi

echo "== pipx 도구"
if have pipx; then
  for pkg in datasette linkedin-scraper-mcp "scrapling[fetchers]" twitter-cli; do
    name="${pkg%%[*}"
    if pipx list --short 2>/dev/null | grep -q "^$name "; then echo "  ✓ $name"; else run pipx install "$pkg"; fi
  done
else echo "  ! pipx 없음"; fi

echo "== uv 도구"
if have uv; then
  uv tool list 2>/dev/null | grep -q '^graphifyy ' && echo "  ✓ graphifyy" || run uv tool install graphifyy
  # agent-reach 는 PyPI 가 아니라 GitHub 릴리스에서 깐다. 새 버전은 릴리스 페이지에서 태그를 확인한다.
  uv tool list 2>/dev/null | grep -q '^agent-reach ' && echo "  ✓ agent-reach" || run uv tool install "https://github.com/Panniantong/Agent-Reach/archive/refs/tags/v1.6.1.zip"
else echo "  ! uv 없음"; fi

cat <<'NOTE'

== 손으로 하는 것
- 각 CLI 로그인: claude, codex, gemini, gh auth login, vercel login, supabase login, gcloud auth login
- 이 스크립트가 다루지 않는 도구(각자 설치 프로그램 사용): cursor-agent, grok, hermes, trail, graft
- 앱과 함께 오는 CLI: ego-browser(ego lite), cua-driver(CuaDriver), aside(Aside), orca(Orca)
- 로컬 패치 재적용: twitter-cli(search 404), agent-reach(CDP 포트 9223) — 새로 깔면 원래대로 돌아간다
NOTE
