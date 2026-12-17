# inshellisense のファイルを `is reinit` で入れ直す

2026-12-17 に決めた。

## 決めたこと

- `src/inshellisense/setup.sh` で、`is init zsh` の代わりに `is reinit` を実行する

## 理由

- Homebrew 版の inshellisense は、node-pty の `pty.node` などを `~/.local/share/inshellisense/native` に書き出して読み込む。`is init` は、書き出す先に同じ名前のファイルがあると上書きせず、`version.txt` だけを今の版に書き換える（ソースを読んで判断した）
- そのため、inshellisense を上げたあとに `is init zsh` を実行すると、古い版の `pty.node` が残る。読み込みに失敗すると、node-pty は最後に探した `prebuilds/darwin-arm64` の失敗だけを伝えるので、`Failed to load native module: pty.node` と出て `is -s zsh` が起動しない
- `is reinit` は、書き出したファイルと `version.txt` を消してから書き出し直す
- `is reinit` は、`is init zsh` と違って zsh 用の `source` の行を出力しない。`.zshrc` は `is -s zsh` を直接起動し、その行を使っていないため、替えても困らない
