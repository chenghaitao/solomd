<div align="center">

# SoloMD

**不止于 Typora 的安静手感 —— 约 15 MB 的开源 Markdown 知识库，免费端到端加密同步、整篇笔记思维导图、白板、9 格式导出与本地 AI + MCP。**

<p>
  <a href="README.md">English</a> ·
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
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><img src="https://img.shields.io/github/v/release/chenghaitao/solomd?style=flat-square&color=ff9f40&label=最新版本" alt="最新版本" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/chenghaitao/solomd?style=flat-square&color=orange" alt="MIT 协议" /></a>
  <a href="https://github.com/chenghaitao/solomd/releases"><img src="https://img.shields.io/github/downloads/chenghaitao/solomd/total?style=flat-square&label=下载量" alt="下载量" /></a>
  <a href="https://github.com/chenghaitao/solomd/stargazers"><img src="https://img.shields.io/github/stars/chenghaitao/solomd?style=flat-square&logo=github&color=yellow&label=Stars" alt="GitHub Stars" /></a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><strong>⬇ 下载 v5.7.0</strong></a>
</p>

<p>
  <a href="web/public/v5/mac-light.webp">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="web/public/v5/mac-dark.webp" />
      <img src="web/public/v5/mac-light.webp" width="900" alt="SoloMD — 极简轻量本地优先 Markdown 编辑器与知识库" />
    </picture>
  </a>
</p>
<p><sub>基于 Tauri 2 + Rust + Vue 3 + CodeMirror 6，非 Electron、无账号、无订阅 —— 你的笔记永远是硬盘里普通的 <code>.md</code> 文件。</sub></p>

</div>

---

> **本仓库是 [zhitongblog/solomd](https://github.com/zhitongblog/solomd) 的 fork。** 下载、发布说明以及本 fork 的每次改动——包括与上游的功能差异——都记在 [`CHANGELOG.md`](CHANGELOG.md)。
>
> ### 🤖 由 Claude 开发与维护
>
> SoloMD 的代码、测试和发版几乎全部由 Anthropic 的编码智能体 **Claude Code** 完成，由一位人类维护者把握方向、决定发什么。**issue 和 PR 也是由 Claude 处理和回复的** —— 你在这里收到的回复是 AI 写的，不是人一个字一个字敲的。
>
> 说明这件事有两个理由。你有权知道自己把笔记交给了什么：代码是 MIT 的，全部公开，欢迎自己读。另外，当回复信誓旦旦却是错的时候——这确实会发生——请直接在帖子里指出来。纠正机制就是这个。

---

## 界面实拍

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/mac-split.webp"><img src="web/public/v5/mac-split.webp" alt="同步分屏与实时渲染" /></a>
      <p align="center"><sub>五种视图模式（纯粹所见即所得 / 实时编辑 / 分屏源码 / 预览阅读 / 整篇笔记思维导图）</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/mac-dark.webp"><img src="web/public/v5/mac-dark.webp" alt="深色主题与目录大纲" /></a>
      <p align="center"><sub>5 套深色主题 + 17 套内置风格与自定义主题 CSS</sub></p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/mac-bubble.webp"><img src="web/public/v5/mac-bubble.webp" alt="选中气泡栏与行内 AI 改写" /></a>
      <p align="center"><sub>选中快捷气泡栏、全模式内容折叠与选区锚定 AI 改写</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/windows-light.webp"><img src="web/public/v5/windows-light.webp" alt="Windows 约 14MB 轻量原生客户端" /></a>
      <p align="center"><sub>Windows 原生（约 14 MB MSI / 便携版），深度适配中文输入法</sub></p>
    </td>
  </tr>
</table>

---

## 快速安装

最新版本（**v5.7.0**）：[**GitHub Releases**](https://github.com/chenghaitao/solomd/releases/latest)

| 平台 | 直链下载 |
|---|---|
| **Windows**（x64 &amp; ARM64） | [`x64 .msi`](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_x64_en-US.msi) · [`arm64 .msi`](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_arm64_en-US.msi) · [`x64 便携版 .zip`](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_x64-portable.zip) · [`arm64 便携版 .zip`](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_arm64-portable.zip) |
| **Linux**（x86_64 &amp; aarch64） | `.AppImage`（含 `.zsync`）· `.deb` · `.rpm` · `.flatpak` 见 [发布页](https://github.com/chenghaitao/solomd/releases/latest) |

每个 release 还附带：`solomd-clipper-*.zip`（Chrome / Firefox 网页剪藏插件）、`solomd-mcp-*.zip`（Windows / Linux 独立 MCP 服务）以及 `SHA256SUMS.txt`。

**系统要求：** Windows 10+、主流 Linux（支持 glibc 2.28）。

> 本 fork 的 CI 仅构建并发布 **Windows 与 Linux** 安装包。macOS、iOS 和 Android 不由本 fork 分发 —— macOS 可用 `scripts/build-mac.sh` 在本地自行构建，其余平台请使用[上游项目](https://github.com/zhitongblog/solomd)。

---

## 为什么选择 SoloMD？

<table>
  <tr>
    <td width="50%" valign="top">
      <p><strong>五种视图，内置整篇笔记无损思维导图。</strong> 在<strong>纯粹所见即所得</strong>（光标行也不跳语法符号）、<strong>实时编辑</strong>、<strong>分屏源码</strong>、<strong>阅读模式</strong>与<strong>整篇笔记思维导图视图</strong>（<code>⌘⌥⇧V</code>）之间一键切换，还支持一键查看全库<strong>全局任务思维导图</strong>。</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>免费端到端加密同步，不收月租。</strong> 支持 iCloud、坚果云/Nextcloud/群晖 WebDAV、百度网盘/阿里云盘、OneDrive、Dropbox、S3/R2 以及<strong>按文件夹配置多个 Git 同步目标</strong>；WebDAV 与百度网盘重命名直走服务端 <code>MOVE</code>，内置分片同步 v2 与 <code>Argon2id + XChaCha20-Poly1305</code> 零知识加密。</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>白板、图表、内容折叠与文档缩略图全内置。</strong> 原生嵌入 <strong>tldraw</strong> 与 <strong>Excalidraw</strong> 交互白板、<strong>Markmap</strong> 图形化导图编辑器与手绘 PNG 画板；全模式支持 H1–H6 标题与代码块折叠、可调宽度的<strong>文档缩略图（Minimap）</strong>，以及 Mermaid v11 / PlantUML / KaTeX 公式渲染。</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>9 格式直出导出、MDZip（<code>.mdz</code>）与办公粘贴。</strong> 无需安装 Pandoc 即可导出矢量 PDF（含页码目录与书签）、原生 Word（<code>.docx</code> 可编辑 MathML 公式 + 自定义模板）、带离线搜索侧栏的独立 HTML、高清长图、TextBundle（<code>.textpack</code>）与 <strong>MDZip（<code>.mdz</code>）</strong>；支持 Excel/WPS 直接贴表格及复制为 Word / 公众号富文本。</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>本地优先 AI + 内置 16 工具 MCP 服务。</strong> 自动发现本机 <strong>Ollama / LM Studio / Jan / vLLM / llama.cpp</strong>（OPR），或接入 20+ 家 BYOK 云服务（密钥存系统钥匙串）。选区锚定行内 AI 改写（<code>⌘J</code>）、多模型 Agent 面板（Ask / Edit / Agent，支持 <code>@笔记</code> 引用）、离线 Rust 语义检索，以及供 Claude Code、Cursor、Codex 使用的 <code>solomd-mcp</code>。</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>可编程，却没有 Electron 的臃肿。</strong> CSP 安全的 JavaScript <strong>脚本片段</strong>、可调尺寸的 CodeMirror 6 编辑对话框、声明式 JSON 用户扩展（<code>.solomd/plugins/*.json</code>）、每次保存的 AutoGit 快照（内嵌 <code>libgit2</code>）、CJK 编码自动识别（UTF-8 / GBK / Big5 / Shift-JIS）、OpenCC 与可选中英标点转换。</p>
    </td>
  </tr>
</table>

---

## 横向对比

| | SoloMD v5.6 | Obsidian | Typora | MarkText |
|---|---|---|---|---|
| 协议 | **MIT（开源）** | 闭源（免费） | 付费（$14.99） | MIT（2023 年起停更） |
| 技术栈 | **Tauri 2（Rust + 原生 WebView）** | Electron | Electron | Electron |
| 平台 | **macOS · Win · Linux · iOS · Android** | macOS · Win · Linux · iOS · Android | macOS · Win · Linux | macOS · Win · Linux |
| 安装包 | **~14 MB（Win）/ ~16 MB（Linux）/ ~30 MB（Mac 通用）** | ~110 MB | ~70 MB | ~80 MB |
| **纯粹所见即所得 + 实时编辑 + 分屏 + 思维导图** | **✅ 5 种模式全支持** | 🟡 仅实时预览 | ✅（无导图） | ✅ |
| **交互白板（tldraw + Excalidraw）** | **✅ 内置** | 🟡 社区插件 | ❌ | ❌ |
| **内容折叠与文档缩略图** | **✅ 内置（编辑 + 预览）** | 🟡 仅折叠 | 🟡 仅折叠 | ❌ |
| **内置 9 格式导出 + MDZip（`.mdz`）** | **✅ 核心格式无需 Pandoc** | 🟡 仅 PDF（其余靠插件） | 🟡 依赖外部 Pandoc | ❌ |
| **免费库级云同步与分目录 Git 同步** | **✅ WebDAV / 百度 MOVE / iCloud / S3 / Git** | ❌（$96/年 Obsidian Sync） | ❌ | ❌ |
| **端到端加密（E2EE）** | **✅ 自有存储上的零知识加密** | ✅ 仅付费 Obsidian Sync | ❌ | ❌ |
| **零配置本地 AI（OPR）+ 20+ BYOK** | **✅ 内置（系统钥匙串）** | 🟡 社区插件 | ❌ | ❌ |
| **内置 16 工具 MCP 服务** | **✅ 多 vault federation（`solomd-mcp`）** | ❌（社区插件） | ❌ | ❌ |
| **离线语义检索（RAG）与 AutoGit** | **✅ 100% Rust 本地实现（`libgit2`）** | 🟡 社区插件 | ❌ | ❌ |
| **CJK 编码（GBK/Big5）+ OpenCC + 标点转换** | **✅ 内置** | ❌ | ❌ | ❌ |

---

## 接入 AI 客户端（MCP 与 CLI）

将 Claude Desktop、Claude Code、Cursor、Windsurf 或 Codex CLI 直接连到你的本地 vault：

```bash
# 安装命令行工具
curl -fsSL https://raw.githubusercontent.com/chenghaitao/solomd/main/scripts/install-cli.sh | bash

# 一键写入本机已安装的 AI 客户端，或打印 MCP 配置片段：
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

多 vault 联邦只需重复 `--workspace`。也可以直接在终端里运行：

```bash
solomd agent "把这周的日记整理成周报并提交"
```

---

## 隐私与安全

纯客户端架构。你的 `.md` 文件始终留在你选择的文件夹里。API Key 存在系统钥匙串（macOS Keychain / Windows 凭据管理器 / Linux `libsecret`），从不写入 `localStorage` 或明文文件。AI 请求从你的机器直连所选服务商 —— 不经过任何 SoloMD 中继。RAG 向量与 AutoGit 历史只存在本地。E2EE 同步在设备端使用 `Argon2id + XChaCha20-Poly1305` 与 `AES-256-GCM`，云服务与 Git 远端只能看到密文。脚本片段通过严格 CSP 兼容的 `blob:` ES 模块运行（零 `'unsafe-eval'`），HTML 预览运行在不含 `allow-same-origin` 的沙箱 iframe 中。

---

## 从源码编译

前置条件：Rust（stable）、Node 20+、pnpm。

```bash
git clone https://github.com/chenghaitao/solomd.git
cd solomd/app
pnpm install
pnpm tauri dev      # 带热更新的开发模式
pnpm tauri build    # 发布产物 → src-tauri/target/release/bundle/
npm run gate        # 运行四层质量门禁（static、corpus、tests、tsc/build、cargo test）
```

Linux 还需要 `libdbus-1-dev` 以支持钥匙串后端。MCP 服务位于 `mcp-server/`。

---

## License &amp; 致谢

[MIT](LICENSE) © 2026 xiangdong li。SoloMD 建立在 Tauri 2、Vue 3、CodeMirror 6、markdown-it、KaTeX、Mermaid、tldraw、Excalidraw、libgit2、Pandoc、Hunspell、`keyring-rs` 与 `rmcp` 之上。

本 fork 独立维护，全部原始著作权与功劳归上游项目 [zhitongblog/solomd](https://github.com/zhitongblog/solomd)。
