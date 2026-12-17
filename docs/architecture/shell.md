# シェルと git

## zsh

- `src/zsh/.zprofile`・`src/zsh/.zshrc`・`src/zsh/.hushlogin` を `~` にリンクする
- Homebrew の PATH と `HOMEBREW_PREFIX` は、`.zprofile` の `brew shellenv` だけで設定する
- `~/.local/bin` を PATH に足す行は、`.zshrc` で PATH を設定する箇所に置く
- `.zshrc` の `compinit` は 1 回だけ実行する
- 環境変数 `AWS_PROFILE` は設定しない。`saml2aws` と AWS CLI の alias では、実行時にプロファイルを指定する

## 補完

- ターミナルの補完には inshellisense を使う。mise で入れる（[homebrew.md](homebrew.md)）
- `src/inshellisense/setup.sh` が `mise exec` で `is init zsh` を実行する
- `src/inshellisense/rc.toml` に `useAliases = true` を書き、alias でも補完を出す
- `g`・`d`・`tf` の各 alias は、値の末尾に空白を付ける（例: `alias g='git '`）

## alias と関数

| 名前                                  | 動き                                                                                                               |
| ------------------------------------- | ------------------------------------------------------------------------------------------------------------------ |
| `c`                                   | `/opt/homebrew/bin/claude` を実行する                                                                              |
| `gm`                                  | 関数。`mise run dotfiles "$@" homebrew` を実行する。`gm --mdm` を呼ぶと、Homebrew の手順だけを MDM モードで動かす |
| `pralias`（`git_prune_local`）        | 作業を終えた repo を片付ける                                                                                       |
| `praliasall`（`git_prune_local_all`） | 今いるディレクトリ以下にある repo を探し、それぞれで `pralias` を実行する                                          |

`pralias` は、repo の中で次の順に動く。

1. 本体の作業ディレクトリへ移動する
2. `git fetch --prune` を実行する
3. `origin/HEAD` からデフォルトブランチを読み取り、そのブランチへ switch して `git pull` を実行する
4. 本体以外の worktree を `git worktree remove` で消す
5. デフォルトブランチ以外のローカルブランチを `git branch -D` で消す
6. `mise install` を実行する

- `pralias` は、fetch・switch・pull のいずれかに失敗したら処理を止め、worktree とブランチを消さない
- 未コミットの変更がある worktree は消さず、その worktree のブランチも残る
- `praliasall` は `**/.git(N/)` で `.git` ディレクトリを探す。1 つの repo で失敗しても、次の repo へ進む

## git のユーザー

- `src/git/.gitconfig` に `[user]` を書かず、末尾で `~/.gitconfig.local` を include する
- `src/git/setup.sh` は、環境変数 `DOTFILES_GIT_USER_NAME` と `DOTFILES_GIT_USER_EMAIL` の値を `~/.gitconfig.local` に書く
  - 対応する環境変数が無いときは、`~/.gitconfig.local` にある値をそのまま使う
  - `~/.gitconfig.local` にも無ければ、`Takuya Iwashiro` / `takuya.iwashiro@takudev.net` を書く
- `src/git/.gitconfig` に `merge.tool` と `diff.tool` を書かない

## 元にした ADR

- [202610221911_setup-order-and-safety.md](../adr/202610221911_setup-order-and-safety.md)
- [202610221927_mac-only.md](../adr/202610221927_mac-only.md)
- [202610301123_pralias.md](../adr/202610301123_pralias.md)
- [202610311520_inshellisense.md](../adr/202610311520_inshellisense.md)
- [202610311536_inshellisense-aliases.md](../adr/202610311536_inshellisense-aliases.md)
- [202611012358_no-default-aws-profile.md](../adr/202611012358_no-default-aws-profile.md)
- [202611031646_claude-code-cask.md](../adr/202611031646_claude-code-cask.md)
- [202611120702_git-user-env.md](../adr/202611120702_git-user-env.md)
- [202611120703_gm-function.md](../adr/202611120703_gm-function.md)
- [202612070955_record-current-structure.md](../adr/202612070955_record-current-structure.md)
- [202612171801_inshellisense-mise.md](../adr/202612171801_inshellisense-mise.md)
