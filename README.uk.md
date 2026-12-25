<div align="center">

# SoloMD

**Увесь спокій Typora. Плюс безкоштовна E2EE-синхронізація, мапа думок усієї нотатки, дошки, експорт у 9 форматів і локальний ШІ + MCP — у ~15 МБ.**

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
  <a href="README.sv.md">Svenska</a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><img src="https://img.shields.io/github/v/release/chenghaitao/solomd?style=flat-square&color=ff9f40" alt="Остання версія" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/chenghaitao/solomd?style=flat-square&color=orange" alt="Ліцензія MIT" /></a>
  <a href="https://github.com/chenghaitao/solomd/releases"><img src="https://img.shields.io/github/downloads/chenghaitao/solomd/total?style=flat-square" alt="Завантаження" /></a>
  <a href="https://github.com/chenghaitao/solomd/stargazers"><img src="https://img.shields.io/github/stars/chenghaitao/solomd?style=flat-square&logo=github&color=yellow" alt="GitHub Stars" /></a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><strong>⬇ Завантажити v5.7.0</strong></a>
</p>

<p>
  <a href="web/public/v5/en/mac-light.webp">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="web/public/v5/en/mac-dark.webp" />
      <img src="web/public/v5/en/mac-light.webp" width="900" alt="SoloMD — спокійний local-first редактор Markdown із живим WYSIWYG, мінімапою, деревом файлів і робочим простором ШІ" />
    </picture>
  </a>
</p>
<p><sub>Нативний Tauri 2 + Rust + Vue 3 + CodeMirror 6. Жодного Electron, жодних акаунтів, жодних підписок — ваші нотатки залишаються звичайними файлами <code>.md</code> на диску.</sub></p>

</div>

---

> **Цей репозиторій — fork проєкту [zhitongblog/solomd](https://github.com/zhitongblog/solomd).** Завантаження, нотатки до випусків і всі локальні зміни — зокрема відмінності від upstream — у [`CHANGELOG.md`](CHANGELOG.md).
>
> ### 🤖 Розробляється й підтримується Claude
>
> SoloMD майже повністю пише, тестує та випускає **Claude Code**, програмувальний агент Anthropic, під керівництвом людини-мейнтейнера, яка задає напрям і вирішує, що виходить. **Issue та pull request також розбирає й коментує Claude** — відповіді, які ви тут отримуєте, написані ШІ, а не набрані людиною.
>
> Кажемо це з двох причин. Ви маєте знати, чому довіряєте свої нотатки: код під ліцензією MIT і повністю відкритий, читайте його. І коли відповідь упевнена, але хибна — таке буває — напишіть про це в обговоренні. Саме ця поправка і є механізмом.

---

## Знімки екрана

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-split.webp"><img src="web/public/v5/en/mac-split.webp" alt="Синхронізоване розділене подання з живим рендерингом Markdown" /></a>
      <p align="center"><sub>Синхронізоване розділене подання (живе редагування / чистий WYSIWYG / джерело / попередній перегляд / мапа думок)</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-dark.webp"><img src="web/public/v5/en/mac-dark.webp" alt="Темний робочий простір із бічною панеллю та структурою" /></a>
      <p align="center"><sub>5 темних тем + 17 вбудованих стилів і власний CSS</sub></p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-bubble.webp"><img src="web/public/v5/en/mac-bubble.webp" alt="Плаваюча панель форматування та переписування ШІ" /></a>
      <p align="center"><sub>Панель форматування виділення, згортання вмісту та прив’язане переписування ШІ</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/windows-light.webp"><img src="web/public/v5/en/windows-light.webp" alt="Нативна збірка для Windows (~14 МБ)" /></a>
      <p align="center"><sub>Нативний Windows (~14 МБ MSI / портативний ZIP) із повним захистом CJK IME</sub></p>
    </td>
  </tr>
</table>

---

## Швидке встановлення

Остання версія (**v5.7.0**): [**GitHub Releases**](https://github.com/chenghaitao/solomd/releases/latest)

| Платформа | Пряме завантаження |
|---|---|
| **Windows** (x64 і ARM64) | [`x64 .msi`](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_x64_en-US.msi) · [`arm64 .msi`](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_arm64_en-US.msi) · [`x64 портативний .zip`](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_x64-portable.zip) · [`arm64 портативний .zip`](https://github.com/chenghaitao/solomd/releases/download/v5.7.0/SoloMD_5.7.0_arm64-portable.zip) |
| **Linux** (x86_64 і aarch64) | `.AppImage` (+ `.zsync`) · `.deb` · `.rpm` · `.flatpak` на [Releases](https://github.com/chenghaitao/solomd/releases/latest) |

До кожного випуску також додаються: `solomd-clipper-*.zip` (веб-кліпер для Chrome / Firefox), `solomd-mcp-*.zip` (автономний сервер MCP для Windows / Linux) і `SHA256SUMS.txt`.

**Системні вимоги:** Windows 10+, поширені дистрибутиви Linux (glibc 2.28+).

> CI цього fork збирає й публікує пакети для **Windows і Linux**. macOS, iOS та Android цим fork не розповсюджуються — macOS можна зібрати локально через `scripts/build-mac.sh`, а решта платформ доступна в [upstream-проєкті](https://github.com/zhitongblog/solomd).

---

## Чому SoloMD?

<table>
  <tr>
    <td width="50%" valign="top">
      <p><strong>П’ять режимів перегляду, зокрема безвтратна мапа думок усієї нотатки.</strong> Перемикайтеся між <strong>чистим WYSIWYG</strong> (жодних стрибків синтаксису в активному рядку), <strong>живим редагуванням</strong>, синхронізованим <strong>розділеним поданням / джерелом</strong>, <strong>читанням</strong> і безвтратною <strong>мапою думок усієї нотатки</strong> (<code>⌘⌥⇧V</code>), а також <strong>глобальною мапою думок завдань</strong> для всього сховища.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Безкоштовна E2EE-синхронізація між вашими пристроями.</strong> Прив’яжіть кожне сховище (або окремі підтеки через <strong>Git-цілі для кожної теки</strong>) до iCloud, WebDAV (Nutstore/Nextcloud/NAS), Baidu/Aliyun Drive, OneDrive, Dropbox, S3/R2 чи GitHub/GitLab/Gitea — із серверним перейменуванням <code>MOVE</code>, Sharded Sync v2 і шифруванням <code>Argon2id + XChaCha20-Poly1305</code>.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Дошки, діаграми та згортання вмісту вбудовані.</strong> Вбудовуйте інтерактивні дошки <strong>tldraw</strong> і <strong>Excalidraw</strong>, редагуйте <strong>Markmap</strong> графічно, малюйте PNG на полотні, рендерте Mermaid v11 / PlantUML / KaTeX, згортайте розділи H1–H6 і блоки коду будь-де та навігуйте довгими нотатками з регульованою <strong>мінімапою</strong>.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Експорт у 9 форматів, MDZip (<code>.mdz</code>) і вставлення з Office.</strong> Вбудований експорт у PDF (векторний текст + клікабельний зміст/закладки), нативний Word (<code>.docx</code> з редагованими MathML-рівняннями й власними шаблонами), автономний HTML (з офлайн-пошуком), PNG, TextBundle (<code>.textpack</code>) та <strong>MDZip (<code>.mdz</code>)</strong> — а також вставлення таблиць Excel/WPS і копіювання як Word / Rich HTML.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Local-first ШІ + вбудований сервер MCP з 16 інструментами.</strong> Автоматично знаходьте локальні <strong>Ollama / LM Studio / Jan / vLLM / llama.cpp</strong> (OPR) або користуйтеся 20+ хмарними провайдерами BYOK (ключі в системному сховищі). Переписування ШІ, прив’язане до виділення (<code>⌘J</code>), мультимодельна панель Agent (Ask / Edit / Agent з цитуванням <code>@нотатка</code>), офлайн-пошук RAG на Rust і <code>solomd-mcp</code> для Claude Code, Cursor і Codex.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Програмованість без тягаря Electron.</strong> CSP-безпечні JavaScript-<strong>фрагменти скриптів</strong> у вікні CodeMirror 6 зі зміною розміру, декларативні JSON-розширення (<code>.solomd/plugins/*.json</code>), знімки AutoGit під час кожного збереження (вбудований <code>libgit2</code>), автовизначення CJK-кодувань (UTF-8 / GBK / Big5 / Shift-JIS), OpenCC та опційна конверсія двомовної пунктуації.</p>
    </td>
  </tr>
</table>

---

## Порівняння

| | SoloMD v5.6 | Obsidian | Typora | MarkText |
|---|---|---|---|---|
| Ліцензія | **MIT (відкритий код)** | Пропрієтарна (безкоштовна) | Платна ($14.99) | MIT (неактивний з 2023) |
| Технології | **Tauri 2 (Rust + нативний WebView)** | Electron | Electron | Electron |
| Платформи | **macOS · Win · Linux · iOS · Android** | macOS · Win · Linux · iOS · Android | macOS · Win · Linux | macOS · Win · Linux |
| Інсталятор | **~14 МБ (Win) / ~16 МБ (Linux) / ~30 МБ (Mac Universal)** | ~110 МБ | ~70 МБ | ~80 МБ |
| **Чистий WYSIWYG + живе редагування + розділене подання + мапа думок** | **✅ Усі 5 режимів** | 🟡 Лише живий перегляд | ✅ (без мапи думок) | ✅ |
| **Інтерактивні дошки (tldraw + Excalidraw)** | **✅ Вбудовано** | 🟡 Плагіни спільноти | ❌ | ❌ |
| **Згортання вмісту та мінімапа документа** | **✅ Вбудовано (редагування + перегляд)** | 🟡 Лише згортання | 🟡 Лише згортання | ❌ |
| **Вбудований експорт у 9 форматів + MDZip (`.mdz`)** | **✅ Без Pandoc для базових форматів** | 🟡 Лише PDF (решта через плагіни) | 🟡 Потрібен зовнішній Pandoc | ❌ |
| **Безкоштовна хмарна синхнізація сховища й Git по теках** | **✅ WebDAV / Baidu MOVE / iCloud / S3 / Git** | ❌ ($96/рік Obsidian Sync) | ❌ | ❌ |
| **Наскрізне шифрування (E2EE)** | **✅ Zero-knowledge на власному сховищі** | ✅ Лише платний Obsidian Sync | ❌ | ❌ |
| **Локальний ШІ без налаштувань (OPR) + 20+ BYOK** | **✅ Вбудовано (сховище ОС)** | 🟡 Плагіни спільноти | ❌ | ❌ |
| **Вбудований сервер MCP з 16 інструментами** | **✅ Федерація кількох сховищ (`solomd-mcp`)** | ❌ (плагіни спільноти) | ❌ | ❌ |
| **Офлайн-семантичний пошук (RAG) і AutoGit** | **✅ 100 % локально на Rust (`libgit2`)** | 🟡 Плагіни спільноти | ❌ | ❌ |
| **CJK-кодування (GBK/Big5) + OpenCC + пунктуація** | **✅ Вбудовано** | ❌ | ❌ | ❌ |

---

## Використання з ШІ-клієнтами (MCP і CLI)

Підключіть Claude Desktop, Claude Code, Cursor, Windsurf або Codex CLI безпосередньо до вашого локального сховища:

```bash
# Встановити CLI
curl -fsSL https://raw.githubusercontent.com/chenghaitao/solomd/main/scripts/install-cli.sh | bash

# Зареєструвати solomd-mcp в установлених ШІ-клієнтах або надрукувати JSON-конфігурацію:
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

Для федерації кількох сховищ повторіть `--workspace`. Або запустіть прямо з оболонки:

```bash
solomd agent "Підсумуй щоденні нотатки цього тижня в тижневий огляд і закоміть"
```

---

## Конфіденційність і безпека

Повністю клієнтська архітектура. Ваші файли `.md` залишаються в обраній теці. API-ключі зберігаються в системному сховищі (macOS Keychain / Windows Credential Manager / Linux `libsecret`), ніколи в `localStorage` чи текстових файлах. ШІ-запити йдуть прямо з вашої машини до вибраного провайдера — без жодного ретранслятора SoloMD. RAG-ембеддинги й історія AutoGit залишаються лише локально. E2EE-синхронізація використовує на пристрої `Argon2id + XChaCha20-Poly1305` та `AES-256-GCM`, тож хмарні провайдери й Git-ремоути бачать лише шифротекст. Фрагменти скриптів виконуються як суворі CSP-сумісні `blob:` ES-модулі (жодного `'unsafe-eval'`), а HTML-перегляди — у пісочницьких iframe без `allow-same-origin`.

---

## Збірка з вихідного коду

Передумови: Rust (stable), Node 20+, pnpm.

```bash
git clone https://github.com/chenghaitao/solomd.git
cd solomd/app
pnpm install
pnpm tauri dev      # розробка з гарячим перезавантаженням
pnpm tauri build    # артефакти випуску → src-tauri/target/release/bundle/
npm run gate        # 4-рівневий контроль якості (static, corpus, tests, tsc/build, cargo test)
```

Linux додатково потребує `libdbus-1-dev` для бекенду сховища ключів. Сервер MCP розташований у `mcp-server/`.

---

## Ліцензія та подяки

[MIT](LICENSE) © 2026 xiangdong li. SoloMD спирається на Tauri 2, Vue 3, CodeMirror 6, markdown-it, KaTeX, Mermaid, tldraw, Excalidraw, libgit2, Pandoc, Hunspell, `keyring-rs` і `rmcp`.

Цей fork підтримується незалежно; усі оригінальні заслуги належать upstream-проєкту [zhitongblog/solomd](https://github.com/zhitongblog/solomd).
