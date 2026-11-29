#!/usr/bin/env bash
# 전역 git 설정. ~/.gitconfig 를 덮어쓰지 않고 항목만 넣는다(다시 돌려도 같다).
# user.name / user.email 은 넣지 않는다 — 직접 설정한다.
set -euo pipefail
git config --global init.defaultBranch main
git config --global credential.helper osxkeychain
git config --global alias.co checkout
git config --global alias.br branch
git config --global alias.st status
git config --global alias.cm commit
git config --global alias.ad add
git config --global alias.df diff
git config --global alias.pl pull
git config --global alias.ps push
git config --global alias.rb "rebase -i"
git config --global alias.tg "tag -n"
git config --global alias.lg "log --graph --abbrev-commit --decorate --format=format:'%C(cyan)%h%C(reset) - %C(green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(yellow)%d%C(reset)' --all"
command -v git-lfs >/dev/null && git lfs install --skip-repo >/dev/null
echo "git 전역 설정 완료"
