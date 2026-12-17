# Homebrew とパッケージ

取得したスクリプトの中身を確かめずに実行する入れ方（`curl ... | bash`）はしない。

## Homebrew 本体

Homebrew が入っていなければ、`src/homebrew/setup.sh` は Homebrew/brew の最新の GitHub Release から `Homebrew.pkg` を取得し、次の 2 つを確かめてから `sudo installer` で入れる。

- `pkgutil --check-signature` で、最初の証明書が Homebrew の Developer ID Installer（Team ID `927JGANW46`）であること
- `spctl --assess --type install` で、Apple の公証（notarization）を通っていること

`Homebrew.pkg` の版は固定せず、入れた後は `brew update` で最新の版に上げる。Intel の Mac ではエラーで処理を止め、手動で入れる。

## Brewfile

- `src/homebrew/Brewfile` は tap・formula・cask の節に分け、formula と cask は用途ごとの見出しで並べる
- 手元のマシンに入っているパッケージは Brewfile に書く。tap にある formula の依存先も書く
- `sha256 :no_check` の cask の一覧は README に置く
- `src/homebrew/setup.sh` は、Brewfile に無いパッケージをアンインストールせず、`brew bundle cleanup` で一覧を出すだけにする
- `brew doctor` が警告を出しても、処理を止めない
- `src/homebrew/setup.sh` は `~/.zprofile` に追記しない。`brew shellenv` の設定は `src/zsh/.zprofile` に書く

## 出どころの確かめ方

- `src/homebrew/brew.env` に `HOMEBREW_VERIFY_ATTESTATIONS=1` を書き、`~/.homebrew/brew.env` にリンクする。Homebrew は `brew` を実行するたびにこのファイルを読み込み、homebrew/core の bottle の attestation を確かめる
- `src/homebrew/setup.sh` の `setup_gh` は、`gh` が無ければ attestation を確かめずに `gh` を入れ、GitHub にログインしていなければ `gh auth login` を実行する
- 第三者の tap は全体を信頼せず、Brewfile で使う formula や cask だけを `trusted:` で信頼する
- `HOMEBREW_ALLOWED_TAPS` は使わない

## MDM モード

- `brew bundle` で formula と cask を入れない
- まだ入っていない formula と cask は、1 つずつ入れるかどうかを聞く。聞く処理は `ask_to_install` にまとめる
- 次の cask は聞かずに飛ばす
  - すでに Homebrew で入れたもの
  - 同じ名前のアプリが `/Applications` か `~/Applications` にあるもの
  - インストーラ（pkg）に管理者権限が要るもの
- 標準入力が端末でないときは、formula と cask を聞かずに飛ばす
- 「入れない」と答えた formula は `~/.config/dotfiles/declined-formulae` に、cask は `~/.config/dotfiles/declined-casks` に記録し、次からは聞かない
- `/Applications` に書き込めなければ、cask を `~/Applications` に入れる

## Claude Code

- Brewfile の `cask 'claude-code'` で入れ、`/opt/homebrew/bin/claude` に置く。更新は `brew upgrade` で行う
- `src/claude/setup.sh` は設定のリンクだけを行う

## mise

- mise は Homebrew で入れない。`src/mise/setup.sh` は、GitHub から mise の最新リリースを取得する。`gh attestation verify`（`--signer-workflow jdx/mise/.github/workflows/release.yml`）で attestation を確かめてから、`~/.local/bin/mise` に入れる
- すでに入っている版が最新と違うときも、同じ手順で入れ直す
- mise 全体の設定（`src/mise/config.toml`）で次のツールを入れる
  - 言語: Python・Node・Go・Ruby・Rust・Deno。Node は各 repo の `mise.toml` と同じ版にする
  - パッケージマネージャ: pnpm・yarn・bun・uv
  - クラウドの CLI: AWS CLI・gcloud・Terraform・Terragrunt・Firebase
  - 開発: direnv・inshellisense。inshellisense は npm のバックエンドで入れ、0.1.1 に固定する。`renovate.json` で 0.1.2 への更新を出さない
- `src/mise/config.toml` には `legacy_version_file = true` と `python.github_attestations = false` を書く
- `mise install` は `$HOME` で実行する

## 元にした ADR

- [202610221911_setup-order-and-safety.md](../adr/202610221911_setup-order-and-safety.md)
- [202610221924_brewfile-matches-installed.md](../adr/202610221924_brewfile-matches-installed.md)
- [202610260658_pnpm-node.md](../adr/202610260658_pnpm-node.md)
- [202611012250_mise-run-dotfiles.md](../adr/202611012250_mise-run-dotfiles.md)
- [202611031642_mdm-mode.md](../adr/202611031642_mdm-mode.md)
- [202611031644_brew-attestations.md](../adr/202611031644_brew-attestations.md)
- [202611031645_homebrew-pkg.md](../adr/202611031645_homebrew-pkg.md)
- [202611031646_claude-code-cask.md](../adr/202611031646_claude-code-cask.md)
- [202611120704_mdm-ask-formulae.md](../adr/202611120704_mdm-ask-formulae.md)
- [202612041135_mise-from-github-release.md](../adr/202612041135_mise-from-github-release.md)
- [202612070955_record-current-structure.md](../adr/202612070955_record-current-structure.md)
- [202612171801_inshellisense-mise.md](../adr/202612171801_inshellisense-mise.md)
