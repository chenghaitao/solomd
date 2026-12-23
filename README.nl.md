<div align="center">

# SoloMD

**Alle rust van Typora. Plus gratis E2EE-synchronisatie, mindmap van de hele notitie, whiteboards, export in 9 formaten & lokale AI + MCP — in ~15 MB.**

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
  <a href="README.tr.md">Türkçe</a> ·
  <a href="README.sv.md">Svenska</a> ·
  <a href="README.uk.md">Українська</a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><img src="https://img.shields.io/github/v/release/chenghaitao/solomd?style=flat-square&color=ff9f40" alt="Nieuwste release" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/chenghaitao/solomd?style=flat-square&color=orange" alt="MIT-licentie" /></a>
  <a href="https://github.com/chenghaitao/solomd/releases"><img src="https://img.shields.io/github/downloads/chenghaitao/solomd/total?style=flat-square" alt="Downloads" /></a>
  <a href="https://github.com/chenghaitao/solomd/stargazers"><img src="https://img.shields.io/github/stars/chenghaitao/solomd?style=flat-square&logo=github&color=yellow" alt="GitHub Stars" /></a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><strong>⬇ Download v5.6.6</strong></a>
</p>

<p>
  <a href="web/public/v5/en/mac-light.webp">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="web/public/v5/en/mac-dark.webp" />
      <img src="web/public/v5/en/mac-light.webp" width="900" alt="SoloMD — rustige local-first Markdown-editor met live WYSIWYG, minimap, bestandsboom en AI-werkruimte" />
    </picture>
  </a>
</p>
<p><sub>Native Tauri 2 + Rust + Vue 3 + CodeMirror 6. Geen Electron, geen accounts, geen abonnementen — je notities blijven gewone <code>.md</code>-bestanden op schijf.</sub></p>

</div>

---

> **Deze repository is een fork van [zhitongblog/solomd](https://github.com/zhitongblog/solomd).** Downloads, release-opmerkingen en alle lokale wijzigingen — inclusief de verschillen met upstream — staan in [`CHANGELOG.md`](CHANGELOG.md).
>
> ### 🤖 Gebouwd en onderhouden door Claude
>
> SoloMD wordt vrijwel volledig geschreven, getest en uitgebracht door **Claude Code**, de coding-agent van Anthropic, onder een menselijke maintainer die de richting bepaalt en beslist wat er uitgaat. **Issues en pull requests worden ook door Claude behandeld en beantwoord**: de antwoorden die je hier krijgt zijn door een AI geschreven, niet door een mens getypt.
>
> We zeggen dit om twee redenen. Je hoort te weten waaraan je je notities toevertrouwt: de code is MIT en volledig openbaar, lees hem. En als een antwoord zelfverzekerd fout is — dat gebeurt — zeg het in de thread. Die correctie ís het mechanisme.

---

## Schermafbeeldingen

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-split.webp"><img src="web/public/v5/en/mac-split.webp" alt="Gesynchroniseerde gesplitste weergave met live Markdown-rendering" /></a>
      <p align="center"><sub>Gesynchroniseerde gesplitste weergave (Live bewerken / puur WYSIWYG / bron / voorbeeld / mindmap)</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-dark.webp"><img src="web/public/v5/en/mac-dark.webp" alt="Donkere werkruimte met zijbalk en overzicht" /></a>
      <p align="center"><sub>5 donkere thema's + 17 ingebouwde stijlen &amp; eigen CSS</sub></p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-bubble.webp"><img src="web/public/v5/en/mac-bubble.webp" alt="Zwevende selectie-opmaakbalk en AI-herschrijven" /></a>
      <p align="center"><sub>Selectie-opmaakbalk, inhoud inklappen &amp; verankerd AI-herschrijven</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/windows-light.webp"><img src="web/public/v5/en/windows-light.webp" alt="Native Windows-desktopbuild (~14 MB)" /></a>
      <p align="center"><sub>Windows native (~14 MB MSI / Portable ZIP) met volledige CJK-IME-bescherming</sub></p>
    </td>
  </tr>
</table>

---

## Snel installeren

Nieuwste versie (**v5.6.6**): [**GitHub Releases**](https://github.com/chenghaitao/solomd/releases/latest)

| Platform | Directe download |
|---|---|
| **Windows** (x64 &amp; ARM64) | [`x64 .msi`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_x64_en-US.msi) · [`arm64 .msi`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_arm64_en-US.msi) · [`x64 portable .zip`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_x64-portable.zip) · [`arm64 portable .zip`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_arm64-portable.zip) |
| **Linux** (x86_64 &amp; aarch64) | `.AppImage` (+ `.zsync`) · `.deb` · `.rpm` · `.flatpak` op [Releases](https://github.com/chenghaitao/solomd/releases/latest) |

Bij elke release horen ook: `solomd-clipper-*.zip` (webclipper voor Chrome / Firefox), `solomd-mcp-*.zip` (zelfstandige MCP-server voor Windows / Linux) en `SHA256SUMS.txt`.

**Systeemvereisten:** Windows 10+, gangbare Linux (glibc 2.28+).

> De CI van deze fork bouwt en publiceert **Windows- en Linux**-pakketten. macOS, iOS en Android worden niet door deze fork verspreid — macOS kun je lokaal bouwen met `scripts/build-mac.sh`, en de overige platforms zijn beschikbaar via het [upstream-project](https://github.com/zhitongblog/solomd).

---

## Waarom SoloMD?

<table>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Vijf weergavemodi, inclusief een verliesloze mindmap van de hele notitie.</strong> Wissel tussen <strong>puur WYSIWYG</strong> (geen syntaxverschuiving op de actieve regel), <strong>live bewerken</strong>, gesynchroniseerde <strong>gesplitste weergave / bron</strong>, <strong>lezen</strong> en de verliesloze <strong>mindmap van de hele notitie</strong> (<code>⌘⌥⇧V</code>) — plus een <strong>globale taken-mindmap</strong> over je hele vault.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Gratis E2EE-synchronisatie tussen je apparaten.</strong> Koppel elke vault (of losse submappen via <strong>Git-doelen per map</strong>) aan iCloud, WebDAV (Nutstore/Nextcloud/NAS), Baidu/Aliyun Drive, OneDrive, Dropbox, S3/R2 of GitHub/GitLab/Gitea — met server-side <code>MOVE</code>-hernoemen, Sharded Sync v2 en <code>Argon2id + XChaCha20-Poly1305</code>-versleuteling.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Whiteboards, diagrammen &amp; inklappen van inhoud ingebouwd.</strong> Voeg interactieve <strong>tldraw</strong>- en <strong>Excalidraw</strong>-whiteboards in, bewerk <strong>Markmap</strong>-mindmaps grafisch, schets PNG's op het tekencanvas, render Mermaid v11 / PlantUML / KaTeX, klap overal H1–H6-secties en codeblokken in, en navigeer lange notities met de aanpasbare <strong>minimap</strong>.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Export in 9 formaten, MDZip (<code>.mdz</code>) &amp; Office-plakken.</strong> Ingebouwde export naar PDF (vectortekst + klikbare inhoudsopgave/bladwijzers), native Word (<code>.docx</code> met bewerkbare MathML-vergelijkingen &amp; eigen sjablonen), zelfstandige HTML (met offline zoekzijbalk), PNG, TextBundle (<code>.textpack</code>) en <strong>MDZip (<code>.mdz</code>)</strong> — plus Excel/WPS-tabellen plakken &amp; kopiëren als Word / Rich HTML.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Local-first AI + meegeleverde MCP-server met 16 tools.</strong> Detecteer lokale <strong>Ollama / LM Studio / Jan / vLLM / llama.cpp</strong> (OPR) automatisch of gebruik 20+ BYOK-cloudproviders (sleutels in OS-sleutelhanger). AI-herschrijven verankerd aan selectie (<code>⌘J</code>), multi-model Agent-paneel (Ask / Edit / Agent met <code>@notitie</code>-citaten), offline RAG-zoeken in Rust en <code>solomd-mcp</code> voor Claude Code, Cursor &amp; Codex.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Programmeerbaar zonder Electron-ballon.</strong> CSP-veilige JavaScript-<strong>scriptfragmenten</strong> in een schaalbare CodeMirror 6-dialoog, declaratieve JSON-uitbreidingen (<code>.solomd/plugins/*.json</code>), AutoGit-snapshots bij elke opslag (meegebundelde <code>libgit2</code>), automatische CJK-codering (UTF-8 / GBK / Big5 / Shift-JIS), OpenCC en optionele tweetalige interpunctieconversie.</p>
    </td>
  </tr>
</table>

---

## Vergelijking

| | SoloMD v5.6 | Obsidian | Typora | MarkText |
|---|---|---|---|---|
| Licentie | **MIT (open source)** | Propriëtair (gratis) | Betaald ($14.99) | MIT (stil sinds 2023) |
| Stack | **Tauri 2 (Rust + native WebView)** | Electron | Electron | Electron |
| Platforms | **macOS · Win · Linux · iOS · Android** | macOS · Win · Linux · iOS · Android | macOS · Win · Linux | macOS · Win · Linux |
| Installatiegrootte | **~14 MB (Win) / ~16 MB (Linux) / ~30 MB (Mac Universal)** | ~110 MB | ~70 MB | ~80 MB |
| **Puur WYSIWYG + live bewerken + gesplitst + mindmap** | **✅ Alle 5 modi** | 🟡 Alleen live voorbeeld | ✅ (geen mindmap) | ✅ |
| **Interactieve whiteboards (tldraw + Excalidraw)** | **✅ Ingebouwd** | 🟡 Communityplugins | ❌ | ❌ |
| **Inhoud inklappen &amp; documentminimap** | **✅ Ingebouwd (bewerken + voorbeeld)** | 🟡 Alleen inklappen | 🟡 Alleen inklappen | ❌ |
| **Ingebouwde export in 9 formaten + MDZip (`.mdz`)** | **✅ Geen Pandoc nodig voor kernformaten** | 🟡 Alleen PDF (plugins voor rest) | 🟡 Vereist externe Pandoc | ❌ |
| **Gratis cloud-sync per vault &amp; Git-sync per map** | **✅ WebDAV / Baidu MOVE / iCloud / S3 / Git** | ❌ ($96/jr Obsidian Sync) | ❌ | ❌ |
| **End-to-end encryptie (E2EE)** | **✅ Zero-knowledge op eigen opslag** | ✅ Alleen betaalde Obsidian Sync | ❌ | ❌ |
| **Lokale AI zonder configuratie (OPR) + 20+ BYOK** | **✅ Ingebouwd (OS-sleutelhanger)** | 🟡 Communityplugins | ❌ | ❌ |
| **Meegeleverde MCP-server met 16 tools** | **✅ Multi-vault-federatie (`solomd-mcp`)** | ❌ (communityplugins) | ❌ | ❌ |
| **Offline semantisch zoeken (RAG) &amp; AutoGit** | **✅ 100 % lokaal in Rust (`libgit2`)** | 🟡 Communityplugins | ❌ | ❌ |
| **CJK-coderingen (GBK/Big5) + OpenCC + interpunctie** | **✅ Ingebouwd** | ❌ | ❌ | ❌ |

---

## Gebruik met AI-clients (MCP &amp; CLI)

Verbind Claude Desktop, Claude Code, Cursor, Windsurf of Codex CLI rechtstreeks met je lokale vault:

```bash
# Installeer de CLI
curl -fsSL https://raw.githubusercontent.com/chenghaitao/solomd/main/scripts/install-cli.sh | bash

# Registreer solomd-mcp bij geïnstalleerde AI-clients, of print de JSON-configuratie:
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

Herhaal `--workspace` voor multi-vault-federatie. Of voer het direct uit in je shell:

```bash
solomd agent "Vat de dagnotities van deze week samen in een weekoverzicht en commit het"
```

---

## Privacy &amp; beveiliging

Volledig client-side architectuur. Je `.md`-bestanden blijven in de map die je kiest. API-sleutels staan in de OS-sleutelhanger (macOS Keychain / Windows Credential Manager / Linux `libsecret`), nooit in `localStorage` of leesbare bestanden. AI-verzoeken gaan rechtstreeks van je machine naar de gekozen provider — nul SoloMD-relay. RAG-embeddings en AutoGit-geschiedenis blijven alleen lokaal. E2EE-sync gebruikt op het apparaat `Argon2id + XChaCha20-Poly1305` en `AES-256-GCM`, zodat cloudproviders en Git-remotes alleen versleutelde tekst zien. Scriptfragmenten draaien als strikt CSP-conforme `blob:`-ES-modules (nul `'unsafe-eval'`), en HTML-voorbeelden in gesandboxde iframes zonder `allow-same-origin`.

---

## Bouwen vanaf broncode

Vereisten: Rust (stable), Node 20+, pnpm.

```bash
git clone https://github.com/chenghaitao/solomd.git
cd solomd/app
pnpm install
pnpm tauri dev      # development met hot reload
pnpm tauri build    # release-artefacten → src-tauri/target/release/bundle/
npm run gate        # 4-laags quality gate (static, corpus, tests, tsc/build, cargo test)
```

Linux heeft daarnaast `libdbus-1-dev` nodig voor de sleutelhanger-backend. De MCP-server leeft in `mcp-server/`.

---

## Licentie &amp; credits

[MIT](LICENSE) © 2026 xiangdong li. SoloMD steunt op Tauri 2, Vue 3, CodeMirror 6, markdown-it, KaTeX, Mermaid, tldraw, Excalidraw, libgit2, Pandoc, Hunspell, `keyring-rs` en `rmcp`.

Deze fork wordt onafhankelijk onderhouden; alle oorspronkelijke eer komt toe aan het upstream-project [zhitongblog/solomd](https://github.com/zhitongblog/solomd).
