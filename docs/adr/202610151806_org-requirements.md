# 検査のワークフローを Org Requirements にする

2026-10-15 に決めた（#2）。2026-12-07 に、PR の本文から書き起こした。

## 決めたこと

- dev-config を v4.0.0 に上げ、npm script の名前を `check`・`check:*` から `validate`・`validate:*` に変える
- 検査のワークフローを `validate.yml` から `org-requirements.yml` に変え、ワークフローの名前を `Org Requirements` にする。job を `dev-config` にする。これにより、check の名前は `dev-config / validate` になる
- ワークフロー `dev-config-review.yml` を置く。dev-config の正本と重なる設定を消すための PR を週 1 回出す

## 理由

- dotfiles が takudev-works に入り、組織の ruleset `dev-config` が既定のブランチへの merge に `dev-config / validate` を求めるようになったため。変更前の `validate.yml` では check の名前が `validate / validate` になり、PR を merge できない
