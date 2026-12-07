# mise を Homebrew ではなく GitHub のリリースから入れる

2026-12-04 に決めた（#121）。2026-12-07 に、PR の本文から書き起こした。

## 決めたこと

- Brewfile から `mise` を消す
- `src/mise/setup.sh` は、mise の最新リリースを GitHub から取る。`gh attestation verify`（`--signer-workflow jdx/mise/.github/workflows/release.yml`）で attestation を確かめてから、`~/.local/bin/mise` に入れる。すでに入っている版が最新と違うときも、同じ手順で入れ直す
- `init.sh` は、`src/mise/setup.sh` の実行が終わってから `~/.local/bin` を PATH に足す

## 理由

- Homebrew 版の mise は macOS の TLS の仕組みを使っており、TLS 1.2 でしか接続できないため。sigstore の TUF（`tuf-repo-cdn.sigstore.dev`）が TLS 1.3 しか受け付けなくなった。その結果、attestation を確かめられず、pnpm 12.24.0 と lefthook 2.2.4 を入れられなくなった（jdx/mise#16409）。GitHub のリリースから入れた mise では、この問題が起きない
- `init.sh` で `~/.local/bin` を PATH に足すのは、`init.sh` が bash で動き、`~/.zshrc` の PATH を読まないため

## 確かめたこと

- 2026-12-04: GitHub のリリースから入れた mise v2026.12.2 を使い、Homebrew 版では失敗していた pnpm 12.24.0 と lefthook 2.2.4 を入れられた
- 2026-12-04: `gh attestation verify` は、`--repo` に別の repo を指定すると失敗した
- 新しい Mac で `init.sh` を通して実行することは試していない
