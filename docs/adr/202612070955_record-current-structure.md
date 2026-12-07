# 決定の記録に漏れていた、今の構成の記録

2026-12-07 に記録した。以下の構成は、2022-03 から 2026-10-15 までに PR を通さずに入れたもの、または本文の無い PR で入れたもの。202612070954_adr.md に沿って architecture を作ったときに記録の漏れが分かったため、2026-12-07 時点の状態をまとめて記録する。

## 決めたこと

- この repo には、Mac の開発環境の設定と、それを入れるスクリプトを置く。既定のブランチは `main`
- `init.sh` は、引数が無ければ次の順に処理を実行する。各ツールの `setup.sh` は `src/<ツール名>/setup.sh` にある
  1. fonts・xcode・homebrew の `setup.sh` を順に実行する
  2. `load_brew_env` で brew の PATH を通す
  3. mac・git・tmux・mise の `setup.sh` を順に実行する
  4. `~/.local/bin` を PATH に足し、この repo の `mise.toml` を `mise trust` してから `mise run setup` を実行する
  5. markdownlint・cspell・starship・inshellisense・claude・zsh の `setup.sh` を順に実行する
- 各 `setup.sh` は、次の処理を行う
  - fonts: `src/fonts/` にある Hack Nerd Font の `.ttf` ファイルを `~/Library/Fonts` にコピーする
  - xcode: Xcode Command Line Tools が無ければ入れる
  - mac: `defaults`・`pmset`・`nvram`・`pluginkit` で変えられる macOS の設定を書き込む。設定は対象ごとの関数 `configure_<対象>` に分け、`main` からループで呼び出す。最後に ControlCenter・Dock・Finder・NotificationCenter を 1 回ずつ再起動する
  - git: `.gitconfig`・`.gitignore_global`・`.czrc` を `~` にリンクする
  - tmux: `.tmux.conf` を `~` にリンクする
  - mise: `config.toml` を `~/.config/mise/config.toml` にリンクし、環境全体で使う mise のツールを入れる
  - starship: `starship.toml` を `~/.config/starship.toml` にリンクする
  - claude: `settings.json` と `statusline-command.sh` を `~/.claude` にリンクする
  - zsh: `.hushlogin`・`.zprofile`・`.zshrc` を `~` にリンクする
- スクリプトで変えられない Mac の設定は、README の「手で行う設定」に手順を書き、その手順に沿って行う
- 環境全体で使う mise（`src/mise/config.toml`）では、`legacy_version_file = true` と `python.github_attestations = false` を設定し、次のツールを入れる
  - 言語: Python・Node・Go・Ruby・Rust・Deno
  - パッケージマネージャ: pnpm・yarn・bun・uv
  - クラウドの CLI: AWS CLI・gcloud・Terraform・Terragrunt・Firebase
  - 開発: direnv
- Brewfile は、tap・formula・cask の節に分け、formula と cask は用途ごとの見出しを付けて並べる
- `src/google-jp-input/personal-dict.txt` には、Google 日本語入力で使う個人の辞書を置く。このファイルは `init.sh` から読み込まない
- この repo の `renovate.json` では、dev-config にある Renovate の preset を読み込む

## 理由

- 決定の記録が漏れたままだと、ADR から作った architecture が repo の今の状態と合わないため
- 手で行う設定の理由は、README の各節に書いてある
