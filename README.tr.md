<div align="center">

# SoloMD

**Typora'nın tüm dinginliği. Üstelik ücretsiz E2EE senkronizasyon, tüm notun zihin haritası, beyaz tahtalar, 9 formatta dışa aktarma ve yerel AI + MCP — ~15 MB içinde.**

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
  <a href="README.sv.md">Svenska</a> ·
  <a href="README.uk.md">Українська</a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><img src="https://img.shields.io/github/v/release/chenghaitao/solomd?style=flat-square&color=ff9f40" alt="Son sürüm" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/chenghaitao/solomd?style=flat-square&color=orange" alt="MIT Lisansı" /></a>
  <a href="https://github.com/chenghaitao/solomd/releases"><img src="https://img.shields.io/github/downloads/chenghaitao/solomd/total?style=flat-square" alt="İndirmeler" /></a>
  <a href="https://github.com/chenghaitao/solomd/stargazers"><img src="https://img.shields.io/github/stars/chenghaitao/solomd?style=flat-square&logo=github&color=yellow" alt="GitHub Yıldızları" /></a>
</p>

<p>
  <a href="https://github.com/chenghaitao/solomd/releases/latest"><strong>⬇ v5.6.6 indir</strong></a>
</p>

<p>
  <a href="web/public/v5/en/mac-light.webp">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="web/public/v5/en/mac-dark.webp" />
      <img src="web/public/v5/en/mac-light.webp" width="900" alt="SoloMD — canlı WYSIWYG, minimap, dosya ağacı ve yapay zekâ çalışma alanıyla sakin local-first Markdown düzenleyicisi" />
    </picture>
  </a>
</p>
<p><sub>Yerel Tauri 2 + Rust + Vue 3 + CodeMirror 6. Sıfır Electron, sıfır hesap, sıfır abonelik — notlarınız diskte sade <code>.md</code> dosyaları olarak kalır.</sub></p>

</div>

---

> **Bu depo [zhitongblog/solomd](https://github.com/zhitongblog/solomd) projesinin bir fork'udur.** İndirmeler, sürüm notları ve tüm yerel değişiklikler — upstream'e göre farklar dâhil — [`CHANGELOG.md`](CHANGELOG.md) dosyasında.
>
> ### 🤖 Claude tarafından geliştirilip sürdürülüyor
>
> SoloMD neredeyse tamamen Anthropic'in kodlama ajanı **Claude Code** tarafından yazılıyor, test ediliyor ve yayınlanıyor; yönü belirleyen ve neyin çıkacağına karar veren bir insan sorumlu var. **Issue'lar ve pull request'ler de Claude tarafından ele alınıp yanıtlanıyor** — burada aldığınız yanıtları bir yapay zekâ yazıyor, bir insan yazmıyor.
>
> Bunu iki nedenle söylüyoruz. Notlarınızı neye emanet ettiğinizi bilmelisiniz: kod MIT lisanslı ve tamamı açık, okuyun. Ve bir yanıt kendinden emin biçimde yanlış olduğunda — ki oluyor — bunu konu başlığında belirtin. O düzeltme mekanizmanın ta kendisi.

---

## Ekran görüntüleri

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-split.webp"><img src="web/public/v5/en/mac-split.webp" alt="Canlı Markdown oluşturmalı eşzamanlı bölünmüş görünüm" /></a>
      <p align="center"><sub>Eşzamanlı bölünmüş görünüm (Canlı düzenleme / saf WYSIWYG / kaynak / önizleme / zihin haritası)</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-dark.webp"><img src="web/public/v5/en/mac-dark.webp" alt="Kenar çubuğu ve taslak ile koyu çalışma alanı" /></a>
      <p align="center"><sub>5 koyu tema + 17 yerleşik stil ve özel CSS</sub></p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/mac-bubble.webp"><img src="web/public/v5/en/mac-bubble.webp" alt="Kayan seçim biçimlendirme balonu ve AI yeniden yazımı" /></a>
      <p align="center"><sub>Seçim biçimlendirme balonu, içerik katlama ve seçime bağlı AI yeniden yazımı</sub></p>
    </td>
    <td width="50%" valign="top">
      <a href="web/public/v5/en/windows-light.webp"><img src="web/public/v5/en/windows-light.webp" alt="Yerel Windows masaüstü sürümü (~14 MB)" /></a>
      <p align="center"><sub>Yerel Windows (~14 MB MSI / taşınabilir ZIP) ve tam CJK IME koruması</sub></p>
    </td>
  </tr>
</table>

---

## Hızlı kurulum

Son sürüm (**v5.6.6**): [**GitHub Releases**](https://github.com/chenghaitao/solomd/releases/latest)

| Platform | Doğrudan indirme |
|---|---|
| **Windows** (x64 ve ARM64) | [`x64 .msi`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_x64_en-US.msi) · [`arm64 .msi`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_arm64_en-US.msi) · [`x64 taşınabilir .zip`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_x64-portable.zip) · [`arm64 taşınabilir .zip`](https://github.com/chenghaitao/solomd/releases/download/v5.6.6/SoloMD_5.6.6_arm64-portable.zip) |
| **Linux** (x86_64 ve aarch64) | `.AppImage` (+ `.zsync`) · `.deb` · `.rpm` · `.flatpak` — [Releases](https://github.com/chenghaitao/solomd/releases/latest) sayfasında |

Her sürüme ayrıca şunlar eklenir: `solomd-clipper-*.zip` (Chrome / Firefox web kırpıcı), `solomd-mcp-*.zip` (Windows / Linux için bağımsız MCP sunucusu) ve `SHA256SUMS.txt`.

**Sistem gereksinimleri:** Windows 10+, yaygın Linux dağıtımları (glibc 2.28+).

> Bu fork'un CI'ı **Windows ve Linux** paketlerini derleyip yayınlar. macOS, iOS ve Android bu fork tarafından dağıtılmaz — macOS `scripts/build-mac.sh` ile yerelde derlenebilir; diğer platformlar [upstream projesinde](https://github.com/zhitongblog/solomd) mevcuttur.

---

## Neden SoloMD?

<table>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Beş görünüm modu, tüm notun kayıpsız zihin haritası dâhil.</strong> <strong>Saf WYSIWYG</strong> (etkin satırda sıfır sözdizimi kayması), <strong>canlı düzenleme</strong>, eşzamanlı <strong>bölünmüş görünüm / kaynak</strong>, <strong>okuma</strong> ve kayıpsız <strong>tüm not zihin haritası</strong> (<code>⌘⌥⇧V</code>) arasında geçiş yapın — üstelik tüm vault için <strong>global görev zihin haritası</strong> ile.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Cihazlarınız arasında ücretsiz E2EE senkronizasyon.</strong> Her vault'u (veya tek tek alt klasörleri <strong>klasör başına Git hedefleri</strong> ile) iCloud, WebDAV (Nutstore/Nextcloud/NAS), Baidu/Aliyun Drive, OneDrive, Dropbox, S3/R2 ya da GitHub/GitLab/Gitea'ya bağlayın — sunucu tarafı <code>MOVE</code> ile yeniden adlandırma, Sharded Sync v2 ve <code>Argon2id + XChaCha20-Poly1305</code> şifreleme ile.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Beyaz tahta, diyagram ve içerik katlama yerleşik.</strong> Etkileşimli <strong>tldraw</strong> ve <strong>Excalidraw</strong> beyaz tahtaları gömün, <strong>Markmap</strong> zihin haritalarını grafiksel düzenleyin, tuvalde PNG çizin, Mermaid v11 / PlantUML / KaTeX işleyin, H1–H6 bölümlerini ve kod bloklarını her yerde katlayın, uzun notlarda ayarlanabilir <strong>minimap</strong> ile gezinin.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>9 formatta dışa aktarma, MDZip (<code>.mdz</code>) ve Office yapıştırma.</strong> Yerleşik PDF (vektör metin + tıklanabilir içindekiler/yer imleri), yerel Word (<code>.docx</code>, düzenlenebilir MathML denklemler ve özel şablonlar), bağımsız HTML (çevrimdışı arama kenar çubuğuyla), PNG, TextBundle (<code>.textpack</code>) ve <strong>MDZip (<code>.mdz</code>)</strong> dışa aktarma — ayrıca Excel/WPS tablo yapıştırma ve Word / Rich HTML olarak kopyalama.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <p><strong>Local-first AI + 16 araçlı MCP sunucusu pakette.</strong> Yerel <strong>Ollama / LM Studio / Jan / vLLM / llama.cpp</strong> (OPR) otomatik keşfedin veya 20+ BYOK bulut sağlayıcısı kullanın (anahtarlar işletim sistemi anahtar zincirinde). Seçime bağlı satır içi AI yeniden yazımı (<code>⌘J</code>), çok modelli Agent paneli (Ask / Edit / Agent ve <code>@not</code> alıntıları), Rust'ta çevrimdışı RAG araması ve Claude Code, Cursor, Codex için <code>solomd-mcp</code>.</p>
    </td>
    <td width="50%" valign="top">
      <p><strong>Electron şişkinliği olmadan programlanabilir.</strong> Yeniden boyutlandırılabilir CodeMirror 6 penceresinde CSP güvenli JavaScript <strong>betik parçacıkları</strong>, bildirimsel JSON kullanıcı uzantıları (<code>.solomd/plugins/*.json</code>), her kayıtta AutoGit anlık görüntüleri (gömülü <code>libgit2</code>), otomatik CJK kodlaması (UTF-8 / GBK / Big5 / Shift-JIS), OpenCC ve isteğe bağlı iki dilli noktalama dönüşümü.</p>
    </td>
  </tr>
</table>

---

## Karşılaştırma

| | SoloMD v5.6 | Obsidian | Typora | MarkText |
|---|---|---|---|---|
| Lisans | **MIT (açık kaynak)** | Kapalı (ücretsiz) | Ücretli ($14.99) | MIT (2023'ten beri atıl) |
| Teknoloji | **Tauri 2 (Rust + yerel WebView)** | Electron | Electron | Electron |
| Platformlar | **macOS · Win · Linux · iOS · Android** | macOS · Win · Linux · iOS · Android | macOS · Win · Linux | macOS · Win · Linux |
| Kurulum boyutu | **~14 MB (Win) / ~16 MB (Linux) / ~30 MB (Mac Universal)** | ~110 MB | ~70 MB | ~80 MB |
| **Saf WYSIWYG + canlı düzenleme + bölünmüş + zihin haritası** | **✅ 5 modun tamamı** | 🟡 Yalnızca canlı önizleme | ✅ (zihin haritası yok) | ✅ |
| **Etkileşimli beyaz tahtalar (tldraw + Excalidraw)** | **✅ Yerleşik** | 🟡 Topluluk eklentileri | ❌ | ❌ |
| **İçerik katlama ve belge minimap'ı** | **✅ Yerleşik (düzenleme + önizleme)** | 🟡 Yalnızca katlama | 🟡 Yalnızca katlama | ❌ |
| **Yerleşik 9 format dışa aktarma + MDZip (`.mdz`)** | **✅ Temel formatlar için Pandoc gerekmez** | 🟡 Yalnızca PDF (diğerleri eklentiyle) | 🟡 Haricî Pandoc ister | ❌ |
| **Ücretsiz vault bazlı bulut ve klasör başına Git senkronu** | **✅ WebDAV / Baidu MOVE / iCloud / S3 / Git** | ❌ (yılda $96 Obsidian Sync) | ❌ | ❌ |
| **Uçtan uca şifreleme (E2EE)** | **✅ Kendi depolamanızda sıfır bilgi** | ✅ Yalnızca ücretli Obsidian Sync | ❌ | ❌ |
| **Sıfır yapılandırmalı yerel AI (OPR) + 20+ BYOK** | **✅ Yerleşik (OS anahtar zinciri)** | 🟡 Topluluk eklentileri | ❌ | ❌ |
| **Pakette 16 araçlı MCP sunucusu** | **✅ Çoklu vault federasyonu (`solomd-mcp`)** | ❌ (topluluk eklentileri) | ❌ | ❌ |
| **Çevrimdışı anlamsal arama (RAG) ve AutoGit** | **✅ %100 Rust ile yerel (`libgit2`)** | 🟡 Topluluk eklentileri | ❌ | ❌ |
| **CJK kodlamaları (GBK/Big5) + OpenCC + noktalama** | **✅ Yerleşik** | ❌ | ❌ | ❌ |

---

## AI istemcileriyle kullanın (MCP ve CLI)

Claude Desktop, Claude Code, Cursor, Windsurf veya Codex CLI'yı doğrudan yerel vault'unuza bağlayın:

```bash
# CLI'ı yükleyin
curl -fsSL https://raw.githubusercontent.com/chenghaitao/solomd/main/scripts/install-cli.sh | bash

# solomd-mcp'yi kurulu AI istemcilerine kaydedin veya JSON yapılandırmasını yazdırın:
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

Çoklu vault federasyonu için `--workspace` seçeneğini tekrarlayın. Ya da doğrudan kabuğunuzdan çalıştırın:

```bash
solomd agent "Bu haftanın günlük notlarını haftalık özete dönüştür ve commit et"
```

---

## Gizlilik ve güvenlik

Tamamen istemci taraflı mimari. `.md` dosyalarınız seçtiğiniz klasörde kalır. API anahtarları işletim sistemi anahtar zincirinde (macOS Keychain / Windows Credential Manager / Linux `libsecret`) durur; asla `localStorage` ya da düz metin dosyalarda değil. AI istekleri doğrudan makinenizden seçtiğiniz sağlayıcıya gider — sıfır SoloMD aktarımı. RAG gömmeleri ve AutoGit geçmişi yalnızca yerelde kalır. E2EE senkronizasyon cihazda `Argon2id + XChaCha20-Poly1305` ve `AES-256-GCM` kullanır; böylece bulut sağlayıcıları ve Git uzakları yalnızca şifreli metin görür. Betik parçacıkları katı CSP uyumlu `blob:` ES modülleri (sıfır `'unsafe-eval'`) olarak çalışır; HTML önizlemeleri ise `allow-same-origin` olmadan korumalı iframe içinde çalışır.

---

## Kaynaktan derleme

Ön koşullar: Rust (stable), Node 20+, pnpm.

```bash
git clone https://github.com/chenghaitao/solomd.git
cd solomd/app
pnpm install
pnpm tauri dev      # sıcak yeniden yüklemeli geliştirme
pnpm tauri build    # sürüm çıktıları → src-tauri/target/release/bundle/
npm run gate        # 4 katmanlı kalite kapısı (static, corpus, tests, tsc/build, cargo test)
```

Linux ayrıca anahtar zinciri arka ucu için `libdbus-1-dev` ister. MCP sunucusu `mcp-server/` içinde yer alır.

---

## Lisans ve krediler

[MIT](LICENSE) © 2026 xiangdong li. SoloMD Tauri 2, Vue 3, CodeMirror 6, markdown-it, KaTeX, Mermaid, tldraw, Excalidraw, libgit2, Pandoc, Hunspell, `keyring-rs` ve `rmcp` üzerine kuruludur.

Bu fork bağımsız olarak sürdürülür; tüm özgün emek upstream projesi [zhitongblog/solomd](https://github.com/zhitongblog/solomd) projesine aittir.
