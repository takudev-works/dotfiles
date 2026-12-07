# MDM モードで formula も 1 つずつ入れるかを聞く

2026-11-12 に決めた（#81）。2026-12-07 に、PR の本文から書き起こした。202611031642_mdm-mode.md で決めた MDM モードについて、formula の入れ方を変える。

## 決めたこと

- MDM モードでは、`brew bundle` で formula を入れない。まだ入っていない formula は 1 つずつ入れるかを聞き、「入れる」と答えたものだけを `brew install` する
- 「入れない」と答えた formula は `~/.config/dotfiles/declined-formulae` に書き、次からは聞かない
- 入れるかを聞けないとき（標準入力が端末でないとき）は、formula を入れずに飛ばす
- 入れるかを聞く処理は、cask と共通の関数 `ask_to_install` にまとめる

## 理由

- 会社の MDM で管理された Mac に、要らない formula を入れないため
- 以前は MDM モードでも formula をすべて入れていたため、入れるかを聞けないときは飛ばす動きに変わる
