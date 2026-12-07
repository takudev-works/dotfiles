# LSQuarantine を macOS の既定の true にする

2026-11-03 に決めた（#67）。2026-12-07 に、PR の本文から書き起こした。

## 決めたこと

- `src/mac/setup.sh` は、MDM モードかどうかにかかわらず、`LSQuarantine` に `true` を書き込む

## 理由

- ダウンロードしたアプリを初めて開くときの確認を無効にしないため
- `true` は macOS の既定の値だが、以前に `false` が書き込まれたマシンでも、次に `src/mac/setup.sh` を実行すれば `true` に戻るため
