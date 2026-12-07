# 正本を dev-config コマンドとルートの設定ファイルから読む

2026-10-22 に決めた（#21）。2026-12-07 に、PR の本文から書き起こした。

## 決めたこと

- dev-config を v6.2.0 に上げる。各ツールは、dev-config の `dist/` にある正本を読む
- package.json の scripts と `lefthook.yml` では、設定ファイルのパスを直接渡さず、`dev-config <ツール>` を使う。対象は package.json・秘密情報・文章の検査と commitlint
- ワークフローの検査に使う `dev-config actionlint` と `dev-config zizmor` を lefthook に足す。actionlint と zizmor は `mise.toml` に入れる
- repo のルートに `.markdownlint-cli2.mjs` を置き、そのファイルから正本の `markdownlint-cli2.mjs` を読む。scripts と lefthook では、dev-config コマンドを通さず `markdownlint-cli2` を直接動かす
- ルートの `cspell.json` は、正本を `import` で読む

## 理由

- dev-config v6（major 更新）で、各 repo が読む正本は `src/` から `dist/` に移ったため
- lefthook と CI の reusable-validate が、`mise.toml` で指定した版の actionlint と zizmor を使うため
- markdownlint-cli2 も Cursor と VS Code の拡張機能も、ルートの `.markdownlint-cli2.mjs` を自動で見つけるため。ただし、ワークスペースを信頼しているときだけ、拡張機能はこのファイルを読む
