<div align="center">

# SoloMD

**Toda la calma de Typora. Más sincronización E2EE gratuita, mapas mentales de la nota completa, pizarras, exportación en 9 formatos e IA local + MCP — en ~15 MB.**

<p>
  <a href="README.md">English</a> ·
  <a href="README.zh.md">简体中文</a> ·
  <a href="README.ja.md">日本語</a> ·
  <a href="README.ko.md">한국어</a> ·
  <a href="README.de.md">Deutsch</a> ·
  <a href="README.fr.md">Français</a> ·
  <a href="README.pt.md">Português</a> ·
  <a href="README.it.md">Italiano</a> ·
  <a href="README.pl.md">Polski</a> ·
  <a href="README.nl.md">Nederlands</a> ·
  <a href="README.tr.md">Türkçe</a> ·
  <a href="README.sv.md">Svenska</a> ·
  <a href="README.uk.md">Українська</a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><img src="https://img.shields.io/github/v/release/chenghaitao/solomd?style=flat-square&color=ff9f40" alt="Última versión" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/chenghaitao/solomd?style=flat-square&color=orange" alt="Licencia MIT" /></a>
  <a href="https://github.com/chenghaitao/solomd/releases"><img src="https://img.shields.io/github/downloads/chenghaitao/solomd/total?style=flat-square" alt="Descargas" /></a>
  <a href="https://github.com/chenghaitao/solomd/stargazers"><img src="https://img.shields.io/github/stars/chenghaitao/solomd?style=flat-square&logo=github&color=yellow" alt="GitHub Stars" /></a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><strong>⬇ Descargar v5.6.6</strong></a>
</p>

<p>
  <a href="web/public/v5/en/mac-light.webp">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="web/public/v5/en/mac-dark.webp" />
      <img src="web/public/v5/en/mac-light.webp" width="900" alt="SoloMD — editor Markdown local-first sereno con WYSIWYG en vivo, minimapa, árbol de archivos y espacio de IA" />
    </picture>
  </a>
</p>
<p><sub>Tauri 2 + Rust + Vue 3 + CodeMirror 6 nativos. Cero Electron, cero cuentas, cero suscripciones: tus notas siguen siendo simples archivos <code>.md</code> en disco.</sub></p>

</div>

---

> **Este repositorio es un fork de [zhitongblog/solomd](https://github.com/zhitongblog/solomd).** Las descargas, las notas de versión y todos los cambios locales —incluidas las diferencias con el upstream— están en [`CHANGELOG.md`](CHANGELOG.md).
>
> ### 🤖 Desarrollado y mantenido por Claude
>
> SoloMD lo escribe, prueba y publica casi por completo **Claude Code**, el agente de programación de Anthropic, bajo un mantenedor humano que marca el rumbo y decide qué se publica. **Las issues y los pull requests también los clasifica y responde Claude**: las respuestas que recibes aquí las escribe una IA, no las teclea una persona.
>
> Lo contamos por dos razones. Debes saber a qué le confías tus notas: el código es MIT y es todo público, léelo. Y cuando una respuesta sea rotunda pero errónea —ocurre— dilo en el hilo. Esa corrección es el mecanismo.

---

## Capturas

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-split.webp"><img src="web/public/v5/en/mac-split.webp" alt="Vista dividida sincronizada con renderizado Markdown en vivo" /></a>
      <p align="center"><sub>Vista dividida sincronizada (Edición en vivo / WYSIWYG puro / Código / Vista previa / Mapa mental)</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-dark.webp"><img src="web/public/v5/en/mac-dark.webp" alt="Espacio oscuro con barra lateral y esquema" /></a>
      <p align="center"><sub>5 temas oscuros + 17 estilos integrados y CSS personalizado</sub></p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-bubble.webp"><img src="web/public/v5/en/mac-bubble.webp" alt="Burbuja flotante de formato y reescritura con IA" /></a>
      <p align="center"><sub>Burbuja de formato, plegado de contenido y reescritura con IA anclada</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/windows-light.webp"><img src="web/public/v5/en/windows-light.webp" alt="Aplicación nativa para Windows (~14 MB)" /></a>
      <p align="center"><sub>Windows nativo (~14 MB MSI / ZIP portátil) con protección completa de IME CJK</sub></p>
    </td>
  </tr>
</table>

---

## Instalación rápida

Última versión (**v5.6.6**): [**GitHub Releases**](https://github.com/chenghaitao/solomd/releases/latest)

| Plataforma | Descarga directa |
|---|---|
| **Windows** (x64 y ARM64) | [`.msi` x64](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_x64_en-US.msi) · [`.msi` arm64](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_arm64_en-US.msi) · [`.zip` portátil x64](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_x64-portable.zip) · [`.zip` portátil arm64](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_arm64-portable.zip) |
| **Linux** (x86_64 y aarch64) | `.AppImage` (+ `.zsync`) · `.deb` · `.rpm` · `.flatpak` en [Releases](https://github.com/chenghaitao/solomd/releases/latest) |

Cada release incluye además: `solomd-clipper-*.zip` (recortador web para Chrome / Firefox), `solomd-mcp-*.zip` (servidor MCP independiente para Windows / Linux) y `SHA256SUMS.txt`.

**Requisitos del sistema:** Windows 10+, Linux habitual (glibc 2.28+).

> La CI de este fork compila y publica paquetes para **Windows y Linux**. macOS, iOS y Android no los distribuye este fork: macOS se puede compilar en local con `scripts/build-mac.sh`, y las demás plataformas están disponibles en el [proyecto upstream](https://github.com/zhitongblog/solomd).

---

## ¿Por qué SoloMD?

<table>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Cinco modos de vista, incluido el mapa mental sin pérdidas de toda la nota.</strong> Alterna entre <strong>WYSIWYG puro</strong> (sin saltos de sintaxis en la línea activa), <strong>edición en vivo</strong>, <strong>dividida / código</strong> sincronizada, <strong>lectura</strong> y <strong>mapa mental de la nota completa</strong> (<code>⌘⌥⇧V</code>), además de un <strong>mapa mental global de tareas</strong> de todo tu vault.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Sincronización E2EE gratuita entre tus dispositivos.</strong> Vincula cada vault (o un subdirectorio concreto mediante <strong>destinos Git por carpeta</strong>) a iCloud, WebDAV (Nutstore/Nextcloud/NAS), Baidu/Aliyun Drive, OneDrive, Dropbox, S3/R2 o GitHub/GitLab/Gitea, con renombrado <code>MOVE</code> en el servidor, Sharded Sync v2 y cifrado <code>Argon2id + XChaCha20-Poly1305</code>.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Pizarras, diagramas y plegado de contenido integrados.</strong> Incrusta pizarras interactivas <strong>tldraw</strong> y <strong>Excalidraw</strong>, edita mapas <strong>Markmap</strong> de forma gráfica, dibuja PNG en el lienzo, renderiza Mermaid v11 / PlantUML / KaTeX, pliega secciones H1–H6 y bloques de código en todas partes, y navega por notas largas con el <strong>minimapa</strong> ajustable.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Exportación en 9 formatos, MDZip (<code>.mdz</code>) y pegado de Office.</strong> Exportación integrada a PDF (texto vectorial + índice/marcadores clicables), Word nativo (<code>.docx</code> con ecuaciones MathML editables y plantillas propias), HTML autónomo (con barra de búsqueda sin conexión), PNG, TextBundle (<code>.textpack</code>) y <strong>MDZip (<code>.mdz</code>)</strong>, más pegado de tablas Excel/WPS y copiar como Word / HTML enriquecido.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>IA local-first + servidor MCP de 16 herramientas incluido.</strong> Descubre automáticamente <strong>Ollama / LM Studio / Jan / vLLM / llama.cpp</strong> (OPR) o usa más de 20 proveedores en la nube BYOK (claves en el llavero del sistema). Reescritura IA anclada a la selección (<code>⌘J</code>), panel de agentes multimodelo (Ask / Edit / Agent con citas <code>@nota</code>), búsqueda RAG sin conexión en Rust y <code>solomd-mcp</code> para Claude Code, Cursor y Codex.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Programable sin el lastre de Electron.</strong> <strong>Fragmentos de script</strong> JavaScript compatibles con CSP en un diálogo CodeMirror 6 redimensionable, extensiones JSON declarativas (<code>.solomd/plugins/*.json</code>), instantáneas AutoGit en cada guardado (<code>libgit2</code> incluido), detección automática de codificación CJK (UTF-8 / GBK / Big5 / Shift-JIS), OpenCC y conversión opcional de puntuación bilingüe.</p>
    </td>
  </tr>
</table>

---

## Comparativa

| | SoloMD v5.6 | Obsidian | Typora | MarkText |
|---|---|---|---|---|
| Licencia | **MIT (código abierto)** | Propietaria (gratis) | De pago ($14.99) | MIT (inactivo desde 2023) |
| Tecnología | **Tauri 2 (Rust + WebView nativo)** | Electron | Electron | Electron |
| Plataformas | **macOS · Win · Linux · iOS · Android** | macOS · Win · Linux · iOS · Android | macOS · Win · Linux | macOS · Win · Linux |
| Instalador | **~14 MB (Win) / ~16 MB (Linux) / ~30 MB (Mac universal)** | ~110 MB | ~70 MB | ~80 MB |
| **WYSIWYG puro + edición en vivo + dividida + mapa mental** | **✅ Los 5 modos** | 🟡 Solo vista previa en vivo | ✅ (sin mapa mental) | ✅ |
| **Pizarras interactivas (tldraw + Excalidraw)** | **✅ Integradas** | 🟡 Plugins de la comunidad | ❌ | ❌ |
| **Plegado de contenido y minimapa del documento** | **✅ Integrado (edición + vista previa)** | 🟡 Solo plegado | 🟡 Solo plegado | ❌ |
| **Exportación integrada en 9 formatos + MDZip (`.mdz`)** | **✅ Sin Pandoc para formatos básicos** | 🟡 Solo PDF (plugins para el resto) | 🟡 Requiere Pandoc externo | ❌ |
| **Sincronización gratuita en la nube por vault y Git por carpeta** | **✅ WebDAV / Baidu MOVE / iCloud / S3 / Git** | ❌ ($96/año Obsidian Sync) | ❌ | ❌ |
| **Cifrado de extremo a extremo (E2EE)** | **✅ Conocimiento cero en tu propio almacenamiento** | ✅ Solo Obsidian Sync de pago | ❌ | ❌ |
| **IA local sin configuración (OPR) + 20+ BYOK** | **✅ Integrada (llavero del sistema)** | 🟡 Plugins de la comunidad | ❌ | ❌ |
| **Servidor MCP de 16 herramientas incluido** | **✅ Federación multivault (`solomd-mcp`)** | ❌ (plugins comunitarios) | ❌ | ❌ |
| **Búsqueda semántica sin conexión (RAG) y AutoGit** | **✅ 100 % local en Rust (`libgit2`)** | 🟡 Plugins de la comunidad | ❌ | ❌ |
| **Codificaciones CJK (GBK/Big5) + OpenCC + puntuación** | **✅ Integrado** | ❌ | ❌ | ❌ |

---

## Úsalo con clientes de IA (MCP y CLI)

Conecta Claude Desktop, Claude Code, Cursor, Windsurf o Codex CLI directamente a tu vault local:

```bash
# Instalar la CLI
curl -fsSL https://raw.githubusercontent.com/chenghaitao/solomd/main/scripts/install-cli.sh | bash

# Registrar solomd-mcp en los clientes de IA instalados o imprimir la config JSON:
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

Para federar varios vaults, repite `--workspace`. O ejecútalo directamente desde tu shell:

```bash
solomd agent "Resume las notas diarias de esta semana en una revisión semanal y haz commit"
```

---

## Privacidad y seguridad

Arquitectura totalmente del lado del cliente. Tus archivos `.md` se quedan en la carpeta que elijas. Las claves API viven en el llavero del sistema (macOS Keychain / Windows Credential Manager / Linux `libsecret`), nunca en `localStorage` ni en archivos en claro. Las peticiones de IA salen directamente de tu máquina hacia el proveedor elegido: cero retransmisión de SoloMD. Los embeddings RAG y el historial AutoGit permanecen solo en local. La sincronización E2EE usa en el dispositivo `Argon2id + XChaCha20-Poly1305` y `AES-256-GCM`, de modo que los proveedores de nube y los remotos Git solo ven texto cifrado. Los fragmentos de script se ejecutan como módulos ES `blob:` estrictos y conformes a CSP (cero `'unsafe-eval'`), y las vistas previas HTML en iframes aislados sin `allow-same-origin`.

---

## Compilar desde el código fuente

Requisitos: Rust (stable), Node 20+, pnpm.

```bash
git clone https://github.com/chenghaitao/solomd.git
cd solomd/app
pnpm install
pnpm tauri dev      # desarrollo con recarga en caliente
pnpm tauri build    # artefactos de release → src-tauri/target/release/bundle/
npm run gate        # puerta de calidad en 4 capas (static, corpus, tests, tsc/build, cargo test)
```

Linux necesita además `libdbus-1-dev` para el backend del llavero. El servidor MCP vive en `mcp-server/`.

---

## Licencia y créditos

[MIT](LICENSE) © 2026 xiangdong li. SoloMD se apoya en Tauri 2, Vue 3, CodeMirror 6, markdown-it, KaTeX, Mermaid, tldraw, Excalidraw, libgit2, Pandoc, Hunspell, `keyring-rs` y `rmcp`.

Este fork se mantiene de forma independiente; todo el crédito original pertenece al proyecto upstream [zhitongblog/solomd](https://github.com/zhitongblog/solomd).
