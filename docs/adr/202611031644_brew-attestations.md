# Homebrew で bottle の attestation を確かめ、第三者の tap は使うものだけを信頼する

2026-11-03 に決めた（#68）。2026-12-07 に、PR の本文から書き起こした。

## 決めたこと

- `src/homebrew/brew.env` に `HOMEBREW_VERIFY_ATTESTATIONS=1` を書き、`src/homebrew/setup.sh` で `~/.homebrew/brew.env` にリンクする
- `src/homebrew/setup.sh` の `setup_gh` は、`gh` が入っていなければ attestation を確かめずに `gh` を入れ、GitHub にログインしていなければ `gh auth login` を実行する
- 第三者の tap は全体を信頼せず、使う formula や cask だけを Brewfile の `trusted:` で信頼する（例: `tap 'mobile-dev-inc/tap', trusted: { formula: 'maestro' }`）
- `HOMEBREW_ALLOWED_TAPS` は使わない
- `sha256 :no_check` の cask の一覧は、Brewfile のコメントではなく README に書く

## 理由

- Homebrew は `brew` を実行するたびに `~/.homebrew/brew.env` を読み込むので、シェルから実行しても `init.sh` から実行しても同じ設定が効くため
- attestation を確かめるには、`gh` で GitHub にログインしている必要があるため
- Homebrew 6.0.0 から、公式でない tap は信頼を明示しない限り読み込まれない仕組み（Tap Trust）になったため
- 信頼を `brew trust` ではなく Brewfile に書くのは、`brew bundle cleanup --force` を実行すると信頼の一覧が Brewfile に書いたものだけに戻るため
- `HOMEBREW_ALLOWED_TAPS` は Homebrew 7 で非推奨になり、`brew` を実行するたびに代わりのものはないという警告が出るため
- コードコメントには「なぜそうしないか」だけを書くという組織の決まりがあるため

## 確かめたこと

- 2026-11-03: 信頼の一覧が空の状態で、この書き方の Brewfile を使って `brew bundle install` を実行すると、`trust.json` に `mobile-dev-inc/tap/maestro` だけが入った。信頼していない `mobile-dev-inc/tap/ips2crash` は `Refusing to load formula ... from untrusted tap` で断られた
- 2026-11-03: `brew.env` を読み込ませると `Homebrew::EnvConfig.verify_attestations?` が true になった。`brew reinstall tree` の実行中に `gh attestation verify ... --repo Homebrew/homebrew-core` が呼ばれた
