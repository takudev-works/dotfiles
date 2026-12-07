# 検査とワークフロー

## この repo の検査

この repo の検査では、takudev-works/dev-config を devDependencies に `@takudev-works/dev-config` として入れ、そこに含まれる設定（正本）を使う。

- この repo の `mise.toml` で、Node・pnpm・lefthook・shellcheck・actionlint・zizmor を入れ、次のタスクを定義する
  - `[tasks.setup]` は `pnpm install --frozen-lockfile` と `lefthook install` を実行する
  - `[tasks.validate]` は `pnpm run validate` を実行する
- package の名前は `@takudev-works/dotfiles` とし、package manager には pnpm を使う
  - package.json の `packageManager` に pnpm の版を書く
  - `pnpm-workspace.yaml` に `nodeLinker: hoisted` と `minimumReleaseAge: 10080`（公開から 7 日たっていない版を入れない設定、単位は分）を書く
- git hook には lefthook を使う
  - pre-commit では、Markdown・文章・書式・スペル・秘密情報・package.json・シェルスクリプト（shellcheck）・ワークフロー（actionlint と zizmor）を検査する
  - commit-msg では、commitlint で検査する
- package.json の scripts と `lefthook.yml` では、設定ファイルのパスを直接渡さず、`dev-config <ツール>` を使う
- 個別の検査ツールでは、次のように正本を使う
  - Markdown の検査では、repo のルートにある `.markdownlint-cli2.mjs` が正本の `markdownlint-cli2.mjs` を読み込む
  - スペル検査では、repo のルートにある `cspell.json` が正本と `src/cspell/cspell.json` を `import` で読み込む。dotfiles にしか出ない単語はルートの `cspell.json` に置き、どの repo でも使う個人の単語は `src/cspell/cspell.json` に置く
  - 文章の検査（textlint）では、対象外にするファイルを正本の除外一覧で決める
- `renovate.json` は、dev-config にある Renovate の preset を読み込む
- この repo への変更は PR を出して merge する。`.github/CODEOWNERS` で全ファイルのレビュアーに `t-i-0414` を指定する

## ワークフロー

この repo に置くワークフローは、いずれも dev-config の再利用できるワークフローを呼び出す。

| ワークフロー           | 動くとき                                                             | すること                                                                                               |
| ---------------------- | -------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------ |
| `org-requirements.yml` | PR（`opened`・`edited`・`reopened`・`synchronize`）と main への push | ワークフロー `Org Requirements` の job `dev-config` で検査する。check の名前は `dev-config / validate` |
| `claude.yml`           | `@claude` を含むコメント                                             | Claude Code を動かす                                                                                   |
| `dev-env-review.yml`   | 毎月 1 日 9:00（日本時間）                                           | Claude Code が開発環境と文書を見直し、`dev-env-review` ラベルを付けた PR を出す                        |
| `refactor.yml`         | 毎月 15 日 9:00（日本時間）                                          | Claude Code が振る舞いを変えずに読みやすく直せる箇所を見つけ、`refactor` ラベルを付けた PR を出す      |

- `org-requirements.yml` で呼び出す job の権限は `contents: read`
- `claude.yml` の permissions に `actions: read` と `id-token: write` を設定し、secret は `ORG_CLAUDE_CODE_OAUTH_TOKEN` だけを名前で指定して渡す
- 正本と重なる設定を消すワークフローは dev-config 側にあり、この repo には置かない

## エディタに渡す検査の設定

- `src/markdownlint/setup.sh` は、dev-config の `dist/markdownlint-cli2.mjs` を `~/.config/markdownlint/markdownlint-cli2.mjs` にリンクする。エディタのユーザー設定（`markdownlint.configFile`）は、このリンクを読み込む
- `src/cspell/setup.sh` は、dev-config の正本をリンクせず、個人の単語を置いた `src/cspell/cspell.json` だけを `~/.config/cspell` にリンクする
- この repo には `.vscode/settings.json` を置かない

## 元にした ADR

- [202610151759_dev-config.md](../adr/202610151759_dev-config.md)
- [202610151806_org-requirements.md](../adr/202610151806_org-requirements.md)
- [202610161803_textlint.md](../adr/202610161803_textlint.md)
- [202610170820_editor-config-links.md](../adr/202610170820_editor-config-links.md)
- [202610181607_remove-dev-config-review.md](../adr/202610181607_remove-dev-config-review.md)
- [202610181756_codeowners.md](../adr/202610181756_codeowners.md)
- [202610190936_claude-actions-read.md](../adr/202610190936_claude-actions-read.md)
- [202610211008_org-requirements-on-edited.md](../adr/202610211008_org-requirements-on-edited.md)
- [202610220749_workflow-permissions.md](../adr/202610220749_workflow-permissions.md)
- [202610220944_shellcheck.md](../adr/202610220944_shellcheck.md)
- [202610220945_claude-secret-by-name.md](../adr/202610220945_claude-secret-by-name.md)
- [202610221729_dev-config-command.md](../adr/202610221729_dev-config-command.md)
- [202610221906_markdownlint-mjs-for-editor.md](../adr/202610221906_markdownlint-mjs-for-editor.md)
- [202610231425_package-name.md](../adr/202610231425_package-name.md)
- [202610260658_pnpm-node.md](../adr/202610260658_pnpm-node.md)
- [202610261721_minimum-release-age.md](../adr/202610261721_minimum-release-age.md)
- [202611012250_mise-run-dotfiles.md](../adr/202611012250_mise-run-dotfiles.md)
- [202611020022_review-refactor-workflows.md](../adr/202611020022_review-refactor-workflows.md)
- [202612070955_record-current-structure.md](../adr/202612070955_record-current-structure.md)
