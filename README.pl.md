<div align="center">

# SoloMD

**Cały spokój Typora. Plus darmowa synchronizacja E2EE, mapa myśli całej notatki, tablice, eksport w 9 formatach i lokalna AI + MCP — w ~15 MB.**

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
  <a href="README.nl.md">Nederlands</a> ·
  <a href="README.tr.md">Türkçe</a> ·
  <a href="README.sv.md">Svenska</a> ·
  <a href="README.uk.md">Українська</a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><img src="https://img.shields.io/github/v/release/chenghaitao/solomd?style=flat-square&color=ff9f40" alt="Najnowsze wydanie" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/chenghaitao/solomd?style=flat-square&color=orange" alt="Licencja MIT" /></a>
  <a href="https://github.com/chenghaitao/solomd/releases"><img src="https://img.shields.io/github/downloads/chenghaitao/solomd/total?style=flat-square" alt="Pobrania" /></a>
  <a href="https://github.com/chenghaitao/solomd/stargazers"><img src="https://img.shields.io/github/stars/chenghaitao/solomd?style=flat-square&logo=github&color=yellow" alt="GitHub Stars" /></a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><strong>⬇ Pobierz v5.7.0</strong></a>
</p>

<p>
  <a href="web/public/v5/en/mac-light.webp">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="web/public/v5/en/mac-dark.webp" />
      <img src="web/public/v5/en/mac-light.webp" width="900" alt="SoloMD — spokojny edytor Markdown local-first z WYSIWYG na żywo, minimapą, drzewem plików i przestrzenią AI" />
    </picture>
  </a>
</p>
<p><sub>Natywny Tauri 2 + Rust + Vue 3 + CodeMirror 6. Zero Electrona, zero kont, zero subskrypcji — Twoje notatki pozostają zwykłymi plikami <code>.md</code> na dysku.</sub></p>

</div>

---

> **To repozytorium jest forkiem [zhitongblog/solomd](https://github.com/zhitongblog/solomd).** Pobrania, informacje o wydaniach i wszystkie lokalne zmiany — w tym różnice względem upstreamu — znajdują się w [`CHANGELOG.md`](CHANGELOG.md).
>
> ### 🤖 Tworzone i utrzymywane przez Claude
>
> SoloMD jest pisane, testowane i wydawane niemal w całości przez **Claude Code**, agenta programistycznego Anthropic, pod okiem ludzkiego opiekuna, który wyznacza kierunek i decyduje, co trafia do wydania. **Zgłoszenia i pull requesty również obsługuje i odpowiada na nie Claude** — odpowiedzi, które tu otrzymujesz, pisze SI, a nie człowiek.
>
> Mówimy o tym z dwóch powodów. Powinieneś wiedzieć, czemu powierzasz swoje notatki: kod jest na licencji MIT i w całości jawny, przeczytaj go. A gdy odpowiedź jest pewna siebie i błędna — to się zdarza — napisz o tym w wątku. Ta korekta jest całym mechanizmem.

---

## Zrzuty ekranu

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-split.webp"><img src="web/public/v5/en/mac-split.webp" alt="Zsynchronizowany widok dzielony z renderowaniem Markdown na żywo" /></a>
      <p align="center"><sub>Zsynchronizowany widok dzielony (edycja na żywo / czysty WYSIWYG / źródło / podgląd / mapa myśli)</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-dark.webp"><img src="web/public/v5/en/mac-dark.webp" alt="Ciemny obszar roboczy z paskiem bocznym i konspektem" /></a>
      <p align="center"><sub>5 ciemnych motywów + 17 wbudowanych stylów i własny CSS</sub></p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-bubble.webp"><img src="web/public/v5/en/mac-bubble.webp" alt="Pływający pasek formatowania i przepisywanie AI" /></a>
      <p align="center"><sub>Pasek formatowania zaznaczenia, zwijanie treści i zakotwiczone przepisywanie AI</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/windows-light.webp"><img src="web/public/v5/en/windows-light.webp" alt="Natywna aplikacja Windows (~14 MB)" /></a>
      <p align="center"><sub>Natywny Windows (~14 MB MSI / wersja przenośna ZIP) z pełną ochroną IME CJK</sub></p>
    </td>
  </tr>
</table>

---

## Szybka instalacja

Najnowsze wydanie (**v5.7.0**): [**GitHub Releases**](https://github.com/chenghaitao/solomd/releases/latest)

| Platforma | Bezpośrednie pobieranie |
|---|---|
| **Windows** (x64 i ARM64) | [`.msi` x64](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_x64_en-US.msi) · [`.msi` arm64](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_arm64_en-US.msi) · [przenośny `.zip` x64](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_x64-portable.zip) · [przenośny `.zip` arm64](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_arm64-portable.zip) |
| **Linux** (x86_64 i aarch64) | `.AppImage` (+ `.zsync`) · `.deb` · `.rpm` · `.flatpak` na [Releases](https://github.com/chenghaitao/solomd/releases/latest) |

Każde wydanie zawiera też: `solomd-clipper-*.zip` (web clipper dla Chrome / Firefox), `solomd-mcp-*.zip` (samodzielny serwer MCP dla Windows / Linux) oraz `SHA256SUMS.txt`.

**Wymagania systemowe:** Windows 10+, popularny Linux (glibc 2.28+).

> CI tego forka buduje i publikuje pakiety dla **Windows i Linux**. macOS, iOS i Android nie są dystrybuowane przez ten fork — macOS można zbudować lokalnie przez `scripts/build-mac.sh`, a pozostałe platformy udostępnia [projekt upstream](https://github.com/zhitongblog/solomd).

---

## Dlaczego SoloMD?

<table>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Pięć trybów widoku, w tym bezstratna mapa myśli całej notatki.</strong> Przełączaj się między <strong>czystym WYSIWYG</strong> (zero skoków składni w aktywnej linii), <strong>edycją na żywo</strong>, zsynchronizowanym <strong>widokiem dzielonym / źródłem</strong>, <strong>czytaniem</strong> i bezstratną <strong>mapą myśli całej notatki</strong> (<code>⌘⌥⇧V</code>) — plus <strong>globalna mapa myśli zadań</strong> dla całego vaultu.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Darmowa synchronizacja E2EE między urządzeniami.</strong> Podłącz każdy vault (lub osobny podfolder przez <strong>cele Git na folder</strong>) do iCloud, WebDAV (Nutstore/Nextcloud/NAS), Baidu/Aliyun Drive, OneDrive, Dropbox, S3/R2 albo GitHub/GitLab/Gitea — z serwerowym <code>MOVE</code> przy zmianie nazw, Sharded Sync v2 i szyfrowaniem <code>Argon2id + XChaCha20-Poly1305</code>.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Tablice, diagramy i zwijanie treści wbudowane.</strong> Osadzaj interaktywne tablice <strong>tldraw</strong> i <strong>Excalidraw</strong>, edytuj mapy <strong>Markmap</strong> graficznie, szkicuj PNG na płótnie, renderuj Mermaid v11 / PlantUML / KaTeX, zwijaj nagłówki H1–H6 i bloki kodu wszędzie oraz poruszaj się po długich notatkach z regulowaną <strong>minimapą</strong>.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Eksport w 9 formatach, MDZip (<code>.mdz</code>) i wklejanie z Office.</strong> Wbudowany eksport do PDF (tekst wektorowy + klikalny spis treści/zakładki), natywnego Worda (<code>.docx</code> z edytowalnymi równaniami MathML i własnymi szablonami), samodzielnego HTML (z offline'ową wyszukiwarką), PNG, TextBundle (<code>.textpack</code>) oraz <strong>MDZip (<code>.mdz</code>)</strong> — plus wklejanie tabel z Excel/WPS i kopiowanie jako Word / Rich HTML.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Lokalna AI + dołączony serwer MCP z 16 narzędziami.</strong> Automatycznie wykrywaj lokalne <strong>Ollama / LM Studio / Jan / vLLM / llama.cpp</strong> (OPR) lub używaj 20+ chmurowych dostawców BYOK (klucze w pęku kluczy systemu). Przepisywanie AI zakotwiczone w zaznaczeniu (<code>⌘J</code>), panel Agent z wieloma modelami (Ask / Edit / Agent z cytowaniami <code>@notatka</code>), offline'owe wyszukiwanie RAG w Rust oraz <code>solomd-mcp</code> dla Claude Code, Cursor i Codex.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Programowalne bez balastu Electrona.</strong> <strong>Fragmenty skryptów</strong> JavaScript zgodne z CSP w rozciągalnym oknie CodeMirror 6, deklaratywne rozszerzenia JSON (<code>.solomd/plugins/*.json</code>), migawki AutoGit przy każdym zapisie (wbudowane <code>libgit2</code>), automatyczne kodowanie CJK (UTF-8 / GBK / Big5 / Shift-JIS), OpenCC i opcjonalna konwersja interpunkcji.</p>
    </td>
  </tr>
</table>

---

## Porównanie

| | SoloMD v5.6 | Obsidian | Typora | MarkText |
|---|---|---|---|---|
| Licencja | **MIT (open source)** | Zamknięta (darmowa) | Płatna ($14.99) | MIT (nieaktywny od 2023) |
| Technologia | **Tauri 2 (Rust + natywny WebView)** | Electron | Electron | Electron |
| Platformy | **macOS · Win · Linux · iOS · Android** | macOS · Win · Linux · iOS · Android | macOS · Win · Linux | macOS · Win · Linux |
| Instalator | **~14 MB (Win) / ~16 MB (Linux) / ~30 MB (Mac Universal)** | ~110 MB | ~70 MB | ~80 MB |
| **Czysty WYSIWYG + edycja na żywo + widok dzielony + mapa myśli** | **✅ Wszystkie 5 trybów** | 🟡 Tylko podgląd na żywo | ✅ (bez mapy myśli) | ✅ |
| **Interaktywne tablice (tldraw + Excalidraw)** | **✅ Wbudowane** | 🟡 Wtyczki społeczności | ❌ | ❌ |
| **Zwijanie treści i minimapa dokumentu** | **✅ Wbudowane (edycja + podgląd)** | 🟡 Tylko zwijanie | 🟡 Tylko zwijanie | ❌ |
| **Wbudowany eksport w 9 formatach + MDZip (`.mdz`)** | **✅ Bez Pandoca dla podstawowych formatów** | 🟡 Tylko PDF (reszta przez wtyczki) | 🟡 Wymaga zewnętrznego Pandoca | ❌ |
| **Darmowa synchronizacja chmury per vault i Git per folder** | **✅ WebDAV / Baidu MOVE / iCloud / S3 / Git** | ❌ (96 USD/rok Obsidian Sync) | ❌ | ❌ |
| **Szyfrowanie end-to-end (E2EE)** | **✅ Zero-knowledge na własnym magazynie** | ✅ Tylko płatny Obsidian Sync | ❌ | ❌ |
| **Lokalna AI zero konfiguracji (OPR) + 20+ BYOK** | **✅ Wbudowana (pęk kluczy OS)** | 🟡 Wtyczki społeczności | ❌ | ❌ |
| **Dołączony serwer MCP z 16 narzędziami** | **✅ Federacja wielu vaultów (`solomd-mcp`)** | ❌ (wtyczki społeczności) | ❌ | ❌ |
| **Offline'owe wyszukiwanie semantyczne (RAG) i AutoGit** | **✅ 100 % lokalnie w Rust (`libgit2`)** | 🟡 Wtyczki społeczności | ❌ | ❌ |
| **Kodowania CJK (GBK/Big5) + OpenCC + interpunkcja** | **✅ Wbudowane** | ❌ | ❌ | ❌ |

---

## Używaj z klientami AI (MCP i CLI)

Podłącz Claude Desktop, Claude Code, Cursor, Windsurf lub Codex CLI bezpośrednio do lokalnego vaultu:

```bash
# Zainstaluj CLI
curl -fsSL https://raw.githubusercontent.com/chenghaitao/solomd/main/scripts/install-cli.sh | bash

# Zarejestruj solomd-mcp w zainstalowanych klientach AI albo wydrukuj konfigurację JSON:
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

Dla federacji wielu vaultów powtórz `--workspace`. Możesz też uruchomić bezpośrednio w powłoce:

```bash
solomd agent "Streść codzienne notatki z tego tygodnia w przegląd tygodnia i zrób commit"
```

---

## Prywatność i bezpieczeństwo

Czysto kliencka architektura. Twoje pliki `.md` zostają w wybranym folderze. Klucze API trzymane są w pęku kluczy systemu (macOS Keychain / Windows Credential Manager / Linux `libsecret`), nigdy w `localStorage` ani plikach tekstowych. Zapytania AI idą bezpośrednio z Twojej maszyny do wybranego dostawcy — zero pośrednika SoloMD. Embeddingi RAG i historia AutoGit zostają tylko lokalnie. Synchronizacja E2EE używa na urządzeniu `Argon2id + XChaCha20-Poly1305` i `AES-256-GCM`, więc dostawcy chmury i zdalne repozytoria Git widzą wyłącznie szyfrogram. Fragmenty skryptów działają jako ścisłe moduły ES `blob:` zgodne z CSP (zero `'unsafe-eval'`), a podglądy HTML w piaskownicy iframe bez `allow-same-origin`.

---

## Budowanie ze źródeł

Wymagania: Rust (stable), Node 20+, pnpm.

```bash
git clone https://github.com/chenghaitao/solomd.git
cd solomd/app
pnpm install
pnpm tauri dev      # development z hot reloadem
pnpm tauri build    # artefakty wydania → src-tauri/target/release/bundle/
npm run gate        # 4-warstwowa bramka jakości (static, corpus, tests, tsc/build, cargo test)
```

Linux wymaga dodatkowo `libdbus-1-dev` dla backendu pęku kluczy. Serwer MCP znajduje się w `mcp-server/`.

---

## Licencja i podziękowania

[MIT](LICENSE) © 2026 xiangdong li. SoloMD opiera się na Tauri 2, Vue 3, CodeMirror 6, markdown-it, KaTeX, Mermaid, tldraw, Excalidraw, libgit2, Pandoc, Hunspell, `keyring-rs` i `rmcp`.

Ten fork jest utrzymywany niezależnie; cała oryginalna zasługa należy do projektu upstream [zhitongblog/solomd](https://github.com/zhitongblog/solomd).
