# 公開から 7 日たっていない版を pnpm が入れないようにする

2026-10-26 に決めた（#44）。2026-12-07 に、PR の本文から書き起こした。

## 決めたこと

- `pnpm-workspace.yaml` に `minimumReleaseAge: 10080`（7 日を分で表した値）を書く

## 理由

- Renovate の preset（dev-config）は、公開から 7 日たった版だけを更新する。しかし、手元の `pnpm add`・`pnpm update` や間接的な依存については、pnpm の設定でしか 7 日たっていない版を止められない
- pnpm の既定は 1 日なので、Renovate に合わせて 7 日にそろえる
