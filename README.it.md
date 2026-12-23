<div align="center">

# SoloMD

**Tutta la calma di Typora. Più sincronizzazione E2EE gratuita, mappa mentale dell’intera nota, lavagne, esportazione in 9 formati e IA locale + MCP — in ~15 MB.**

<p>
  <a href="README.md">English</a> ·
  <a href="README.zh.md">简体中文</a> ·
  <a href="README.ja.md">日本語</a> ·
  <a href="README.ko.md">한국어</a> ·
  <a href="README.de.md">Deutsch</a> ·
  <a href="README.fr.md">Français</a> ·
  <a href="README.es.md">Español</a> ·
  <a href="README.pt.md">Português</a> ·
  <a href="README.pl.md">Polski</a> ·
  <a href="README.nl.md">Nederlands</a> ·
  <a href="README.tr.md">Türkçe</a> ·
  <a href="README.sv.md">Svenska</a> ·
  <a href="README.uk.md">Українська</a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><img src="https://img.shields.io/github/v/release/chenghaitao/solomd?style=flat-square&color=ff9f40" alt="Ultima versione" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/chenghaitao/solomd?style=flat-square&color=orange" alt="Licenza MIT" /></a>
  <a href="https://github.com/chenghaitao/solomd/releases"><img src="https://img.shields.io/github/downloads/chenghaitao/solomd/total?style=flat-square" alt="Download" /></a>
  <a href="https://github.com/chenghaitao/solomd/stargazers"><img src="https://img.shields.io/github/stars/chenghaitao/solomd?style=flat-square&logo=github&color=yellow" alt="GitHub Stars" /></a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><strong>⬇ Scarica v5.6.6</strong></a>
</p>

<p>
  <a href="web/public/v5/en/mac-light.webp">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="web/public/v5/en/mac-dark.webp" />
      <img src="web/public/v5/en/mac-light.webp" width="900" alt="SoloMD — tranquillo editor Markdown local-first con WYSIWYG live, minimappa, albero dei file e area IA" />
    </picture>
  </a>
</p>
<p><sub>Tauri 2 + Rust + Vue 3 + CodeMirror 6 nativi. Zero Electron, zero account, zero abbonamenti: le tue note restano semplici file <code>.md</code> su disco.</sub></p>

</div>

---

> **Questo repository è un fork di [zhitongblog/solomd](https://github.com/zhitongblog/solomd).** Download, note di rilascio e tutte le modifiche locali — comprese le differenze rispetto all’upstream — sono in [`CHANGELOG.md`](CHANGELOG.md).
>
> ### 🤖 Sviluppato e mantenuto da Claude
>
> SoloMD è scritto, testato e rilasciato quasi interamente da **Claude Code**, l'agente di programmazione di Anthropic, sotto un manutentore umano che decide la direzione e cosa pubblicare. **Anche issue e pull request sono smistate e gestite da Claude**: le risposte che ricevi qui le scrive un'IA, non le digita una persona.
>
> Lo diciamo per due motivi. Hai diritto di sapere a cosa affidi i tuoi appunti: il codice è MIT ed è tutto pubblico, leggilo. E quando una risposta è sicura di sé ma sbagliata — succede — scrivilo nel thread. Quella correzione è il meccanismo.

---

## Screenshot

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-split.webp"><img src="web/public/v5/en/mac-split.webp" alt="Vista divisa sincronizzata con rendering Markdown live" /></a>
      <p align="center"><sub>Vista divisa sincronizzata (Modifica live / WYSIWYG puro / Sorgente / Anteprima / Mappa mentale)</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-dark.webp"><img src="web/public/v5/en/mac-dark.webp" alt="Area di lavoro scura con barra laterale e struttura" /></a>
      <p align="center"><sub>5 temi scuri + 17 stili integrati e CSS personalizzato</sub></p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-bubble.webp"><img src="web/public/v5/en/mac-bubble.webp" alt="Bolla flottante di formattazione e riscrittura IA" /></a>
      <p align="center"><sub>Bolla di formattazione, piegatura contenuti e riscrittura IA ancorata</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/windows-light.webp"><img src="web/public/v5/en/windows-light.webp" alt="App nativa Windows (~14 MB)" /></a>
      <p align="center"><sub>Windows nativo (~14 MB MSI / ZIP portabile) con protezione completa IME CJK</sub></p>
    </td>
  </tr>
</table>

---

## Installazione rapida

Ultima versione (**v5.6.6**): [**GitHub Releases**](https://github.com/chenghaitao/solomd/releases/latest)

| Piattaforma | Download diretto |
|---|---|
| **Windows** (x64 e ARM64) | [`.msi` x64](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_x64_en-US.msi) · [`.msi` arm64](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_arm64_en-US.msi) · [`.zip` portabile x64](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_x64-portable.zip) · [`.zip` portabile arm64](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_arm64-portable.zip) |
| **Linux** (x86_64 e aarch64) | `.AppImage` (+ `.zsync`) · `.deb` · `.rpm` · `.flatpak` su [Releases](https://github.com/chenghaitao/solomd/releases/latest) |

Ogni release include anche: `solomd-clipper-*.zip` (web clipper Chrome / Firefox), `solomd-mcp-*.zip` (server MCP autonomo per Windows / Linux) e `SHA256SUMS.txt`.

**Requisiti di sistema:** Windows 10+, Linux diffuso (glibc 2.28+).

> La CI di questo fork compila e pubblica pacchetti **Windows e Linux**. macOS, iOS e Android non sono distribuiti da questo fork: macOS si può compilare in locale con `scripts/build-mac.sh`, mentre le altre piattaforme sono disponibili nel [progetto upstream](https://github.com/zhitongblog/solomd).

---

## Perché SoloMD?

<table>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Cinque modalità di vista, inclusa la mappa mentale senza perdite dell’intera nota.</strong> Passa tra <strong>WYSIWYG puro</strong> (nessun salto di sintassi sulla riga attiva), <strong>modifica live</strong>, <strong>divisa / sorgente</strong> sincronizzata, <strong>lettura</strong> e <strong>mappa mentale dell’intera nota</strong> (<code>⌘⌥⇧V</code>), più una <strong>mappa mentale globale delle attività</strong> su tutto il vault.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Sincronizzazione E2EE gratuita tra i tuoi dispositivi.</strong> Collega ogni vault (o singole sottocartelle con le <strong>destinazioni Git per cartella</strong>) a iCloud, WebDAV (Nutstore/Nextcloud/NAS), Baidu/Aliyun Drive, OneDrive, Dropbox, S3/R2 o GitHub/GitLab/Gitea, con rinomina <code>MOVE</code> lato server, Sharded Sync v2 e crittografia <code>Argon2id + XChaCha20-Poly1305</code>.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Lavagne, diagrammi e piegatura dei contenuti integrati.</strong> Incorpora lavagne interattive <strong>tldraw</strong> ed <strong>Excalidraw</strong>, modifica graficamente le mappe <strong>Markmap</strong>, disegna PNG sulla tela, renderizza Mermaid v11 / PlantUML / KaTeX, piega sezioni H1–H6 e blocchi di codice ovunque e naviga note lunghe con la <strong>minimappa</strong> regolabile.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Esportazione in 9 formati, MDZip (<code>.mdz</code>) e incolla Office.</strong> Esporta in PDF (testo vettoriale + indice/segnalibri cliccabili), Word nativo (<code>.docx</code> con equazioni MathML modificabili e modelli personalizzati), HTML autonomo (con barra di ricerca offline), PNG, TextBundle (<code>.textpack</code>) e <strong>MDZip (<code>.mdz</code>)</strong>, più incolla di tabelle Excel/WPS e copia come Word / HTML ricco.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>IA local-first + server MCP con 16 strumenti incluso.</strong> Rileva automaticamente <strong>Ollama / LM Studio / Jan / vLLM / llama.cpp</strong> (OPR) oppure usa oltre 20 provider cloud BYOK (chiavi nel portachiavi del sistema). Riscrittura IA ancorata alla selezione (<code>⌘J</code>), pannello Agent multi-modello (Ask / Edit / Agent con citazioni <code>@nota</code>), ricerca RAG offline in Rust e <code>solomd-mcp</code> per Claude Code, Cursor e Codex.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Programmabile senza il peso di Electron.</strong> <strong>Snippet di script</strong> JavaScript compatibili con CSP in una finestra CodeMirror 6 ridimensionabile, estensioni JSON dichiarative (<code>.solomd/plugins/*.json</code>), istantanee AutoGit a ogni salvataggio (<code>libgit2</code> incluso), codifica CJK automatica (UTF-8 / GBK / Big5 / Shift-JIS), OpenCC e conversione opzionale della punteggiatura bilingue.</p>
    </td>
  </tr>
</table>

---

## Confronto

| | SoloMD v5.6 | Obsidian | Typora | MarkText |
|---|---|---|---|---|
| Licenza | **MIT (open source)** | Proprietaria (gratuita) | A pagamento ($14.99) | MIT (inattivo dal 2023) |
| Stack | **Tauri 2 (Rust + WebView nativo)** | Electron | Electron | Electron |
| Piattaforme | **macOS · Win · Linux · iOS · Android** | macOS · Win · Linux · iOS · Android | macOS · Win · Linux | macOS · Win · Linux |
| Installer | **~14 MB (Win) / ~16 MB (Linux) / ~30 MB (Mac universale)** | ~110 MB | ~70 MB | ~80 MB |
| **WYSIWYG puro + modifica live + divisa + mappa mentale** | **✅ Tutte e 5 le modalità** | 🟡 Solo anteprima live | ✅ (senza mappa mentale) | ✅ |
| **Lavagne interattive (tldraw + Excalidraw)** | **✅ Integrate** | 🟡 Plugin della community | ❌ | ❌ |
| **Piegatura contenuti e minimappa del documento** | **✅ Integrate (modifica + anteprima)** | 🟡 Solo piegatura | 🟡 Solo piegatura | ❌ |
| **Esportazione integrata in 9 formati + MDZip (`.mdz`)** | **✅ Nessun Pandoc per i formati base** | 🟡 Solo PDF (plugin per gli altri) | 🟡 Richiede Pandoc esterno | ❌ |
| **Sincronizzazione cloud gratuita per vault e Git per cartella** | **✅ WebDAV / Baidu MOVE / iCloud / S3 / Git** | ❌ (96 $/anno Obsidian Sync) | ❌ | ❌ |
| **Crittografia end-to-end (E2EE)** | **✅ Zero-knowledge sul tuo storage** | ✅ Solo Obsidian Sync a pagamento | ❌ | ❌ |
| **IA locale senza configurazione (OPR) + 20+ BYOK** | **✅ Integrata (portachiavi OS)** | 🟡 Plugin della community | ❌ | ❌ |
| **Server MCP con 16 strumenti incluso** | **✅ Federazione multi-vault (`solomd-mcp`)** | ❌ (plugin comunitari) | ❌ | ❌ |
| **Ricerca semantica offline (RAG) e AutoGit** | **✅ 100 % locale in Rust (`libgit2`)** | 🟡 Plugin della community | ❌ | ❌ |
| **Codifiche CJK (GBK/Big5) + OpenCC + punteggiatura** | **✅ Integrate** | ❌ | ❌ | ❌ |

---

## Usalo con i clienti IA (MCP e CLI)

Collega Claude Desktop, Claude Code, Cursor, Windsurf o Codex CLI direttamente al tuo vault locale:

```bash
# Installa la CLI
curl -fsSL https://raw.githubusercontent.com/chenghaitao/solomd/main/scripts/install-cli.sh | bash

# Registra solomd-mcp nei clienti IA installati, oppure stampa la configurazione JSON:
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

Per la federazione di più vault ripeti `--workspace`. Oppure eseguilo direttamente dalla shell:

```bash
solomd agent "Riassumi le note giornaliere di questa settimana in una revisione settimanale e fai commit"
```

---

## Privacy e sicurezza

Architettura interamente lato client. I tuoi file `.md` restano nella cartella che scegli. Le chiavi API vivono nel portachiavi del sistema (macOS Keychain / Windows Credential Manager / Linux `libsecret`), mai in `localStorage` o in file in chiaro. Le richieste IA partono direttamente dalla tua macchina verso il provider scelto: nessun relay SoloMD. Embedding RAG e cronologia AutoGit restano solo in locale. La sincronizzazione E2EE usa sul dispositivo `Argon2id + XChaCha20-Poly1305` e `AES-256-GCM`, così provider cloud e remoti Git vedono solo testo cifrato. Gli snippet di script girano come moduli ES `blob:` rigorosamente conformi a CSP (zero `'unsafe-eval'`), e le anteprime HTML in iframe isolati senza `allow-same-origin`.

---

## Compilare dai sorgenti

Prerequisiti: Rust (stable), Node 20+, pnpm.

```bash
git clone https://github.com/chenghaitao/solomd.git
cd solomd/app
pnpm install
pnpm tauri dev      # sviluppo con hot reload
pnpm tauri build    # artefatti di release → src-tauri/target/release/bundle/
npm run gate        # quality gate a 4 livelli (static, corpus, tests, tsc/build, cargo test)
```

Linux richiede anche `libdbus-1-dev` per il backend del portachiavi. Il server MCP si trova in `mcp-server/`.

---

## Licenza e crediti

[MIT](LICENSE) © 2026 xiangdong li. SoloMD si basa su Tauri 2, Vue 3, CodeMirror 6, markdown-it, KaTeX, Mermaid, tldraw, Excalidraw, libgit2, Pandoc, Hunspell, `keyring-rs` e `rmcp`.

Questo fork è mantenuto in modo indipendente; tutto il merito originale va al progetto upstream [zhitongblog/solomd](https://github.com/zhitongblog/solomd).
