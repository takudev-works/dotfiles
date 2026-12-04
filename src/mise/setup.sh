#!/bin/bash

set -euo pipefail

THIS_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$THIS_DIR/../../utils.sh"

MISE_BIN_DIR="$HOME/.local/bin"
MISE_REPO="jdx/mise"

mise_platform() {
  case "$(uname -m)" in
    arm64) echo "macos-arm64" ;;
    x86_64) echo "macos-x64" ;;
    *)
      log "エラー: $(uname -m) 向けの mise はこの setup.sh では入れられません"
      exit 1
      ;;
  esac
}

installed_mise_version() {
  if [ -x "$MISE_BIN_DIR/mise" ]; then
    "$MISE_BIN_DIR/mise" --version 2>/dev/null | awk '{ print "v" $1 }' || true
  fi
}

install_mise() {
  local tag=$1
  local asset
  asset="mise-${tag}-$(mise_platform).tar.gz"
  local work_dir
  work_dir="$(mktemp -d)"

  log "mise $tag を入れます"
  gh release download "$tag" --repo "$MISE_REPO" --pattern "$asset" --dir "$work_dir"

  # mise.run の install.sh を使わないのは、取った中身を確かめる手段が無いため
  # --repo だけで済ませないのは、jdx/mise のどのワークフローの署名でも通るため
  if ! gh attestation verify "$work_dir/$asset" --repo "$MISE_REPO" \
    --signer-workflow "$MISE_REPO/.github/workflows/release.yml" >/dev/null; then
    log "エラー: $asset の attestation を確かめられませんでした"
    rm -rf "$work_dir"
    exit 1
  fi

  tar -xzf "$work_dir/$asset" -C "$work_dir"
  mkdir -p "$MISE_BIN_DIR"
  install -m 755 "$work_dir/mise/bin/mise" "$MISE_BIN_DIR/mise"
  rm -rf "$work_dir"
}

setup_mise() {
  if ! command -v gh >/dev/null 2>&1; then
    log "エラー: mise の attestation を確かめるための gh が入っていません。先に 'mise run dotfiles homebrew' か init.sh を実行してください"
    exit 1
  fi

  local latest
  latest="$(gh release view --repo "$MISE_REPO" --json tagName --jq .tagName)"
  local current
  current="$(installed_mise_version)"

  # mise self-update を使わないのは、取った中身を gh attestation verify で確かめる手順に揃えるため
  if [ "$current" = "$latest" ]; then
    log "mise $current は入っています"
  else
    install_mise "$latest"
  fi
}

setup_mise
link_files "$THIS_DIR" "$HOME/.config/mise" config.toml
# 今いるディレクトリで入れないのは、まだ信頼していない repo の mise.toml を読んで止まるため
"$MISE_BIN_DIR/mise" --cd "$HOME" install
