#!/usr/bin/env bash
# 새 Mac 기본 세팅. 다시 돌려도 안전하다 — 있는 건 건너뛰고, 덮어쓰기 전에 백업한다.
#   bash install.sh             # 전부
#   bash install.sh --dry-run   # 무엇을 할지만 출력
#   bash install.sh --no-apps   # Brewfile 의 cask·mas(앱) 없이 CLI 도구만
# 전제: Apple Silicon Mac. App Store 앱까지 깔려면 먼저 App Store 에 로그인.
set -uo pipefail
HERE="$(CDPATH= cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DRY=0; APPS=1
for a in "$@"; do
  case "$a" in
    --dry-run) DRY=1 ;;
    --no-apps) APPS=0 ;;
    -h|--help) sed -n 2,6p "$0"; exit 0 ;;
    *) echo "알 수 없는 옵션: $a"; exit 2 ;;
  esac
done
step() { printf '\n\033[1m== %s\033[0m\n' "$*"; }
ok()   { printf '  \033[32m✓\033[0m %s\n' "$*"; }
run()  { echo "  → $*"; [ "$DRY" = 1 ] || "$@" || { echo "  ! 실패: $*"; return 1; }; }
have() { command -v "$1" >/dev/null 2>&1; }

step "Xcode Command Line Tools"
if xcode-select -p >/dev/null 2>&1; then ok "있음"; else
  run xcode-select --install
  echo "  설치 창을 끝낸 뒤 다시 실행한다."; [ "$DRY" = 1 ] || exit 1
fi

step "Homebrew"
if have brew || [ -x /opt/homebrew/bin/brew ]; then ok "있음"; else
  echo "  → Homebrew 설치 스크립트 실행"
  [ "$DRY" = 1 ] || /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
[ -x /opt/homebrew/bin/brew ] && eval "$(/opt/homebrew/bin/brew shellenv)"
if grep -qs 'brew shellenv' "$HOME/.zprofile"; then ok "~/.zprofile 에 brew shellenv 있음"; else
  echo "  → ~/.zprofile 에 brew shellenv 추가"
  [ "$DRY" = 1 ] || echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> "$HOME/.zprofile"
fi

step "Brewfile"
if [ "$APPS" = 1 ]; then run brew bundle --file="$HERE/Brewfile"
else
  echo "  → 앱(cask·mas) 없이 설치"
  [ "$DRY" = 1 ] || grep -v -E '^(cask|mas) ' "$HERE/Brewfile" | grep -v 'font-' | brew bundle --file=-
fi

step "Oh My Zsh · 플러그인 · Powerlevel10k"
ZSH_DIR="$HOME/.oh-my-zsh"; CUSTOM="$ZSH_DIR/custom"
if [ -d "$ZSH_DIR" ]; then ok "Oh My Zsh 있음"; else
  echo "  → Oh My Zsh 설치 (~/.zshrc 는 건드리지 않게)"
  [ "$DRY" = 1 ] || RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi
clone() {  # url dest
  if [ -d "$2" ]; then ok "$(basename "$2")"; else run git clone --depth=1 "$1" "$2"; fi
}
clone https://github.com/zsh-users/zsh-autosuggestions "$CUSTOM/plugins/zsh-autosuggestions"
clone https://github.com/zsh-users/zsh-syntax-highlighting "$CUSTOM/plugins/zsh-syntax-highlighting"
clone https://github.com/romkatv/powerlevel10k "$CUSTOM/themes/powerlevel10k"

step "~/.zshrc"
if [ -f "$HOME/.zshrc" ] && cmp -s "$HERE/zsh/.zshrc" "$HOME/.zshrc"; then ok "이미 같음"
else
  if [ -f "$HOME/.zshrc" ]; then run cp "$HOME/.zshrc" "$HOME/.zshrc.backup.$(date +%Y%m%d%H%M%S)"; fi
  run cp "$HERE/zsh/.zshrc" "$HOME/.zshrc"
fi
if [ -f "$HOME/.zshrc.local" ]; then ok "~/.zshrc.local 있음 (건드리지 않음)"
else run cp "$HERE/zsh/.zshrc.local.example" "$HOME/.zshrc.local"; fi

step "git 전역 설정"
run bash "$HERE/git/aliases.sh"
git config --global user.name >/dev/null 2>&1 && ok "user.name 설정됨" || echo "  ! git config --global user.name / user.email 을 직접 설정한다"

step "Node (fnm)"
if have fnm; then
  [ "$DRY" = 1 ] || eval "$(fnm env)"
  if fnm list 2>/dev/null | grep -q 'v24'; then ok "Node 24 있음"; else run fnm install 24 && run fnm default 24; fi
else echo "  ! fnm 없음 — Brewfile 단계 확인"; fi

cat <<'NOTE'

== 다음에 할 것
1. 새 터미널을 열고 `p10k configure` 로 프롬프트를 고른다 (글꼴: MesloLGS NF).
2. AI 에이전트·전역 CLI:  bash agents/install.sh
3. 영상·자막 도구:        sizplay/personal 을 ~/dev/personal 에 clone 한 뒤
                          bash youtube_projects/scripts/bootstrap_machine.sh
4. 손으로 옮기는 것은 README.md 의 "git 에 없는 것" 참고.
NOTE
