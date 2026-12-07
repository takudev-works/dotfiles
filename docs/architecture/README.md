# architecture

architecture には、この repo（dotfiles）の現在の構成をまとめる。設計や構成の決定を記録した `docs/adr/` の ADR を古い順にたどった結果だけを載せ、ADR に書いていない内容は含めない。architecture を作り直す手順は、Taku.dev 組織の plugin `adr` の skill `adr` にある。

構成を決めた経緯や理由を知りたいときは、各文書の「元にした ADR」のリンクから読む。新しいマシンに設定を入れる手順と、手で行う設定は、この repo のルートにある README で説明している。

各文書で扱う内容は次のとおり。

| 文書                       | 中身                                                                    |
| -------------------------- | ----------------------------------------------------------------------- |
| [setup.md](setup.md)       | `init.sh` と各 `setup.sh` の処理の流れ、設定を置く場所、MDM モード      |
| [homebrew.md](homebrew.md) | Homebrew 本体とパッケージの入れ方、出どころの確かめ方、mise の入れ方    |
| [shell.md](shell.md)       | zsh の設定、補完、alias と関数、git のユーザー設定                      |
| [checks.md](checks.md)     | この repo の検査、ワークフロー、エディタに渡す検査の設定                |

## 元にした ADR

- [202612070954_adr.md](../adr/202612070954_adr.md)
