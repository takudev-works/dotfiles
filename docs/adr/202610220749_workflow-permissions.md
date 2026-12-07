# Org Requirements の job の権限を contents: read に絞る

2026-10-22 に決めた（#17）。2026-12-07 に、PR の本文から書き起こした。

## 決めたこと

- `org-requirements.yml` で再利用できるワークフローを呼び出す job に `permissions: contents: read` を設定する
- `claude.yml` の `secrets: inherit` は、この時点では残す

## 理由

- dev-config の `reusable-validate.yml` が各 repo のワークフローを actionlint と zizmor で検査するバージョンが出る前に、既存の指摘を解消しておくため
- `org-requirements.yml` の job に `permissions` を設定しないと、既定の権限のまま動く（zizmor の excessive-permissions）。呼び出し先の検査は checkout しか使わないため、権限を `contents: read` に絞れる
- `claude.yml` の呼び出し先である dev-config v5.6.0 の `reusable-claude.yml` は、この時点で secret を宣言しておらず、名前で渡すと起動時に失敗する。そのため、secret を宣言したバージョンへ dev-config を上げるときに直す
