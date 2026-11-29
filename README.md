# development-environment-macOs

새 Mac을 개발·AI 에이전트 작업용으로 세팅하는 스크립트. 2026-11에 실제 쓰는 환경 기준으로 다시 썼다
(2022년판의 VS Code·iTerm2·React Native·Node 12 설정은 지웠다).

## 실행

App Store에 먼저 로그인한 뒤:

```bash
git clone https://github.com/sizplay/development-environment-macOs.git ~/dev/development-environment-macOs
cd ~/dev/development-environment-macOs
bash install.sh --dry-run    # 무엇을 할지 먼저 본다
bash install.sh              # 설치. 다시 돌려도 안전하다
bash agents/install.sh       # AI 에이전트와 전역 CLI
```

`bash install.sh --no-apps`는 앱(cask·App Store) 없이 CLI 도구만 깐다.

## 무엇이 있나

| 경로 | 하는 일 |
|---|---|
| `install.sh` | Xcode CLT 확인 → Homebrew → `Brewfile` → Oh My Zsh·플러그인·Powerlevel10k → `~/.zshrc` → git 전역 설정 → Node 24(fnm) |
| `Brewfile` | CLI 도구, 글꼴, 앱. 계속 쓰는지 확인 못 한 것은 맨 아래 "선택"에 주석으로 뒀다 |
| `zsh/.zshrc` | 셸 설정 — 별칭, 함수, fzf, zoxide, 에이전트 단축어 |
| `zsh/.zshrc.local.example` | 비밀값용 `~/.zshrc.local`의 예시 |
| `git/aliases.sh` | git 전역 별칭과 기본값 (`~/.gitconfig`를 덮어쓰지 않고 항목만 넣는다) |
| `agents/install.sh` | Claude Code, Codex, Gemini CLI 등 npm·pipx·uv 전역 도구 |

## 규칙

- **이 저장소는 공개다. 비밀값을 넣지 않는다.** API 키·OAuth secret은 `~/.zshrc.local`에 두고, `zsh/.zshrc`는 맨 끝에서 그 파일을 읽는다.
- `~/.zshrc`를 바꿨으면 여기 `zsh/.zshrc`에도 반영한다. 기기마다 다른 값(절대 경로, 특정 Node 버전 경로)은 넣지 않는다.
- Node 버전 관리자는 fnm 하나만 쓴다. nvm·asdf를 다시 깔지 않는다.
- `install.sh`는 기존 `~/.zshrc`를 `~/.zshrc.backup.<시각>`으로 백업한 뒤 덮어쓰고, `~/.zshrc.local`은 있으면 건드리지 않는다.
- 영상·자막 도구(ffmpeg-full, venv 5개 등)는 여기서 깔지 않는다. `sizplay/personal`의 `youtube_projects/scripts/bootstrap_machine.sh`가 맡고, 필요한 PATH 블록도 그 스크립트가 `~/.zshrc`에 덧붙인다. 그래서 `install.sh`를 다시 돌려 `~/.zshrc`를 덮어썼다면 그 스크립트도 다시 돌린다.

## git에 없는 것 — 손으로 옮긴다

- **비밀값**: `~/.zshrc.local`, `~/.ssh`, `~/.netrc`, 각 프로젝트의 `.env`
- **에이전트 설정**: `~/.claude`(CLAUDE.md, settings, agents, skills, memory), `~/.codex`·`~/.gemini`의 설정 파일
- **로그인**: `gh auth login`, `vercel login`, `supabase login`, `gcloud auth login`, 각 에이전트 CLI
- **앱 설정**: Alfred 환경설정·워크플로와 라이선스, Magnet
- **brew에 없는 앱**: Orca, ego lite, CuaDriver, Edits — 각자 공식 사이트에서 받는다. `Brewfile` 아래쪽 주석에 목록이 있다
- **`p10k configure`**: 프롬프트 모양은 새 기기에서 다시 고른다 (`~/.p10k.zsh`는 저장소에 없다)

## 함정

- **`cask "orca"`는 쓰지 않는다.** 이름만 같은 다른 프로그램(plotly 차트 도구)이다.
- `brew bundle`의 `mas` 항목은 App Store에 로그인돼 있지 않으면 실패한다.
- `agent-reach`는 PyPI가 아니라 GitHub 릴리스 zip에서 깐다. `agents/install.sh`에 버전이 고정돼 있어 올릴 때 태그를 바꿔야 한다.
- 새로 깐 `twitter-cli`와 `agent-reach`에는 로컬 패치가 없다. 필요하면 다시 적용한다.
