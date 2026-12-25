<div align="center">

# SoloMD

**Typora の静けさをそのままに。無料の E2EE 同期、ノート全体のマインドマップ、ホワイトボード、9 形式エクスポート、ローカル AI + MCP を約 15 MB に。**

<p>
  <a href="README.md">English</a> ·
  <a href="README.zh.md">简体中文</a> ·
  <a href="README.ko.md">한국어</a> ·
  <a href="README.de.md">Deutsch</a> ·
  <a href="README.fr.md">Français</a> ·
  <a href="README.es.md">Español</a> ·
  <a href="README.pt.md">Português</a> ·
  <a href="README.it.md">Italiano</a> ·
  <a href="README.pl.md">Polski</a> ·
  <a href="README.nl.md">Nederlands</a> ·
  <a href="README.tr.md">Türkçe</a> ·
  <a href="README.sv.md">Svenska</a> ·
  <a href="README.uk.md">Українська</a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><img src="https://img.shields.io/github/v/release/chenghaitao/solomd?style=flat-square&color=ff9f40" alt="最新リリース" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/chenghaitao/solomd?style=flat-square&color=orange" alt="MIT ライセンス" /></a>
  <a href="https://github.com/chenghaitao/solomd/releases"><img src="https://img.shields.io/github/downloads/chenghaitao/solomd/total?style=flat-square" alt="ダウンロード数" /></a>
  <a href="https://github.com/chenghaitao/solomd/stargazers"><img src="https://img.shields.io/github/stars/chenghaitao/solomd?style=flat-square&logo=github&color=yellow" alt="GitHub Stars" /></a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><strong>⬇ v5.7.0 をダウンロード</strong></a>
</p>

<p>
  <a href="web/public/v5/en/mac-light.webp">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="web/public/v5/en/mac-dark.webp" />
      <img src="web/public/v5/en/mac-light.webp" width="900" alt="SoloMD — ライブ WYSIWYG、ミニマップ、ファイルツリー、AI ワークスペースを備えた静かなローカルファースト Markdown エディタ" />
    </picture>
  </a>
</p>
<p><sub>ネイティブ Tauri 2 + Rust + Vue 3 + CodeMirror 6。Electron もアカウントもサブスクも不要 —— ノートはディスク上の普通の <code>.md</code> ファイルのままです。</sub></p>

</div>

---

> **このリポジトリは [zhitongblog/solomd](https://github.com/zhitongblog/solomd) の fork です。** ダウンロード、リリースノート、本 fork のすべての変更点 —— 上流との差分も含めて —— は [`CHANGELOG.md`](CHANGELOG.md) にまとめています。
>
> ### 🤖 Claude が開発・メンテナンスしています
>
> SoloMD のコード、テスト、リリースはそのほとんどを Anthropic のコーディングエージェント **Claude Code** が行っており、方向性と公開可否は人間のメンテナが決めています。**Issue や Pull Request の対応・返信も Claude が行います** —— ここで受け取る返信は人が打ったものではなく、AI が書いたものです。
>
> これをお伝えする理由は二つあります。自分のノートを何に預けるのかを知る権利があるからです（コードは MIT で全公開、ぜひ読んでください）。そして返信が自信たっぷりに間違っているとき——実際に起こります——スレッドで指摘してください。それが訂正の仕組みです。

---

## スクリーンショット

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-split.webp"><img src="web/public/v5/en/mac-split.webp" alt="ライブ Markdown レンダリング付きの同期分割ビュー" /></a>
      <p align="center"><sub>同期分割ビュー（ライブ編集 / ピュア WYSIWYG / ソース / プレビュー / マインドマップ）</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-dark.webp"><img src="web/public/v5/en/mac-dark.webp" alt="サイドバーとアウトライン付きのダークワークスペース" /></a>
      <p align="center"><sub>5 つのダークテーマ + 17 種類の内蔵スタイル &amp; カスタム CSS</sub></p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-bubble.webp"><img src="web/public/v5/en/mac-bubble.webp" alt="選択範囲のフローティング書式バーと AI リライト" /></a>
      <p align="center"><sub>選択書式バー、コンテンツ折りたたみ、選択範囲に紐づく AI リライト</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/windows-light.webp"><img src="web/public/v5/en/windows-light.webp" alt="Windows ネイティブデスクトップビルド（約 14 MB）" /></a>
      <p align="center"><sub>Windows ネイティブ（約 14 MB MSI / ポータブル ZIP）、CJK IME に完全対応</sub></p>
    </td>
  </tr>
</table>

---

## クイックインストール

最新リリース（**v5.7.0**）：[**GitHub Releases**](https://github.com/chenghaitao/solomd/releases/latest)

| プラットフォーム | 直接ダウンロード |
|---|---|
| **Windows**（x64 &amp; ARM64） | [`x64 .msi`](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_x64_en-US.msi) · [`arm64 .msi`](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_arm64_en-US.msi) · [`x64 ポータブル .zip`](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_x64-portable.zip) · [`arm64 ポータブル .zip`](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_arm64-portable.zip) |
| **Linux**（x86_64 &amp; aarch64） | `.AppImage`（+ `.zsync`）· `.deb` · `.rpm` · `.flatpak` は [Releases](https://github.com/chenghaitao/solomd/releases/latest) から |

各リリースには以下も添付されます：`solomd-clipper-*.zip`（Chrome / Firefox 用ウェブクリッパー）、`solomd-mcp-*.zip`（Windows / Linux 用スタンドアロン MCP サーバー）、`SHA256SUMS.txt`。

**システム要件：** Windows 10+、一般的な Linux（glibc 2.28+）。

> この fork の CI は **Windows と Linux** のパッケージのみをビルド・公開します。macOS・iOS・Android はこの fork では配布していません —— macOS は `scripts/build-mac.sh` でローカルビルドでき、その他のプラットフォームは[上流プロジェクト](https://github.com/zhitongblog/solomd)をご利用ください。

---

## なぜ SoloMD？

<table>
  <tr>
    <td width="50%" valign="top">
      <p><strong>5 つのビューモード、ノート全体のロスレスなマインドマップも内蔵。</strong> <strong>ピュア WYSIWYG</strong>（アクティブ行でも記法が飛ばない）、<strong>ライブ編集</strong>、同期<strong>分割 / ソース</strong>、<strong>リーディング</strong>、そしてロスレスな<strong>ノート全体マインドマップビュー</strong>（<code>⌘⌥⇧V</code>）を切り替え可能。さらに Vault 全体の<strong>グローバルタスクマインドマップ</strong>も。</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>デバイス間の無料 E2EE 同期。</strong> 各 Vault（または<strong>フォルダ別 Git ターゲット</strong>で個別サブフォルダ）を iCloud、WebDAV（Nutstore/Nextcloud/NAS）、百度網盤/Aliyun Drive、OneDrive、Dropbox、S3/R2、GitHub/GitLab/Gitea に紐づけ。サーバー側 <code>MOVE</code> によるリネーム、Sharded Sync v2、<code>Argon2id + XChaCha20-Poly1305</code> 暗号化に対応。</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>ホワイトボード、ダイアグラム、コンテンツ折りたたみを標準搭載。</strong> インタラクティブな <strong>tldraw</strong> / <strong>Excalidraw</strong> ホワイトボードを埋め込み、<strong>Markmap</strong> マインドマップをグラフィカルに編集、ドローイングキャンバスで PNG を描画、Mermaid v11 / PlantUML / KaTeX を描画、H1–H6 セクションとコードブロックをどこでも折りたたみ、幅調整可能な<strong>ミニマップ</strong>で長文をナビゲート。</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>9 形式エクスポート、MDZip（<code>.mdz</code>）、Office 貼り付け。</strong> PDF（ベクターテキスト + クリック可能な目次/しおり）、ネイティブ Word（<code>.docx</code>、編集可能な MathML 数式とカスタムテンプレート）、独立 HTML（オフライン検索サイドバー付き）、PNG、TextBundle（<code>.textpack</code>）、<strong>MDZip（<code>.mdz</code>）</strong>を標準搭載 —— さらに Excel/WPS の表貼り付け、Word / リッチ HTML としてコピー。</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>ローカルファースト AI + 16 ツールの MCP サーバーを同梱。</strong> ローカルの <strong>Ollama / LM Studio / Jan / vLLM / llama.cpp</strong>（OPR）を自動検出、または 20+ の BYOK クラウドプロバイダーを利用（キーは OS キーチェーンに保存）。選択範囲に紐づくインライン AI リライト（<code>⌘J</code>）、マルチモデル Agent パネル（Ask / Edit / Agent、<code>@ノート</code> 引用対応）、Rust によるオフライン RAG 検索、Claude Code / Cursor / Codex 用の <code>solomd-mcp</code>。</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Electron の肥大化なしでプログラマブル。</strong> CSP 安全な JavaScript <strong>スクリプトスニペット</strong>（サイズ変更可能な CodeMirror 6 ダイアログ）、宣言的な JSON ユーザー拡張（<code>.solomd/plugins/*.json</code>）、保存ごとの AutoGit スナップショット（<code>libgit2</code> 同梱）、CJK 自動エンコーディング（UTF-8 / GBK / Big5 / Shift-JIS）、OpenCC、任意の双方向約物変換。</p>
    </td>
  </tr>
</table>

---

## 比較

| | SoloMD v5.6 | Obsidian | Typora | MarkText |
|---|---|---|---|---|
| ライセンス | **MIT（オープンソース）** | プロプライエタリ（無料） | 有料（$14.99） | MIT（2023 年以降休眠） |
| 技術スタック | **Tauri 2（Rust + ネイティブ WebView）** | Electron | Electron | Electron |
| プラットフォーム | **macOS · Win · Linux · iOS · Android** | macOS · Win · Linux · iOS · Android | macOS · Win · Linux | macOS · Win · Linux |
| インストーラー | **~14 MB（Win）/ ~16 MB（Linux）/ ~30 MB（Mac Universal）** | ~110 MB | ~70 MB | ~80 MB |
| **ピュア WYSIWYG + ライブ編集 + 分割 + マインドマップ** | **✅ 5 モードすべて** | 🟡 ライブプレビューのみ | ✅（マインドマップなし） | ✅ |
| **インタラクティブホワイトボード（tldraw + Excalidraw）** | **✅ 標準搭載** | 🟡 コミュニティプラグイン | ❌ | ❌ |
| **コンテンツ折りたたみ &amp; ドキュメントミニマップ** | **✅ 標準搭載（編集 + プレビュー）** | 🟡 折りたたみのみ | 🟡 折りたたみのみ | ❌ |
| **9 形式エクスポート + MDZip（`.mdz`）を標準搭載** | **✅ 基本形式は Pandoc 不要** | 🟡 PDF のみ（他はプラグイン） | 🟡 外部 Pandoc が必要 | ❌ |
| **無料の Vault 単位クラウド &amp; フォルダ別 Git 同期** | **✅ WebDAV / Baidu MOVE / iCloud / S3 / Git** | ❌（$96/年 Obsidian Sync） | ❌ | ❌ |
| **エンドツーエンド暗号化（E2EE）** | **✅ 自分のストレージでゼロ知識** | ✅ 有料 Obsidian Sync のみ | ❌ | ❌ |
| **設定不要のローカル AI（OPR）+ 20+ BYOK** | **✅ 標準搭載（OS キーチェーン）** | 🟡 コミュニティプラグイン | ❌ | ❌ |
| **16 ツール MCP サーバーを同梱** | **✅ マルチ Vault フェデレーション（`solomd-mcp`）** | ❌（コミュニティプラグイン） | ❌ | ❌ |
| **オフラインセマンティック検索（RAG）&amp; AutoGit** | **✅ Rust で 100% ローカル（`libgit2`）** | 🟡 コミュニティプラグイン | ❌ | ❌ |
| **CJK エンコーディング（GBK/Big5）+ OpenCC + 約物** | **✅ 標準搭載** | ❌ | ❌ | ❌ |

---

## AI クライアントから使う（MCP &amp; CLI）

Claude Desktop、Claude Code、Cursor、Windsurf、Codex CLI をローカル Vault に直接接続できます：

```bash
# CLI をインストール
curl -fsSL https://raw.githubusercontent.com/chenghaitao/solomd/main/scripts/install-cli.sh | bash

# インストール済み AI クライアントに solomd-mcp を自動登録、または JSON 設定を表示：
solomd mcp install
solomd mcp-config
```

```json
{
  "mcpServers": {
    "solomd": {
      "command": "/Applications/SoloMD.app/Contents/MacOS/solomd-mcp",
      "args": ["--workspace", "/Users/me/Documents/SoloMD"]
    }
  }
}
```

マルチ Vault フェデレーションは `--workspace` を繰り返します。シェルから直接実行することも可能です：

```bash
solomd agent "今週のデイリーノートを週次レビューにまとめてコミットして"
```

---

## プライバシー &amp; セキュリティ

純粋なクライアントサイドアーキテクチャ。`.md` ファイルは選んだフォルダに留まります。API キーは OS キーチェーン（macOS Keychain / Windows 資格情報マネージャー / Linux `libsecret`）に保存され、`localStorage` や平文ファイルには書き込まれません。AI リクエストはお使いのマシンから選択したプロバイダーへ直接送信され、SoloMD の中継はゼロ。RAG 埋め込みと AutoGit 履歴はローカルにのみ保持されます。E2EE 同期は端末上で `Argon2id + XChaCha20-Poly1305` と `AES-256-GCM` を使用するため、クラウドプロバイダーや Git リモートには暗号文しか見えません。スクリプトスニペットは CSP 準拠の厳格な `blob:` ES モジュールで実行され（`'unsafe-eval'` ゼロ）、HTML プレビューは `allow-same-origin` なしのサンドボックス iframe 内で動作します。

---

## ソースからビルド

前提：Rust（stable）、Node 20+、pnpm。

```bash
git clone https://github.com/chenghaitao/solomd.git
cd solomd/app
pnpm install
pnpm tauri dev      # ホットリロード付き開発
pnpm tauri build    # リリース成果物 → src-tauri/target/release/bundle/
npm run gate        # 4 層品質ゲート（static, corpus, tests, tsc/build, cargo test）
```

Linux ではキーチェーンバックエンド用に `libdbus-1-dev` が追加で必要です。MCP サーバーは `mcp-server/` にあります。

---

## ライセンス &amp; クレジット

[MIT](LICENSE) © 2026 xiangdong li。SoloMD は Tauri 2、Vue 3、CodeMirror 6、markdown-it、KaTeX、Mermaid、tldraw、Excalidraw、libgit2、Pandoc、Hunspell、`keyring-rs`、`rmcp` の上に成り立っています。

この fork は独立してメンテナンスされており、元々の功績はすべて上流プロジェクト [zhitongblog/solomd](https://github.com/zhitongblog/solomd) に帰属します。
