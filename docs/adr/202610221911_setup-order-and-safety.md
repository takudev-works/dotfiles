# init.sh で mac を homebrew の後に動かし、setup.sh が手元を壊さないようにする

2026-10-22 に決めた（#24）。2026-12-07 に、PR の本文から書き起こした。

## 決めたこと

- `init.sh` では、`homebrew` の手順を終えてから `mac` の手順を動かす
- `src/homebrew/setup.sh` は、`brew bundle cleanup` に `--force` を付けず、Brewfile に無いパッケージの一覧を出すだけにする。このコマンドは標準入力を閉じて動かす
- `src/homebrew/setup.sh` は `~/.zprofile` に書き足さない。`brew shellenv` は `src/zsh/.zprofile` に書く
- `brew doctor` が警告を出しても、手順を止めない
- アプリの再起動は `utils.sh` の `restart_app` で行う。`restart_app` は対象のプロセスが動いていなくても失敗しない
- `src/xcode/setup.sh` は、Command Line Tools を入れ始めたときに終了コード 1 で終わり、`init.sh` を止める
- `src/git/.gitconfig` に `merge.tool` と `diff.tool` を書かない

## 理由

- 新しいマシンでは、`mac` の手順を先に動かすと 1Password がまだ入っておらず、自動入力の設定が飛ばされていたため
- `brew bundle cleanup` に `--force` を付けると、Brewfile に無いパッケージまでアンインストールしていたため
- `~/.zprofile` は `src/zsh/.zprofile` へのリンクなので、書き足すとリンクが普通のファイルに置き換わるか、repo のファイルに書き込まれていたため
- `set -e` を有効にしていると、`brew doctor` の警告や、動いていないプロセスへの `killall` で `init.sh` 全体が止まっていたため
- Command Line Tools を入れている途中で homebrew の手順に進むと失敗するため
- 指定していた `code --wait` はツールの名前ではなく、`git mergetool` が動かなかったため
