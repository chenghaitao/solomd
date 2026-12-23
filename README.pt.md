<div align="center">

# SoloMD

**Toda a calma do Typora. Mais sincronização E2EE gratuita, mapa mental da nota inteira, quadros brancos, exportação em 9 formatos e IA local + MCP — em ~15 MB.**

<p>
  <a href="README.md">English</a> ·
  <a href="README.zh.md">简体中文</a> ·
  <a href="README.ja.md">日本語</a> ·
  <a href="README.ko.md">한국어</a> ·
  <a href="README.de.md">Deutsch</a> ·
  <a href="README.fr.md">Français</a> ·
  <a href="README.es.md">Español</a> ·
  <a href="README.it.md">Italiano</a> ·
  <a href="README.pl.md">Polski</a> ·
  <a href="README.nl.md">Nederlands</a> ·
  <a href="README.tr.md">Türkçe</a> ·
  <a href="README.sv.md">Svenska</a> ·
  <a href="README.uk.md">Українська</a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><img src="https://img.shields.io/github/v/release/chenghaitao/solomd?style=flat-square&color=ff9f40" alt="Última versão" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/chenghaitao/solomd?style=flat-square&color=orange" alt="Licença MIT" /></a>
  <a href="https://github.com/chenghaitao/solomd/releases"><img src="https://img.shields.io/github/downloads/chenghaitao/solomd/total?style=flat-square" alt="Downloads" /></a>
  <a href="https://github.com/chenghaitao/solomd/stargazers"><img src="https://img.shields.io/github/stars/chenghaitao/solomd?style=flat-square&logo=github&color=yellow" alt="GitHub Stars" /></a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><strong>⬇ Baixar v5.6.6</strong></a>
</p>

<p>
  <a href="web/public/v5/en/mac-light.webp">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="web/public/v5/en/mac-dark.webp" />
      <img src="web/public/v5/en/mac-light.webp" width="900" alt="SoloMD — editor Markdown local-first tranquilo com WYSIWYG ao vivo, minimapa, árvore de arquivos e área de IA" />
    </picture>
  </a>
</p>
<p><sub>Tauri 2 + Rust + Vue 3 + CodeMirror 6 nativos. Zero Electron, zero contas, zero assinaturas — suas notas continuam sendo arquivos <code>.md</code> simples no disco.</sub></p>

</div>

---

> **Este repositório é um fork de [zhitongblog/solomd](https://github.com/zhitongblog/solomd).** Downloads, notas de versão e todas as alterações locais — incluindo as diferenças em relação ao upstream — estão em [`CHANGELOG.md`](CHANGELOG.md).
>
> ### 🤖 Desenvolvido e mantido pelo Claude
>
> O SoloMD é escrito, testado e lançado quase inteiramente pelo **Claude Code**, o agente de programação da Anthropic, sob um mantenedor humano que define a direção e decide o que é publicado. **Issues e pull requests também são triados e respondidos pelo Claude**: as respostas que você recebe aqui são escritas por uma IA, não digitadas por uma pessoa.
>
> Dizemos isso por dois motivos. Você deve saber a que está confiando suas notas: o código é MIT e é todo público, leia-o. E quando uma resposta for confiante e errada — acontece — diga isso no tópico. Essa correção é o mecanismo.

---

## Capturas de tela

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-split.webp"><img src="web/public/v5/en/mac-split.webp" alt="Visualização dividida sincronizada com renderização Markdown ao vivo" /></a>
      <p align="center"><sub>Visualização dividida sincronizada (Edição ao vivo / WYSIWYG puro / Código / Pré-visualização / Mapa mental)</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-dark.webp"><img src="web/public/v5/en/mac-dark.webp" alt="Área escura com barra lateral e estrutura" /></a>
      <p align="center"><sub>5 temas escuros + 17 estilos integrados &amp; CSS personalizado</sub></p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-bubble.webp"><img src="web/public/v5/en/mac-bubble.webp" alt="Bolha flutuante de formatação e reescrita com IA" /></a>
      <p align="center"><sub>Bolha de formatação, dobra de conteúdo e reescrita com IA ancorada</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/windows-light.webp"><img src="web/public/v5/en/windows-light.webp" alt="App nativo para Windows (~14 MB)" /></a>
      <p align="center"><sub>Windows nativo (~14 MB MSI / ZIP portátil) com proteção completa de IME CJK</sub></p>
    </td>
  </tr>
</table>

---

## Instalação rápida

Última versão (**v5.6.6**): [**GitHub Releases**](https://github.com/chenghaitao/solomd/releases/latest)

| Plataforma | Download direto |
|---|---|
| **Windows** (x64 &amp; ARM64) | [`.msi` x64](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_x64_en-US.msi) · [`.msi` arm64](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_arm64_en-US.msi) · [`.zip` portátil x64](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_x64-portable.zip) · [`.zip` portátil arm64](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_arm64-portable.zip) |
| **Linux** (x86_64 &amp; aarch64) | `.AppImage` (+ `.zsync`) · `.deb` · `.rpm` · `.flatpak` em [Releases](https://github.com/chenghaitao/solomd/releases/latest) |

Cada release também traz: `solomd-clipper-*.zip` (web clipper Chrome / Firefox), `solomd-mcp-*.zip` (servidor MCP autônomo para Windows / Linux) e `SHA256SUMS.txt`.

**Requisitos de sistema:** Windows 10+, Linux comum (glibc 2.28+).

> A CI deste fork compila e publica pacotes para **Windows e Linux**. macOS, iOS e Android não são distribuídos por este fork — o macOS pode ser compilado localmente com `scripts/build-mac.sh`, e as outras plataformas estão disponíveis no [projeto upstream](https://github.com/zhitongblog/solomd).

---

## Por que SoloMD?

<table>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Cinco modos de visualização, incluindo o mapa mental sem perdas da nota inteira.</strong> Alterne entre <strong>WYSIWYG puro</strong> (sem saltos de sintaxe na linha ativa), <strong>edição ao vivo</strong>, <strong>dividido / código</strong> sincronizado, <strong>leitura</strong> e <strong>mapa mental da nota inteira</strong> (<code>⌘⌥⇧V</code>), além de um <strong>mapa mental global de tarefas</strong> de todo o seu vault.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Sincronização E2EE gratuita entre seus dispositivos.</strong> Vincule cada vault (ou subpastas específicas via <strong>destinos Git por pasta</strong>) ao iCloud, WebDAV (Nutstore/Nextcloud/NAS), Baidu/Aliyun Drive, OneDrive, Dropbox, S3/R2 ou GitHub/GitLab/Gitea — com renomeação <code>MOVE</code> no servidor, Sharded Sync v2 e criptografia <code>Argon2id + XChaCha20-Poly1305</code>.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Quadros brancos, diagramas e dobra de conteúdo integrados.</strong> Incorpore quadros interativos <strong>tldraw</strong> e <strong>Excalidraw</strong>, edite mapas <strong>Markmap</strong> graficamente, desenhe PNGs na tela de desenho, renderize Mermaid v11 / PlantUML / KaTeX, dobre seções H1–H6 e blocos de código em qualquer lugar e navegue por notas longas com o <strong>minimapa</strong> ajustável.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Exportação em 9 formatos, MDZip (<code>.mdz</code>) e colagem do Office.</strong> Exportação integrada para PDF (texto vetorial + sumário/marcadores clicáveis), Word nativo (<code>.docx</code> com equações MathML editáveis e modelos personalizados), HTML autônomo (com barra de busca offline), PNG, TextBundle (<code>.textpack</code>) e <strong>MDZip (<code>.mdz</code>)</strong> — mais colagem de tabelas do Excel/WPS e copiar como Word / HTML rico.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>IA local-first + servidor MCP com 16 ferramentas incluído.</strong> Descubra automaticamente <strong>Ollama / LM Studio / Jan / vLLM / llama.cpp</strong> (OPR) ou use mais de 20 provedores em nuvem BYOK (chaves no chaveiro do sistema). Reescrita com IA ancorada na seleção (<code>⌘J</code>), painel Agent multimodelo (Ask / Edit / Agent com citações <code>@nota</code>), busca RAG offline em Rust e <code>solomd-mcp</code> para Claude Code, Cursor e Codex.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Programável sem o peso do Electron.</strong> <strong>Trechos de script</strong> JavaScript compatíveis com CSP em uma janela CodeMirror 6 redimensionável, extensões JSON declarativas (<code>.solomd/plugins/*.json</code>), instantâneos AutoGit a cada salvamento (<code>libgit2</code> embutido), detecção automática de codificação CJK (UTF-8 / GBK / Big5 / Shift-JIS), OpenCC e conversão opcional de pontuação bilíngue.</p>
    </td>
  </tr>
</table>

---

## Comparação

| | SoloMD v5.6 | Obsidian | Typora | MarkText |
|---|---|---|---|---|
| Licença | **MIT (open source)** | Proprietária (gratuita) | Paga ($14.99) | MIT (inativo desde 2023) |
| Tecnologia | **Tauri 2 (Rust + WebView nativo)** | Electron | Electron | Electron |
| Plataformas | **macOS · Win · Linux · iOS · Android** | macOS · Win · Linux · iOS · Android | macOS · Win · Linux | macOS · Win · Linux |
| Instalador | **~14 MB (Win) / ~16 MB (Linux) / ~30 MB (Mac universal)** | ~110 MB | ~70 MB | ~80 MB |
| **WYSIWYG puro + edição ao vivo + dividido + mapa mental** | **✅ Todos os 5 modos** | 🟡 Apenas pré-visualização ao vivo | ✅ (sem mapa mental) | ✅ |
| **Quadros interativos (tldraw + Excalidraw)** | **✅ Integrados** | 🟡 Plugins da comunidade | ❌ | ❌ |
| **Dobra de conteúdo e minimapa do documento** | **✅ Integrados (edição + pré-visualização)** | 🟡 Apenas dobra | 🟡 Apenas dobra | ❌ |
| **Exportação integrada em 9 formatos + MDZip (`.mdz`)** | **✅ Sem Pandoc para formatos básicos** | 🟡 Apenas PDF (plugins para o resto) | 🟡 Exige Pandoc externo | ❌ |
| **Sincronização gratuita na nuvem por vault e Git por pasta** | **✅ WebDAV / Baidu MOVE / iCloud / S3 / Git** | ❌ (US$ 96/ano Obsidian Sync) | ❌ | ❌ |
| **Criptografia de ponta a ponta (E2EE)** | **✅ Zero-knowledge no seu próprio armazenamento** | ✅ Apenas Obsidian Sync pago | ❌ | ❌ |
| **IA local sem configuração (OPR) + 20+ BYOK** | **✅ Integrada (chaveiro do SO)** | 🟡 Plugins da comunidade | ❌ | ❌ |
| **Servidor MCP com 16 ferramentas incluído** | **✅ Federação multivault (`solomd-mcp`)** | ❌ (plugins da comunidade) | ❌ | ❌ |
| **Busca semântica offline (RAG) e AutoGit** | **✅ 100 % local em Rust (`libgit2`)** | 🟡 Plugins da comunidade | ❌ | ❌ |
| **Codificações CJK (GBK/Big5) + OpenCC + pontuação** | **✅ Integrado** | ❌ | ❌ | ❌ |

---

## Use com clientes de IA (MCP e CLI)

Conecte Claude Desktop, Claude Code, Cursor, Windsurf ou Codex CLI diretamente ao seu vault local:

```bash
# Instalar a CLI
curl -fsSL https://raw.githubusercontent.com/chenghaitao/solomd/main/scripts/install-cli.sh | bash

# Registrar o solomd-mcp nos clientes de IA instalados, ou imprimir a configuração JSON:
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

Para federação de vários vaults, repita `--workspace`. Ou execute direto do seu shell:

```bash
solomd agent "Resuma as notas diárias desta semana em uma revisão semanal e faça commit"
```

---

## Privacidade e segurança

Arquitetura totalmente no lado do cliente. Seus arquivos `.md` ficam na pasta que você escolheu. As chaves de API ficam no chaveiro do sistema (macOS Keychain / Windows Credential Manager / Linux `libsecret`), nunca em `localStorage` ou arquivos em texto puro. As requisições de IA saem diretamente da sua máquina para o provedor escolhido — zero relay do SoloMD. Embeddings RAG e histórico AutoGit ficam apenas locais. A sincronização E2EE usa no dispositivo `Argon2id + XChaCha20-Poly1305` e `AES-256-GCM`, de modo que provedores de nuvem e remotos Git só veem texto cifrado. Trechos de script rodam como módulos ES `blob:` estritamente compatíveis com CSP (zero `'unsafe-eval'`), e pré-visualizações HTML em iframes isolados sem `allow-same-origin`.

---

## Compilar do código-fonte

Pré-requisitos: Rust (stable), Node 20+, pnpm.

```bash
git clone https://github.com/chenghaitao/solomd.git
cd solomd/app
pnpm install
pnpm tauri dev      # desenvolvimento com recarga em tempo real
pnpm tauri build    # artefatos de release → src-tauri/target/release/bundle/
npm run gate        # quality gate em 4 camadas (static, corpus, tests, tsc/build, cargo test)
```

O Linux também precisa de `libdbus-1-dev` para o backend do chaveiro. O servidor MCP fica em `mcp-server/`.

---

## Licença e créditos

[MIT](LICENSE) © 2026 xiangdong li. O SoloMD se apoia em Tauri 2, Vue 3, CodeMirror 6, markdown-it, KaTeX, Mermaid, tldraw, Excalidraw, libgit2, Pandoc, Hunspell, `keyring-rs` e `rmcp`.

Este fork é mantido de forma independente; todo o crédito original pertence ao projeto upstream [zhitongblog/solomd](https://github.com/zhitongblog/solomd).
