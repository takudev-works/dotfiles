# dev-config-review のワークフローを消す

2026-10-18 に決めた（#11）。2026-12-07 に、PR の本文から書き起こした。202610151806_org-requirements.md で置いたワークフロー `dev-config-review.yml` を消す。

## 決めたこと

- `.github/workflows/dev-config-review.yml` を消す。dev-config の正本と重なる設定を消す作業は、dev-config 側のワークフローに任せる

## 理由

- 正本と重なる設定を消す作業は、dev-config 側のワークフロー `dev-config-consolidate.yml` が repo ごとの job として実行するようになったため（takudev-works/dev-config#19）
