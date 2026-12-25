<div align="center">

# SoloMD

**All the calm of Typora. Plus free E2EE sync, whole-note mindmap, whiteboards, 9-format export & local AI + MCP — in ~15 MB.**

<p>
  <a href="README.zh.md">简体中文</a> ·
  <a href="README.ja.md">日本語</a> ·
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
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><img src="https://img.shields.io/github/v/release/chenghaitao/solomd?style=flat-square&color=ff9f40" alt="Latest release" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/chenghaitao/solomd?style=flat-square&color=orange" alt="MIT License" /></a>
  <a href="https://github.com/chenghaitao/solomd/releases"><img src="https://img.shields.io/github/downloads/chenghaitao/solomd/total?style=flat-square" alt="Downloads" /></a>
  <a href="https://github.com/chenghaitao/solomd/stargazers"><img src="https://img.shields.io/github/stars/chenghaitao/solomd?style=flat-square&logo=github&color=yellow" alt="GitHub stars" /></a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><strong>⬇ Download v5.7.0</strong></a>
</p>

<p>
  <a href="web/public/v5/en/mac-light.webp">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="web/public/v5/en/mac-dark.webp" />
      <img src="web/public/v5/en/mac-light.webp" width="900" alt="SoloMD — calm local-first Markdown editor with live WYSIWYG, minimap, file tree, and AI workspace" />
    </picture>
  </a>
</p>
<p><sub>Native Tauri 2 + Rust + Vue 3 + CodeMirror 6. Zero Electron, zero accounts, zero subscriptions — your notes stay plain <code>.md</code> files on disk.</sub></p>

</div>

---

> **This is a fork of [zhitongblog/solomd](https://github.com/zhitongblog/solomd).** Downloads, release notes and every local change — including how this fork differs from upstream — are in [`CHANGELOG.md`](CHANGELOG.md).
>
> ### 🤖 Built and maintained by Claude
>
> SoloMD is written, tested and released almost entirely by **Claude Code**, Anthropic's coding agent, working under a human maintainer who sets the direction and decides what ships. **Issues and pull requests are triaged and answered by Claude as well** — the replies you get here are written by an AI, not typed by a person.
>
> We are telling you this for two reasons. You should know what you are trusting with your notes: read the code, it is MIT and all of it is public. And when a reply is confidently wrong — it happens — say so in the thread. That correction is the mechanism.

---

## Screenshots

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-split.webp"><img src="web/public/v5/en/mac-split.webp" alt="Synced Split View with live Markdown rendering" /></a>
      <p align="center"><sub>Synced Split View (Live Edit / Pure WYSIWYG / Source / Preview / Mindmap)</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-dark.webp"><img src="web/public/v5/en/mac-dark.webp" alt="Dark mode workspace with sidebar & outline" /></a>
      <p align="center"><sub>5 Dark Themes + 17 Built-in Styles &amp; Custom CSS</sub></p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-bubble.webp"><img src="web/public/v5/en/mac-bubble.webp" alt="Floating selection formatting bubble & AI rewrite" /></a>
      <p align="center"><sub>Selection Formatting Bubble, Content Folding &amp; Anchored AI Rewrite</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/windows-light.webp"><img src="web/public/v5/en/windows-light.webp" alt="Windows native desktop build (~14 MB)" /></a>
      <p align="center"><sub>Windows Native (~14 MB MSI / Portable ZIP) with Full CJK IME Guard</sub></p>
    </td>
  </tr>
</table>

---

## Quick Install

Latest release (**v5.7.0**): [**GitHub Releases**](https://github.com/chenghaitao/solomd/releases/latest)

| Platform | Direct Download |
|---|---|
| **Windows** (x64 &amp; ARM64) | [`x64 .msi`](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_x64_en-US.msi) · [`arm64 .msi`](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_arm64_en-US.msi) · [`x64 portable .zip`](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_x64-portable.zip) · [`arm64 portable .zip`](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_arm64-portable.zip) |
| **Linux** (x86_64 &amp; aarch64) | `.AppImage` (+ `.zsync`) · `.deb` · `.rpm` · `.flatpak` on [Releases](https://github.com/chenghaitao/solomd/releases/latest) |

Also attached to every release: `solomd-clipper-*.zip` (Chrome / Firefox web clipper), `solomd-mcp-*.zip` (standalone MCP server for Windows / Linux), and `SHA256SUMS.txt`.

**System requirements:** Windows 10+, mainstream Linux (glibc 2.28+).

> This fork's CI builds and publishes **Windows and Linux** packages. macOS, iOS and Android are not distributed by this fork — macOS can be built locally with `scripts/build-mac.sh`, and the other platforms are available from the [upstream project](https://github.com/zhitongblog/solomd).

---

## Why SoloMD?

<table>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Five view modes, including Whole-Note Mindmap.</strong> Switch between <strong>Pure WYSIWYG</strong> (zero syntax jump on active line), <strong>Live Edit</strong>, synced <strong>Split / Source</strong>, <strong>Reading</strong>, and lossless <strong>Whole-Note Mindmap View</strong> (<code>⌘⌥⇧V</code>) — plus a <strong>Global Tasks Mindmap</strong> across your whole vault.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Free E2EE sync across your devices.</strong> Bind each vault (or individual subfolder via <strong>Per-Folder Git Targets</strong>) to iCloud, WebDAV (Nutstore/Nextcloud/NAS), Baidu/Aliyun Drive, OneDrive, Dropbox, S3/R2, or GitHub/GitLab/Gitea — with server-side <code>MOVE</code> renames, Sharded Sync v2, and <code>Argon2id + XChaCha20-Poly1305</code> encryption.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Whiteboards, diagrams &amp; content folding built in.</strong> Embed interactive <strong>tldraw</strong> &amp; <strong>Excalidraw</strong> whiteboards, edit <strong>Markmap</strong> mind maps graphically, sketch PNGs on the Drawing Canvas, render Mermaid v11 / PlantUML / KaTeX, fold H1–H6 sections &amp; code blocks everywhere, and navigate long notes with the adjustable <strong>Minimap</strong>.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>9-format export, MDZip (<code>.mdz</code>) &amp; Office paste.</strong> Built-in export to PDF (vector text + clickable TOC/bookmarks), native Word (<code>.docx</code> with editable MathML equations &amp; custom templates), standalone HTML (with offline search sidebar), PNG, TextBundle (<code>.textpack</code>), and <strong>MDZip (<code>.mdz</code>)</strong> — plus Excel/WPS table paste &amp; Copy as Word / Rich HTML.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Local-first AI + bundled 16-tool MCP server.</strong> Auto-discover local <strong>Ollama / LM Studio / Jan / vLLM / llama.cpp</strong> (OPR) or use 20+ BYOK cloud providers (keys in OS keychain). Inline selection-anchored AI rewrite (<code>⌘J</code>), multi-model Agent Panel (Ask / Edit / Agent with <code>@note</code> citations), offline Rust RAG search, and <code>solomd-mcp</code> for Claude Code, Cursor &amp; Codex.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Programmable without Electron bloat.</strong> CSP-safe JavaScript <strong>Script Snippets</strong> edited in a resizable CodeMirror 6 dialog, declarative JSON user extensions (<code>.solomd/plugins/*.json</code>), AutoGit snapshots on every save (vendored <code>libgit2</code>), CJK auto-encoding (UTF-8 / GBK / Big5 / Shift-JIS), OpenCC, and optional bilingual punctuation conversion.</p>
    </td>
  </tr>
</table>

---

## Compared

| | SoloMD v5.6 | Obsidian | Typora | MarkText |
|---|---|---|---|---|
| License | **MIT (Open Source)** | Proprietary (free) | Paid ($14.99) | MIT (dormant since 2023) |
| Stack | **Tauri 2 (Rust + native WebView)** | Electron | Electron | Electron |
| Platforms | **macOS · Win · Linux · iOS · Android** | macOS · Win · Linux · iOS · Android | macOS · Win · Linux | macOS · Win · Linux |
| Installer | **~14 MB (Win) / ~16 MB (Linux) / ~30 MB (Mac Universal)** | ~110 MB | ~70 MB | ~80 MB |
| **Pure WYSIWYG + Live Edit + Split + Mindmap** | **✅ All 5 modes** | 🟡 Live Preview only | ✅ (no Mindmap) | ✅ |
| **Interactive Whiteboards (tldraw + Excalidraw)** | **✅ Built in** | 🟡 Community plugins | ❌ | ❌ |
| **Content Folding &amp; Document Minimap** | **✅ Built in (Edit + Preview)** | 🟡 Folding only | 🟡 Folding only | ❌ |
| **Built-in 9-Format Export + MDZip (`.mdz`)** | **✅ Zero Pandoc required for core formats** | 🟡 PDF only (plugins for others) | 🟡 Requires external Pandoc | ❌ |
| **Free Vault-Scoped Cloud &amp; Per-Folder Git Sync** | **✅ WebDAV / Baidu MOVE / iCloud / S3 / Git** | ❌ ($96/yr Obsidian Sync) | ❌ | ❌ |
| **End-to-End Encryption (E2EE)** | **✅ Zero-knowledge on your own storage** | ✅ Paid Obsidian Sync only | ❌ | ❌ |
| **Zero-Config Local AI (OPR) + 20+ BYOK** | **✅ Built in (OS keychain)** | 🟡 Community plugins | ❌ | ❌ |
| **Bundled 16-Tool MCP Server** | **✅ Multi-vault federation (`solomd-mcp`)** | ❌ (community plugins) | ❌ | ❌ |
| **Offline Semantic Search (RAG) &amp; AutoGit** | **✅ 100% local in Rust (`libgit2`)** | 🟡 Community plugins | ❌ | ❌ |
| **CJK Encodings (GBK/Big5) + OpenCC + Punctuation** | **✅ Built in** | ❌ | ❌ | ❌ |

---

## Use It with AI Clients (MCP &amp; CLI)

Connect Claude Desktop, Claude Code, Cursor, Windsurf, or Codex CLI directly to your local vault:

```bash
# Install the CLI
curl -fsSL https://raw.githubusercontent.com/chenghaitao/solomd/main/scripts/install-cli.sh | bash

# Auto-register solomd-mcp across installed AI clients, or print JSON config:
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

For multi-vault federation, repeat `--workspace`. Or run directly from your shell:

```bash
solomd agent "Summarize this week's daily notes into a weekly review and commit"
```

---

## Privacy &amp; Security

Pure client-side architecture. Your `.md` files stay in the folder you chose. API keys live in the OS keychain (macOS Keychain / Windows Credential Manager / Linux `libsecret`), never in `localStorage` or plaintext files. AI requests go directly from your machine to the provider you picked — zero SoloMD relay. RAG embeddings and AutoGit history stay local-only. E2EE sync uses `Argon2id + XChaCha20-Poly1305` and `AES-256-GCM` on-device so cloud providers and Git remotes see only ciphertext. Script snippets run via strict CSP-compliant `blob:` ES modules (zero `'unsafe-eval'`), and HTML previews run in sandboxed iframes without `allow-same-origin`.

---

## Build from Source

Prereqs: Rust (stable), Node 20+, pnpm.

```bash
git clone https://github.com/chenghaitao/solomd.git
cd solomd/app
pnpm install
pnpm tauri dev      # dev with hot reload
pnpm tauri build    # release artifacts → src-tauri/target/release/bundle/
npm run gate        # run the 4-layer quality gate (static, corpus, tests, tsc/build, cargo test)
```

Linux additionally needs `libdbus-1-dev` for the keychain backend. The MCP server lives in `mcp-server/`.

---

## License &amp; Credits

[MIT](LICENSE) © 2026 xiangdong li. SoloMD stands on Tauri 2, Vue 3, CodeMirror 6, markdown-it, KaTeX, Mermaid, tldraw, Excalidraw, libgit2, Pandoc, Hunspell, `keyring-rs`, and `rmcp`.

This fork is maintained independently; all original credit belongs to the upstream project [zhitongblog/solomd](https://github.com/zhitongblog/solomd).
