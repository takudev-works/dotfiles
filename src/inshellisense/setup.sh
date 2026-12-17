#!/bin/bash

set -euo pipefail

THIS_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$THIS_DIR/../../utils.sh"

link_files "$THIS_DIR" "$HOME/.config/inshellisense" rc.toml

log "inshellisense の zsh 用のファイルを作ります"
# is を直接呼ばないのは、init.sh は bash で動き、mise activate が通す PATH が無いため
mise --cd "$HOME" exec -- is init zsh >/dev/null
