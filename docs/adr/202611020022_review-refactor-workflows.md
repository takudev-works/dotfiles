# 開発環境と文書の見直しとリファクタのワークフローを呼ぶ

2026-11-02 に決めた（#60）。2026-12-07 に、PR の本文から書き起こした。

## 決めたこと

- 次の 2 つのファイルを置き、dev-config の再利用できるワークフローを呼ぶ
  - `.github/workflows/dev-env-review.yml`: 毎月 1 日 9:00（日本時間）に、Claude Code が開発環境と文書を見直し、直したほうがよい箇所を見つけたら `dev-env-review` ラベルを付けた PR を出す
  - `.github/workflows/refactor.yml`: 毎月 15 日 9:00（日本時間）に、Claude Code が振る舞いを変えずにコードを読みやすく直せる箇所があれば `refactor` ラベルを付けた PR を出す

## 理由

- dev-config v9.2.0 で、この 2 つの再利用できるワークフローが追加されたため。各ワークフローで見るもの・見ないもの・守ることは、dev-config の README の「開発環境と文書の見直し」と「リファクタ」に書かれている（takudev-works/dev-config#88）
