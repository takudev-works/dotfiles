# セットアップの流れ

この repo には、Mac の開発環境の設定と、それを入れるスクリプトを置く。対象は Mac だけで、Linux 向けの分岐は持たない。

## 置き場

- `init.sh` と `utils.sh` は repo のルートに置く
- 各ツールの設定と、それを入れる `setup.sh` は `src/<ツール名>/` に置く
- 各 `setup.sh` は、自身の場所を `THIS_DIR` で求めるため、カレントディレクトリに依存しない。`utils.sh` を source して共通の関数を使う

## init.sh

`init.sh` は、引数が無ければ次の順に `src/<ツール名>/setup.sh` を動かす。

```mermaid
flowchart TD
  A[fonts] --> B[xcode] --> C[homebrew]
  C --> D[load_brew_env]
  D --> E[mac] --> F[git] --> G[tmux] --> H[mise]
  H --> I["~/.local/bin を PATH に足す"]
  I --> J["mise trust と mise run setup"]
  J --> K[markdownlint] --> L[cspell] --> M[starship] --> N[inshellisense] --> O[claude] --> P[zsh]
```

- `mac` は `homebrew` の後に動かす
- `homebrew` の `setup.sh` で通した brew の PATH は子プロセスの中にしか残らないため、`init.sh` は `homebrew` の後に `load_brew_env` を呼ぶ
- `mise` の後に `~/.local/bin` を PATH に足す。`init.sh` は bash で動くため、`~/.zshrc` の PATH を読み込まない
- `mise run setup` は、この repo の依存と git hook を入れる
- ツール名を引数に渡すと、そのツールの `setup.sh` だけを動かす（例: `bash init.sh zsh`）
- mise 全体の設定に `dotfiles` タスクがあり、どのディレクトリからでも `mise run dotfiles [ツール名]` で `init.sh` を動かせる

## utils.sh

| 関数            | 動き                                                                                                              |
| --------------- | ----------------------------------------------------------------------------------------------------------------- |
| `require_files` | 指定したファイルが無ければ、見つからないものをすべてログに出して 1 を返す                                         |
| `link_files`    | `require_files` でファイルの有無を確かめ、`mkdir -p` でリンク先のディレクトリを作ってから `ln -snfv` でリンクする |
| `run_setup`     | `cd` せず、`bash src/<ツール名>/setup.sh` を実行する                                                              |
| `load_brew_env` | `brew shellenv` で brew の PATH を通す                                                                            |
| `is_mdm_mode`   | MDM モードかどうかを返す                                                                                          |
| `run_as_admin`  | MDM モードではコマンドを実行せず、飛ばしたことをログに出す。それ以外のときは `sudo` で実行する                    |
| `restart_app`   | アプリを再起動する。対象のプロセスが動いていなくても失敗しない                                                    |

`.shellcheckrc` では、shellcheck がたどる source の起点を各スクリプトの場所（`SCRIPTDIR`）にする。

## 各 setup.sh

| ツール        | すること                                                                                                         |
| ------------- | ---------------------------------------------------------------------------------------------------------------- |
| fonts         | `src/fonts/` の Hack Nerd Font の `.ttf` を `~/Library/Fonts` にコピーする                                       |
| xcode         | Xcode Command Line Tools が無ければ入れ始め、終了コード 1 で終わって `init.sh` を止める                          |
| homebrew      | Homebrew と Brewfile のパッケージを入れる（[homebrew.md](homebrew.md)）                                           |
| mac           | `defaults`・`pmset`・`nvram`・`pluginkit` で macOS の設定を書き込む                                              |
| git           | `.gitconfig`・`.gitignore_global`・`.czrc` を `~` にリンクし、`~/.gitconfig.local` に git のユーザーを書く       |
| tmux          | `.tmux.conf` を `~` にリンクする                                                                                 |
| mise          | mise を GitHub のリリースから入れ、`config.toml` を `~/.config/mise/config.toml` にリンクし、ツールを入れる       |
| markdownlint  | dev-config の `markdownlint-cli2.mjs` を `~/.config/markdownlint/` にリンクする                                   |
| cspell        | 個人の単語が入った `cspell.json` を `~/.config/cspell` にリンクする                                              |
| starship      | `starship.toml` を `~/.config/starship.toml` にリンクする                                                        |
| inshellisense | `rc.toml` を `~/.config/inshellisense/rc.toml` にリンクし、`is reinit` を実行する                                |
| claude        | `settings.json` と `statusline-command.sh` を `~/.claude` にリンクする                                           |
| zsh           | `.hushlogin`・`.zprofile`・`.zshrc` を `~` にリンクする                                                          |

- リンクを張るだけの `setup.sh` は、`link_files` を呼ぶ 1 行にする
- `src/mac/setup.sh` は、設定を `configure_<対象>` の関数ごとに分けて `main` からループで呼ぶ。最後に ControlCenter・Dock・Finder・NotificationCenter を 1 回ずつ再起動する
- `src/mac/setup.sh` は、`LSQuarantine` に macOS の既定値 `true` を書き込む
- スクリプトで変えられない Mac の設定は、README の「手で行う設定」に手順を書き、手動で行う
- Google 日本語入力の個人の辞書は、各マシンの `src/google-jp-input/personal-dict.txt` に置く。このファイルは `.gitignore` に入れて git で管理せず、`init.sh` からも読み込まない

## MDM モード

会社の MDM で管理された Mac では、`bash init.sh --mdm` を実行するか、環境変数 `DOTFILES_MDM=1` を設定して MDM モードにする。MDM モードでは管理者権限を使わずに `init.sh` を動かす。

- `sudo` を使う設定（`nvram`・`pmset`・`/Library/Preferences` への書き込み・`fdesetup enable`・Rosetta 2）は、`run_as_admin` で飛ばす
- Homebrew が入っていなければ、入れずに処理を止める
- まだ入っていない formula と cask は、1 つずつ入れるかどうかを聞く。詳しくは [homebrew.md](homebrew.md)

## 元にした ADR

- [202610151759_dev-config.md](../adr/202610151759_dev-config.md)
- [202610151800_src-layout.md](../adr/202610151800_src-layout.md)
- [202610221911_setup-order-and-safety.md](../adr/202610221911_setup-order-and-safety.md)
- [202610221917_utils-sh.md](../adr/202610221917_utils-sh.md)
- [202610221927_mac-only.md](../adr/202610221927_mac-only.md)
- [202610311536_inshellisense-aliases.md](../adr/202610311536_inshellisense-aliases.md)
- [202611012250_mise-run-dotfiles.md](../adr/202611012250_mise-run-dotfiles.md)
- [202611031642_mdm-mode.md](../adr/202611031642_mdm-mode.md)
- [202611031643_lsquarantine-default.md](../adr/202611031643_lsquarantine-default.md)
- [202611031646_claude-code-cask.md](../adr/202611031646_claude-code-cask.md)
- [202611120702_git-user-env.md](../adr/202611120702_git-user-env.md)
- [202612041135_mise-from-github-release.md](../adr/202612041135_mise-from-github-release.md)
- [202612070955_record-current-structure.md](../adr/202612070955_record-current-structure.md)
- [202612151345_untrack-personal-dict.md](../adr/202612151345_untrack-personal-dict.md)
- [202612171736_inshellisense-reinit.md](../adr/202612171736_inshellisense-reinit.md)
