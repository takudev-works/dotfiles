# Google 日本語入力の個人の辞書を git の管理から外す

2026-12-15 に決めた。

## 決めたこと

- `src/google-jp-input/personal-dict.txt` を git の管理から外し、`.gitignore` に入れる。ファイルは各マシンの手元にだけ置く
- 202612070955_record-current-structure.md の「`src/google-jp-input/personal-dict.txt` には、Google 日本語入力で使う個人の辞書を置く」は、この ADR で置き換える

## 理由

- この repo は公開されている。辞書にはメールアドレスや住所などの個人の情報が入っており、repo に置くと誰でも読めるため
