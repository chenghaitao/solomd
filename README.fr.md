<div align="center">

# SoloMD

**Tout le calme de Typora. Plus la synchronisation E2EE gratuite, la carte mentale de la note entière, les tableaux blancs, l’export en 9 formats et l’IA locale + MCP — en ~15 Mo.**

<p>
  <a href="README.md">English</a> ·
  <a href="README.zh.md">简体中文</a> ·
  <a href="README.ja.md">日本語</a> ·
  <a href="README.ko.md">한국어</a> ·
  <a href="README.de.md">Deutsch</a> ·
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
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><img src="https://img.shields.io/github/v/release/chenghaitao/solomd?style=flat-square&color=ff9f40" alt="Dernière version" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/chenghaitao/solomd?style=flat-square&color=orange" alt="Licence MIT" /></a>
  <a href="https://github.com/chenghaitao/solomd/releases"><img src="https://img.shields.io/github/downloads/chenghaitao/solomd/total?style=flat-square" alt="Téléchargements" /></a>
  <a href="https://github.com/chenghaitao/solomd/stargazers"><img src="https://img.shields.io/github/stars/chenghaitao/solomd?style=flat-square&logo=github&color=yellow" alt="GitHub Stars" /></a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><strong>⬇ Télécharger v5.7.0</strong></a>
</p>

<p>
  <a href="web/public/v5/en/mac-light.webp">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="web/public/v5/en/mac-dark.webp" />
      <img src="web/public/v5/en/mac-light.webp" width="900" alt="SoloMD — éditeur Markdown local-first apaisé avec WYSIWYG en direct, minimap, arborescence et espace IA" />
    </picture>
  </a>
</p>
<p><sub>Natif Tauri 2 + Rust + Vue 3 + CodeMirror 6. Zéro Electron, zéro compte, zéro abonnement — vos notes restent de simples fichiers <code>.md</code> sur le disque.</sub></p>

</div>

---

> **Ce dépôt est un fork de [zhitongblog/solomd](https://github.com/zhitongblog/solomd).** Téléchargements, notes de version et toutes les modifications locales — y compris les différences avec l’upstream — se trouvent dans [`CHANGELOG.md`](CHANGELOG.md).
>
> ### 🤖 Développé et maintenu par Claude
>
> SoloMD est écrit, testé et publié presque entièrement par **Claude Code**, l'agent de programmation d'Anthropic, sous la supervision d'un mainteneur humain qui fixe le cap et décide de ce qui sort. **Les issues et les pull requests sont également triées et traitées par Claude** : les réponses que vous recevez ici sont écrites par une IA, pas tapées par une personne.
>
> Nous le disons pour deux raisons. Vous devez savoir à quoi vous confiez vos notes : le code est sous licence MIT et entièrement public, lisez-le. Et quand une réponse est confiante mais fausse — cela arrive — dites-le dans le fil. C'est cette correction qui fait office de mécanisme.

---

## Captures d’écran

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-split.webp"><img src="web/public/v5/en/mac-split.webp" alt="Vue fractionnée synchronisée avec rendu Markdown en direct" /></a>
      <p align="center"><sub>Vue fractionnée synchronisée (Édition en direct / WYSIWYG pur / Source / Aperçu / Carte mentale)</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-dark.webp"><img src="web/public/v5/en/mac-dark.webp" alt="Espace sombre avec barre latérale et plan" /></a>
      <p align="center"><sub>5 thèmes sombres + 17 styles intégrés &amp; CSS personnalisé</sub></p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-bubble.webp"><img src="web/public/v5/en/mac-bubble.webp" alt="Bulle de mise en forme flottante et réécriture IA" /></a>
      <p align="center"><sub>Bulle de mise en forme, repli de contenu &amp; réécriture IA ancrée</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/windows-light.webp"><img src="web/public/v5/en/windows-light.webp" alt="Application Windows native (~14 Mo)" /></a>
      <p align="center"><sub>Windows natif (~14 Mo MSI / ZIP portable) avec garde IME CJK complète</sub></p>
    </td>
  </tr>
</table>

---

## Installation rapide

Dernière version (**v5.7.0**) : [**GitHub Releases**](https://github.com/chenghaitao/solomd/releases/latest)

| Plateforme | Téléchargement direct |
|---|---|
| **Windows** (x64 &amp; ARM64) | [`.msi` x64](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_x64_en-US.msi) · [`.msi` arm64](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_arm64_en-US.msi) · [`.zip` portable x64](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_x64-portable.zip) · [`.zip` portable arm64](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_arm64-portable.zip) |
| **Linux** (x86_64 &amp; aarch64) | `.AppImage` (+ `.zsync`) · `.deb` · `.rpm` · `.flatpak` sur [Releases](https://github.com/chenghaitao/solomd/releases/latest) |

Chaque release joint aussi : `solomd-clipper-*.zip` (web clipper Chrome / Firefox), `solomd-mcp-*.zip` (serveur MCP autonome pour Windows / Linux) et `SHA256SUMS.txt`.

**Configuration requise :** Windows 10+, Linux grand public (glibc 2.28+).

> La CI de ce fork construit et publie les paquets **Windows et Linux**. macOS, iOS et Android ne sont pas distribués par ce fork — macOS peut être compilé localement avec `scripts/build-mac.sh`, et les autres plateformes restent disponibles via le [projet upstream](https://github.com/zhitongblog/solomd).

---

## Pourquoi SoloMD ?

<table>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Cinq modes d’affichage, dont la carte mentale sans perte de la note entière.</strong> Passez du <strong>WYSIWYG pur</strong> (aucun saut de syntaxe sur la ligne active) à l’<strong>édition en direct</strong>, à la <strong>vue fractionnée / source</strong> synchronisée, à la <strong>lecture</strong> et à la <strong>carte mentale de la note entière</strong> (<code>⌘⌥⇧V</code>) — plus une <strong>carte mentale globale des tâches</strong> sur tout le coffre.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Synchronisation E2EE gratuite entre vos appareils.</strong> Reliez chaque coffre (ou un sous-dossier précis via les <strong>cibles Git par dossier</strong>) à iCloud, WebDAV (Nutstore/Nextcloud/NAS), Baidu/Aliyun Drive, OneDrive, Dropbox, S3/R2 ou GitHub/GitLab/Gitea — avec renommages <code>MOVE</code> côté serveur, Sharded Sync v2 et chiffrement <code>Argon2id + XChaCha20-Poly1305</code>.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Tableaux blancs, diagrammes et repli de contenu intégrés.</strong> Intégrez des tableaux blancs interactifs <strong>tldraw</strong> et <strong>Excalidraw</strong>, modifiez graphiquement les cartes <strong>Markmap</strong>, dessinez des PNG sur le canevas, affichez Mermaid v11 / PlantUML / KaTeX, repliez sections H1–H6 et blocs de code partout, et naviguez dans les longues notes avec la <strong>minimap</strong> ajustable.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Export en 9 formats, MDZip (<code>.mdz</code>) et collage Office.</strong> Export intégré en PDF (texte vectoriel + sommaire/signets cliquables), Word natif (<code>.docx</code> avec équations MathML éditables et modèles personnalisés), HTML autonome (barre de recherche hors ligne), PNG, TextBundle (<code>.textpack</code>) et <strong>MDZip (<code>.mdz</code>)</strong> — plus collage de tableaux Excel/WPS et copie en Word / HTML enrichi.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>IA local-first + serveur MCP 16 outils intégré.</strong> Détectez automatiquement <strong>Ollama / LM Studio / Jan / vLLM / llama.cpp</strong> (OPR) ou utilisez 20+ fournisseurs cloud BYOK (clés dans le trousseau OS). Réécriture IA ancrée à la sélection (<code>⌘J</code>), panneau Agent multi-modèles (Ask / Edit / Agent avec citations <code>@note</code>), recherche RAG hors ligne en Rust et <code>solomd-mcp</code> pour Claude Code, Cursor et Codex.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Programmable sans la lourdeur d’Electron.</strong> <strong>Extraits de script</strong> JavaScript compatibles CSP dans une boîte CodeMirror 6 redimensionnable, extensions JSON déclaratives (<code>.solomd/plugins/*.json</code>), instantanés AutoGit à chaque enregistrement (<code>libgit2</code> embarqué), encodage CJK automatique (UTF-8 / GBK / Big5 / Shift-JIS), OpenCC et conversion optionnelle de la ponctuation bilingue.</p>
    </td>
  </tr>
</table>

---

## Comparatif

| | SoloMD v5.6 | Obsidian | Typora | MarkText |
|---|---|---|---|---|
| Licence | **MIT (open source)** | Propriétaire (gratuit) | Payant ($14.99) | MIT (dormant depuis 2023) |
| Pile technique | **Tauri 2 (Rust + WebView natif)** | Electron | Electron | Electron |
| Plateformes | **macOS · Win · Linux · iOS · Android** | macOS · Win · Linux · iOS · Android | macOS · Win · Linux | macOS · Win · Linux |
| Taille d’installation | **~14 Mo (Win) / ~16 Mo (Linux) / ~30 Mo (Mac universel)** | ~110 Mo | ~70 Mo | ~80 Mo |
| **WYSIWYG pur + édition en direct + fractionné + carte mentale** | **✅ Les 5 modes** | 🟡 Aperçu en direct seulement | ✅ (sans carte mentale) | ✅ |
| **Tableaux blancs interactifs (tldraw + Excalidraw)** | **✅ Intégré** | 🟡 Plugins communautaires | ❌ | ❌ |
| **Repli de contenu &amp; minimap de document** | **✅ Intégré (édition + aperçu)** | 🟡 Repli seulement | 🟡 Repli seulement | ❌ |
| **Export intégré en 9 formats + MDZip (`.mdz`)** | **✅ Sans Pandoc pour les formats de base** | 🟡 PDF seulement (plugins requis) | 🟡 Nécessite Pandoc externe | ❌ |
| **Synchronisation cloud gratuite par coffre &amp; Git par dossier** | **✅ WebDAV / Baidu MOVE / iCloud / S3 / Git** | ❌ (96 $/an Obsidian Sync) | ❌ | ❌ |
| **Chiffrement de bout en bout (E2EE)** | **✅ Zéro connaissance sur votre stockage** | ✅ Obsidian Sync payant seulement | ❌ | ❌ |
| **IA locale zéro config (OPR) + 20+ BYOK** | **✅ Intégré (trousseau OS)** | 🟡 Plugins communautaires | ❌ | ❌ |
| **Serveur MCP 16 outils intégré** | **✅ Fédération multi-coffres (`solomd-mcp`)** | ❌ (plugins communautaires) | ❌ | ❌ |
| **Recherche sémantique hors ligne (RAG) &amp; AutoGit** | **✅ 100 % local en Rust (`libgit2`)** | 🟡 Plugins communautaires | ❌ | ❌ |
| **Encodages CJK (GBK/Big5) + OpenCC + ponctuation** | **✅ Intégré** | ❌ | ❌ | ❌ |

---

## L’utiliser avec des clients IA (MCP &amp; CLI)

Connectez Claude Desktop, Claude Code, Cursor, Windsurf ou Codex CLI directement à votre coffre local :

```bash
# Installer la CLI
curl -fsSL https://raw.githubusercontent.com/chenghaitao/solomd/main/scripts/install-cli.sh | bash

# Enregistrer solomd-mcp auprès des clients IA installés, ou afficher la config JSON :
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

Pour fédérer plusieurs coffres, répétez `--workspace`. Ou lancez directement depuis votre shell :

```bash
solomd agent "Résume les notes quotidiennes de cette semaine en une revue hebdomadaire et commite-la"
```

---

## Confidentialité &amp; sécurité

Architecture entièrement côté client. Vos fichiers `.md` restent dans le dossier choisi. Les clés d’API vivent dans le trousseau du système (macOS Keychain / Windows Credential Manager / Linux `libsecret`), jamais dans `localStorage` ni dans des fichiers en clair. Les requêtes IA partent directement de votre machine vers le fournisseur choisi — aucun relais SoloMD. Les embeddings RAG et l’historique AutoGit restent strictement locaux. La synchro E2EE utilise côté appareil `Argon2id + XChaCha20-Poly1305` et `AES-256-GCM`, si bien que fournisseurs cloud et dépôts Git ne voient que du chiffré. Les extraits de script s’exécutent via des modules ES `blob:` stricts conformes CSP (zéro `'unsafe-eval'`), et les aperçus HTML dans des iframes en bac à sable sans `allow-same-origin`.

---

## Compiler depuis les sources

Prérequis : Rust (stable), Node 20+, pnpm.

```bash
git clone https://github.com/chenghaitao/solomd.git
cd solomd/app
pnpm install
pnpm tauri dev      # dev avec rechargement à chaud
pnpm tauri build    # artefacts de release → src-tauri/target/release/bundle/
npm run gate        # porte qualité en 4 couches (static, corpus, tests, tsc/build, cargo test)
```

Linux nécessite en plus `libdbus-1-dev` pour le backend du trousseau. Le serveur MCP se trouve dans `mcp-server/`.

---

## Licence &amp; crédits

[MIT](LICENSE) © 2026 xiangdong li. SoloMD repose sur Tauri 2, Vue 3, CodeMirror 6, markdown-it, KaTeX, Mermaid, tldraw, Excalidraw, libgit2, Pandoc, Hunspell, `keyring-rs` et `rmcp`.

Ce fork est maintenu indépendamment ; tout le crédit original revient au projet upstream [zhitongblog/solomd](https://github.com/zhitongblog/solomd).
