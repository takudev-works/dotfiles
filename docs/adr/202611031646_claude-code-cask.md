# Claude Code を Homebrew の cask で入れる

2026-11-03 に決めた（#68）。2026-12-07 に、PR の本文から書き起こした。

## 決めたこと

- Claude Code は Brewfile の `cask 'claude-code'` で入れ、`/opt/homebrew/bin/claude` に置く。更新は `brew upgrade` で行う
- `src/claude/setup.sh` は設定のリンクだけを行う
- `.zshrc` の alias `c` は `/opt/homebrew/bin/claude` を指す
- `curl -fsSL https://claude.ai/install.sh | bash` で入れたマシンに残る `~/.local/bin/claude` と `~/.local/share/claude` は、手動で消す。消し方は README に書く

## 理由

- install.sh はバイナリの SHA-256 を確かめているが、比較対象も同じ `downloads.claude.ai` から取得する `manifest.json` であるため、配布元が乗っ取られたときは防げない。install.sh 自身も版を固定できない
- cask `claude-code` は `sha256 :no_check` ではなく、ハッシュが homebrew/cask の PR でレビューされて固定される。Brewfile のほかの cask と同じ仕組みで確かめられる

## 確かめたこと

- 2026-11-03: `~/.local/bin/claude` を参照していたのは `.zshrc` の alias `c` と PATH のコメントだけで、`settings.json` の hooks と statusline は `claude` のパスに依存していなかった
- 2026-11-03: cask の版は Claude Code の最新版より少し遅れる（調べた時点で cask は 2.1.311、`claude-code@latest` は 2.1.317）
