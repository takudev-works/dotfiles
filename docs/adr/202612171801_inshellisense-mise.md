# inshellisense を mise で入れ、0.1.1 に固定する

2026-12-17 に決めた。

## 決めたこと

- Brewfile から `brew 'inshellisense'` を消し、`src/mise/config.toml` に `"npm:@microsoft/inshellisense" = "0.1.1"` を書いて mise で入れる
- `src/inshellisense/setup.sh` は、`mise --cd "$HOME" exec -- is init zsh` で `is init zsh` を実行する
- `renovate.json` で、`@microsoft/inshellisense` の 0.1.2 への更新を出さない

## 理由

- inshellisense 0.1.2 の darwin-arm64 版の実行ファイルは、`pty.node` を読み込めず、`Failed to load native module: pty.node` と出て起動しないため
  - 実行ファイルを組み立てるときに、`pty.node` を読み込む `require` を書き換える。0.1.2 では書き換える箇所の文字列が一致せず、書き換えないまま組み立てられた（実行ファイルの中身を読んで判断した）
  - 0.1.1 の実行ファイルでは書き換わっている
  - 同じ不具合が [microsoft/inshellisense#527](https://github.com/microsoft/inshellisense/issues/527) に報告されている
- homebrew/core の formula は最新の版しか入れられず、0.1.1 に固定できないため。formula は npm の `@microsoft/inshellisense` を入れているので、mise の npm のバックエンドで同じものを入れられる
- `init.sh` は bash で動き、`mise activate` で通る PATH を持たない。そのため、`is init zsh` を `mise exec` で呼ぶ
- Renovate で除く版を 0.1.2 だけにするのは、直った版が出たときに更新の PR を受け取るため
