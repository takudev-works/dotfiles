# inshellisense で alias の補完を出す

2026-10-31 に決めた（#57）。2026-12-07 に、PR の本文から書き起こした。

## 決めたこと

- `src/inshellisense/rc.toml` に `useAliases = true` を書き、`src/inshellisense/setup.sh` で `~/.config/inshellisense/rc.toml` にリンクする
- `src/inshellisense/setup.sh` を `init.sh` から呼ぶ。あわせて、`is init zsh` を `src/zsh/setup.sh` から `src/inshellisense/setup.sh` へ移す
- `g`・`d`・`tf` の各 alias で、値の末尾に空白を足す（例: `alias g='git '`）
- `.zshrc` から `update_git_repos` と `ugr` を消す

## 理由

- inshellisense は既定では alias を展開せず、`tfp` や `di` のような alias で補完が出なかったため
- `is init zsh` を `src/inshellisense/setup.sh` へ移すのは、inshellisense の設定を 1 か所にまとめるため
- inshellisense は zsh の `alias` の出力を読み取り、値の両端を引用符とみなして 1 文字ずつ削る。値が 1 語の alias は引用符なしで出力されるため、`g=git` の `git` が `i` になり、補完が出ない（ソースを読んで判断した）。値の末尾に空白を足すと、zsh が `g='git '` のように引用符付きで出力し、両端の引用符だけが削られる
- 末尾が空白の alias を使うと、次の単語も alias として展開される。対象となる git・docker・terraform のサブコマンドと同じ名前の alias は `grep` しかない。`g grep` は `git grep --color=auto` に展開されるが、`git grep` はこのオプションを受け付ける
- `ugr`（`update_git_repos`）の処理は `praliasall` にほぼ含まれる。違いはブランチを消さないことだけだが、その使い方はしないため
