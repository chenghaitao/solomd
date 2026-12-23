<div align="center">

# SoloMD

**Typora의 고요함 그대로. 여기에 무료 E2EE 동기화, 노트 전체 마인드맵, 화이트보드, 9가지 형식 내보내기, 로컬 AI + MCP까지 — 약 15 MB에.**

<p>
  <a href="README.md">English</a> ·
  <a href="README.zh.md">简体中文</a> ·
  <a href="README.ja.md">日本語</a> ·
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
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><img src="https://img.shields.io/github/v/release/chenghaitao/solomd?style=flat-square&color=ff9f40" alt="최신 릴리스" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/chenghaitao/solomd?style=flat-square&color=orange" alt="MIT 라이선스" /></a>
  <a href="https://github.com/chenghaitao/solomd/releases"><img src="https://img.shields.io/github/downloads/chenghaitao/solomd/total?style=flat-square" alt="다운로드" /></a>
  <a href="https://github.com/chenghaitao/solomd/stargazers"><img src="https://img.shields.io/github/stars/chenghaitao/solomd?style=flat-square&logo=github&color=yellow" alt="GitHub Stars" /></a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><strong>⬇ v5.6.6 다운로드</strong></a>
</p>

<p>
  <a href="web/public/v5/en/mac-light.webp">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="web/public/v5/en/mac-dark.webp" />
      <img src="web/public/v5/en/mac-light.webp" width="900" alt="SoloMD — 실시간 WYSIWYG, 미니맵, 파일 트리, AI 작업 공간을 갖춘 차분한 로컬 우선 Markdown 편집기" />
    </picture>
  </a>
</p>
<p><sub>네이티브 Tauri 2 + Rust + Vue 3 + CodeMirror 6. Electron 없음, 계정 없음, 구독 없음 — 노트는 디스크 위의 평범한 <code>.md</code> 파일 그대로입니다.</sub></p>

</div>

---

> **이 저장소는 [zhitongblog/solomd](https://github.com/zhitongblog/solomd) 의 fork입니다.** 다운로드, 릴리스 노트, 이 fork의 모든 변경 사항 — 업스트림과의 차이까지 — 은 [`CHANGELOG.md`](CHANGELOG.md) 에 있습니다.
>
> ### 🤖 Claude가 개발하고 유지보수합니다
>
> SoloMD의 코드, 테스트, 릴리스는 대부분 Anthropic의 코딩 에이전트 **Claude Code**가 수행하며, 방향과 출시 여부는 사람 메인테이너가 결정합니다. **이슈와 풀 리퀘스트의 분류와 답변도 Claude가 합니다** — 여기서 받는 답변은 사람이 직접 쓴 것이 아니라 AI가 작성한 것입니다.
>
> 이를 밝히는 이유는 두 가지입니다. 자신의 노트를 무엇에 맡기는지 알 권리가 있기 때문입니다(코드는 MIT로 전부 공개되어 있으니 직접 읽어보세요). 그리고 답변이 자신만만하게 틀렸을 때 — 실제로 일어납니다 — 스레드에서 지적해 주세요. 그것이 바로 교정 장치입니다.

---

## 스크린샷

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-split.webp"><img src="web/public/v5/en/mac-split.webp" alt="실시간 Markdown 렌더링이 있는 동기화 분할 보기" /></a>
      <p align="center"><sub>동기화 분할 보기 (실시간 편집 / 순수 WYSIWYG / 소스 / 미리보기 / 마인드맵)</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-dark.webp"><img src="web/public/v5/en/mac-dark.webp" alt="사이드바와 개요가 있는 다크 작업 공간" /></a>
      <p align="center"><sub>다크 테마 5종 + 내장 스타일 17종 &amp; 사용자 CSS</sub></p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-bubble.webp"><img src="web/public/v5/en/mac-bubble.webp" alt="선택 영역 서식 버블과 AI 리라이트" /></a>
      <p align="center"><sub>선택 영역 서식 버블, 콘텐츠 접기 &amp; 선택 영역 기준 AI 리라이트</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/windows-light.webp"><img src="web/public/v5/en/windows-light.webp" alt="Windows 네이티브 데스크톱 빌드 (~14 MB)" /></a>
      <p align="center"><sub>Windows 네이티브 (~14 MB MSI / 포터블 ZIP), CJK IME 완벽 대응</sub></p>
    </td>
  </tr>
</table>

---

## 빠른 설치

최신 릴리스 (**v5.6.6**): [**GitHub Releases**](https://github.com/chenghaitao/solomd/releases/latest)

| 플랫폼 | 직접 다운로드 |
|---|---|
| **Windows** (x64 &amp; ARM64) | [`x64 .msi`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_x64_en-US.msi) · [`arm64 .msi`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_arm64_en-US.msi) · [`x64 포터블 .zip`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_x64-portable.zip) · [`arm64 포터블 .zip`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_arm64-portable.zip) |
| **Linux** (x86_64 &amp; aarch64) | `.AppImage` (+ `.zsync`) · `.deb` · `.rpm` · `.flatpak` — [Releases](https://github.com/chenghaitao/solomd/releases/latest) |

모든 릴리스에는 다음도 함께 첨부됩니다: `solomd-clipper-*.zip` (Chrome / Firefox 웹 클리퍼), `solomd-mcp-*.zip` (Windows / Linux용 독립 MCP 서버), `SHA256SUMS.txt`.

**시스템 요구 사항:** Windows 10+, 주요 Linux 배포판 (glibc 2.28+).

> 이 fork의 CI는 **Windows와 Linux** 패키지만 빌드·배포합니다. macOS, iOS, Android는 이 fork에서 배포하지 않습니다 — macOS는 `scripts/build-mac.sh`로 로컬 빌드할 수 있고, 나머지 플랫폼은 [업스트림 프로젝트](https://github.com/zhitongblog/solomd)를 이용하세요.

---

## 왜 SoloMD인가?

<table>
  <tr>
    <td width="50%" valign="top">
      <p><strong>다섯 가지 보기 모드, 노트 전체 무손실 마인드맵 포함.</strong> <strong>순수 WYSIWYG</strong>(활성 줄에서 문법이 튀지 않음), <strong>실시간 편집</strong>, 동기화 <strong>분할 / 소스</strong>, <strong>읽기</strong>, 그리고 무손실 <strong>노트 전체 마인드맵 보기</strong>(<code>⌘⌥⇧V</code>)를 오갈 수 있으며, 볼트 전체의 <strong>전역 작업 마인드맵</strong>도 있습니다.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>기기 간 무료 E2EE 동기화.</strong> 각 볼트(또는 <strong>폴더별 Git 대상</strong>으로 개별 하위 폴더)를 iCloud, WebDAV(Nutstore/Nextcloud/NAS), Baidu/Aliyun Drive, OneDrive, Dropbox, S3/R2 또는 GitHub/GitLab/Gitea에 연결하세요 — 서버 측 <code>MOVE</code> 이름 변경, Sharded Sync v2, <code>Argon2id + XChaCha20-Poly1305</code> 암호화 포함.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>화이트보드, 다이어그램, 콘텐츠 접기 기본 탑재.</strong> 인터랙티브 <strong>tldraw</strong>·<strong>Excalidraw</strong> 화이트보드를 삽입하고, <strong>Markmap</strong> 마인드맵을 그래픽으로 편집하고, 드로잉 캔버스로 PNG를 그리고, Mermaid v11 / PlantUML / KaTeX를 렌더링하고, H1–H6 섹션과 코드 블록을 어디서나 접고, 폭 조절 가능한 <strong>미니맵</strong>으로 긴 노트를 탐색하세요.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>9가지 형식 내보내기, MDZip(<code>.mdz</code>), Office 붙여넣기.</strong> PDF(벡터 텍스트 + 클릭 가능한 목차/북마크), 네이티브 Word(<code>.docx</code>, 편집 가능한 MathML 수식과 사용자 템플릿), 독립 실행 HTML(오프라인 검색 사이드바 포함), PNG, TextBundle(<code>.textpack</code>), <strong>MDZip(<code>.mdz</code>)</strong>를 기본 제공하며, Excel/WPS 표 붙여넣기와 Word / 리치 HTML로 복사까지 지원합니다.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>로컬 우선 AI + 16개 도구 MCP 서버 내장.</strong> 로컬 <strong>Ollama / LM Studio / Jan / vLLM / llama.cpp</strong>(OPR)를 자동으로 찾거나 20개 이상의 BYOK 클라우드 제공자를 사용하세요(키는 OS 키체인에 저장). 선택 영역 기준 인라인 AI 리라이트(<code>⌘J</code>), 멀티모델 Agent 패널(Ask / Edit / Agent, <code>@노트</code> 인용), Rust 기반 오프라인 RAG 검색, Claude Code·Cursor·Codex용 <code>solomd-mcp</code>.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Electron의 무게 없이 프로그래머블.</strong> 크기 조절 가능한 CodeMirror 6 대화상자에서 편집하는 CSP 안전 JavaScript <strong>스크립트 스니펫</strong>, 선언형 JSON 사용자 확장(<code>.solomd/plugins/*.json</code>), 저장할 때마다 AutoGit 스냅샷(내장 <code>libgit2</code>), CJK 자동 인코딩(UTF-8 / GBK / Big5 / Shift-JIS), OpenCC, 선택적 이중 언어 문장부호 변환.</p>
    </td>
  </tr>
</table>

---

## 비교

| | SoloMD v5.6 | Obsidian | Typora | MarkText |
|---|---|---|---|---|
| 라이선스 | **MIT (오픈 소스)** | 독점 (무료) | 유료 ($14.99) | MIT (2023년부터 휴면) |
| 기술 스택 | **Tauri 2 (Rust + 네이티브 WebView)** | Electron | Electron | Electron |
| 플랫폼 | **macOS · Win · Linux · iOS · Android** | macOS · Win · Linux · iOS · Android | macOS · Win · Linux | macOS · Win · Linux |
| 설치 크기 | **~14 MB (Win) / ~16 MB (Linux) / ~30 MB (Mac Universal)** | ~110 MB | ~70 MB | ~80 MB |
| **순수 WYSIWYG + 실시간 편집 + 분할 + 마인드맵** | **✅ 5개 모드 전부** | 🟡 실시간 미리보기만 | ✅ (마인드맵 없음) | ✅ |
| **인터랙티브 화이트보드 (tldraw + Excalidraw)** | **✅ 기본 탑재** | 🟡 커뮤니티 플러그인 | ❌ | ❌ |
| **콘텐츠 접기 &amp; 문서 미니맵** | **✅ 기본 탑재 (편집 + 미리보기)** | 🟡 접기만 | 🟡 접기만 | ❌ |
| **9가지 형식 내보내기 + MDZip (`.mdz`) 기본 탑재** | **✅ 핵심 형식은 Pandoc 불필요** | 🟡 PDF만 (나머지는 플러그인) | 🟡 외부 Pandoc 필요 | ❌ |
| **무료 볼트 단위 클라우드 &amp; 폴더별 Git 동기화** | **✅ WebDAV / Baidu MOVE / iCloud / S3 / Git** | ❌ (연 $96 Obsidian Sync) | ❌ | ❌ |
| **종단 간 암호화 (E2EE)** | **✅ 내 저장소에서 제로 지식 암호화** | ✅ 유료 Obsidian Sync만 | ❌ | ❌ |
| **설정 없는 로컬 AI (OPR) + 20개 이상 BYOK** | **✅ 기본 탑재 (OS 키체인)** | 🟡 커뮤니티 플러그인 | ❌ | ❌ |
| **16개 도구 MCP 서버 내장** | **✅ 멀티 볼트 페더레이션 (`solomd-mcp`)** | ❌ (커뮤니티 플러그인) | ❌ | ❌ |
| **오프라인 시맨틱 검색 (RAG) &amp; AutoGit** | **✅ Rust로 100% 로컬 (`libgit2`)** | 🟡 커뮤니티 플러그인 | ❌ | ❌ |
| **CJK 인코딩(GBK/Big5) + OpenCC + 문장부호** | **✅ 기본 탑재** | ❌ | ❌ | ❌ |

---

## AI 클라이언트와 함께 사용 (MCP &amp; CLI)

Claude Desktop, Claude Code, Cursor, Windsurf, Codex CLI를 로컬 볼트에 바로 연결하세요:

```bash
# CLI 설치
curl -fsSL https://raw.githubusercontent.com/chenghaitao/solomd/main/scripts/install-cli.sh | bash

# 설치된 AI 클라이언트에 solomd-mcp를 자동 등록하거나 JSON 설정을 출력:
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

여러 볼트를 페더레이션하려면 `--workspace`를 반복하세요. 또는 셸에서 바로 실행할 수 있습니다:

```bash
solomd agent "이번 주 데일리 노트를 주간 리뷰로 요약하고 커밋해 줘"
```

---

## 개인정보 보호 &amp; 보안

완전한 클라이언트 측 아키텍처입니다. `.md` 파일은 선택한 폴더에 그대로 남습니다. API 키는 OS 키체인(macOS Keychain / Windows 자격 증명 관리자 / Linux `libsecret`)에 보관되며 `localStorage`나 평문 파일에는 절대 기록되지 않습니다. AI 요청은 사용자의 기기에서 선택한 제공자로 곧장 전송되며 SoloMD 중계는 없습니다. RAG 임베딩과 AutoGit 기록은 로컬에만 남습니다. E2EE 동기화는 기기에서 `Argon2id + XChaCha20-Poly1305`와 `AES-256-GCM`을 사용하므로 클라우드 제공자와 Git 원격지에는 암호문만 보입니다. 스크립트 스니펫은 엄격한 CSP 호환 `blob:` ES 모듈로 실행되며(`'unsafe-eval'` 없음), HTML 미리보기는 `allow-same-origin` 없는 샌드박스 iframe에서 실행됩니다.

---

## 소스에서 빌드

사전 요구 사항: Rust (stable), Node 20+, pnpm.

```bash
git clone https://github.com/chenghaitao/solomd.git
cd solomd/app
pnpm install
pnpm tauri dev      # 핫 리로드 개발 모드
pnpm tauri build    # 릴리스 산출물 → src-tauri/target/release/bundle/
npm run gate        # 4단계 품질 게이트 (static, corpus, tests, tsc/build, cargo test)
```

Linux는 키체인 백엔드를 위해 `libdbus-1-dev`가 추가로 필요합니다. MCP 서버는 `mcp-server/`에 있습니다.

---

## 라이선스 &amp; 크레딧

[MIT](LICENSE) © 2026 xiangdong li. SoloMD는 Tauri 2, Vue 3, CodeMirror 6, markdown-it, KaTeX, Mermaid, tldraw, Excalidraw, libgit2, Pandoc, Hunspell, `keyring-rs`, `rmcp` 위에 서 있습니다.

이 fork는 독립적으로 유지보수되며, 모든 원래 공로는 업스트림 프로젝트 [zhitongblog/solomd](https://github.com/zhitongblog/solomd)에 있습니다.
