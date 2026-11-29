# Add deno completions to search path
if [[ ":$FPATH:" != *":$HOME/completions:"* ]]; then export FPATH="$HOME/completions:$FPATH"; fi

# Enable Powerlevel10k instant prompt.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Theme
ZSH_THEME="powerlevel10k/powerlevel10k"

# Plugins
plugins=(
    git
    zsh-autosuggestions
    zsh-syntax-highlighting
    web-search
    jsontools
    macos
    copypath
    copyfile
    copybuffer
    dirhistory
    history
)

source $ZSH/oh-my-zsh.sh

# ============================================================
# History Settings
# ============================================================
HISTSIZE=50000
SAVEHIST=50000
HISTFILE=~/.zsh_history
setopt EXTENDED_HISTORY          # 타임스탬프 저장
setopt HIST_EXPIRE_DUPS_FIRST    # 중복 먼저 삭제
setopt HIST_IGNORE_DUPS          # 연속 중복 무시
setopt HIST_IGNORE_ALL_DUPS      # 모든 중복 제거
setopt HIST_FIND_NO_DUPS         # 검색 시 중복 무시
setopt HIST_SAVE_NO_DUPS         # 저장 시 중복 제거
setopt SHARE_HISTORY             # 세션 간 히스토리 공유

# ============================================================
# PATH Settings
# ============================================================
export PATH="/opt/homebrew/bin:$PATH"
export PATH="$HOME/.deno/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="/opt/homebrew/share/google-cloud-sdk/bin:$PATH"

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# ============================================================
# fnm (Fast Node Manager)
# ============================================================
command -v fnm >/dev/null && eval "$(fnm env --use-on-cd)"

# ============================================================
# Basic Aliases
# ============================================================
alias ll="ls -la"
alias la="ls -la"
alias l="ls -l"
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."

# Git
alias gs="git status"
alias ga="git add"
alias gc="git commit"
alias gp="git push"
alias gl="git log --oneline -15"
alias gd="git diff"
alias gb="git branch"
alias gco="git checkout"
alias gpl="git pull"
alias gst="git stash"
alias gstp="git stash pop"
alias lg="lazygit"

# ============================================================
# Development Aliases
# ============================================================
# pnpm
alias pn="pnpm"
alias pnd="pnpm dev"
alias pnb="pnpm build"
alias pnt="pnpm test"
alias pni="pnpm install"
alias pnr="pnpm run"

# Claude
alias cc="claude"
alias ccr="claude --resume"
alias ccw="claude --worktree"
alias ccd="claude --dangerously-skip-permissions"
alias ccdw="claude --dangerously-skip-permissions --worktree"
alias ccm="claude --model"

# Docker
alias dk="docker"
alias dkc="docker-compose"
alias dkps="docker ps"
alias dkst="docker stop"

# Quick edit
alias zshrc="code ~/.zshrc"
alias reload="source ~/.zshrc && echo 'zshrc reloaded!'"

# ============================================================
# Useful Functions
# ============================================================

# 디렉토리 생성 + 이동
mkcd() {
  mkdir -p "$1" && cd "$1"
}

# 압축 해제 통합
extract() {
  if [ -f "$1" ]; then
    case "$1" in
      *.tar.bz2)   tar xjf "$1"    ;;
      *.tar.gz)    tar xzf "$1"    ;;
      *.bz2)       bunzip2 "$1"    ;;
      *.rar)       unrar x "$1"    ;;
      *.gz)        gunzip "$1"     ;;
      *.tar)       tar xf "$1"     ;;
      *.tbz2)      tar xjf "$1"    ;;
      *.tgz)       tar xzf "$1"    ;;
      *.zip)       unzip "$1"      ;;
      *.Z)         uncompress "$1" ;;
      *.7z)        7z x "$1"       ;;
      *)           echo "'$1' cannot be extracted" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}

# 포트 사용 중인 프로세스 확인/종료
port() {
  if [ -z "$1" ]; then
    echo "Usage: port <port_number> [kill]"
    return 1
  fi
  if [ "$2" = "kill" ]; then
    lsof -ti:$1 | xargs kill -9 2>/dev/null && echo "Killed process on port $1" || echo "No process on port $1"
  else
    lsof -i:$1
  fi
}

# 디렉토리 크기 확인
dsize() {
  du -sh "${1:-.}"/* 2>/dev/null | sort -h
}

# 빠른 파일 찾기
ff() {
  find . -name "*$1*" 2>/dev/null
}

# Git 브랜치 정리 (merged 브랜치 삭제)
git-clean() {
  git branch --merged | grep -v '\*\|main\|master\|develop' | xargs -n 1 git branch -d
}

# ============================================================
# FZF Configuration
# ============================================================
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
source <(fzf --zsh) 2>/dev/null

export FZF_DEFAULT_OPTS='
  --height 40%
  --layout=reverse
  --border
  --info=inline
  --preview-window=right:50%:wrap
'
export FZF_CTRL_R_OPTS='--sort --exact'

# ============================================================
# Zoxide (z 대체, 더 빠름)
# ============================================================
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"
alias cd="z"

# ============================================================
# Other Settings
# ============================================================

# Deno
[ -f "$HOME/.deno/env" ] && . "$HOME/.deno/env"
autoload -Uz compinit

# Google Cloud SDK
if [ -f '/opt/homebrew/share/google-cloud-sdk/path.zsh.inc' ]; then
  . '/opt/homebrew/share/google-cloud-sdk/path.zsh.inc'
fi
export CLOUDSDK_PYTHON=$(which python3)

# Powerlevel10k
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Rust/Cargo
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# bun
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# ============================================================
# Vault 빠른 캡처 시스템
# ============================================================
export VAULT_PATH="$HOME/vault"
v() { bash "$VAULT_PATH/_system/quick-capture.sh" "$@"; }
alias vc="cd $HOME/vault && claude"
alias vg="rg --type md -i"
alias cxy='codex --dangerously-bypass-approvals-and-sandbox'
alias gxy='grok --permission-mode bypassPermissions'
alias cay='cursor-agent --yolo'
alias agyd='agy --dangerously-skip-permissions'
vt() {
  local date=$(date +%Y-%m-%d)
  echo "📋 $date 기록:"
  echo ""
  [ -f "$VAULT_PATH/01-daily/$(date +%Y)/$(date +%m)/$date.md" ] && echo "✅ 일일 저널" || echo "❌ 일일 저널 없음"
  [ -f "$VAULT_PATH/00-inbox/$date-memo.md" ] && echo "📝 메모 있음" || true
  [ -f "$VAULT_PATH/00-inbox/$date-telegram.md" ] && echo "💬 텔레그램 캡처 있음" || true
  ls "$VAULT_PATH/02-career/meetings/$date"* 2>/dev/null | while read f; do echo "🤝 $(basename $f)"; done
  ls "$VAULT_PATH/02-career/dev-logs/$date"* 2>/dev/null | while read f; do echo "💻 $(basename $f)"; done
}


# pip 명령 활성화 (Homebrew python은 pip3만 제공)
alias pip="python3 -m pip"

# ffmpeg-full PATH·ffmpeg@7 라이브러리 경로·PERSONAL_DATA 는 여기 두지 않는다.
# sizplay/personal 의 youtube_projects/scripts/bootstrap_machine.sh 가 표식 블록으로 덧붙인다.

# agent-reach Twitter/X auth
[ -f "$HOME/.agent-reach/twitter.env" ] && source "$HOME/.agent-reach/twitter.env"


# >>> grok installer >>>
export PATH="$HOME/.grok/bin:$PATH"
fpath=(~/.grok/completions/zsh $fpath)
autoload -Uz compinit && compinit -C
# <<< grok installer <<<


# 비밀값·이 기기에만 맞는 설정은 git에 올리지 않는 ~/.zshrc.local 에 둔다 (zsh/.zshrc.local.example 참고).
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
