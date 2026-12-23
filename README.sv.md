<div align="center">

# SoloMD

**Allt lugnet från Typora. Plus gratis E2EE-synk, mindmap för hela anteckningen, whiteboards, export i 9 format & lokal AI + MCP — på ~15 MB.**

<p>
  <a href="README.md">English</a> ·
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
  <a href="README.uk.md">Українська</a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><img src="https://img.shields.io/github/v/release/chenghaitao/solomd?style=flat-square&color=ff9f40" alt="Senaste versionen" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/chenghaitao/solomd?style=flat-square&color=orange" alt="MIT-licens" /></a>
  <a href="https://github.com/chenghaitao/solomd/releases"><img src="https://img.shields.io/github/downloads/chenghaitao/solomd/total?style=flat-square" alt="Nedladdningar" /></a>
  <a href="https://github.com/chenghaitao/solomd/stargazers"><img src="https://img.shields.io/github/stars/chenghaitao/solomd?style=flat-square&logo=github&color=yellow" alt="GitHub Stars" /></a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><strong>⬇ Ladda ner v5.6.6</strong></a>
</p>

<p>
  <a href="web/public/v5/en/mac-light.webp">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="web/public/v5/en/mac-dark.webp" />
      <img src="web/public/v5/en/mac-light.webp" width="900" alt="SoloMD — lugn local-first Markdown-redigerare med live-WYSIWYG, minimap, filträd och AI-arbetsyta" />
    </picture>
  </a>
</p>
<p><sub>Inbyggt Tauri 2 + Rust + Vue 3 + CodeMirror 6. Noll Electron, noll konton, noll prenumerationer — dina anteckningar förblir vanliga <code>.md</code>-filer på disk.</sub></p>

</div>

---

> **Det här repot är en fork av [zhitongblog/solomd](https://github.com/zhitongblog/solomd).** Nedladdningar, versionsnoteringar och alla lokala ändringar — inklusive hur denna fork skiljer sig från upstream — finns i [`CHANGELOG.md`](CHANGELOG.md).
>
> ### 🤖 Byggd och underhållen av Claude
>
> SoloMD skrivs, testas och släpps nästan helt av **Claude Code**, Anthropics kodagent, under en mänsklig underhållare som sätter riktningen och avgör vad som släpps. **Issues och pull requests hanteras och besvaras också av Claude** — svaren du får här är skrivna av en AI, inte knappade av en människa.
>
> Vi säger det av två skäl. Du bör veta vad du anförtror dina anteckningar: koden är MIT och helt offentlig, läs den. Och när ett svar är självsäkert fel — det händer — säg det i tråden. Den rättelsen är hela mekanismen.

---

## Skärmbilder

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-split.webp"><img src="web/public/v5/en/mac-split.webp" alt="Synkroniserad delad vy med live Markdown-rendering" /></a>
      <p align="center"><sub>Synkroniserad delad vy (live-redigering / ren WYSIWYG / källa / förhandsvisning / mindmap)</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-dark.webp"><img src="web/public/v5/en/mac-dark.webp" alt="Mörk arbetsyta med sidopanel och disposition" /></a>
      <p align="center"><sub>5 mörka teman + 17 inbyggda stilar &amp; anpassad CSS</sub></p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-bubble.webp"><img src="web/public/v5/en/mac-bubble.webp" alt="Flytande formateringsrad och AI-omskrivning" /></a>
      <p align="center"><sub>Formateringsrad för markering, innehållsinfällning &amp; förankrad AI-omskrivning</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/windows-light.webp"><img src="web/public/v5/en/windows-light.webp" alt="Native Windows-skrivbordsbygge (~14 MB)" /></a>
      <p align="center"><sub>Native Windows (~14 MB MSI / bärbar ZIP) med fullt CJK-IME-skydd</sub></p>
    </td>
  </tr>
</table>

---

## Snabbinstallation

Senaste versionen (**v5.6.6**): [**GitHub Releases**](https://github.com/chenghaitao/solomd/releases/latest)

| Plattform | Direkt nedladdning |
|---|---|
| **Windows** (x64 &amp; ARM64) | [`x64 .msi`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_x64_en-US.msi) · [`arm64 .msi`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_arm64_en-US.msi) · [`x64 bärbar .zip`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_x64-portable.zip) · [`arm64 bärbar .zip`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_arm64-portable.zip) |
| **Linux** (x86_64 &amp; aarch64) | `.AppImage` (+ `.zsync`) · `.deb` · `.rpm` · `.flatpak` på [Releases](https://github.com/chenghaitao/solomd/releases/latest) |

Varje release innehåller även: `solomd-clipper-*.zip` (webbklippare för Chrome / Firefox), `solomd-mcp-*.zip` (fristående MCP-server för Windows / Linux) och `SHA256SUMS.txt`.

**Systemkrav:** Windows 10+, vanliga Linux-distributioner (glibc 2.28+).

> Denna forks CI bygger och publicerar **Windows- och Linux**-paket. macOS, iOS och Android distribueras inte av denna fork — macOS kan byggas lokalt med `scripts/build-mac.sh`, och övriga plattformar finns hos [upstream-projektet](https://github.com/zhitongblog/solomd).

---

## Varför SoloMD?

<table>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Fem visningslägen, inklusive en förlustfri mindmap för hela anteckningen.</strong> Växla mellan <strong>ren WYSIWYG</strong> (inga syntaxhopp på aktiv rad), <strong>live-redigering</strong>, synkroniserad <strong>delad vy / källa</strong>, <strong>läsning</strong> och den förlustfria <strong>mindmap-vyn för hela anteckningen</strong> (<code>⌘⌥⇧V</code>) — plus en <strong>global uppgifts-mindmap</strong> för hela valvet.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Gratis E2EE-synk mellan dina enheter.</strong> Bind varje valv (eller enskilda undermappar via <strong>Git-mål per mapp</strong>) till iCloud, WebDAV (Nutstore/Nextcloud/NAS), Baidu/Aliyun Drive, OneDrive, Dropbox, S3/R2 eller GitHub/GitLab/Gitea — med server-side <code>MOVE</code>-bytning av namn, Sharded Sync v2 och <code>Argon2id + XChaCha20-Poly1305</code>-kryptering.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Whiteboards, diagram &amp; innehållsinfällning inbyggt.</strong> Bädda in interaktiva <strong>tldraw</strong>- och <strong>Excalidraw</strong>-whiteboards, redigera <strong>Markmap</strong>-mindmaps grafiskt, skissa PNG:er på ritytan, rendera Mermaid v11 / PlantUML / KaTeX, fäll in H1–H6-avsnitt och kodblock överallt, och navigera långa anteckningar med den justerbara <strong>minimapen</strong>.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Export i 9 format, MDZip (<code>.mdz</code>) &amp; Office-klistring.</strong> Inbyggd export till PDF (vektortext + klickbar innehållsförteckning/bokmärken), native Word (<code>.docx</code> med redigerbara MathML-ekvationer &amp; egna mallar), fristående HTML (med offlinesökfält), PNG, TextBundle (<code>.textpack</code>) och <strong>MDZip (<code>.mdz</code>)</strong> — plus Excel/WPS-tabellklistring &amp; kopiera som Word / Rich HTML.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Local-first AI + medföljande MCP-server med 16 verktyg.</strong> Hitta lokala <strong>Ollama / LM Studio / Jan / vLLM / llama.cpp</strong> automatiskt (OPR) eller använd 20+ BYOK-molnleverantörer (nycklar i OS-nyckelringen). AI-omskrivning förankrad i markeringen (<code>⌘J</code>), Agent-panel för flera modeller (Ask / Edit / Agent med <code>@anteckning</code>-citat), offline RAG-sökning i Rust och <code>solomd-mcp</code> för Claude Code, Cursor &amp; Codex.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Programmerbart utan Electron-tyngd.</strong> CSP-säkra JavaScript-<strong>skriptsnuttar</strong> i en storleksändringsbar CodeMirror 6-dialog, deklarativa JSON-tillägg (<code>.solomd/plugins/*.json</code>), AutoGit-ögonblicksbilder vid varje spara (medföljande <code>libgit2</code>), automatisk CJK-kodning (UTF-8 / GBK / Big5 / Shift-JIS), OpenCC och valfri tvåspråkig interpunktionsomvandling.</p>
    </td>
  </tr>
</table>

---

## Jämförelse

| | SoloMD v5.6 | Obsidian | Typora | MarkText |
|---|---|---|---|---|
| Licens | **MIT (öppen källkod)** | Proprietär (gratis) | Betald ($14.99) | MIT (vilande sedan 2023) |
| Teknik | **Tauri 2 (Rust + native WebView)** | Electron | Electron | Electron |
| Plattformar | **macOS · Win · Linux · iOS · Android** | macOS · Win · Linux · iOS · Android | macOS · Win · Linux | macOS · Win · Linux |
| Installationsstorlek | **~14 MB (Win) / ~16 MB (Linux) / ~30 MB (Mac Universal)** | ~110 MB | ~70 MB | ~80 MB |
| **Ren WYSIWYG + live-redigering + delad vy + mindmap** | **✅ Alla 5 lägen** | 🟡 Endast live-förhandsvisning | ✅ (ingen mindmap) | ✅ |
| **Interaktiva whiteboards (tldraw + Excalidraw)** | **✅ Inbyggt** | 🟡 Community-tillägg | ❌ | ❌ |
| **Innehållsinfällning &amp; dokumentminimap** | **✅ Inbyggt (redigering + förhandsvisning)** | 🟡 Endast infällning | 🟡 Endast infällning | ❌ |
| **Inbyggd export i 9 format + MDZip (`.mdz`)** | **✅ Ingen Pandoc för kärnformat** | 🟡 Endast PDF (tillägg för övrigt) | 🟡 Kräver extern Pandoc | ❌ |
| **Gratis molnsynk per valv &amp; Git per mapp** | **✅ WebDAV / Baidu MOVE / iCloud / S3 / Git** | ❌ (96 USD/år Obsidian Sync) | ❌ | ❌ |
| **Ände-till-ände-kryptering (E2EE)** | **✅ Zero-knowledge på egen lagring** | ✅ Endast betald Obsidian Sync | ❌ | ❌ |
| **Lokal AI utan konfiguration (OPR) + 20+ BYOK** | **✅ Inbyggt (OS-nyckelring)** | 🟡 Community-tillägg | ❌ | ❌ |
| **Medföljande MCP-server med 16 verktyg** | **✅ Multi-vault-federation (`solomd-mcp`)** | ❌ (community-tillägg) | ❌ | ❌ |
| **Offline semantisk sökning (RAG) &amp; AutoGit** | **✅ 100 % lokalt i Rust (`libgit2`)** | 🟡 Community-tillägg | ❌ | ❌ |
| **CJK-kodningar (GBK/Big5) + OpenCC + interpunktion** | **✅ Inbyggt** | ❌ | ❌ | ❌ |

---

## Använd med AI-klienter (MCP &amp; CLI)

Anslut Claude Desktop, Claude Code, Cursor, Windsurf eller Codex CLI direkt till ditt lokala valv:

```bash
# Installera CLI:t
curl -fsSL https://raw.githubusercontent.com/chenghaitao/solomd/main/scripts/install-cli.sh | bash

# Registrera solomd-mcp hos installerade AI-klienter, eller skriv ut JSON-konfigurationen:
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

Upprepa `--workspace` för federation över flera valv. Eller kör direkt i skalet:

```bash
solomd agent "Sammanfatta veckans dagsanteckningar till en veckosammanfattning och committa"
```

---

## Integritet &amp; säkerhet

Helt klientbaserad arkitektur. Dina `.md`-filer stannar i mappen du valde. API-nycklar finns i OS-nyckelringen (macOS Keychain / Windows Credential Manager / Linux `libsecret`), aldrig i `localStorage` eller klartextfiler. AI-anrop går direkt från din maskin till leverantören du valde — noll SoloMD-relä. RAG-embeddings och AutoGit-historik stannar enbart lokalt. E2EE-synk använder på enheten `Argon2id + XChaCha20-Poly1305` och `AES-256-GCM`, så molnleverantörer och Git-remotes ser bara chiffertext. Skriptsnuttar körs som strikt CSP-kompatibla `blob:`-ES-moduler (noll `'unsafe-eval'`), och HTML-förhandsvisningar i sandlådade iframes utan `allow-same-origin`.

---

## Bygg från källkod

Förkrav: Rust (stable), Node 20+, pnpm.

```bash
git clone https://github.com/chenghaitao/solomd.git
cd solomd/app
pnpm install
pnpm tauri dev      # utveckling med hot reload
pnpm tauri build    # release-artefakter → src-tauri/target/release/bundle/
npm run gate        # 4-lagers kvalitetsport (static, corpus, tests, tsc/build, cargo test)
```

Linux behöver dessutom `libdbus-1-dev` för nyckelringsbackenden. MCP-servern ligger i `mcp-server/`.

---

## Licens &amp; erkännanden

[MIT](LICENSE) © 2026 xiangdong li. SoloMD står på Tauri 2, Vue 3, CodeMirror 6, markdown-it, KaTeX, Mermaid, tldraw, Excalidraw, libgit2, Pandoc, Hunspell, `keyring-rs` och `rmcp`.

Denna fork underhålls oberoende; all ursprunglig ära tillhör upstream-projektet [zhitongblog/solomd](https://github.com/zhitongblog/solomd).
