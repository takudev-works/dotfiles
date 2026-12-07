# ターミナルの補完を Kiro CLI から inshellisense に替える

2026-10-31 に決めた（#56）。2026-12-07 に、PR の本文から書き起こした。

## 決めたこと

- Kiro CLI の設定を消し、ターミナルの補完に inshellisense を使う
- `~/.local/bin` を PATH に追加する行は残し、`.zshrc` の PATH を設定する箇所に置く

## 理由

- Kiro CLI は補完のためだけに入れていたが、CLI 3.0 でターミナルの補完が提供終了となり、旧版を使い続ける方法もないため
- inshellisense は Kiro CLI と同じ Fig の補完仕様を使うため
- `~/.local/bin` を PATH に追加する行は Kiro CLI のインストーラが書いたものだったが、claude や uv もこのディレクトリに置かれるため
