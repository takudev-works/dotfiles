# init.sh にツール名を渡せるようにし、mise run dotfiles を足す

2026-11-01 に決めた（#58）。2026-12-07 に、PR の本文から書き起こした。

## 決めたこと

- `init.sh` にツール名を渡すと、そのツールの `setup.sh` だけを動かす
- mise 全体の設定（`src/mise/config.toml`）に `dotfiles` タスクを置き、どのディレクトリからでも `mise run dotfiles [ツール名]` で `init.sh` を動かせるようにする
- alias の `gm` は `mise run dotfiles homebrew` を動かす
- brew の PATH を通す処理を `utils.sh` の `load_brew_env` にまとめ、homebrew の手順の後で `init.sh` からも呼ぶ
- `src/mise/setup.sh` の `mise install` は `$HOME` で動かす
- repo の `mise.toml` に `validate` タスクを置く

## 理由

- `init.sh` からも `load_brew_env` を呼ぶのは、homebrew の `setup.sh` で通した brew の PATH が子プロセスの中にしか残らないため。新しいマシンでは、次の mise の手順で `command -v mise` が失敗していた
- `mise install` を `$HOME` で動かすのは、repo のルートで `init.sh` を実行すると、まだ信頼していない repo の `mise.toml` を読んでいたため
- repo の `mise.toml` に `validate` タスクを置くのは、dev-config のひな形に合わせるため（takudev-works/dev-config#86）
