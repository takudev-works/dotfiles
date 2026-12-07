# PR のタイトルを直したときにも Org Requirements を回す

2026-10-21 に決めた（#15）。2026-12-07 に、PR の本文から書き起こした。

## 決めたこと

- `org-requirements.yml` の `pull_request` に `types: [opened, edited, reopened, synchronize]` を指定する

## 理由

- dev-config v5.6.0 から、呼び出し先の `reusable-validate.yml` が PR のタイトルを commitlint で検査するようになった（takudev-works/dev-config#42）。`pull_request` の既定の `types` には `edited` が含まれず、そのままでは PR のタイトルを直しても検査が再実行されないため
- PR のタイトルを直すと検査全体が再実行されるが、そうした修正は少ないため許容する
