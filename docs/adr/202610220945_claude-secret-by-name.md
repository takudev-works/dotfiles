# Claude のワークフローに渡す secret を名前で指定する

2026-10-22 に決めた（#20）。2026-12-07 に、PR の本文から書き起こした。202610220749_workflow-permissions.md で残していた `secrets: inherit` をやめる。

## 決めたこと

- `.github/workflows/claude.yml` の `secrets: inherit` をやめ、secret は `ORG_CLAUDE_CODE_OAUTH_TOKEN` だけを名前で渡す

## 理由

- zizmor による secrets-inherit の指摘を解消するため
- dev-config v5.8.0 で呼び出し先の `reusable-claude.yml` が secret を宣言したことで、名前で渡せるようになったため
