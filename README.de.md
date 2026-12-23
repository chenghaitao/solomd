<div align="center">

# SoloMD

**Die Ruhe von Typora. Dazu kostenlose E2EE-Synchronisierung, Mindmap für die ganze Notiz, Whiteboards, Export in 9 Formate & lokale KI + MCP — in ~15 MB.**

<p>
  <a href="README.md">English</a> ·
  <a href="README.zh.md">简体中文</a> ·
  <a href="README.ja.md">日本語</a> ·
  <a href="README.ko.md">한국어</a> ·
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
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><img src="https://img.shields.io/github/v/release/chenghaitao/solomd?style=flat-square&color=ff9f40" alt="Neueste Version" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/chenghaitao/solomd?style=flat-square&color=orange" alt="MIT-Lizenz" /></a>
  <a href="https://github.com/chenghaitao/solomd/releases"><img src="https://img.shields.io/github/downloads/chenghaitao/solomd/total?style=flat-square" alt="Downloads" /></a>
  <a href="https://github.com/chenghaitao/solomd/stargazers"><img src="https://img.shields.io/github/stars/chenghaitao/solomd?style=flat-square&logo=github&color=yellow" alt="GitHub Stars" /></a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><strong>⬇ v5.6.6 herunterladen</strong></a>
</p>

<p>
  <a href="web/public/v5/en/mac-light.webp">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="web/public/v5/en/mac-dark.webp" />
      <img src="web/public/v5/en/mac-light.webp" width="900" alt="SoloMD — ruhiger, local-first Markdown-Editor mit Live-WYSIWYG, Minimap, Dateibaum und KI-Arbeitsbereich" />
    </picture>
  </a>
</p>
<p><sub>Nativ mit Tauri 2 + Rust + Vue 3 + CodeMirror 6. Kein Electron, keine Konten, keine Abos — Ihre Notizen bleiben einfache <code>.md</code>-Dateien auf der Festplatte.</sub></p>

</div>

---

> **Dieses Repository ist ein Fork von [zhitongblog/solomd](https://github.com/zhitongblog/solomd).** Downloads, Versionshinweise und alle lokalen Änderungen — einschließlich der Unterschiede zum Upstream — stehen in [`CHANGELOG.md`](CHANGELOG.md).
>
> ### 🤖 Von Claude entwickelt und gepflegt
>
> SoloMD wird fast vollständig von **Claude Code** geschrieben, getestet und veröffentlicht, dem Coding-Agenten von Anthropic — unter einem menschlichen Maintainer, der die Richtung vorgibt und entscheidet, was ausgeliefert wird. **Auch Issues und Pull Requests werden von Claude bearbeitet und beantwortet**: Die Antworten hier schreibt eine KI, kein Mensch.
>
> Warum wir das sagen: Sie sollen wissen, wem Sie Ihre Notizen anvertrauen — der Code ist MIT-lizenziert und vollständig öffentlich, lesen Sie ihn. Und wenn eine Antwort selbstbewusst falsch ist (das kommt vor), sagen Sie es im Thread. Genau diese Korrektur ist der Mechanismus.

---

## Screenshots

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-split.webp"><img src="web/public/v5/en/mac-split.webp" alt="Synchronisierte geteilte Ansicht mit Live-Markdown-Rendering" /></a>
      <p align="center"><sub>Synchronisierte geteilte Ansicht (Live-Edit / reines WYSIWYG / Quelltext / Vorschau / Mindmap)</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-dark.webp"><img src="web/public/v5/en/mac-dark.webp" alt="Dunkles Arbeitsumfeld mit Seitenleiste und Gliederung" /></a>
      <p align="center"><sub>5 dunkle Themes + 17 integrierte Stile &amp; eigenes CSS</sub></p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-bubble.webp"><img src="web/public/v5/en/mac-bubble.webp" alt="Schwebende Auswahl-Leiste und KI-Umschreibung" /></a>
      <p align="center"><sub>Auswahl-Leiste, Inhalts-Faltung &amp; verankerte KI-Umschreibung</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/windows-light.webp"><img src="web/public/v5/en/windows-light.webp" alt="Windows-Desktop-Build (~14 MB)" /></a>
      <p align="center"><sub>Windows nativ (~14 MB MSI / Portable ZIP) mit vollem CJK-IME-Schutz</sub></p>
    </td>
  </tr>
</table>

---

## Schnellinstallation

Neueste Version (**v5.6.6**): [**GitHub Releases**](https://github.com/chenghaitao/solomd/releases/latest)

| Plattform | Direkter Download |
|---|---|
| **Windows** (x64 &amp; ARM64) | [`x64 .msi`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_x64_en-US.msi) · [`arm64 .msi`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_arm64_en-US.msi) · [`x64 Portable .zip`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_x64-portable.zip) · [`arm64 Portable .zip`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_arm64-portable.zip) |
| **Linux** (x86_64 &amp; aarch64) | `.AppImage` (+ `.zsync`) · `.deb` · `.rpm` · `.flatpak` auf [Releases](https://github.com/chenghaitao/solomd/releases/latest) |

Jedes Release enthält außerdem: `solomd-clipper-*.zip` (Web-Clipper für Chrome / Firefox), `solomd-mcp-*.zip` (eigenständiger MCP-Server für Windows / Linux) und `SHA256SUMS.txt`.

**Systemanforderungen:** Windows 10+, gängiges Linux (glibc 2.28+).

> Die CI dieses Forks baut und veröffentlicht **Windows- und Linux**-Pakete. macOS, iOS und Android werden von diesem Fork nicht verteilt — macOS lässt sich lokal mit `scripts/build-mac.sh` bauen, die übrigen Plattformen stehen beim [Upstream-Projekt](https://github.com/zhitongblog/solomd) bereit.

---

## Warum SoloMD?

<table>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Fünf Ansichtsmodi, inklusive verlustfreier Mindmap der ganzen Notiz.</strong> Wechseln Sie zwischen <strong>reinem WYSIWYG</strong> (kein Syntaxsprung in der aktiven Zeile), <strong>Live-Edit</strong>, synchronisiertem <strong>Split / Quelltext</strong>, <strong>Lesen</strong> und der verlustfreien <strong>Mindmap-Ansicht der ganzen Notiz</strong> (<code>⌘⌥⇧V</code>) — dazu eine <strong>globale Aufgaben-Mindmap</strong> über den gesamten Vault.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Kostenlose E2EE-Synchronisierung zwischen Ihren Geräten.</strong> Binden Sie jeden Vault (oder einzelne Unterordner über <strong>Git-Ziele pro Ordner</strong>) an iCloud, WebDAV (Nutstore/Nextcloud/NAS), Baidu/Aliyun Drive, OneDrive, Dropbox, S3/R2 oder GitHub/GitLab/Gitea — mit serverseitigem <code>MOVE</code>-Umbenennen, Sharded Sync v2 und <code>Argon2id + XChaCha20-Poly1305</code>-Verschlüsselung.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Whiteboards, Diagramme &amp; Inhalts-Faltung integriert.</strong> Interaktive <strong>tldraw</strong>- &amp; <strong>Excalidraw</strong>-Whiteboards einbetten, <strong>Markmap</strong>-Mindmaps grafisch bearbeiten, PNGs auf der Zeichenfläche skizzieren, Mermaid v11 / PlantUML / KaTeX rendern, H1–H6-Abschnitte &amp; Codeblöcke überall falten und lange Notizen mit der anpassbaren <strong>Minimap</strong> navigieren.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Export in 9 Formaten, MDZip (<code>.mdz</code>) &amp; Office-Einfügen.</strong> Eingebauter Export als PDF (Vektortext + klickbares Inhaltsverzeichnis/Lesezeichen), natives Word (<code>.docx</code> mit editierbaren MathML-Formeln &amp; eigenen Vorlagen), eigenständiges HTML (mit Offline-Suchseitenleiste), PNG, TextBundle (<code>.textpack</code>) und <strong>MDZip (<code>.mdz</code>)</strong> — plus Excel/WPS-Tabelleneinfügen &amp; Kopieren als Word / Rich HTML.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Local-first-KI + mitgelieferter MCP-Server mit 16 Tools.</strong> Lokale <strong>Ollama / LM Studio / Jan / vLLM / llama.cpp</strong> (OPR) automatisch erkennen oder 20+ BYOK-Cloud-Anbieter nutzen (Schlüssel im OS-Schlüsselbund). Auswahlverankerte KI-Umschreibung (<code>⌘J</code>), Multi-Modell-Agent-Panel (Ask / Edit / Agent mit <code>@Notiz</code>-Zitaten), offline RAG-Suche in Rust und <code>solomd-mcp</code> für Claude Code, Cursor &amp; Codex.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Programmierbar ohne Electron-Ballast.</strong> CSP-sichere JavaScript-<strong>Script-Snippets</strong> in einem größenverstellbaren CodeMirror-6-Dialog, deklarative JSON-Erweiterungen (<code>.solomd/plugins/*.json</code>), AutoGit-Snapshots bei jedem Speichern (mitgeliefertes <code>libgit2</code>), automatische CJK-Kodierung (UTF-8 / GBK / Big5 / Shift-JIS), OpenCC und optionale Satzzeichen-Umwandlung.</p>
    </td>
  </tr>
</table>

---

## Vergleich

| | SoloMD v5.6 | Obsidian | Typora | MarkText |
|---|---|---|---|---|
| Lizenz | **MIT (Open Source)** | Proprietär (kostenlos) | Kostenpflichtig ($14.99) | MIT (seit 2023 ruhend) |
| Stack | **Tauri 2 (Rust + native WebView)** | Electron | Electron | Electron |
| Plattformen | **macOS · Win · Linux · iOS · Android** | macOS · Win · Linux · iOS · Android | macOS · Win · Linux | macOS · Win · Linux |
| Installationsgröße | **~14 MB (Win) / ~16 MB (Linux) / ~30 MB (Mac Universal)** | ~110 MB | ~70 MB | ~80 MB |
| **Reines WYSIWYG + Live-Edit + Split + Mindmap** | **✅ Alle 5 Modi** | 🟡 Nur Live-Vorschau | ✅ (ohne Mindmap) | ✅ |
| **Interaktive Whiteboards (tldraw + Excalidraw)** | **✅ Integriert** | 🟡 Community-Plugins | ❌ | ❌ |
| **Inhalts-Faltung &amp; Dokument-Minimap** | **✅ Integriert (Edit + Vorschau)** | 🟡 Nur Falten | 🟡 Nur Falten | ❌ |
| **Eingebauter Export in 9 Formate + MDZip (`.mdz`)** | **✅ Ohne Pandoc für Kernformate** | 🟡 Nur PDF (Plugins für andere) | 🟡 Benötigt externes Pandoc | ❌ |
| **Kostenlose Vault-Cloud- &amp; Ordner-Git-Synchronisierung** | **✅ WebDAV / Baidu MOVE / iCloud / S3 / Git** | ❌ ($96/Jahr Obsidian Sync) | ❌ | ❌ |
| **Ende-zu-Ende-Verschlüsselung (E2EE)** | **✅ Zero-Knowledge auf eigenem Speicher** | ✅ Nur bezahltes Obsidian Sync | ❌ | ❌ |
| **Nullkonfigurierte lokale KI (OPR) + 20+ BYOK** | **✅ Integriert (OS-Schlüsselbund)** | 🟡 Community-Plugins | ❌ | ❌ |
| **Mitgelieferter MCP-Server mit 16 Tools** | **✅ Multi-Vault-Federation (`solomd-mcp`)** | ❌ (Community-Plugins) | ❌ | ❌ |
| **Offline-Semantiksuche (RAG) &amp; AutoGit** | **✅ 100 % lokal in Rust (`libgit2`)** | 🟡 Community-Plugins | ❌ | ❌ |
| **CJK-Kodierungen (GBK/Big5) + OpenCC + Satzzeichen** | **✅ Integriert** | ❌ | ❌ | ❌ |

---

## Mit KI-Clients nutzen (MCP &amp; CLI)

Verbinden Sie Claude Desktop, Claude Code, Cursor, Windsurf oder Codex CLI direkt mit Ihrem lokalen Vault:

```bash
# CLI installieren
curl -fsSL https://raw.githubusercontent.com/chenghaitao/solomd/main/scripts/install-cli.sh | bash

# solomd-mcp bei installierten KI-Clients registrieren oder JSON-Konfiguration ausgeben:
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

Für Multi-Vault-Federation `--workspace` wiederholen. Oder direkt in der Shell ausführen:

```bash
solomd agent "Fasse die Tagesnotizen dieser Woche zu einem Wochenrückblick zusammen und committe ihn"
```

---

## Datenschutz &amp; Sicherheit

Reine Client-Architektur. Ihre `.md`-Dateien bleiben in dem Ordner, den Sie gewählt haben. API-Schlüssel liegen im OS-Schlüsselbund (macOS Keychain / Windows Credential Manager / Linux `libsecret`), niemals in `localStorage` oder Klartextdateien. KI-Anfragen gehen direkt von Ihrer Maschine an den gewählten Anbieter — kein SoloMD-Relay. RAG-Embeddings und AutoGit-Verlauf bleiben rein lokal. E2EE-Synchronisierung nutzt geräteseitig `Argon2id + XChaCha20-Poly1305` und `AES-256-GCM`, sodass Cloud-Anbieter und Git-Remotes nur Chiffretext sehen. Script-Snippets laufen über streng CSP-konforme `blob:`-ES-Module (kein `'unsafe-eval'`), HTML-Vorschauen in Sandbox-iframes ohne `allow-same-origin`.

---

## Aus Quellen bauen

Voraussetzungen: Rust (stable), Node 20+, pnpm.

```bash
git clone https://github.com/chenghaitao/solomd.git
cd solomd/app
pnpm install
pnpm tauri dev      # Entwicklung mit Hot Reload
pnpm tauri build    # Release-Artefakte → src-tauri/target/release/bundle/
npm run gate        # 4-Schichten-Qualitätstor (static, corpus, tests, tsc/build, cargo test)
```

Linux benötigt zusätzlich `libdbus-1-dev` für das Schlüsselbund-Backend. Der MCP-Server liegt unter `mcp-server/`.

---

## Lizenz &amp; Credits

[MIT](LICENSE) © 2026 xiangdong li. SoloMD steht auf Tauri 2, Vue 3, CodeMirror 6, markdown-it, KaTeX, Mermaid, tldraw, Excalidraw, libgit2, Pandoc, Hunspell, `keyring-rs` und `rmcp`.

Dieser Fork wird unabhängig gepflegt; alle ursprüngliche Anerkennung gebührt dem Upstream-Projekt [zhitongblog/solomd](https://github.com/zhitongblog/solomd).
