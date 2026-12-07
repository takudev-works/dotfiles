# エディタに渡す設定のリンクの名前を正本にそろえる

2026-10-17 に決めた（#9）。2026-12-07 に、PR の本文から書き起こした。202610151759_dev-config.md で決めた、`~/.config` の下にリンクするファイルを変える。

## 決めたこと

- `src/markdownlint/setup.sh` は、dev-config にある markdownlint の正本を、同じファイル名の `~/.config/markdownlint/markdownlint-cli2.jsonc` にリンクする
- `src/cspell/setup.sh` は、個人の単語が入った `cspell.json` だけを `~/.config/cspell` にリンクする。dev-config にある cspell の正本はリンクしない
- 古い名前のリンクを消す処理は、setup.sh に入れない

## 理由

- dev-config v5 で正本のファイル名から `base.` が外れたのに、`~/.config` の下に置いたリンクとエディタ（Cursor）の設定が古い名前のままだったため
- 個人の `cspell.json` もエディタの設定も、cspell の正本へのリンクを読んでいなかったため
- 古いリンクは、マシンごとに 1 回だけ手で消せば済む。setup.sh に消す処理を入れておくと、もう無いファイルの名前をずっと抱えることになる
