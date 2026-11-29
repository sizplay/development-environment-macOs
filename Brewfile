# frozen_string_literal: true
# 2026-11 기준으로 실제 쓰는 것만 적었다. 설치: brew bundle --file=./Brewfile
# 영상·자막 도구(ffmpeg-full, ffmpeg@7, yt-dlp, auto-editor, tesseract)는 여기 없다 —
# sizplay/personal 의 youtube_projects/scripts/bootstrap_machine.sh 가 설치한다.

# --- 셸·기본 도구 ---
brew "coreutils"
brew "curl"
brew "git"
brew "git-lfs"
brew "git-filter-repo"
brew "gh"
brew "fzf"
brew "zoxide"
brew "ripgrep"
brew "bat"
brew "lsd"
brew "jq"
brew "tmux"
brew "lazygit"
brew "yazi"
brew "glow"
brew "mas"

# --- 언어·런타임 ---
brew "fnm"        # Node 버전 관리자는 fnm 하나만 쓴다 (nvm·asdf 는 뺐다)
brew "pnpm"
brew "uv"         # Python venv·도구 설치
brew "pipx"
brew "go"

# --- 서비스·문서 도구 ---
brew "supabase"   # 버전은 resume-builder CI 와 맞출 것
brew "libpq"      # psql
brew "rclone"     # Cloudflare R2 백업
brew "pandoc"
brew "poppler"

# --- 글꼴 (셸 프롬프트·터미널용) ---
cask "font-meslo-lg-nerd-font"
cask "font-hack-nerd-font"
cask "font-d2coding"

# --- 앱 ---
cask "google-chrome"
cask "claude"
cask "chatgpt"
cask "aside"
cask "obsidian"
cask "orbstack"       # Docker 대체. docker·docker-compose CLI 도 같이 온다
cask "alfred"         # 라이선스는 직접 입력
cask "bitwarden"
cask "ticktick"
cask "discord"
cask "zoom"
cask "google-drive"
cask "tailscale-app"
cask "gcloud-cli"
cask "codexbar"
cask "capcut"
cask "vrew"
cask "garmin-express"

# --- App Store (먼저 App Store 에 로그인) ---
mas "KakaoTalk", id: 869223134
mas "Magnet", id: 441258766
mas "Amphetamine", id: 937984704
mas "JustFocus", id: 1142151959
mas "Leaf", id: 576338668

# --- brew 에 없어 직접 받는 앱 (2026-11 에 깔려 있던 것) ---
# Orca (com.stablyai.orca) — cask "orca" 는 이름만 같은 다른 프로그램이라 쓰지 않는다
# ego lite (com.citrolabs.ego.lite) — AI 에이전트용 브라우저. ego-browser CLI 가 같이 온다
# CuaDriver (com.trycua.driver) — cua-driver CLI 의 앱
# Edits (com.burbn.basel.mac) — 인스타그램 영상 편집 앱
#
# --- 넣지 않는 것: 필요할 때 해당 사이트가 다시 설치한다 ---
# KollusAgent(강의 영상 재생), IPinside·MaSafeViewer·MDMBroker·Delfino·Veraport(은행·공공 보안 프로그램)
# Google Docs/Sheets/Slides 는 Chrome 에서 "앱으로 설치"한 바로가기다

# --- 선택: 2026-11 에 깔려 있었지만 계속 쓰는지 확인하지 못한 것 ---
# brew "neonctl"
# brew "watchman"
# brew "switchaudio-osx"
# brew "openai-whisper"
# brew "summarize"
# brew "gogcli"
# tap "steipete/tap"; brew "steipete/tap/goplaces"; brew "steipete/tap/wacli"
# cask "displaylink"
# cask "tigervnc"
# cask "nodebox"
# cask "keycastr"
