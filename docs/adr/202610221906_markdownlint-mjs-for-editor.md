# エディタに渡す markdownlint の正本を JS の設定にする

2026-10-22 に決めた（#23）。2026-12-07 に、PR の本文から書き起こした。202610170820_editor-config-links.md で決めた markdownlint のリンクを変える。

## 決めたこと

- `src/markdownlint/setup.sh` は、dev-config の `dist/markdownlint-cli2.mjs` を `~/.config/markdownlint/markdownlint-cli2.mjs` にリンクする。エディタのユーザー設定（`markdownlint.configFile`）は、このリンクを読む

## 理由

- これまでリンクしていた `dist/markdownlint-cli2.jsonc` は、dev-config が v6.1 までの書き方を使う repo 向けに残していたファイルだった。各 repo は JS の設定（`.markdownlint-cli2.mjs`）を読む形に移ったので、エディタにも同じ JS の正本を渡し、dev-config から JSONC を消せるようにするため
- 正本の `.mjs` は何も import しないので、リンク経由でもそのまま読めるため
- なお、エディタの拡張機能は、信頼していないワークスペースでは JS の設定を読まない。そのときは拡張機能の既定ルールで検査される
