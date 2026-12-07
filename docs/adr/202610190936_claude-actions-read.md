# Claude のワークフローに actions: read を与える

2026-10-19 に決めた（#13）。2026-12-07 に、PR の本文から書き起こした。

## 決めたこと

- `.github/workflows/claude.yml` の `permissions` に `actions: read` を足す

## 理由

- Claude が PR の CI 結果とログを読めず、CI が落ちた理由を聞かれても差分から推測するしかなかったため。`claude-code-action` は、`actions: read` があるときだけ、CI のログを読むための道具を Claude に渡す
- `.github/workflows/claude.yml` から呼ばれる dev-config の `reusable-claude.yml` は、v5.3.0 で `actions: read` を求める。呼ぶ側にこの権限が無いとワークフローの起動時に失敗するので、先に足す
