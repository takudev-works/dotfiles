# AWS_PROFILE を default に固定しない

2026-11-01 に決めた（#59）。2026-12-07 に、PR の本文から書き起こした。

## 決めたこと

- `src/zsh/.zshrc` で環境変数 `AWS_PROFILE` を設定しない
- `saml2aws` 用と AWS CLI 用の alias は残す

## 理由

- `AWS_PROFILE` を設定しないのは、`~/.aws/config` に `default` プロファイルが無いのに `AWS_PROFILE=default` を設定していると、AWS の認証を使うツールがそのプロファイルを読もうとして止まるため。takudev-infra では、R2 に向けた S3 backend を使う `terraform init` が `failed to get shared config profile, default` で止まっていた
- `saml2aws` 用と AWS CLI 用の alias を残すのは、使うときにプロファイルを指定するため
