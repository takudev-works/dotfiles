# Brewfile を手元に入っているものに合わせる

2026-10-22 に決めた（#27）。2026-12-07 に、PR の本文から書き起こした。

## 決めたこと

- 手元のマシンに入っていて Brewfile に無いものは追記し、`brew bundle cleanup --file=src/homebrew/Brewfile </dev/null` が何も出力しない状態を保つ
- tap にある formula の依存先も Brewfile に書く（`maestro` が依存する `openjdk` など）

## 理由

- Brewfile をマシンに入れるものの一覧として使うため
- tap にある formula の依存関係は brew bundle が追えないため
