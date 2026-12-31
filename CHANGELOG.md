# Changelog / 更新日志

本仓库是 **[zhitongblog/solomd](https://github.com/zhitongblog/solomd)** 的 fork（**chenghaitao/solomd**）。

本文件记录 **本仓库自己的改动**、**与上游的功能点差异**，以及每次同步上游的处理过程。
上游发布的功能请见上游仓库的 Releases。

本仓库是个人使用的分支：功能与产品方向以上游为准，这里只做本地需要的改动。

几条约定：

- **版本号沿用上游的序号**，因此可能与上游重号（上游先占了 4.14.0 / 4.14.1，本仓库用
  4.14.1 / 4.14.2 / 4.14.3 与之区分）。自 5.0.0 起与上游同号，代码以上游为基线，另叠加本地改动与修复。
  **上游已合并但尚未发版的小补丁，本仓库会先走一个小版本号（如 5.0.0 → 5.0.1）**，
  因此有时会跑在上游前面。
- 拉取上游一律 `git fetch upstream --no-tags`：两边都有 `v4.13.3` 标签，带 `--tags` 会被拒或被
  `--force` 悄悄改写本地标签。
- 本仓库的 release 由 CI 产出，默认是 **draft**，需要在 GitHub 上手动 Publish 才对外可见。

---

## [5.8.3] — 2026-12-31

同步上游至 **v5.8.3**（`ed2b6c0e` → `a728d965`，66 个提交，v5.7.x–v5.8.3），并构建本 fork 的 MCPB。

### 同步上游内容

- **v5.8.0**：多语言扩展至 35 种（含 `zh-TW`、阿拉伯语 RTL 支持与多语言文档）、触感视觉重设计、可配置滚动条样式与默认关闭编辑器缩略图、插件生态与发布平台升级、性能优化（索引/渲染/i18n 拆分）、以及 #853 / #975–#1000 系列的 UI、编辑器与同步修复。
- **v5.8.1–v5.8.3**：iOS/Android/WebDAV 修复（#995–#999）、快捷键/链接/UI 修复（#1000–#1004）、Windows/日更/Android 修复（#993 #994 #1005 #1006）与 `@codemirror/view` 6.44.5（#1007）。
- **插件与社区**：应用内创作者署名、共创者招募、GitHub 治理与赞助鸣谢；官网与 App Store 发布说明同步。

### 冲突处理与本地保持

- 保持本分支的**去遥测 / 去星标提示**：上游再次带入的 `telemetry.ts`、`TelemetryBanner.vue`、`StarPromptBanner.vue`、`star-prompt.*` 保持删除；`App.vue`、`Toolbar.vue`、`SettingsPanel.vue` 等不含遥测调用；新增 20 个语言包去除 `starPrompt` 与遥测文案（缺失的 fork 专属键以英文兜底补齐，保证类型完整）。
- 冲突文件处理：`Editor.vue` 同时保留本分支表格右键选区菜单与上游 #990 内嵌笔记复制；`Toolbar.vue` 保留标题居中测量逻辑并加入上游侧栏按钮；`useShortcuts.ts` 保留上游 `tableEditor` 守卫与片段快捷键；`Slideshow.vue` 合并 Mermaid 样式同步与 `isZh` 语言判断；`pdf-export.ts` 保留白板样式并加入 RTL 覆盖；`PaneTabBar.vue` / `SettingsPanel.vue` / `tokens.css` / `scrollbars.css` / `i18n/index.ts` / `main.ts` / `markdown.ts` 采用上游新版；`link-open.ts` 采用上游 #1000 本地路径与锚点解析；README 系列保留 fork 版本。
- `welcome.en.md` / `welcome.zh.md` 采用上游新增亮点并保留「无遥测」说明；删除已由上游移除/替换的赞助脚本与旧资源。

### MCPB 与 server.json

- `scripts/build-mcpb.sh` 增加 Windows（Git Bash）/Linux 主机支持：本机构建当前平台二进制、从 release 获取其它平台二进制、非 macOS 主机从上游 `.mcpb` 提取已签名 macOS 通用二进制，并用 Python 生成兼容 zip。
- 本机（Windows x64）运行 `bash scripts/build-mcpb.sh 5.8.3` 产出 `dist/solomd-mcp-5.8.3.mcpb`（5,902,235 字节，sha256 `d568d6dc…980c0b`，含 win x64 / linux x64 / macOS universal，16 个工具）与 Smithery 变体。
- `server.json`：版本更新为 `5.8.3`，mcpb `identifier` 改为指向本 fork 发布地址 `https://github.com/chenghaitao/solomd/releases/download/v5.8.3/solomd-mcp-5.8.3.mcpb`，`fileSha256` 回填上述校验值。

### 验证

- `vue-tsc --noEmit` 0 错误；`node:test` **1296/1296** 通过；`quality-gate.mjs --static` 通过；`vite build` 通过。
- Rust `cargo test --lib` **367/367** 通过（需将 PowerShell 加入 PATH）。

---

## [5.7.0] — 2026-12-25

同步上游至 **v5.7.0**（`99d55425` → `4b7403c1`，19 个提交，v5.6.7–v5.7.0）。

### 同步上游内容

- **v5.6.7**：修复 #933–#937、#939（新建类型对话框、百度分类目录改名、脑图布局主题导出、脑图跳转定位、预览标题折叠箭头等）与 #916 多设备删除重建后同步目录顺序错乱。
- **v5.6.8**（`8a55b67b`、`48bca57b`）：沙箱目录保存回退直接写入（#943）；可配置字间距、经典中文字体、文字颜色、格式栏顺序与窄窗口布局。
- **v5.7.0**（`fafe303b`–`44414fe1`）：Plugin System v2 宿主、Unzoo 社交发布流水线、工具栏发布入口与独立插件设置页；批量插件安装/发布、脑图主题、悬停预览与表情面板（#947、#954、#955）；修复 #956–#961、#962–#965（脑图缩放/列表/表情溢出/图标管理）；Mermaid 可选 Soft Modern & Minimal Clean 样式（零依赖 Pele，#949）；统一脑图实现（#945–#953）。

### 冲突处理与本地保持

- 冲突统一采用上游实现：`webdav_sync.rs`（#934）、`PaneContent.vue`（#936）、`Preview.vue` / `settings.ts` / `SettingsPanel.vue`（#937 使用 `showPreviewHeadingFold`，移除本分支旧 `previewFoldButtons` 字段与设置区块）、脑图 6 文件（布局/主题/SVG/PNG 导出统一实现）、`Slideshow.vue`（合并上游 Mermaid 样式同步与本分支语言判断）。
- 保留本分支去遥测/去星标提示定制与 15 个 `README*.md`（版本号更新为 v5.7.0，下载链接指向本 fork）；`useCommands.ts` 保留本分支 #933 修复；`FormatBar.vue` 取注释合并；新增依赖 `pele`。
- 版本号：`app/package.json`、`app/src-tauri/Cargo.toml`、`tauri.conf.json`、`mcp-server` 均随上游为 5.7.0；`server.json` 版本更新为 5.7.0。

### 验证

- `vue-tsc --noEmit` 0 错误；`node:test` **1199/1199** 通过；`quality-gate.mjs --static` 通过。
- Rust `cargo test --lib` **356/356** 通过。

---

## [5.6.6] — 2026-12-22

同步上游至 **v5.6.6**（`2a896f71` → `99d55425`，26 个提交，v5.6.3–v5.6.6），并修复上游 issue #933–#938。

### 同步上游内容

- **v5.6.3**（`45df8349`）：整篇笔记脑图视图（#909，`mindmap` 视图模式 + 15 语言菜单/快捷键）、WebDAV 服务端 `MOVE` 重命名（#903）、代码块与 H1–H6 标题折叠、LaTeX `$n$` / 列表内表格 / `:::alert` 等修复（#904 #910 #911 等）。
- **v5.6.4**（`b27a3828` 等）：CSP 安全的片段脚本（#918）、全局任务脑图（#917）、可调尺寸片段对话框（#919）、AI 改写浮层与输入法修复（#920）、白板 Esc（#921）。
- **v5.6.5**（`06cc7d2a`、`d6b0f868` 等）：片段弹窗 Esc/Teleport、任务脑图与触控板平移、滚动同步与若干 UI 优化。
- **v5.6.6**（`17481f54`–`99d55425`）：自删重建文件与百度加密改名（#924/#925）、任务脑图/文件树空白区/工具栏顺序/模态框等（#926–#931）、5 个深色主题的图表导出、Markmap frontmatter 与跳转、Windows `.mdz` 图标与自愈注册。

### 冲突处理与本地保持

- 保持本分支的**去星标提示 / 去匿名遥测**：上游在合并中重新带入的 `TelemetryBanner.vue`、`StarPromptBanner.vue`、`star-prompt.ts` 及测试保持删除；`App.vue`、15 个 `i18n/*.ts`、`main.css`、`settings.ts` 中对应横幅、文案与样式不再引入。
- 保留本分支自有的 `README.md` / `README.zh.md` fork 说明与链接；`markdown.ts` 仅行尾差异，取上游版本。
- `Editor.vue` 合并保留本分支表格会话的选区/剪贴板分支，并接入上游 #913 渲染表格单元格剪贴板动作；`SettingsPanel.vue` 保留本分支 `!isPhoneOrTablet` 守卫并加入上游设备 ID 区块；`FileTree.vue` 同时保留滚轮与空白区点击；`AboutDialog.vue` 合入上游新增测试者名单。
- 合并后修正两处类型问题（测试者列表重复声明、SettingsPanel 的 `props`/`emit` 位置）并移除依赖已删遥测组件的测试断言；清理 `Toolbar.vue` 中已被本分支替换、无人监听的 `solomd:toolbar-menu-state` 事件派发，满足上游新增的静态质量门禁。`chinese-convert.ts` 取上游版本以保留 #910 路径保护修复及对应测试。

### 上游 Issue 修复（#933–#938）

- **#933**：修复「导航 → 新建类型」在类型面板已启用但当前停在其它页签（或右侧栏隐藏）时不弹窗的问题：命令现在会切到 `types` 页签并恢复右侧栏，再打开新建类型对话框。
- **#934**：百度网盘**分类目录同步**中文件夹改名现在走文件夹级服务端 `rename/move`（一次 API 调用即完成整目录改名，免逐个文件移动），同时保留未改动文件的 AEAD `crypto_aad_rel`；单文件改名在目录仍有其它文件时仍走文件级移动。
- **#935**：笔记脑图（`NoteMindmapView`）与全局任务脑图（`GlobalTasksMindmapModal`）新增**布局**（向右 / 平衡 / 组织结构图）与**主题配色**（默认多彩 / 海洋蓝 / 森系绿 / 落日暖 / 单色）下拉选项并记忆本地选择；任务脑图与 markmap 脑图编辑窗口补齐 SVG / PNG 保存，三者统一提供「复制图片 / SVG / PNG」导出，导出结果与所选布局、主题一致。
- **#936**：笔记脑图「定位源码」后等待视图切换的滚动恢复完成，再把目标行滚动并钉在编辑视图顶部（与大纲点击一致），并在 CodeMirror 高度重算后二次校正。
- **#937**：新增设置项「预览模式标题前显示折叠箭头」（默认开启）；关闭后预览/阅读模式标题前的折叠箭头隐藏，折叠命令与编辑器内箭头仍可用。
- **#938**：实时预览（CodeMirror）中远程图片直接加载失败时，会先通过 Rust 侧远程图片缓存（`fetch_image_bytes`）重试一次再回退到占位提示，避免图床上传后只看到链接文本。

### 验证

- `vue-tsc --noEmit` 0 错误；`node:test` **1150/1150** 通过（新增 `v935-issues.test.ts` 3 条）；`vite build` 通过。
- Rust `cargo test --lib webdav_sync::tests` **56/56** 通过（含 #934 更新后的分类目录改名用例）。
- 本地 `build.bat` 完整打包通过（msi + portable）：产出 `local_build_output/SoloMD_5.6.6_x64_en-US.msi`（16.87 MiB）与 `SoloMD_5.6.6_x64-portable.zip`（含 `SoloMD.exe`、`solomd-mcp.exe`、`README.txt`）。
- 上游新增的 `quality-gate.mjs --static` 静态门禁通过（416 源文件 / 256 个 IPC 命令 / 70 个事件）。

---

## [5.6.1] — 2026-12-14

基于上游 v5.6.0 发布本分支修复与优化。

### 本地修复

- 保持本分支表格就地编辑交互：单元格范围选中时显示悬浮工具栏并支持按选区删除行/列；右键菜单支持单元格/范围剪切、复制、粘贴，表格内“全选”改为“全选表格”。
- 修复 Windows MCP 导出路径带 `\\?\` 设备前缀时，相对图片路径无法规范化的问题；DOCX 现在可正确嵌入相对图片，见 `app/scripts/solomd-export.mjs`。

### 上游 Issue 修复（#855、#868–#872）

- #855：修复编辑器内 `Mod+U` 下划线快捷键，并将历史操作键位纳入应用快捷键过滤。
- #868–#869：增强全局搜索当前结果的高亮显示；按 Escape 不再关闭常驻搜索面板。
- #870：让 tldraw 白板在 HTML、PDF、DOCX、EPUB、ODT、LaTeX、RTF、Pandoc、剪贴板及 PNG 图片导出中渲染为图片。
- #871：仅在分栏模式显示编辑器/预览分隔线，并修正悬停高亮强调条与圆角的显示。
- #872：支持首次从 GitHub 远端默认分支初始化空工作区；安全保留冲突的本地文件、合并 `.gitignore`，并备份被远端覆盖的本地 client ID。

### 构建体积优化

- 将简转繁、繁转简和拼音字典拆成独立的动态模块，执行命令时只加载对应字典。简转繁从原合并 chunk 的 **1,413.60 kB** 降至 **1,051.37 kB**；繁转简为 **60.94 kB**，拼音为 **302.37 kB**（均为 minified，gzip 分别为 446.11 / 37.05 / 138.62 kB）。
- Rollup 依赖图确认 `index` **1,577 kB** 是首屏入口，主要由编辑器、文件树和 Live Edit 组成；`index` **1,697 kB** 属于 tldraw 运行时，由 `tldraw-runtime` 按需加载。
- `percentages` **1,111 kB** 和 `subset-shared.chunk` **1,824 kB** 来自 Excalidraw，分别由 Excalidraw 运行时及其内部动态导入链加载。后者是上游单一模块且 gzip 为 **737 kB**，不强行拆平或重复打包；它是当前唯一超过 1,800 kB 警告阈值的 chunk。

### 验证

- 应用构建成功；`v553-issues.test.ts` **32/32**、表格工具栏测试 **18/18**、中文转换测试 **2/2**、`github_sync_branch_test` **4/4** 通过。
- GitHub release workflow 会构建 Windows 与 Linux 安装包并创建 draft；macOS 构建按仓库现行流程不包含在 CI release 中。

---

## [5.6.0] — 2026-12-14

同步上游至 **v5.6.0**（`16f9d97d` → `974ab5ea`，79 个提交 / 380 个文件 / +40975 −2747），
合并提交 `3d9f5683`。上游 v5.4.9–v5.6.0 内容全部并入，本分支版本号与上游保持一致。

### 同步上游内容

| 版本 | 主要内容 |
| --- | --- |
| v5.4.9–v5.4.12 | Live Edit、LaTeX 与标签切换稳定性；Obsidian 图片嵌入、TextPack 导出和云同步修复；Windows 打包与安装修复 |
| v5.5.0–v5.5.3 | 分片协同同步引擎 v2、MDZip（`.mdz`）、附件清理与代码块运行；冲突对比/合并、Obsidian 块引用、日记子目录及同步可靠性增强 |
| v5.5.4–v5.5.6 | 同步授权恢复流程、Live Edit 目录/代码块和图片上传增强、代码片段导入导出，以及 Issue 安全守卫 |
| v5.6.0 | 交互式 Excalidraw、多模型 AI 助手、块类型切换器与置顶片段；快捷键/滚动同步改进及同步、TLS、HTML/PDF 导出修复 |

### 冲突处理（18 个内容冲突 + 1 个 modify/delete）

| 文件 / 模块 | 处理 |
| --- | --- |
| `README.md` | 保留本分支的 MCP 安全说明，并并入上游对比表更新 |
| 更新流程（`check-update.ts` / `useUpdateCheck.ts` / `settings.ts` / Rust runner） | 合并本分支更新渠道、下载进度处理与上游自动重启/更新参数 |
| Markdown 与代码块渲染（`markdown.ts` / `code-copy.ts`） | 融合上游源行映射、HTML 同步处理和代码运行入口，保留 Mermaid 标记及本分支兼容逻辑 |
| `AboutDialog.vue` / `SettingsPanel.vue` | 保留本分支不展示 promoter 名单的选择，同时接入上游支持者对话框 |
| 推广者登记模板 | 按本分支既有约定保留删除状态 |

### 验证

- `pnpm --dir app build` 成功；应用 Rust 单元测试 **327/327**、MCP 测试 **57/57** 通过。
- `test-self.mjs` **55/55**、斜线命令自检 **29/29** 通过；Node `.test.ts` 测试套件通过。
- 合并冲突全部解决；合并差异检查通过。

---

## [5.4.8] — 2026-12-02

同步上游至 **v5.4.8**（`fa1dec3a` → `5c8a6cb0`，33 个提交 / 208 个文件 / +9347 −1032），合并提交
`e4af18b6`。上游 v5.4.4–v5.4.8 全部内容，与上游同号发布。

### 同步上游内容

| 版本 | 主要内容 |
| --- | --- |
| v5.4.4 | #724–#734：PDF/EPUB 导出、纯 WYSIWYG 间距、`.textpack`、片段、WebDAV/百度网盘同步与冲突；桌面 textpack 命令注册与临时目录清理、WebdavSyncSettings 冲突处理全通道修复 |
| v5.4.5 | #734 续图对齐、#735 textpack IO 流式（大 DOCX/二进制导出不再整块进内存）、#737 Live Edit 空行折叠；桌面 bin watcher 导入修复 + runner.rs 原始二进制 IPC 命令与 lib/runner 一致性测试 |
| v5.4.6 | **插件脚本安全加固**：不透明源沙箱隔离、workspace 信任强制、移除 unsafe-eval（CWE-693/CWE-94）；多架构 glibc 2.28 Linux CI（#601）与 Flatpak/Flathub 打包及 CI（#266） |
| v5.4.7 | #739–#749 编辑器/同步/便携版 UX、#601/#266 Linux CI 打包；#752/#750 同步竞态与 manifest 缓存、#753 源码模式行号、#754 远程图片 LRU 缓存、#756 GitHub 风格渲染；Windows 反斜杠路径在 POSIX 测试宿主的兼容处理 |
| v5.4.8 | #760 同步树一致性、#758/#761 推送日志与速度、#738 右键菜单钳位；cargo-zigbuild 版本固定与 GNOME 47 appstream-compose 兼容 |
| main 未发版部分 | 编辑器列表粘贴软换行与多级切换专项测试套件（`list-paste-and-toggle.test.ts`） |

### 冲突处理（27 个文件）

| 文件 | 处理 |
| --- | --- |
| `app/package.json` / `tauri.conf.json` / `Cargo.toml`+`lock` / `mcp-server/*` / `scripts/solomd` | 取上游 5.4.8，fork 与上游同号，无需再 bump |
| `i18n/*.ts`（16 个） | 上游在冲突位置重复添加 `insertTableDialog`/`tableToolbar`（fork 5.4.x 已引入过），删除重复块并把上游新增的 `tableDelete` 键（15 语言）补进 fork 已有区块 |
| `app/src/lib/check-update.ts` | 融合：保留 fork 的 `DownloadUpdateOptions`（channel 参数，fork 无 Gitee 镜像）与用户取消静默处理，加入上游的 `'portable'` 原地替换返回值；调用方 `useUpdateCheck.ts` 已自动融合两种用法 |
| `app/src/lib/image-resolve.ts` | 融合：保留 fork 的 `.ts` 后缀导入约定（`node --test` 需要），上游新增的 `remote-image-cache` 导入也改为 `.ts` 后缀 |
| `app/src/composables/useCommands.ts` | 融合：fork 的 `useI18n` + 上游的 `isPluginPendingTrust`（#666 插件信任检查） |
| `app/src/components/Sidebar.vue` | 仅注释差异，保留 fork 的 #495 说明 |
| `.gitattributes` | fork 追加 `*.sh text eol=lf`：Windows 克隆 autocrlf 会把新增脚本写成 CRLF，`v547-issues.test.ts` 断言 LF 结尾会挂 |

### 排除项

- `app-store/release-notes/5.4.3–5.4.8/`（96 个文案文件）已删除；应用内遥测保持删除。
- `web/` 与 `mcp-server/` 全量跟随上游。

### 验证

- `vue-tsc --noEmit` 0 错误（修一处：`UpdateCenter.vue` 适配 `'portable'` 返回类型）；`node:test` **757/757**（基线 753，上游 +4 套件）；
  `vite build` 成功，入口 chunk **1,738.17 kB / gzip 530.02 kB**（与基线一致）。
- 本机 Rust 工具链暂缺，`cargo metadata --locked` 改为文本校验：两个 `Cargo.lock` 与上游逐字节一致（toml/lock 版本均 5.4.8），CI 的 cargo test/build 在推送后运行。
- `scripts/*.sh` 统一转 LF 并由 `.gitattributes` 固化，`v547-issues.test.ts` 7/7 通过。

---

## [5.4.3] — 2026-11-26

同步上游至 **v5.4.2**（`c55f3e24` → `fa1dec3a`，40 个提交 / 323 个文件 / +16630 −1330），
并把上游 main 上**尚未发版**的 v5.4.3 修复一起带进来，因此本版本号领先上游一个号。

### 同步上游内容

| 版本 | 主要内容 |
| --- | --- |
| v5.3.0 | 沙箱插件脚本 API（`capabilities` 权限声明）、WikiLink 悬停预览、跨平台 WebView CSP、Atlas Cloud 网关、信创 Linux（glibc 2.28）+ AUR 打包 |
| v5.3.1 / 5.3.2 | 有序列表软换行与代码块续写、PDF 书签坐标、导出图表对齐、标签删除即时同步、当前标签高亮、Windows 菜单栏修复 |
| v5.3.3 | YAML Frontmatter 原生解析 + 属性卡片、可自定义工具栏 + Windows 标题栏停靠、Git 快捷操作、批量新建文件、AI 改写历史、更多脚本语言高亮 |
| v5.3.4 | 右侧栏竖向多标签、同步每日日志、同步冲突与快照管理 |
| v5.3.5 | 实时编辑语法高亮、标题自动编号不再误剥年份、文内 `#anchor` 跳转、HTML 块空白修复 |
| v5.3.6 | CPU 占用优化（LRU 缓存、watcher 防抖、去掉逐键 `doc.toString()`）、表格多单元格拖选、Mermaid 全屏、代码文件高亮、DOCX 首行缩进 |
| v5.4.0 | Snippets 片段面板 + `:::alert-*` 容器、浏览器式标签分组、工具栏自定义扩展、设置分 6 个子页、VS Code 快捷键预设、多端同步打磨 |
| v5.4.1 | 表格单元格英文输入被截断、Windows 全角标点光标 +1 跳跃修复 |
| v5.4.2 | 推送不再污染本地 base 清单（#700）、启动自动拉取 + 状态球进度（#701）、Windows 纯 WYSIWYG（#698/#699） |
| main 未发版（5.4.3） | `.textpack` 持久化 #710、云推送冲突保护 #706、UUID 同步日志 #707、Windows 符号光标 #705、列表间距 #709、导出图片对齐 #704、内置工具栏图标 #708、Snippets 菜单 #703、HTML 粘贴列表软换行对齐、嵌套 UL↔OL 缩进同步、唤醒自动拉取 #711、引用块混合列表 #712、自定义 CSS 位置 #713、EPUB 任务列表 #714 |

### 冲突处理（38 个文件）

| 文件 | 处理 |
| --- | --- |
| `package.json` / `tauri.conf.json` / `Cargo.toml`+`lock` / `mcp-server/*` / `scripts/solomd` | 取上游 5.4.2，再由 `scripts/bump-version.js` 抬到 5.4.3 |
| `i18n/*.ts`（16 个） | 上游新增键全量并入；本分支的 `slideshowHelp` 段（Slideshow.vue 引用 22 处）保留；清理合并产生的 5 处重复键 |
| `README.md` / `README.zh.md` | 取上游赞助者段落，其余 fork 化内容保持 |
| `AboutDialog.vue` | 取 fork——本分支不显示 promoter 列表与赞助徽章，sponsors/testers 保持空 seed（在线 fetch 覆盖） |
| `SettingsPanel.vue`（32 处冲突） | 采用上游 Basics 六子页架构，移除 fork 的 `editing` 大类；同时保持本分支不显示 supporter 卡片与 telemetry 开关 |
| `PaneTabBar.vue` | 保留 fork 的激活标签设计（实底填充 + 顶边强调线，`--tab-active-*` tokens） |
| `FormatBar.vue` | 融合：表格面板用上游的 `justInserted` / `leaveGrid`，保留 fork 的说明注释 |
| `App.vue` / `Toolbar.vue` / `settings.ts` / `useUpdateCheck.ts` | 上游新特性 + 保留 fork 的更新中心、平板浮层修复；`toggleFormatBar` 作为上游命令 id 的别名转发 |
| `commands.rs` / `runner.rs` / `set_default.rs` / `iap.rs` | 融合：`restore_mode`（#671）接入 fork 的 `wa_*` 命名与 `EDGE_SLACK`；`set_default` 保留 count 返回类型并加入 UserChoice 复位与 Default Apps 提示；`iap.rs` 保留精确的 `cfg_attr` 死代码豁免 |
| `scripts/asc-apply-metadata.py` | 保持删除（本分支走自己的发布脚本） |

### 本地改动全部保留

#521 懒延续行回车修复、平板浮层「更多」菜单关闭修复、`markdown.ts` #T09-4 同步锚点修复、
独立更新中心（`useUpdateCenter`）、Slideshow、自定义主题 tokens、PDF `%%EOF` 护栏等。

### 构建脚本修复（`build.bat`）

在装了 **VS 2022 BuildTools**（路径为 `C:\Program Files (x86)\Microsoft Visual Studio\...`）的机器上，
`build.bat` 会在第 0 步加载 VS 环境时立刻退出，只留下一行：

```
\Microsoft was unexpected at this time.
```

两处引号 / 括号问题叠加导致：

1. `for %%P in ("...\vcvars64.bat" ...)` 的列表项自带引号，`set "VSVCVARS=%%P"` 把引号一并存进变量，
   `call "%VSVCVARS%"` 于是变成 `call ""C:\Program Files (x86)\...\vcvars64.bat""` —— `call` 的
   二次解析在 `Program Files` 的空格处断词。
2. `%VSVCVARS%` 在 `if ... ( ... )` 块内是**解析期**展开，值里 `(x86)` 的 `)` 被当成块的结束括号，
   该行剩下的 `\Microsoft ...` 被当作命令解析 —— 正是报错的字面来源。

修复：for 列表项以 `%%~P` 去掉引号后再存（存储值只加一次引号），块内一律改用延迟展开
`!VSVCVARS!` / `!GITBINDIR!`。`GITBINDIR` 同类隐患一并处理（Git 装在 x86 目录时同样会炸）。

顺带修掉两个把本地打包卡住的构建链问题：

| 位置 | 问题 | 处理 |
| --- | --- | --- |
| `scripts/build-mcp-sidecar.sh` | 脚本总在 Git Bash 下跑，而 Git Bash 把自己的 `/usr/bin`（含 coreutils 的 `link.exe`，一个两参数的硬链接工具）排在 vcvars 准备好的 PATH 之前；rustc 只按名字找 `link.exe`，于是报 `link: extra operand '...rcgu.o'` | 检测到 `VCToolsInstallDir` 时把它对应的 MSVC bin（`Hostx64/x64`）前置到 PATH；macOS / Linux 上无副作用 |
| `build.bat` 新增 0b 步 | vcvars 靠注册表查 Windows SDK；查询不可用时 `INCLUDE`/`LIB` 只有 MSVC 路径，首次链接就报 `LNK1181: 无法打开 kernel32.lib`，看着像 VS 装坏了 | 当 `INCLUDE` 里没有 `Windows Kits` 时，从 `Windows Kits\10\Include` 取最新版本回填 include / lib / bin；vcvars 正常时该步不生效 |

### 验证

- 单元测试 **774/774** 通过；回归检查 **72/72** 通过。
- 上游两条回归断言按本分支 UI 调整：`PaneTabBar` 允许 `::before` + `--tab-active-indicator` 的取巧实现；
  设置子页顺序断言不再要求 supporter 卡片存在（本分支已移除）。
- 另修掉一个历史遗留问题：`app/pnpm-workspace.yaml` 首行含一个控制字符（0x07），pnpm 12 直接报
  `ERR_PNPM_INVALID_SETTING`，现已修正。

---

同步上游至 v5.2.4（7 个提交）。

### 同步上游（a33fd4b2 → c55f3e24，7 个提交）

- **#611–#616 六个 issue**（`cc863772`）：
  - #611 Android sideload APK 注入 `MANAGE_EXTERNAL_STORAGE`，MainActivity 补 `primary:`
    文件回退，Android 11+ / ColorOS 16 弹出 All Files Access 权限提示；配合 `f517040f`
    用 app ClassLoader 解析 MainActivity、恢复最近 SAF vault。
  - #612 行距（1.2–2.6）与段距（0–2.0em）设置，覆盖 CodeMirror / Live Edit /
    预览 / 阅读视图 / Windows 纯编辑器与 15 种语言。
  - #613 Markdown / HTML 表格在实时编辑里铺满编辑区宽度。
  - #614 TOC 前有封面/前言时打 `md-toc--lead` 并强制打印分页，TOC 末页不与正文同页。
  - #615 丢掉消费过的 `<!-- solomd-page-break -->` token，`withTocPage=false` 时
    不再产出空的首个 section。
  - #616 活动表格单元格加 `tabindex="-1"`（macOS WKWebView），Cmd/Ctrl+A 限定在单元格内。
- **搜索与表格编辑**（`cbb6f192`）：全模式搜索高亮可见（全局搜索跳转传递 query、
  Ctrl+F 增量高亮 1/N、Live Edit / 折叠表格 / Windows 纯编辑器统一 `<mark>`），
  实时表格单元格恢复原生光标定位与拖拽选择。
- **官网 / App Store / 社区**（`998c20d2` / `c55f3e24` / `45e2c281`）：v5.2.3 / v5.2.4
  更新说明、下载链接、6 位社区推广者与问题报告者。

### 冲突处理

13 个文件冲突：

| 文件 | 处理 |
| --- | --- |
| `package.json` / `tauri.conf.json` / `Cargo.toml` / `Cargo.lock` / `mcp-server/*` / `scripts/solomd` | 取 fork 的 5.2.5，再由 `bump-version.js` 统一抬到 5.2.6；`Cargo.toml` 确认保留上游新增依赖（lopdf / image / gtk / webkit2gtk），未重蹈 5.2.5 首版丢依赖的覆辙 |
| `README.md` / `README.zh.md` | 取上游（赞助者徽章段落，纯文档新增） |
| `AboutDialog.vue` | 取 fork——本分支有意不显示 promoter 列表与赞助徽章，sponsors/testers 保持空 seed（在线 fetch 覆盖） |
| `Editor.vue` | 取 fork（仅 import 顺序差异，符号一致） |
| `Preview.vue` | 融合：保留阅读视图的 serif 字体与 padding（#384），行距改用 `var(--editor-line-height, 1.8)`，让 #612 的行距设置在阅读视图生效 |

### 本地修复全部保留

PDF `%%EOF` 护栏、滚动条 `#c1c1c1`、Mermaid「复制」按钮移出渲染区、App Store 残留请求清理、
标题等比字号 + 灰阶色阶 + h2–h6 逐级上色。

### 验证

- `vue-tsc --noEmit` 0 错误；`node:test` **788 / 788**（基线 777 + 上游 11 条）。
- `cargo check --lib` / `cargo test --lib --no-run` 通过。
- `vite build` 成功，入口 chunk **1,738.17 kB / gzip 530.02 kB**（与 5.2.5 持平）。

---

## [5.2.5] — 2026-11-18

同步上游 v5.2.3（3 个提交），一次大范围冲突合并。

### 同步上游至 a33fd4b2（3 个提交，v5.2.2 → v5.2.3）

- **#588–#610 共 17 个 issue 的上游实现**：导出（HTML / Word / PDF / EPUB）、编辑器、
  快捷键、Android SAF、Gitee 相关修复。70 个文件、+3664 / −530。
- **App Store / 分发**：v5.2.3 的 App Store 多语言更新说明，Fastlane 元数据补充。
- **GitHub 同步**：`github_sync.rs` 新增能力与设置面板调整。
- **src-tauri 回归测试**：v5.2.3 新增的 Rust 端用例。

> 注意：上游这批提交与本地 5.2.3 修的是**同一批 issue**（#589 / #594 / #597 / #598 /
> #600 / #603），两边是各自独立的实现，因此 23 个文件产生冲突。

### 合并取舍

| 模块 | 采用 | 理由 |
| --- | --- | --- |
| `docx-export.ts` / `docx-template.ts` | 上游 | #603 用 `parseTemplateHeadingStyles` 并合并 `numbering.xml`（本地 `surveyStyles` 没有 numbering）；#597 用 `isMergedBook` + `preferFallbackTitle`；另带 mermaid / PlantUML 图片内嵌 |
| `merged-book.ts` / 测试 | 上游 | `includeRootHeading` 与本地 `omitRootHeading` 语义等价（默认含根标题） |
| `html-export.ts` / `useExport.ts` / `CustomExportDialog.vue` | 上游 | #594 / #598 用 `topicNav` + `syncNavToSection`，功能与本地 pager 等价且联动侧栏 |
| `Toolbar.vue` | 上游 | 标题栏显示当前文档名（`activeTabDisplayTitle`） |
| `mermaid-lazy.ts` / 测试 | 上游 | #600 额外保护 `%%` 注释与 native markdown 字符串 |
| `cm-live-render.ts` 代码块着色 | 上游 | `hljsFallbackExtension`：语言别名表、IME 防护、跳过图块；删除本地 `hljs-tokens.ts`，避免两套装饰重复上色 |
| 标题字号 | 本地 | 保留等比阶梯 `1.625 / 1.4375 / 1.28125 / 1.15625 / 1.0625 / 1`（上游 1.85 → 1.52 落差仍有 5px）；三引擎同步 |
| 标题颜色值 | 本地 | 保留 5.2.3 发布的灰阶色阶 |
| 标题逐级上色 | 上游 | 本地原实现只在 h1 应用了 `--md-hN`，h2–h6 实际同色，issue 只落实了一级；现补齐 |

### 本地修复全部保留

- PDF 导出的 `%%EOF` 完整性护栏。
- 滚动条滑块默认 `#c1c1c1`（暗色 `#6b6b6b`）。
- Mermaid 图的「复制」按钮移出渲染区（`.code-block-shell--artifact`）。
- App Store 构建的 `solomd.app` 残留请求清理。

### 修复（合并后补的）

- **Rust 侧缺依赖导致 CI 构建失败**。上游 `94dc356e` 给 `app/src-tauri/Cargo.toml`
  新增了 `lopdf 0.34`（#607 PDF 书签注入）、`image 0.25`（#606 粘贴图片格式转换）
  以及 Linux 的 `gtk 0.18` / `webkit2gtk 2.0`；解冲突时 `Cargo.toml` 被当作纯版本号
  冲突取了本地版本，四条依赖一起丢失。前端构建不碰 Rust，本地 `vue-tsc` /
  `vite build` 全绿，CI 的 rust job 才在 `commands.rs` 上报 24 个 `E0433`。
  现以上游 `Cargo.toml` / `Cargo.lock` 为基底、仅保留 5.2.5 版本号；
  本地 `cargo check --lib` 与 `cargo test --lib --no-run` 均通过。

### 验证

- `vue-tsc --noEmit` 0 错误。
- `node:test` **777 / 777**（5.2.4 为 787；删除本地 `hljs-tokens` 的 10 条用例，
  由上游 `hljsFallbackExtension` 的等价覆盖替代）。
- `vite build` 成功，入口 chunk **1,738.17 kB / gzip 530.03 kB**（与 5.2.4 持平）。

---

## [5.2.4] — 2026-11-17

同步上游 v5.2.2（7 个提交），加一处预览区修复。

### 同步上游至 db74f22e（7 个提交，v5.2.1 → v5.2.2）

- **#591 文档内搜索不再冻结**编辑器与预览；搜索结果定位抽出 `preview-search-hits` 统一处理。
- **#586 / #590 / #592 / #593 批量修复**：PDF 书签 `/Dest` 坐标改用
  `pageInfo.pageContext.mediaBox` 直算，仅 mediaBox 不可用时回退
  `getVerticalCoordinateString`；Pandoc 导出补齐 `pandoc-markdown.ts`。
- **Android 分发**：新增 Fastlane 元数据（IzzyOnDroid / F-Droid），AtomGit 镜像下载与
  Obtainium 自动更新入口；App Store 构建移除残留 `solomd.app` 请求，准备 CN ICP 豁免。
- 官网 `web/`、`whats-new` 多语言文案、`mcp-server` 版本同步跟随上游。

### 修复

- **预览区 Mermaid 图的「复制」按钮压在图上**。`#522` 把图渲染改成 IntersectionObserver
  排队后，`attachCodeCopyButtons()` 先于渲染执行，把当时的 `<pre><code>` 包进
  `.code-block-shell` 并插入按钮；图渲染完成只替换 `<pre>`，外壳与按钮留在原处，8px 内缩
  正好盖住流程图右上角的 subgraph 边框。现在给 `language-mermaid` 的外壳打
  `.code-block-shell--artifact`，按钮抬到渲染区外侧（`top:-28px` / `right:0`，
  `margin-top:2.5em` 留出槽位），仍复制围栏源码；普通代码块保持原有内缩位置。

### 冲突处理

| 文件 | 处理 |
| --- | --- |
| `app/package.json` / `tauri.conf.json` / `Cargo.toml` / `Cargo.lock` | 取 fork 的 5.2.3，再由 `bump-version.js` 统一抬到 5.2.4 |
| `app/src/lib/cm-live-render.ts` | 合成：保留 fork 的 #589 高亮 token 装饰，接受上游的可见行裁剪（`loopStart/loopEnd`），高亮块置于循环之前 |
| `app/src/lib/pdf-export.ts` | 书签 `/Dest` 取上游 #590 的 mediaBox 实现（比 fork 更准且带 `getVert` 回退），补回 fork 关于回退前提的注释 |

### 验证

- `vue-tsc --noEmit` 0 错误；`node:test` **787 / 787**（基线 771，上游新增 34 条：搜索命中 10 条、
  v5.2.2 回归 24 条）；`vite build` 成功，3,494 个模块，入口 chunk
  **1,738.17 kB / gzip 530.03 kB**（与 5.2.3 基线一致）。

---

## [5.2.3] — 2026-11-17

纯修复版，不含上游同步（基线仍是 `51463af2` / v5.2.1）。一个会让 PDF 打不开的导出
bug，加六个上游 issue 的修复，以及三处界面调整。

### 修复

- **PDF 导出被写截断，Edge / Chrome 打不开**（用户反馈）。开启书签导出时生成的 PDF
  没有 `xref` / `trailer` / `%%EOF`，文件停在某个资源字典的 `endobj` 上。原因是 outline
  插件在 `postPutResources`（`buildDocument()` 进行中）里调了 `pdfDoc.setPage()`，而
  jsPDF 的 `setPage` 会顺带把输出目标切到那一页的 content stream，于是 Info / Catalog /
  xref / trailer / EOF 全被写进了页面内容流。去掉这次 `setPage`（`renderItems` 本就不
  需要它），并给 `finish()` 加护栏：拿不到 `%%EOF` 就报错，不再静默产出一个坏文件；
  测试里的 fake `setPage` 改成显式抛错，这类调用再出现会被用例挡下。
- **#603 自定义 Word 模板下标题退化成正文**。WPS / Word 导出的模板用数字 styleId
  （`1` / `2` / `5`…，`w:name` 才是 `heading 1`），而 docx 库按 `Heading1` 写
  `w:pStyle`，整份替换 `styles.xml` 后引用全部悬空，大纲层级随之丢失。改为以模板为
  基底、把正文的 `HeadingN` 重指向模板的实际 id，生成侧独有的样式追加进去，同名样式
  跳过。实测 `<w:pStyle>` 从 `Heading1/Heading2` 变成模板的 `2/5`，两份样式都带
  `w:outlineLvl`（0/1）。
- **#597 成册导出把根目录当成章节标题**。导出 `01 书籍名` 时，目录页后面又多出一个和
  书名重复的章节、书签树多一层根节点。成册导出新增 `omitRootHeading`：PDF / Word /
  EPUB / ODT / RTF / LaTeX 只保留 `[TOC]`，其余标题整体上提一级；文档标题（Word 封面
  与页眉、PDF / EPUB 元数据）仍用文件夹名。
- **单篇 Word 导出的 `docTitle` 没接上**（#597 收尾）。参数加进了签名却没传给
  `markdownToDocxBlob`，`npm run build` 的 vue-tsc 阶段因此报 TS2304 + TS6133。
- **#600 流程图标签里的 `**粗体**` 显示星号**。Mermaid 本身没有这个语法，渲染前统一把
  `**…**` 改写成 `<b>…</b>` 即可；放在 `safeRender()` 里，预览、PNG/PDF 导出、单文件
  HTML 四条路径同时生效。

### 改进

- **#594 成册 HTML 的目录页单独成页**，不再和第 1 篇挤在一屏，页内目录点击直接切页。
- **#598 成册 HTML 增加「上一主题 / 下一主题」翻页条**：顶部右对齐、底部居中，首尾按钮
  置灰，打印时隐藏。
- **#589 代码块按 highlight.js 着色**。实时编辑里的 fenced code 只有 lezer 的粗粒度
  颜色（参数、属性、内置类型全是正文色，没写语言标签的块完全无色），和预览是两个观感。
  新增 `hljs-tokens.ts` 把 hljs 的 HTML 还原成精确的源码偏移，用 mark decoration 覆盖
  上去；类名沿用 hljs 自己的，于是预览 / 编辑器 / 导出共用一套 `--syn-*` 配色。
- **#589 标题字号改为等比阶**：`1.625 / 1.4375 / 1.28125 / 1.15625 / 1.0625 / 1`
  （16px 基准下 26 / 23 / 20.5 / 18.5 / 17 / 16），H1→H2 不再掉 10px 而后面几乎不变；
  预览与两个编辑器同步。
- **#589 每级标题一个独立颜色**。浅色主题 h1/h2/h3、深色主题 h1/h2 等原本完全同色，
  九个主题加两个打印主题重排成 h1→h6 的连续色阶（h1 最重、h6 最轻）。
- 编辑器与预览的滚动条滑块默认色由 `--fill-2`（8% 墨色，4px 圆角上几乎等于透明）改为
  `#c1c1c1`，暗色主题为 `#6b6b6b`；侧栏与面板保持原样。

### 验证

- `vue-tsc --noEmit` 0 错误；`node:test` **771 / 771**（基线 753，本轮新增 18 条：
  token 偏移 10 条、成册层级 / 目录页 / 翻页 / 模板样式各若干）；`vite build` 成功，
  入口 chunk **1,738.17 kB / gzip 530.03 kB**（与 5.2.2 基线一致）。
- 修复后的 PDF 用同一份 md 重新导出 2,843,371 字节，`pypdf strict=True` 打开 9 页、
  12 项中文书签层级正确（`<FEFF…>` 编码未回退）。
- #589 在 Edge 实测：实时编辑的 TS / Python 代码块渲染 27 个 token，未标注语言的块也能
  着色；六级标题实测 21.1 / 18.7 / 16.7 / 15 / 13.8 / 13px，六级颜色互不相同。

---

## [5.2.2] — 2026-11-16

### 同步上游至 51463af2（14 个提交，v5.2.0 → v5.2.1）

- 合并提交 `Merge upstream/main (14 commits): v5.2.1`，上游 tip `51463af2`（tag `v5.2.1`），本仓库基线 5.1.1。
- 上游 5.2.0 带入：**统一导出中心**（9 种格式一个对话框、覆盖提示）、**纯 WYSIWYG 模式**（活动行不再露语法）、
  OPR 本地模型自动发现、**用户插件**、CLI v2、行内分数渲染修复。
- 上游 5.2.1 带入：Tier-1 编辑器/工作区改进（多光标增删、可配置 Today 按钮）、合并书籍章节序号连续重编号（#585）、
  HTML 导出的分页 / 宽度 / 导航修复、PDF 书签 Y 目标、EPUB 图表与 CSS、深层目录一键展开。
- 官网 `web/`、`mcp-server/`、`.agents/` 全量跟随上游（含 14 语言 v5.2 定位与 SEO/GEO 内容）。
- 版本号：上游已占用 5.2.1，按「不与上游重号」顺延为 **5.2.2**。

### 冲突处理

| 文件 | 处理 |
| --- | --- |
| `app/package.json` / `tauri.conf.json` / `Cargo.toml` / `Cargo.lock` | 取上游 5.2.1，再由 `bump-version.js` 统一抬到 5.2.2 |
| `README*.md`（14 个） | 保留 fork 版。上游改成 v5.2 营销文案并把下载直链写死到 `v5.2.0` 资产与 `brew` / `solomd.app` 安装脚本，指向的是上游的构建；fork 的 11 处链接必须继续指向 `chenghaitao/solomd` 的 release，且写明 macOS 包不由本仓库提供 |
| `app/src/components/AboutDialog.vue` | 保留 fork：不内置 sponsors / promoters 名单（上游改成为离线也能显示而写死名单） |
| `app/src/components/SettingsPanel.vue` | 取上游 user-plugins 面板（安装 / 启停 / 删除 / 重扫），剔除 `activeSupporterBadge` / `initSupporterState` —— fork 没有支持者徽章入口 |
| `app/src/components/Editor.vue` | 合成：取上游多光标与查找增强导入（`addCursorAbove/Below`、`selectNextOccurrence`、`selectAllOccurrencesCommand`、`setFindPanelReplaceExpanded`），保留 fork 的 `searchPanelOpen`（#389 ⌘F 二次按下关闭）与 `list-continuation` 导入；查找函数把 Ctrl+H 的 `setFindPanelReplaceExpanded` 并进 fork 的 toggle 分支，展开替换行但不丢关闭行为 |
| `app/src/composables/useExport.ts` | 走上游统一导出中心入口（`shouldUseUnifiedDialog()` → `openCustomExportDialog`，5 处），逐处剔除上游重新引入的 `track()` 遥测 |
| `app/src/composables/useCommands.ts` | 两侧导入合并（fork 的 `useI18n` + 上游的 `user-plugins`） |
| `app/src/lib/docx-export.ts` / `markdown.ts` | 保留 fork 的 `.ts` 后缀导入（`node:test --experimental-strip-types` 需要），接受上游新增的 `parseImageAltSize` / `findMarkdownImagesInLine` |

### 排除项

- `app-store/release-notes/5.2.0/`、`5.2.1/`（34 个文件）：上游自家 App Store 文案，与本仓库无关。
- 遥测：上游本轮在 `useExport` 等处重新引入 `track()`，全部剔除，`app/src` 内无任何 `track(` 调用与 telemetry 导入。

### 验证

- `vue-tsc --noEmit` 0 错误；`node:test` **753 / 753**（基线 729，上游新增 24 条）；`vite build` 成功，
  入口 chunk **1,738.17 kB / gzip 530.03 kB**（与 5.1.1 基线一致）；`cargo metadata --locked` 两处通过；`git diff --check` 干净。

---

## [5.1.1] — 2026-11-14

### 同步上游至 2f82da8b（25 个提交，v5.1.0）

- 合并提交 `Merge upstream/main (25 commits): v5.1.0`，上游 tip `2f82da8b`（tag `v5.1.0`）。
- 上游本轮把 fork 5.0.22 / 5.0.23 已提交的十余个修复一并合入（#551–#561、#559、#563 等），
  因此这批冲突大多是「同一修复的两份实现」，按「功能以上游为基线、只留 fork 必要差异」处理。
- 上游新增全量接入：合并书籍导出（层级 / 文件夹 TOC + UTF-16BE hex 书签，#562 / #563）、
  PDF TOC 页码与样式、内部目录链接跳页（#564–#567）、可选 PDF 分页引导线与页码指示（#552）、
  HTML 导出导航 / 搜索侧栏与 EPUB 批量导出（#568–#570）、Android 16 / ColorOS 16 启动白屏修复（#550）、
  纯文本编辑器把 YAML front-matter 当单块、iOS 27 SDK、5.1.0 各语言发布说明与官网。
- 按既定策略：`web/` 与 `mcp-server/`（含 `mcpb/manifest.json`）全量跟随上游，版本号保持上游 5.1.0；
  上游新增的 `app-store/release-notes/5.1.0/` 16 个文案文件属排除项，已删除；应用内遥测保持删除。
  误随 fetch 拉入的本地 `v5.1.0` tag 已删（拉上游应带 `--no-tags`）。

### 冲突处理

| 文件 | 处理 |
| --- | --- |
| `app/package.json` / `tauri.conf.json` / `Cargo.toml` / `Cargo.lock` | 取上游 5.1.0，随后由 `bump-version.js` 统一抬到 5.1.1 |
| `mcp-server/Cargo.toml` / `Cargo.lock` / `mcpb/manifest.json`、`scripts/solomd` | 取上游 5.1.0，不做版本盖章 |
| `app/src/lib/pdf-export.ts`、`pdf-outline.test.ts` | 整取上游：上游用 `encodePdfOutlineString()` 实现 #563，fork 那套 `utf16BeHexString()` / `patchOutlineTitleEncoding()`（及 5 条测试）由等价实现取代；同时接入 #565–#567 的 PDF 链接与页码 |
| `app/src/lib/plain-blocks.ts` / `.test.ts` | 取上游：新增 YAML front-matter 单块、`isTableStartAt` 表格边界；fork 的 #559 原始 HTML 容器规则上游已有 |
| `app/src/main.ts` | 取上游 `mountApp()` 结构（#550 Android 首帧同步挂载），把 fork 的启动前语言包加载并入 iOS / Windows 的 1500ms race，避免首屏闪默认语言 |
| `app/src/App.vue` | 保留 fork 的 `androidInsetsCache` / `systemInsetPadding`（#479 重叠判定）与 `mobileHideStatusBar` watch，不取上游简化版 |
| `app/src/components/FileTree.vue` | 保留 fork 的 `@wheel="onTreeWheel"`（上游已删，函数仍在） |
| `app/src/composables/usePandocExport.ts` | 取 fork 版，剔除上游重新引入的 `track` 遥测导入 |
| `app/src/lib/docx-export.ts` | 保留 fork 的 `.ts` 后缀导入 |
| `app/src/lib/katex-standalone.ts` | 合成：fork 的相对路径 glob（Windows 下 `/node_modules/...` 会解析失败）+ 上游的 `typeof import.meta.glob` 守卫 |
| `app/src/lib/cm-live-render.ts` | 合成：fork 的 #395 注释 + 上游 `isStandaloneImageLine` 导入（否则 #561 图片块编译不过） |
| `CustomExportDialog.vue` | 取上游，补 `buildMergedBookMarkdown` 导入（非冲突区已在调用） |
| `Editor.vue` / `cm-live-blocks.ts` | 仅注释措辞差异，取上游 |
| `app/src/lib/markdown.ts` | 无冲突，保留三方自动合并：上游 #562 TOC 标记与带空格图片路径照收，fork 的 `sourceLine()` / `table_no_pipe_terminator` / `unwrapInlineHtmlBlocks` 等本地修复逐项核对仍在 |

### 验证

- `vue-tsc --noEmit` 0 错误；`node:test` **737 / 737**（基线 724，上游新增 13 条）；`vite build` 成功，
  入口 chunk **1,738.17 kB / gzip 530.02 kB**（与基线一致）；`cargo metadata --locked` 两处通过；`git diff --check` 干净。
- 上游 5.1.0 已占用版本号，按「不与上游重号」顺延为 **5.1.1**（同 5.0.20 → 5.0.21 的处理）。

---

## [5.0.23] — 2026-11-13

### 本地修复

| issue | 现象 | 处理 |
| --- | --- | --- |
| #556 / #557 | 打开「仅收件箱」或按扩展名筛选后，右键重命名 / 新建的输入框跳到侧栏最上方，而不是停在被点的那一行 | `editInTree` 不再因为筛选器存在就无条件退回树顶，只判断目标节点是否还存在、父目录是否已展开；新增 `editingFallbackTop` 作为「树里确实渲染不出编辑行」时的显式兜底；三处启动编辑合并为 `focusInlineEdit()`（等渲染完再聚焦、保留 `preventScroll`） |
| #559 | `<details>` 折叠块内部的空行被当成块边界，整段切成 7 个碎片块：渲染出空的 ▶、图表跑到框外、点开后整块变成源码 | `splitPlainMarkdownBlocks` 抽到 `lib/plain-blocks.ts` 并新增 raw HTML 容器分支（`findHtmlBlockEnd` 命中即整段一块，未闭合才落回原规则）；`activatePlainBlockFromClick` 忽略 summary 上的点击且不拦默认行为；CodeMirror 侧 `HtmlBlockWidget` 接管 summary 的 mousedown / click 自行翻转并 `scheduleRelayout()`，`ignoreEvent` 对其返回 true |
| #558 | 助手面板把回答当纯文本，`**加粗**`、`### 标题`、代码块原样露出符号 | 改走编辑器同一套管线：`renderMarkdown` → `sanitizeRenderedHtml` → `v-html`，结果按内容 LRU 缓存 40 条；点击统一委托，`.md-wikilink` 库里跳转、其余走 `openRenderedLink` |
| #560 | pandoc 导出（DOCX / ODT / LaTeX）里相对路径的图片整片消失，命令却返回成功、没有任何提示 | 新增 `lib/pandoc-resource-paths.ts`：笔记目录在前、库根在后，去重并跳过 SAF / `content://`；`pandoc.rs` 用 `std::env::join_paths` 拼 `--resource-path=`，空列表不加该参数 |
| #561 | Windows plain block 编辑器里，图片块点进去跳一次、退出来再跳一次，块高 297 ↔ 29 来回弹 | `isStandaloneImageLine()` 标记「整行只有一个图片引用」的块；这类块激活时在 textarea 下方继续显示图片，未激活时在图片上方画源码行，盒模型（padding / 字体 / 行高 / `white-space: pre`）与 textarea 逐项对齐 |

### 验证

- `vue-tsc --noEmit` 0 错误；`node:test` **724/724**（新增 13 条：#559 5 条、#560 5 条、#561 3 条）；`vite build` 成功；`cargo check` 通过。
- 逐项在真实 Tauri dev 窗口验证：
  - **#559**：plain 引擎 `open:false / h:29` → 点击 `open:true / h:282`（mermaid 出图、块未变 textarea）→ 再点回 29；CodeMirror 引擎 `h:48` → `h:224` → `48`，`sourceVisible` 全程 false；两套引擎点正文都仍正常揭示源码。
  - **#558**：用火山方舟 `doubao-seed-2-1-pro-260915` 实跑，回答渲染出 `h3×1 / ul×1 / strong×1 / pre×1`；末位篡改密钥后 401 全文 207 字符完整显示，窄容器下 `scrollWidth == clientWidth` 无溢出。
  - **#561**：图片块高度 297 → 301（单次极小差值），图片 `height` 恒为 256，不再是两次大跳。
  - **#556 / #557**：筛选器开启时编辑行停在目标行（实测 157px / 241px 缩进），不再回树顶。
- 按 issue 拆分提交：#556/#557、#558、#560、#561、本 CHANGELOG 与版本号各自独立。

---

## [5.0.22] — 2026-11-13

### 同步上游至 4b50586d（13 个提交）

- 合并提交 `Merge upstream/main (13 commits): v5.0.20–v5.0.21`，上游 tip `4b50586d`。
- **3 处冲突**，沿用 5.0.21 的处理原则（保留 fork 自有实现 + 补上游新增）：
  | 文件 | 处理 |
  | --- | --- |
  | `app/src/lib/markdown.ts` | 保留 fork 的 `.ts` 后缀导入，补上游 `renderMarkmapSvg` / `renderExcalidrawSvg`（Markmap / Excalidraw 代码块） |
  | `app/src/components/Editor.vue` | 取上游：删掉已不再使用的 `readText` 导入和重复的 `list-continuation` 导入；保留 fork 前置那条带 `ListContinuationOptions` 的导入 |
  | `app/src/App.vue` | 保留 fork 的 `androidInsetsCache` / `systemInsetPadding`（#479 重叠判定），补上游 `mobileHideStatusBar` 监听：隐藏状态栏时顶部 padding 归零 |
- 上游新增内容全量接入：Excalidraw / Markmap / TextPack / vimrc / 虚拟工作区别名（#205）、
  Pure Black OLED Soft 主题、遥测开关、导出与粘贴修复（#539–#547 等）、5.0.21 各语言发布说明。

### 本轮本地修复与优化

| 项 | 改动 |
| --- | --- |
| 文件树重命名窄侧栏顶格 | `startRename` / `startNewFile` / `startNewFolder` 改用 `focus({ preventScroll: true })`；编辑行 `position: sticky; left: 0` 保留缩进；去掉 `.ftree__body` / `.sb__scroll` 上的 `scrollbar-width/color`（它们会让 WebView2 关掉全站 `::-webkit-scrollbar` 规则，横向滚动条因此不可见） |
| #555 同步页签顺序 | `syncBranches` 把「笔记库管理」移到最前，Git 同步及其他同步动作随其后；默认选中项不变 |
| #551 拖选文本误关窗口 | 自定义导出弹窗与 `DsModal` 的 backdrop 关闭改为要求 `pointerdown` / `pointerup` / `click` 三者都落在背景上，避免从输入框拖到窗口外时合成 click 关窗 |
| #553 导出增强 | 导出成功 toast 增加「打开所在文件夹 / 打开输出目录」按钮（toast 支持多动作）；新增全局设置 `docxReferenceDoc`，Word 导出可套用自有 .docx 的字体、标题/正文样式、主题与页面尺寸页边距 |
| #554 导出源路径联动导航树 | `sourceFolderFor()` 读取 `treeSelection()`：选中文件夹取其路径，选中文件取其父目录；打开自定义导出窗口时自动填入，仍可手动浏览覆盖 |
| AI 改写密钥状态显示 | 「未设置密钥」徽章在窄面板被挤成一字一行：徽章改为 `flex: 0 0 auto` + `nowrap`；验证失败的报错是整段无空格的 JSON / URL，改为 `overflow-wrap: anywhere` 换行显示全文；状态行 `flex-wrap` 让报错在窄栏另起一行 |

### 验证

- `vue-tsc --noEmit` 0 错误；`node:test` **711/711**（新增 6 条：#554 3 条、#553 DOCX 模板 3 条）；`vite build` 成功；`cargo check`（`app/src-tauri`、`mcp-server`）通过。
- 按 issue 拆分提交：上游合并 1 个 + 本地修复 6 个 + CHANGELOG / 版本号各 1 个。

---

## [5.0.21] — 2026-11-12

### 同步上游 v5.0.19 – v5.0.20（1ea2d4e8，7 个提交）

- **合并**：4 处冲突，合并提交 `cff5c73e`。起点为 5.0.20（`ad51c64d`）；上游这次自己也发到 5.0.20，因此版本号顺延到 **5.0.21**（同号会与上游 release 撞名）。
- **上游新功能全量接入**：笔记模板系统（`TemplatePickerDialog` + `note-templates.ts`，内置 5 套模板、可读工作区 `templates/`、支持 `{{date}}` / `{{time}}` / `{{title}}` 变量）、自定义与批量导出（`CustomExportDialog` + `useExport` 扩展：整目录保留子目录结构导出 PDF/HTML/DOCX/PNG、记住输出目录、一键打开输出文件夹）、Vault 管理与同步作用域守卫（#531，只对已登记 Vault 自动同步）、Mermaid / PlantUML 源码手动折叠与零跳动标记（#530 / #536）、Windows 实时编辑行号（#532）、表格行高统一（#533）、自定义 CSS 选择器默认指向主题目录（#534）、代码块光标与首行渲染修复（#537）、大纲全部展开 / 折叠（#124）、markdown-it 定义列表（Pandoc / PHP Markdown Extra 风格 `<dl>`）、文件树多选与全库标签重命名、Git 空闲防抖自动提交。

### 关键冲突处理

| 文件 | 处理 |
| --- | --- |
| `app/src/lib/markdown.ts` | 两条 block rule 在同一个锚点相撞，**两条都保留**：本地 #500 `table_no_pipe_terminator`（管道表在首个不含 `\|` 的行终止）在前，上游 `deflist` 在后。上游仍未修表格吞段落的问题 |
| `app/src/components/Editor.vue` | 取上游：表格块范围识别换成 `isTableStartAt` + 分隔行判定，能跨 `\|` 段落继续、遇到新表头即停。本地那份是同一段循环的旧窄版本 |
| `app/src/components/Toolbar.vue` | 合成：上游 `v-if="!settings.hideMenuBar"` + 本地 `ref="menubarEl"`（标题测量要用）。另把 `measureTitlebarTitle()` 里 `if (!menu) return` 改成隐藏时按左边缘算 —— 否则一开隐藏菜单栏，标题测量每次都直接退出 |
| `app/src/App.vue` | 保留本地 `androidInsetsCache` + `systemInsetPadding` 视口重叠判定（#479 的本地方案），补上游的一点：旋转会改变状态栏/导航栏自身高度，`orientationchange` 后延迟 150 ms 重新原生读取 insets 再套用 |

### 合并后的契约核对（本轮新增的自动检查）

| 检查 | 结果 |
| --- | --- |
| `Settings` 接口字段 vs `defaults()` 字段 | 218 = 218，无缺项 |
| 前端 `invoke()` 命令 vs `generate_handler!` | 207 条全部已注册，无遗漏 |
| 15 个语言的 i18n 键 | 全部以 `I18n = typeof en` 约束，`vue-tsc` 0 错误即键齐平 |

### 验证

- `vue-tsc --noEmit` 0 错误；`node:test` **689/689**（上游带来 8 条新用例）；`vite build` 成功；`cargo check`（`app/src-tauri`、`mcp-server`）均通过。

### 已知小遗留（未在本版改）

- `settings.formatBar`（本地开关）与上游 `showFormattingBar` 仍是两个字段，`defaults()` 分别是 `false` / `true`，`App.vue` 用 `formatBar || showFormattingBar` 判断，新装用户勾选框显示"关"但工具条实际显示。5.0.20 起就是这个状态，属既有问题，留待单独处理。

## [5.0.20] — 2026-11-11

### 同步上游 v5.0.15 – v5.0.18（9c6986db，20 个提交）

- **合并**：46 处冲突，合并提交 `2d236c38`。起点为 5.0.19（`f1a3d1a6`），把上游 v5.0.15 / v5.0.16 / v5.0.17 / v5.0.18 四个版本一次性拉齐。
- **过程说明**：本次合并最初从 11-05 的旧检出（`8d3c3dc8`）起手，等于把 11-07 的 12 个本地提交甩在外面。已重置到 5.0.19 重做，旧解保留在分支 `wip/merge-upstream-5.0.18-stale`。
- **上游新功能全量接入**：行内单元格编辑（#500/#382/#526，抽取为共享的 `bindDomTableCellEditor`）、图片精细缩放（#499）、高亮自定义色与当前行颜色（#327/#358/#384）、原生 PDF 书签（#515）、Mermaid 实时预览与模板（#372/#497）、富 HTML 粘贴（#308）、上标/下标（#284）、Lucius 主题、独立标签栏一行（#519）、平板菜单收起（#518）、跨视图撤销（#512）、AI 模型选择（#299）、列表 Tab 缩进（#110/#159）、Google Drive 与 Cloudflare R2 直连同步、菜单返回键。

### 关键冲突处理

| 文件 | 处理 |
| --- | --- |
| `app/src/lib/cm-live-blocks.ts` | 取上游。本地这份行内单元格编辑器就是上游旧实现的副本，上游已抽成共享函数，并补上行尾 Tab 追加行、方向键跨行 |
| `TableEditor.vue` | 保持删除：本地用浮动的 `TableToolbar` 代替网格弹窗，因此 `openTableAtCursor` 不再导出、`editor.tableEditor` 命令不下沉 |
| `InsertTableDialog.vue` | 取上游（8×8 悬停网格 + 行×列输入 + 初始对齐）；`onInsertTableConfirm` 改收 `(rows, cols, align)` 并走 `buildInsertTableSnippet` |
| `FormatBar.vue` | 上游的高亮色板 / Mermaid 模板 / `flex-wrap` 布局与本地「列表续行 / 自动编号」两个开关并存 |
| `list-continuation.ts` | 取上游实现（覆盖引用块惰性续行、fence 与标题/分隔线排除），本地两条 #521 用例仍全绿 |
| `App.vue` / `Toolbar.vue` | 平板遮罩继续用本地 `toolbar-floating-state`，同时接上游的菜单 history 返回；不引入 `TelemetryBanner`（本仓库无遥测） |
| `stores/settings.ts` | `formatBar` 与上游 `showFormattingBar` 合成一个开关，去掉重复的 `toggleFormatBar` |
| `i18n` ×15 | 保留本地 `tableToolbar.align*/more`，补上游新增的 `tableEditor` 段落 |

### 验证

- `vue-tsc --noEmit` 0 错误；`node:test` **681/681**；`vite build` 成功；`cargo check`（`app/src-tauri`、`mcp-server`）均通过。

## [5.0.19] — 2026-11-07

### 同步上游 v5.0.14（a311fb55，6 个提交）

- **合并**：23 处冲突，20 处取 ours（保留本地修复），3 处取上游（`mcp-server/Cargo.toml`、`mcp-server/Cargo.lock`、`mcpb/manifest.json`）；`web/` 全量取上游（35 个文件，含 6 个新增）；MCP 服务保持与上游同步，不再列入排除项。合并提交 `a94ffbcf`。
- **补回被 ours 覆盖的 3 处契约**：
  - **命令注册**：`cloud_vault_detect_local_dirs`、`cloud_api_build_quick_auth_url` 与 5 个 `sync_*_version*` 函数在 `webdav_sync.rs` 里已存在但从未注册，前端 `invoke()` 运行时会失败，crate 报 16 条 `never used`。`lib.rs` 与 `runner.rs`（辅助窗口的独立 invoke handler）各补 7 条，警告清零。
  - **设置字段**：`cloudVaultEncrypted/AutoSubdir/CategorizeFiles`、`cloudApiSyncMode/Encrypted/AutoSubdir/CategorizeFiles`、`syncMaxVersions`(20)、`autoSnapshotOnSave`(true) 补进 `Settings` 接口与 `defaults()`，否则 `vue-tsc` 直接报错。
  - **i18n**：15 个语言各出现两个 `tableToolbar` 块（ours + 上游），重复键破坏类型推导；保留第一个、删除第二个。
  - 上游的 `TabBar.vue`「在新窗口打开」菜单项与 `cm-live-blocks.ts` 的 `dedentTableSource()` 已在合并提交内补回。
- **`markdown.ts` 主体保留 ours**：本地渲染器带上游没有的修复（`sourceLine()` 规范化行→源行映射、#T09-4 未闭合 `<details>` 的锚点挂载、`file:` 链接放行、#493 `no-referrer`）。上游对该文件的**整体**重写没有叠加，但其中三处表格修复已定向回移（见下一节），因此只保留上游 `cm-live-blocks.test.ts` 的 2 条差异用例不接（#504 单元格点击偏移、outer-pipeless 表的 live block 渲染 —— 属上游 `cm-live-blocks.ts` 的独立特性，未回移）。
- **验证**：`cargo check` 通过（无代码警告，仅增量编译锁文件提示）、`vue-tsc --noEmit` 0 错误、`vite build` 成功、`pnpm test` **655/655**。

### 表格：回移上游三处解析修复（#500 T08-9 / T09-4、引用块内表格）

- **① 引用块内的表格**：`> | 列A | 列B | 列C |` 下一行 `> | :--- | ---: |` 列数不一致时，原逻辑的修复器把 `>` 当成单元格内容，列数算错 → 整块退化成段落。现在 `tableRowCells()` 先剥掉前导 `>`，fence 探测与重写出的分隔行都保留 `>` 前缀（`/^\s*(?:>\s*)*/`），表格留在引用块内且列数正确。
- **② 表格后紧跟的无竖线段落**：markdown-it 会一路吃到空行为止，于是紧贴表格的普通文字被塞进 `<tbody>` 变成一个宽单元格。新增块级规则 `table_no_pipe_terminator`（注册在 `table` 之前，仅 silent 探测、不产 token）：父级是 table 且该行不含 `|` 时终止表格，文字照常成为 `<p>`。
- **③ `<details>` 里的表格**：`<summary>` 后不留空行时，整个折叠块被当成 CommonMark Type-6 原始 HTML，表格保持字面文本。`unwrapInlineHtmlBlocks()` 现在给 `<details>` 内的表格前后补空行（仅当确实紧跟 `|` 表格行），折叠区内表格正常渲染且仍留在 `<details>` 内。
- **测试**：三条上游用例（`#500 T08-9`、`#500 T09-4`、`#500 引用块`）已原样回移进 `markdown-tables.test.ts`；全量 **655/655**。

### 文件 → 快速记录：白框、一片空白、整个界面卡死

- **现象**：菜单「文件 → 快速记录」打开的窗口是纯白空框，且主界面同时失去响应；同一个窗口用全局热键（`Ctrl+Alt+Shift+M`）打开却完全正常。
- **原因**：`quick_capture_open` 是**同步** `#[tauri::command]`，Tauri 在主线程执行它；`WebviewWindowBuilder::build()` 会在主线程上阻塞等待 `CreateWindow` 消息被处理 —— 自己等自己。事件循环回不来，新 webview 来不及导航（白屏），其它窗口也一起冻住。热键路径没事，是因为快捷键插件的回调跑在自己的线程上。
- **修复**（`quick_capture.rs`）：命令改为 `async`，函数体丢进 `tauri::async_runtime::spawn_blocking`，与 Tauri 内置 `create_webview_window`（前端 `new WebviewWindow()` 走的就是它，所以别的「打开子窗口」菜单项都正常）同一种形状；窗口代码抽成 `quick_capture_open_inner`，热键回调直接调用，不绕 IPC、也不依赖主窗口的 JS 事件循环。
- **没有**采用预创建 / 隐藏窗口池：窗口依旧按需一次性 `build()`。
- **验证**：`cargo check` 通过；菜单路径实测可正常打开并输入，主界面不再冻结；热键路径回归正常。

### #522：图形多的笔记打开卡死，重新打开又跳到文末

- **现象**：含几十个 Mermaid 图的笔记打开时界面长时间无响应；压掉卡顿后，重新打开该笔记会**自动滚到页面最末尾**，记不住上次位置。
- **原因**：① 装饰构建器覆盖整篇文档（state field 没有视口概念），每遇到一个 fence 就启动一次渲染，50 个图 = 50 次并发、每次完成又触发一次全文档装饰重建；② 滚动恢复落在「占位 DOM」上，高度被 clamp 到占位高度（实测 1863px，真实位置 8000px）并**写回**记忆，于是下次打开只剩这个假位置。
- **修复**：
  - `mermaid-lazy.ts` 统一持有**全页串行队列** + `theme+source` LRU 缓存（200 条）：`renderMermaidCached()` 每个任务之间让出主线程，`front: true` 让刚滚入视口的图插队；live 块 / 纯文本视图 / 预览 / 打印 / HTML 导出 / 图形导出 / PDF 与图片导出全部走同一条队列，不再争用 mermaid 的共享解析状态，相同图形只渲染一次。
  - `cm-live-blocks.ts`：装饰构建阶段不再发起渲染，改为在 `MermaidWidget.toDOM()` 里按需渲染 —— CodeMirror 只对真正挂载的块调用它，**视口天然成为闸门**；渲染完成合并成一次 relayout（原来每张图各派发一次 `solomd:cm-relayout`）。
  - `Preview.vue`：渲染未静默前不写回 `previewScrollMemory`（`canPersistScrollMemory`），占位高度不会再被当成真实位置；队列排空且静默 120ms 后恢复记忆位置，期间用户滚动/点击则放弃恢复。
  - `Editor.vue`：`restoreCodeMirrorScroll` 的固定 760ms 窗口改为「每次 relayout 重新断言 + 静默 300ms 后停止」，另加 4s 硬上限，监听器不会比标签页活得更久。
- **新增测试**：`app/src/lib/mermaid-lazy.test.ts` 6 条（队列串行与 FIFO、视口优先通道、任务间让出、单个任务抛错不阻塞队列、`yieldToMain` 落在宏任务、缓存键）。
- **验证**：`vue-tsc --noEmit` 0 错误、`vite build` 成功、`pnpm test` 652/652；headless Edge 实测占位期不再写回（OLD=1863 → NEW=8000），重新打开定位到上次位置。

---

## [5.0.18] — 2026-11-05

### Android 平板浮层：「更多」菜单关不掉（点外部 / 点按钮 / 返回键）

- **现象**：视口落在 601–1023 CSS px 且 `pointer: coarse`（平板浮层布局）时，展开顶部「更多」菜单后，点外部会穿透到编辑器，再点「更多」按钮或按系统返回键都关不掉。
- **原因**（三条叠加）：
  1. `popstate` 只在手机窄屏分支派发 `solomd:close-menus`，平板上 `isNarrow === false`，返回键永远不通知 Toolbar。
  2. 平板遮罩的 `v-if` 只认 `settings.showFileTree` —— 文件树收起时屏幕上没有任何承载面；且 `@click` 只调 `toggleFileTree()`，不通知菜单关闭。
  3. `.workspace__scrim` 的 `z-index: 35` 高于 `.toolbar` 的 `20`，遮罩盖住了「更多」/「导出」按钮本身：第一次点击被遮罩吞掉（只收文件树），表现成「点按钮不关闭」。
- **修复**：
  - `App.vue`：`popstate` 无条件派发 `solomd:close-menus`（手机分支照旧）；新增 `toolbarFloatingOpen`，由 Toolbar 的 `solomd:toolbar-floating-state` 事件同步；平板遮罩改为 `showFileTree || toolbarFloatingOpen`，点击时统一关菜单 + 收文件树；新增 `.workspace__scrim--tablet { z-index: 19 }`，遮罩盖内容但不盖工具栏（手机遮罩仍是 35）。
  - `Toolbar.vue`：`anyToolbarFloating` 与 `closeAllDropdowns()` 覆盖同一组浮层（export / more / menubar / pomodoro），`watch(..., { flush: 'post' })` 广播开合状态；`isTitlebar` 守卫避免 Windows 双 Toolbar 互相覆盖。
- **没有加**全局 `pointerdown` 兜底：在 `pointerdown` 阶段移除遮罩会让后续 `click` 落到编辑器，反而制造点击穿透；遮罩本身就是可靠的 `click` 承载面。
- **验证**：`vue-tsc --noEmit` 通过、`pnpm test` 645/645；Playwright + `?forceTabletOverlay`（667×1000 触摸视口）在文件树展开 / 收起两态下，点外部、点按钮、返回键均能关闭菜单且 `editorHits=0`；桌面 1440×900 回归无遮罩、菜单开关正常。

### HTML 块滚动同步锚点：`<details>` 折叠内容跳出容器 + 行号偏移（#T09-4）

- **现象**：`preprocessMarkdown()` 在原生 HTML 块前后插空行后，`<details>` 与 `</details>` 被拆成两个 HTML 块；#203 给块包的 `<div data-source-line>` 会让浏览器在 `</div>` 处隐式闭合未关闭的 `<details>`，折叠容器内的 Markdown 表格被挤出折叠区。同时插入的空行让其后所有滚动同步锚点 `data-source-line` 偏移 +2。
- **修复**（`lib/markdown.ts`）：
  - 新增 `buildSourceLineMap()`：渲染前建立「规范化行 → 源行」映射，`source_line_map` / TOC / 数学块 / 任务列表 / HTML 块全部经 `sourceLine()` 解析为用户真实源行号；仅在预处理只净增空行时启用，行结构变化则回退原 token map。
  - 新增 `rawHtmlNeedsTransparentAnchor()`（标签栈判定块内是否留有未闭合容器 / 孤立闭合标签）：命中时不包 `<div>`，改由 `anchorRawHtml()` 把锚点直接挂到块自身第一个开标签上，保留原始 DOM 结构，折叠恢复生效；完整闭合的容器仍走 #203 的 `<div>` 包裹。
- **验证**：新增 `markdown-html-block.test.ts` 5 条断言（表格位于 `<details>` 内、行号不偏移、闭合容器仍保留锚点、原生 HTML 表格折叠、普通文档行号不变），全套 645/645 通过。

---

### 修复上游 #521：列表懒延续行回车误编辑

修复上游 [#521](https://github.com/zhitongblog/solomd/issues/521)：**CodeMirror 引擎（WebView2 ≥ 154 的默认）下，无序列表项的懒延续段落行回车会误编辑**。textarea 引擎不受影响，两引擎行为现已一致。

### 1. 症状

测试样本：`- 无序列表` 下一行跟无缩进的普通文字（列表项的懒延续行），且列表是松散的（项与项之间隔空行）：

- 行文字**多于** marker 宽度（`- ` 为 2）时回车 → **多插一个空行**（一次回车得到两个换行）；
- 行文字**不多于** marker 宽度（如 `注意` 两字）时回车 → **整行被删除**。

### 2. 根因

`@codemirror/lang-markdown` 的 `insertNewlineContinueMarkup`：它假设行首 marker 之外的内容是列表项内容，对**没有 marker 的懒延续行**（如 `- 无序列表` 正下方的 `注意：…`）判断失真：

- `line.text.slice(inner.to)` 把行首与 marker 等宽的正文当作 marker 吃掉——剩余为空即误判「空列表项」，走「删除一级 markup」分支，删掉整行；
- 列表是 loose（`nonTightList`）时，普通换行前再补一个 `blankLine + "\n"`，段落内断行被插入多余空行。

### 3. 修复

- `lib/list-continuation.ts`：新增 `isLazyListContinuationLine(text, selStart, selEnd)`——当前行是列表项下方**非 marker、无缩进**的延续行（`enclosingListContentIndent` 命中且缩进不足内容列）时为真；空行、引用行、fence 内、marker 行均不命中。
- `Editor.vue` `markdownEnterCommand`：`computeListContinuation` 放行后、落到 CodeMirror 之前，若命中该判定则接管为**纯换行**（与 textarea 引擎的原生行为一致），阻断 `insertNewlineContinueMarkup` 的误编辑。

### 4. 验证

- `list-continuation.test.ts` 新增 12 条断言（懒延续行正/反例、有序列表、tight 列表、空行、引用、fence），`pnpm test` 645/645；`vue-tsc --noEmit` 通过。
- Playwright 驱动 dev build（`?forceCodeMirror`，Windows Chrome）按 issue 步骤实测：冒号位置回车 → `注意` / `：这个…` 干净断行（原多一空行）；`注意` 后回车 → 行保留、正常换行（原整行被删）；列表项行（`- 无序列表` 中间回车）仍正确续写 `- `，marker 行为无回归。

---

## [5.0.17] — 2026-11-03

同步上游 `v5.0.13`（12 个提交），并修复 iOS 端「设为默认 Markdown 编辑器」调用未注册命令的报错。

### 1. 吸收的上游修复

| 功能 | 内容 | 落点 |
|---|---|---|
| 预览/阅读模式保留撤销栈 | 切换时编辑器实例常驻，`Ctrl+Z` 可撤销；当前行相对视口偏移保持一致；切回恢复滚动位置与焦点（#512 #487 #516） | `Editor.vue`、`PaneContent.vue` |
| 引用块内列表格式化 | 引用块内有序/无序/任务列表标记统一置于 `> ` 之后且可还原；无序列表整组切换；快捷键插入代码块光标落正文（#513） | `md-format.ts`、`Editor.vue` |
| 多级有序列表层级对齐 | 修复 `1.当…` 这类中文前无空格的列表项吞并同级项，导致外层 `3.` 被误判为内层 `2.4` | `list-continuation.ts`、`list-renumber.ts`、`markdown.ts` |
| 复制去转义反斜杠 | 复制为纯文本或 Word 时去除非代码块内的 `\#`、`\*`、`1\.` 等转义 | `useExport.ts`、`md-format.ts` |
| 默认导出目录 | 设置 › 导出新增「默认导出目录」，留空跟随当前笔记目录（#503） | `SettingsPanel.vue`、`export-paths.ts` |
| 桌面端 WebDAV 修复 | 测试连接不再报 `webdav_test_connection not found`（#510） | `webdav_sync.rs`、`runner.rs` |
| Codeberg 同步 | Git 同步平台新增 Codeberg（#478） | `GithubSyncSettings.vue` |
| 文件树横向滚动 | 未开启换行时可通过底部横条查看超长节点名（#495） | `FileTree.vue` |
| 小标题字号下限 | 预览/阅读与编辑器中五、六级标题字号不小于正文 `1em`（#490） | `Preview.vue` |

### 2. 冲突处理（23 个文件）

| 类别 | 文件 | 处理 |
|---|---|---|
| 代码 | `list-continuation.ts` | 保留本地多级编号正则，吸收上游 `NO_SPACE_CJK_ORDERED` 分支 |
| 代码 | `lib.rs` | 同时保留 `cancel_update_download` 与上游 `convert_file_to_markdown` |
| 代码 | `FileTree.vue` | 采用上游 #495 实现（`.ftree__list` 的 `width: max-content`），去掉本地重复规则 |
| 代码 | `usePandocExport.ts` | 保留 `exportDefaultPath`，去掉上游 `track` 遥测 import |
| 版本/锁 | `Cargo.toml`、`Cargo.lock`、`tauri.conf.json`、`package.json` | 保留本地版本线，递增至 5.0.17 |
| 推广/官网 | `README*.md`、`web/**`（thanks、sponsors、whats-new、supporters、docs） | 保留本地，不引入上游致谢墙与赞助者推广 |
| MCP | `mcp-server/*` | 不再排除，跟随主版本同步至 5.0.17；保留本地 `[lints.rust] linker_messages` 静默 |

### 3. 本地修复

- **#499 图片可精确设置宽高**：图片右键菜单在 25% / 50% / 75% / 100% 预设之外新增「宽 × 高」像素输入框。可只填宽度（高度等比）、只填高度（宽度等比）或同时填写；尺寸语法新增高度形式 `![alt|x250](url)`，Markdown 与 HTML `<img>` 两种写法都支持，预览、实时模式与导出共用同一套解析。
- **iOS / Android 端「设为默认 Markdown 编辑器」报 `Command set_as_default_markdown_editor not found`**：该命令只在桌面 runner（`src-tauri/src/runner.rs`）注册，移动端二进制没有。双保险修复：① 设置面板在移动端隐藏「文件关联」区块（`v-if="!isPhoneOrTablet"`），不再给出必定失败的入口；② `lib.rs` 的移动端 handler 补注册该命令，非桌面平台返回 `failedUnsupported`，任何残留调用路径都不会再抛「命令不存在」。
- **更新路径按平台分流**：桌面端「检查更新」打开更新中心弹窗，可切换 fork / 官方源；移动端不走该弹窗（`openUpdateCenter()` 在移动端直接返回，不弹选源、不做应用内下载）。Android 保留「检查更新」按钮，只查官方源，有更新时打开官方下载页；iOS 按 App Store 规则隐藏检查入口，启动自动检查仅在桌面执行。
- **移动端判断修正**：「在新窗口打开文件」统一为 `!isPhoneOrTablet`（移动端均无第二窗口）；「自动检查更新」保持 `!isIOS()`，且开关只在桌面显示——避免把 Android 的合法更新入口一并隐藏。

### 4. 表格浮动工具条（#500），移除网格编辑弹窗

- **表格改成在正文里改**：光标落在表格内时，表格上方浮出一条工具条，直接对文档做结构性修改——插入行（上/下）、删除行、插入列（左/右）、删除列、左/中/右对齐；`⋯` 菜单内收着上移/下移行、左移/右移列。每次点击是一次可撤销的编辑，不再有「应用 / 取消」和一份脱离正文的副本。
- **入口与图标一并删除**：删掉 `components/TableEditor.vue` 与 `lib/table-editor-bus.ts`，同步移除段落菜单的「编辑当前表格」、命令面板 `Edit Table…`、格式栏「可视化编辑…」、快捷键 `⌘⌥T`，以及 `App.vue` 里表格会话对关窗/关标签的拦截分支。「插入表格」对话框与网格拖选保留——那是插入路径，不是编辑路径。
- **两种编辑器同一套逻辑**：与选区浮条同构，`Editor.vue` 只提供 `read`（哪张表、哪个单元格）与 `rect`（它在屏幕上的位置）两个读取器，工具条本身不含表格逻辑。Windows 默认的 textarea 编辑器与 CodeMirror 都有这套工具条，不存在「只在其中一个引擎里生效」的问题。
- **落点与判定**：整表按列宽重新序列化写回，光标落回同一单元格（新增行则落在新行），避免替换矩形后光标被映射到表尾；代码围栏内的竖线文本不会被误判为表格；表头行的「删除行 / 上移 / 下移」按钮置灰（无法确定删哪一行）。
- **i18n**：`tableEditor` 段收敛为 `tableToolbar`，只留工具条用到的 15 个键（14 种语言同步）。
- **图标最终版：照 Excel 行列菜单重绘（彩色）**：上一版矢量图标虽方向可辨，但仍是黑白 2×2 表格 + 加号，与用户给的参考截图不一致。现按截图的 30×30 像素网格重建：3×3 表格，**中间行/列**用蓝色高亮带（浅色=浅蓝填充+深蓝边，暗色=深蓝填充+浅蓝边），实心箭头从蓝带穿出表格外框指向新增方向；删除行列改为「断开的括号 + 蓝色行列箭头 + 细线条红色 `×`」，红叉不再用填充星形。颜色走 `--tbl-ic-*` 调色板，浅色/深色两套独立取值（含 nord / solarized-dark / monokai / dracula）；对齐与移动图标保持 `currentColor` 单色，避免与这六个抢视觉。几何数据全部在 `lib/table-toolbar-icons.ts`，组件按 path 的 `tone` 分槽上色。

### 5. 更新弹窗：历史版本默认折叠

- 打开「检查更新」时只展示本次更新：标题、分组后的更新说明、下载按钮。版本历史默认收起，点标题行的「版本历史」才展开。
- 组件首次打开后会常驻，折叠状态原本会被带到下一次；现在每次打开都重置为收起，避免上次展开的样子被记住。

### 6. 桌面端「取消下载」失效（编译告警挖出的真 bug）

- **告警**：`warning: function cancel_update_download is never used --> src\commands.rs:2121`
- **根因**：`runner.rs` 用 `#[path = "commands.rs"] mod commands;` 把同一份源码编进 bin，而桌面 handler 只注册了 `download_and_install_update`，漏了 `cancel_update_download` —— 它此前只在 `lib.rs` 的移动端 handler 里出现过（`git log -S` 确认历史上从未注册进 runner.rs）。所以这个告警本身就是「桌面端根本没有这条命令」的证据。
- **实际后果**：更新中心点「取消」→ `invoke` 报 `Command not found` → 前端 `try/catch` 吞掉异常，只把自己这边的 `downloading/percent` 复位；Rust 侧的下载线程继续跑，下完还会照样拉起安装包。用户以为取消了，实际没取消。
- **修复**：`runner.rs` 的 `generate_handler!` 里补 `commands::cancel_update_download`，紧跟在 `download_and_install_update` 之后。
- **另一条告警** `constant TIP_PRODUCT_IDS is never used` 属于良性：该常量只在 `#[cfg(macos | ios)]` 的 Apple 后端与 `#[cfg(android)]` 的 Google Play 后端里被读取，桌面构建两个后端都编不进来；因为 `iap.rs` 在 bin 里是私有模块，`pub` 常量才被判成死代码。加 `#[cfg_attr(not(any(macos, ios, android)), allow(dead_code))]` 精确消警，不掩盖其他平台的真实未使用。
- **验证**：`cargo check`（bin + lib）EXIT 0，`never used` 告警消失。

### 7. 页内单元格直接编辑（#500 最后一项）

- **点击单元格即可就地编辑**：Live 模式下表格渲染成真正的表格，点任意格（含表头）直接在格子里出现光标并输入，Enter 提交并留在原格，Tab / Shift+Tab 提交后跳到下一格 / 上一格，Esc 放弃，点到表格外面自动提交。
- **不做 HTML→Markdown 反向转换**：cell 拿到焦点时把「格式化后的 HTML」换成该格的 **Markdown 源码**（`**bold**`、`[链接](url)`、`\|` 原样可见），提交时把这行源码写回表格模型再序列化。这样加粗、链接、行内代码、转义竖线都不会在往返中丢失或被拍平。
- **每次提交一个事务**：输入期间只改 DOM，不产生 document 事务、不重建 widget（否则光标会在每次按键后消失）；提交时才发一次 `changes`，因此「一次编辑 = 一步撤销」。
- **表格始终是表格**：编辑器里的 selection 从不进表格源码行，所以整个编辑过程 widget 都不会塌回源码。
- **落点与保留**：提交会整表重新序列化（列宽对齐），落点按 `row/col` 在新 widget 里恢复——旧 DOM 已被替换，靠模块级 `pendingCellFocus` 交接；表格若嵌在列表项里带缩进，写回时按公共缩进原样补回，不会被顶到行首。
- **不做的**：引号表格（`> | a |`）与源码围栏内的管道文本不进就地编辑（`parseTable` 解析不到就回落到原来的「点一下跳回源码行」）；只读面板同理。
- 新增 `lib/table-cell-edit.ts`（纯逻辑，10 例单测）+ `TableWidget` 内的 cell editor。

### 8. MSI「Launch SoloMD」勾了不启动

- **现象**：安装向导最后一页「Launch SoloMD」默认勾选，点 Finish 后应用不启动，也没有任何报错。
- **根因**（读 MSI 的 `ControlEvent` / `CustomAction` 表确认，不是猜）：Tauri 官方 WiX 模板把启动条件写成 `WIXUI_EXITDIALOGOPTIONALCHECKBOX = 1 and NOT Installed`。`Installed` 是「这个 ProductCode 已装过」——重跑同一个 MSI（修复/覆盖安装）时为真，于是勾选框照常显示、照常默认勾选，DoAction 却被静默跳过。首次安装能启动、重复安装不启动，正是这个条件造成的。
- **修复**：改用自定义 WiX 模板 `app/src-tauri/wix/main.wxs`（`bundle.wix.template` 指向它），条件改为 `WIXUI_EXITDIALOGOPTIONALCHECKBOX = 1 and NOT REMOVE`，并显式 `Order="1"`（WixUI 的 EndDialog 是 999，确保先启动再关窗）。
  - `NOT Installed` → `NOT REMOVE`：安装 / 修复 / 升级都启动，卸载不启动（卸载成功也会走同一个 ExitDialog，删完再拉起没有意义）。
  - 模板取自本机 tauri-cli 2.12.1 二进制里内嵌的那一份（与 bundler 版本严格一致），只改这一行加注释，其余原样保留。
  - 验证：重新打包后读新 MSI 的 `ControlEvent` 表，条件已是 `WIXUI_EXITDIALOGOPTIONALCHECKBOX = 1 and NOT REMOVE`，`Ordering=1`（EndDialog 为 999）。

### 9. #517 窗口尺寸/位置记不住

- **根因**：`clamp_window_to_monitor`（启动时把窗口拉回屏幕内）用的是 `monitor.size()` —— **整个屏幕，含任务栏**。于是「底部压在任务栏下面」被判为合法，窗口被接受并按这个几何继续保存；用户看到的正是「记不住大小、底部超出任务栏」。另外，只要位置越界（哪怕只是边框宽度的几像素），原逻辑就会**改尺寸 + 居中**，把用户摆好的布局整个重置。
- **修复**（`runner.rs`）：
  - 改用 `monitor.work_area()`（Windows 上是 `GetMonitorInfoW` 的 `rcWork`，已扣掉任务栏与 Dock）作为上界与越界判据。
  - **尺寸合法、只是位置越界时只平移**，不再居中、不再改尺寸；只有尺寸确实超出工作区才缩小并居中。
  - 越界判定加 8px 容差：插件保存的是 `inner_size`，而 `outer_size` 含被裁掉的调整边框，没有容差的话贴边窗口每次启动都会被往内推几个像素。
  - 顺带去掉 macOS 的 40px 手工预留 —— `work_area` 已经排除了菜单栏，再减一次会把窗口无端缩小。

### 10. #515 导出 PDF 默认带目录

- **现象**：导出的 PDF 没有按标题生成目录，用户要手动在设置里找开关。
- **原因**：目录功能（`[TOC]` → `<nav class="md-toc">`，含页码）早就实现了，但 `pdfDefaults.toc` 默认是 `false`，等于默认关闭。
- **修复**：默认改为开启，并加一次性迁移 `pdfTocDefaultOnMigrated` —— 老配置里的 `false` 是「当年的默认值」而不是用户的选择，升级后统一打开一次；真的不想要可以在「设置 → PDF」关掉，之后不再被改回。
- 自定义样式（含标题编号）在导出时本就保留：打印覆盖层会注入当前自定义 CSS（`buildExportCustomCss` 把 `:root/html/body` 规则镜像到打印容器，#439），标题自动编号也走同一条渲染管线。这一点在 CHANGELOG 里说明，避免被误认为新功能。
- 单文档可用 front matter `pdf: toc: false` 单独关掉。

---

## [5.0.16] — 2026-11-03

修 5.0.15 的一个 P1：点「检查更新」直接提示「无法连接更新源，请检查网络后重试」。

### 根因

`api.github.com` 未认证请求限流 **60 次/小时/IP**，而更新中心每次打开都拉一次 releases 列表，
没有任何缓存或退路：

| 环节 | 事实 |
|---|---|
| 出错接口 | `GET https://api.github.com/repos/chenghaitao/solomd/releases?per_page=12` |
| 实际返回 | `HTTP 403 {"message":"API rate limit exceeded for …"}` |
| 为什么必然触发 | 每打开一次对话框消耗 1 次；同一出口 IP 下（家庭/公司 NAT）多个客户端共享这 60 次；点「重试」再消耗一次 |
| 为什么没有兜底 | 5.0.15 的 fork 渠道只写了 GitHub API 一条路，没有镜像、没有 Atom、没有缓存 |
| 为什么上游渠道不受影响 | 官方渠道原本就有 `solomd.app/api/stats` 代理 + Gitee 镜像 |

不是网络问题，也不是 CSP —— `tauri.conf.json` 没有 CSP 限制，同时刻 `curl` 访问同一接口也是 403。

### 修复

| 层 | 改动 |
|---|---|
| 数据源 | `fetchChannelReleases` 改为三级链：GitHub API → **`github.com/{repo}/releases.atom`** → Gitee（仅官方渠道）。Atom 由 github.com 主站提供，**没有 API 配额**，同样带 tag / 发布日期 / 下载链接 / 正文 |
| 解析 | 新增 `parseReleasesAtom()`：用正则解析（不依赖 `DOMParser`，node:test 可直接覆盖），正文按 HTML 转义还原后再剥标签成纯文本 |
| 缓存 | 成功结果按渠道缓存 **10 分钟**，连开两次对话框只花一次配额；`clearChannelCache()` 供重试用 |
| 超时 | 两处 fetch 都加 `AbortSignal.timeout(12000)` —— 之前网络卡住会一直停在「正在检查」，永远等不到失败 |
| 交互 | 失败文案后面加「重试」链接：先清缓存再请求，避免重试拿到刚缓存的空结果 |

### 验证

- `node:test`：**607 passed / 0 failed**（渠道用例从 6 增到 11，新增 Atom 回退、缓存命中、Atom 解析三组）。
- 实测：在本机 `api.github.com` 已被限流（`remaining=0`、接口 403）的状态下直接跑 `fetchChannelReleases('fork')`，
  经 Atom 回退拿到 5 个版本（v5.0.15 … v5.0.11），日期、链接、正文齐全。
- `vue-tsc --noEmit`：无错误。

---

## [5.0.15] — 2026-11-03

重构升级流程：把原来「检查更新 → toast 提示 → 直接下载」的三步，换成一个完整的更新中心对话框。

### 1. 双更新源

| 源 | 解析方式 | 默认 |
|---|---|---|
| Fork 分支版 | `api.github.com/repos/chenghaitao/solomd/releases`（无 Gitee 镜像） | ✅ |
| 官方版 | 原有链路：`solomd.app/api/stats` → GitHub(`zhitongblog/solomd`) → Gitee(`zhitong45/solomd`) 镜像 | |

选择存在 `settings.updateChannel` 并持久化。更新日志、历史版本列表、打开下载页、安装包下载四处**同时**跟随所选源，不会出现「日志说的是官方版、装的却是 fork 版」。

### 2. 更新中心界面

| 区块 | 内容 |
|---|---|
| 标题 | 「更新中心」+ `N 项可用更新` 徽章 |
| 版本行 | `SoloMD 5.0.15 已发布，当前版本为 5.0.14。` |
| 更新日志 | 卡片内滚动，按 **新功能 / 改进 / 修复** 三段，每条一句话 |
| 历史版本 | 折叠区，每个版本一张卡片（版本号 + 发布日期 + 打开下载页） |
| 底部 | 更新源下拉 + 打开下载页 + 下载并安装 / 取消下载（带进度）/ 忽略此版本 + 重启并更新 |

更新日志不再直接展示 CHANGELOG 的长文（表格、文件路径、根因段落），改为 `app/src/data/release-notes.ts` 里按「渠道 + 版本」维护的一句话文案（中英双语，其余 13 种语言暂用英文，缺 key 时自动回退）。未收录的版本回退到 release body 的前 8 行。

### 3. 行为变化

| 项 | 之前 | 现在 |
|---|---|---|
| 检查更新（设置 / 帮助菜单） | 直接开始下载 | 打开更新中心，先看日志再决定 |
| 启动时发现新版本 | toast 提示「立即升级」 | 直接打开更新中心（被忽略的版本不再弹） |
| 忽略此版本 | 无 | `settings.ignoredUpdateVersion`，启动检查与徽章都跳过 |
| 取消下载 | 无 | Rust 侧 `cancel_update_download` + 逐块检查的取消标志，落一半的临时文件会删掉 |
| 下载安装包地址 | 硬编码上游 | `download_and_install_update` 增加 `channel` 参数，fork 源只走 GitHub |

### 4. 涉及文件

- 新增：`lib/release-channels.ts`（渠道与 releases 列表）、`data/release-notes.ts`（一句话日志）、`components/UpdateCenter.vue`（对话框）、`composables/useUpdateCenter.ts`（共享打开状态）
- 修改：`lib/check-update.ts`（下载支持渠道与取消、导出 `compareSemver`）、`composables/useUpdateCheck.ts`、`App.vue`（挂载 + 启动检查）、`stores/settings.ts`（两个新字段）、`src-tauri/src/commands.rs`、`src-tauri/src/lib.rs`、`src/i18n/*.ts`（新增 `updateCenter` 命名空间）

### 5. 验证

- `node:test`：**602 passed / 0 failed**（新增 `release-channels.test.ts` 6 例、`release-notes.test.ts` 5 例）。
- `vue-tsc --noEmit`：无错误。
- `cargo check`：通过。
- `build.bat`：产出 `SoloMD_5.0.15_x64_en-US.msi`。
- 界面实拍：`?updateCenter` QA 钩子打开对话框，在 headless 浏览器里核对布局（版本行 / 三段日志 / 历史卡片 / 底部工具栏）。

---

## [5.0.14] — 2026-11-02

同步上游 `v5.0.12`（7 个提交：`9a0c0fdd` 云盘加密同步与一键更新、`bb671dbb` 版本号、`4be40e4f`/`05ee99bf` 站点版本、`eaa98dca` 保存前检查原文件、`8ece1fc3` 有序列表 10+ 防折行与拖选防回跳、`649b6a42` 安卓商店素材）。

### 1. 吸收的上游新功能

| 功能 | 内容 | 落点 |
|---|---|---|
| 个人网盘端到端加密备份与多端同步 | `Argon2id + XChaCha20-Poly1305` 零知识加密，三种模式：WebDAV E2EE（坚果云/Nextcloud/群晖/AList）、本地网盘同步目录加密保险库（`.enc` 密文）、网盘开放平台 API 直连（整库 `solomd-vault.enc`，连文件名都隐藏） | `stores/cloudSync.ts`、`src-tauri/crypto.rs`、`cloud_folder.rs`、`webdav_sync.rs` |
| 应用内一键下载安装更新 | 应用内直接下载本平台安装包并拉起安装向导；中国大陆自动切 Gitee 镜像并互为回退 | `lib/check-update.ts` 等 |
| 保存前检查原文件是否存在（#9） | 设置 › 基础新增开关（默认关），原文件被清理时拦下保存 | `stores/settings.ts`、`useFiles.ts` |
| 两位数有序列表防折行 | 一级列表 `10.` 以上序号前缀盒加宽 + `white-space: pre`，正文不再被挤到下一行 | `cm-live-render.ts` / 样式 |
| 大文件拖选防回跳 | 拖选期间冻结块级装饰重建、保留最后有效拖拽端点 | `Editor.vue`、`cm-live-render.ts` |
| 编辑器打磨 | 列表整组转有序、缩进代码块复制/粘贴去/补对齐空格、三击选行不含换行、`\#` 转义隐藏、`Ctrl+Click` 开链接、折叠快捷键改绑不残留 | `lib/md-format.ts`、`list-renumber.ts`、`keybindings.ts` |

### 2. 冲突处理（22 个文件）

| 类别 | 文件 | 处理 |
|---|---|---|
| 版本号 | `package.json` / `tauri.conf.json` / `Cargo.toml` ×2 / `Cargo.lock` ×2 / `mcpb/manifest.json` | 统一到 **5.0.14**（本仓库继续跑在上游 v5.0.12 前面一个号） |
| `server.json` | MCP registry 描述 | 取上游：指向真实存在的 release 资产与 sha256，本地没有可对应的 `.mcpb` |
| 代码 | `runner.rs` | 两边各注册一个命令：本地 `fs_files_exist`（SAF 批量存在性）+ 上游 `fs_file_exists`，**两个都保留** |
| 代码 | `md-format.ts` | 合入上游的 `mapPos`（选择区跟随重编号），保留本仓库的 `.ts` 显式后缀（node:test 直接跑 TS） |
| 代码 | `AboutDialog.vue` | 取本地：不加内建的赞助者/推广者名单，保持「去推广」策略，赞助与测试者仍从远端 `sponsors.json` 读 |
| 站点 | `Download.astro` / `FactPack.astro` / `Hero.astro` / `Layout.astro` / `translations.ts` | 逐块取本地（版本号），其余上游内容照常合入；共 23 处版本字样改为 5.0.14 |
| 站点 | `web/data/whats-new/*.ts` | 取上游：5.0.12 的功能条目即本次发布内容，版本标记改为 5.0.14 |
| 站点 | `web/public/sponsors.json` | 取上游（补上 `github` 字段与 promoters 段；本仓库 UI 不展示 promoters） |

### 3. 按本仓库策略继续排除的上游新增内容

上游 5.0.12 新增的 20 个文件属于推广 / 遥测 / 商店分发，本仓库继续不引入：

| 类别 | 文件 |
|---|---|
| 推广 | `.gitee/ISSUE_TEMPLATE/promotion.md`、`.github/ISSUE_TEMPLATE/promotion.yml`、`web/src/components/Promote.astro`、`web/src/pages/promote.astro`、`web/src/pages/zh/promote.astro`、`scripts/add-supporter.py` |
| 遥测 | `app/src/lib/telemetry.ts`、`app/src/components/TelemetryBanner.vue`、`web/functions/api/track.ts`、`web/functions/api/admin/stats.ts`、`web/ANALYTICS.md`、`scripts/regress/checks/K05-telemetry-setting.js` |
| 评分提示 | `app/src/lib/star-prompt.ts`（+ 单测）、`app/src-tauri/src/store_review.rs` |
| 镜像 / 商店分发 | `.github/workflows/mirror-gitee.yml`、`scripts/release-to-gitee.sh`、`scripts/asc-*.py`、`scripts/verify-mac-signed-interactive.py` |

上游把遥测从 `tauri-plugin-aptabase` 改成前端直接 POST 到 `solomd.app/api/track`（见 `Cargo.toml` 注释），本仓库既没有该 POST 也没有 `track.ts` 端点，合并后全仓复核无残留引用。

`Cargo.toml` 里上游为 `store_review.rs` 加的 `[target.'cfg(target_os = "ios")'.dependencies] objc2` **保留**：评分弹窗本身不要，但依赖留着，iOS 目标上其他 objc2 模块改动时不会缺依赖。

### 4. 验证

- `node:test`：**591 passed / 0 failed**（上游新增 7 例）。
- `vue-tsc --noEmit`：无错误。
- `cargo check`：通过（仅 6 个 dead-code 警告，均为上游函数在非目标平台未使用）。
- `build.bat` 本地构建：`SoloMD_5.0.14_x64_en-US.msi`（14.92 MiB）+ `SoloMD_5.0.14_x64-portable.zip`（12.64 MiB），5.0.13 旧产物被自动清扫。
- 全仓复核：`TelemetryBanner` / `lib/telemetry` / `star-prompt` / `store_review` / `api/track` 无残留引用。

---

## [5.0.13] — 2026-11-02

同步上游 `v5.0.11`（2 个提交：`f3163a67` 5 个 issue 修复、`e9d797ad` 版本号）。
这次没有重叠实现冲突——上游的 5 个修复本仓库都没有动过相关代码，全部直接吸收。

### 1. 吸收的上游修复

| issue | 内容 | 主要落点 |
|---|---|---|
| #509 | iPadOS 冷启动黑屏（上一轮 #498 的补充修复） | `ios_folder.rs`、`ios-project-overlay.yml` |
| #506 | Live 模式网络图片渲染：抽出 `md-image-url.ts` 统一处理图片 URL 解析 | `app/src/lib/md-image-url.ts`（新文件 + 单测） |
| #504（上游编号） | 表格单元格点击定位 | `cm-live-blocks.ts`（+ 单测） |
| #507 | Debian 13 + KDE 文件对话框冻结：`tauri-plugin-dialog` 改用 `xdg-portal` feature，走 `org.freedesktop.portal.FileChooser` 出进程选文件，绕开 AppImage 内置 gdk-pixbuf 里 Breeze SVG 的崩溃 | `app/src-tauri/Cargo.toml` + `Cargo.lock` |
| #508 | Ctrl+Tab 按最近使用（MRU）顺序切换标签页 | `keybindings.ts`（+ 单测）、`useShortcuts.ts`、`stores/tabs.ts`、`stores/tiles.ts` |

### 2. 冲突处理（10 个文件，全部为策略性冲突）

- 版本号 5 处（`package.json` / `tauri.conf.json` / 两个 `Cargo.toml` / `mcpb manifest`）
  + 两个 `Cargo.lock`：统一到 **5.0.13**（继续跑在上游 v5.0.11 前面一个号）。
- `README.md` / `README.zh.md`：上游重新加回「100% 永久免费与支持者徽章」推广段、
  应用内打赏三档与贡献者表格——**按本仓库去推广/赞助策略保持删除**。
- `web/public/sponsors.json`：上游新增 `promoters` / `testers` 段，保留本仓库精简版。

### 3. 新增：本地一键编译脚本

- `scripts/build-local.sh`：按 `uname` 自动选择目标——macOS 出 Intel 版 `.dmg`
  （`x86_64-apple-darwin`，Apple Silicon 上自动 `rustup target add` 交叉编译；
  `SOLOMD_MAC_TARGET=aarch64-apple-darwin` 可改出 ARM 版）、Windows（Git Bash/MSYS）
  出 x64 `.msi`、Linux 兜底出 `.deb/.AppImage`。
  与 CI 相同的两个关键点已写进脚本注释：sidecar 必须在 cargo build 前按目标三元组
  预构建（Tauri 的 build.rs 在编译期校验 externalBin）；`beforeBundleCommand` 只写
  host 命名文件、不会覆盖预构建产物。产物路径在结束时打印。
- `scripts/build-local.cmd`：Windows CMD/PowerShell 入口，转调 Git Bash 执行上述脚本。

### 4. web 站点文案

吸收上游的 Hero/FactPack/whats-new 更新，并把 44 处 `5.0.11` 版本字样统一改为 `5.0.13`。

### 5. 验证

- `node:test`：**584 passed / 0 failed**（上游新增 `md-image-url`、`cm-live-blocks`、
  `keybindings` 三组单测）。
- `vue-tsc --noEmit`：无错误。
- 遥测关键词全仓复核：仅剩删除守卫注释与 CSS 选择器，无实际调用；`manualChunks`、
  `file:` 链接放行（#380）、node:test 跑 `.ts` 均未受影响。
- Rust 侧未本地编译（本机无 cargo），`#507` 的 `xdg-portal` 依赖变更待 CI 构建验证。

---

## [5.0.12] — 2026-10-31

同步上游 `v5.0.10`（4 个提交：`f12bc98c` Windows 反斜杠图片路径、`4983ff5a` 合并 PR #496、
`834b3c01` 上游的 8 个 issue 修复、`341f5d00` 版本号）。上游在 10-31 21:00 发的这一版，
覆盖的 issue 与本仓库 5.0.11 有 4 个重叠（#486 / #489 / #493 / #494），两边是各自独立写的实现，
所以这次同步的实质工作是**在重叠项上做取舍**，而不是简单合并。

### 1. 上游新吸收的部分（本仓库此前没有）

| issue | 内容 | 落点 |
|---|---|---|
| #498 | iPadOS 26 / iOS 启动黑屏：不再递归处理内部 `WKWebView` 子视图的窗口背景色，`Info.plist` 显式补 `TaoSceneDelegate` 场景配置 | `gen/android/.../MainActivity.kt`、`src-tauri/ios-project-overlay.yml`、`src-tauri/src/ios_folder.rs`、`src-tauri/src/lib.rs` |
| #502 / #488 | Android SAF 库内的四件事：文件树建文件夹、打开 Daily Notes、把图片粘贴/插入到 `_assets/`、外部同步（Syncthing）后聚焦自动重载 | `src-tauri/src/saf_android.rs`（原生 ContentResolver 写入）、`lib/saf-fs.ts`、`lib/cm-image-paste.ts`、`composables/useDailyNotes.ts`、`composables/useFileWatcher.ts` |
| #504 | 关闭 schemeless 模糊域名自动链接，`00700.HK` / `600519.SH` / `000001.SZ` 不再被当域名加 `http://` | `lib/markdown.ts`：`md.linkify.set({ fuzzyLink: false })` |
| #496 | Markdown 里 Windows 反斜杠图片路径不再被 CommonMark 转义吃掉（`E:\photos\a.png` → `E:/photos/a.png`） | `lib/markdown.ts`：`normalizeImageBackslashPaths()`，跳过围栏代码块 |

`#504` 与 `#380`（放行 `file:` 链接）改的是同一处，两者同时保留：先关模糊链接、再挂
`validateLink` 覆写，互不影响。

### 2. 重叠 issue 的取舍

| issue | 5.0.11（本仓库） | 5.0.10（上游） | 5.0.12 采用 |
|---|---|---|---|
| #486 切 tab 滚动 | 顶部行号 `tabTopLineMemory` + `scrollDeltaForLine()` | 快照里存 `anchorPos`（文档偏移）+ `anchorViewportTop`（像素偏移） | **上游**：比行号多一层行内像素精度，且快照写入端本就存了这两个字段（自动合并后已在），本仓库的 `scrollDeltaForLine()` 成为死代码，删除。行号记忆继续保留 —— 预览面板仍在用 |
| #486 列表悬挂缩进 | `ch` 单位（marker 字符数 × `1ch`） | `em` 单位 + `cm-md-list-prefix` 内联块（`tabular-nums`） | **上游**：首行正文与续行落在同一 X 坐标，`1.`–`99.` 等宽对齐；本仓库的 `ch` 版本只能近似。外围的 prefix-span 代码在上游一侧，选 `ch` 会与其不自洽 |
| #486 复制换行 | `crlfForWindowsClipboard(text, windows)`，先并 `\r\n` 再转，`windows` 显式传参可单测 | `formatClipboardCodeText(text, windows = isWindowsDesktop())` | **本仓库**：三处调用点与本仓库单测都依赖这个名字；删掉上游那版，避免 `code-copy.ts` 里出现两份重复实现（自动合并后已重复，`isWindowsDesktop` 也被 import 两次） |
| #489 自动编号 | head/tail 双向扫描求最小区间 | 同思路的 `charCodeAt` 版本 | **本仓库**（行为等价，注释与单测更全）；上游那次 dispatch 里的 `scrollIntoView` 保光标一并吸收 |
| #493 Gitee 图片 403 | renderer + sanitizer DOM 遍历 + live-edit 三处，删掉 sanitizer 的字符串级正则兜底 | renderer 加守卫 + sanitizer 正则/DOM 两处 | **本仓库**：多覆盖实时编辑模式的 `ImageWidget`，正则兜底属于重复保险 |
| #494 右键菜单 i18n | 19 个语言文件补 key，`FileTree.vue` 兜底文案改英文 | 15 个语言补 3 个 key | **本仓库**（19 个，含本仓库独有的文案） |

### 3. 合并副作用与清理

- **i18n 重复键**：两边都在 `explorer` 里补了 `clearRecentFolders` / `expandSubtree` /
  `collapseSubtree`，自动合并后 15 个语言文件各出现 3 个重复键（`vue-tsc` 报 TS1117）。
  每个文件删掉后出现的那一份，保留本仓库 5.0.11 的文案，共删 45 行。
- **`code-copy.ts`**：删掉上游的 `formatClipboardCodeText` 与重复的 `isWindowsDesktop` import，
  只留 `crlfForWindowsClipboard`。
- **版本号**：`package.json` / `tauri.conf.json` / `Cargo.toml` / `Cargo.lock` = **5.0.12**
  （本仓库 5.0.11 已发，叠加上游 5.0.10 的内容后顺延一格）。
- **MCP 同步到 5.0.12**：`mcp-server/Cargo.toml`、`mcp-server/Cargo.lock`、
  `mcp-server/mcpb/manifest.json` 三处一起改，避免 mcpb 清单与 `--version` 输出对不上。
  MCP 服务端源码本次上游没有功能改动（只有版本号），`[lints.rust] linker_messages = "allow"`
  这条本仓库的静音配置保留。

### 4. 本仓库仍然保持的差异（本次合并未回流）

| 项 | 状态 |
|---|---|
| 去匿名遥测 | `app/src`、`src-tauri/src`、`web/src` 中无 `telemetry` / `posthog` / `plausible` / `umami` 引用 |
| 去推广 / 赞助 / 商店分发 | `web/` 只作源码同步、不发布；`app-store/`、MAS 脚本不参与本仓库 CI |
| 入口包拆分 | `vite.config.ts` 的 `manualChunks` 未改动；入口 `index-*.js` 967 kB（gzip 308 kB）。比 5.0.11 的 873 kB 大 94 kB，来自 #502 的 SAF 与图片粘贴新代码，不是分包退化 |
| 放行 `file:` 链接（#380） | `markdown.ts` 的 `validateLink` 覆写仍在，并新增回归用例 |
| 自有 CHANGELOG | 即本文件 |
| `node:test` 直接跑 `.ts` | `app/scripts/run-tests.sh` 仍是 `--experimental-strip-types` + `test-register.mjs` |
| Gitee 镜像 / nightly 统计 | 相关 workflow 与脚本仍是移除状态 |

### 5. 验证

| 项 | 结果 |
|---|---|
| `pnpm test`（node:test） | **577 passed / 0 failed**（新增 `upstream-sync.test.ts` 5 项：#504 ×2、#496、#380、#494） |
| `vue-tsc --noEmit` | 无错误（修掉 i18n 重复键后） |
| `vite build` | 成功，1m20s；入口 967 kB / gzip 308 kB，最大的懒加载块是 `chinese-convert` 与 `html2pdf` |
| Rust / 原生 | **未构建**：本机无 cargo，`src-tauri` 的 #498 / #502 原生改动（`saf_android.rs`、`ios_folder.rs`、`MainActivity.kt`）没有编译验证，需在 Windows / macOS 上跑 `pnpm tauri build` 与 Android/iOS 真机构建 |

---

## [5.0.11] — 2026-10-30

同步上游（`git fetch upstream --no-tags` 后无新增提交，基线仍是已合入的 5.0.9）后，修掉 6 个 issue：
**#479**（Android 底部空白 / 设置弹框）、**#486**（滚动恢复 / 列表缩进 / 通达信换行）、
**#489**（自动编号把光标顶出视口）、**#493**（Gitee 图片 403）、**#494**（右键菜单中文）、
**#495**（文件树横向滚动）。
另修 `build.bat`：一次构建曾产出多个版本的 MSI。

### 1. 文件树长名字改为横向滚动（#495）

不再把节点名截成 `…`。文件树面板保持原宽度，行按最长名字自然变宽，由滚动容器接管横向滚动；
`Shift + 滚轮` 主动处理，而不是依赖 Chromium 的默认映射（WebKit 上根本没有）。

| 位置 | 改动 |
|---|---|
| `FileTree.vue` | `.ftree__body` 加 `overflow-x: auto`；`.ftree:not(.ftree--fullnames)` 下 `.ftree__item` 用 `min-width: max-content`，`.ftree__name` 取消省略号（`text-overflow: clip`）；新增 `onTreeWheel`：从目标向上找第一个可横向滚动的祖先，`shiftKey` 时按 `deltaY` 推进 `scrollLeft`，真正滚动后 `preventDefault` 避免双重位移 |
| `Sidebar.vue` | 文件树所在滚动块 `overflow-x: hidden` → `auto`；置顶/最近/基底三段仍是流式宽度，不会溢出 |
| 保持原样 | `explorerFullNames`（完整名字/换行模式）下的旧省略号规则不变 |

### 2. 右键菜单显示内部命令字（#494）

`explorer.expandSubtree` / `collapseSubtree` / `clearRecentFolders` 三个 key 只在调用处写了中文兜底，
i18n 表里没有，所以 `t()` 返回 key 本身，菜单直接显示内部命令字。

- 19 个语言文件各补 3 条（英文与中文为正式文案，其余为英文占位）。
- `FileTree.vue` 的三处兜底文案由中文改为英文 —— 兜底只在 key 缺失时才可能出现，留着中文会在
  非中文界面下露出来。

### 3. Gitee 图床图片 403（#493）

Tauri 2 在 Windows 上给 WebView 的 origin 是 `http://tauri.localhost`，请求带出去的 `Referer` 被
Gitee 防盗链判为非法（`40310014 invalid Referer header`）。同一 URL 在浏览器 / Typora 里正常，
所以这不是网络问题。整页级 `<meta name="referrer">` 会顺带丢掉 OAuth 与分享链接的 referrer，
因此按元素处理：

| 渲染路径 | 改动 |
|---|---|
| `lib/markdown.ts` | `image` 渲染规则 `token.attrSet('referrerpolicy', 'no-referrer')`，`![](…)` 语法 |
| `lib/sanitize-html.ts` | `afterSanitizeAttributes` 里对 `img` 补同一属性，覆盖笔记里手写的 `<img>` |
| `lib/cm-live-blocks.ts` | `ImageWidget` 的 `img.referrerPolicy = 'no-referrer'`，实时编辑模式 |

### 4. Android 底部空白行与设置弹框尺寸（#479）

| 子问题 | 根因 | 处理 |
|---|---|---|
| 竖屏、横屏底部都有空白 | #153 为 Android 15 强制 edge-to-edge 加的系统栏 padding，在 Android 10/12 上被重复计算一次 —— 这些系统本来就把 Activity 排在系统栏之下 | 新增 `lib/android-insets.ts`：用 `window.innerHeight` 与 `screen.height` 比对判断系统栏是否真的压在 WebView 上，只有压上才 pad；`App.vue` 在 `resize` / `orientationchange` 时重测（旋转后横竖屏结论不同） |
| 设置弹框在手机上 ✕ 被顶边裁掉 | `.ds-modal__panel` 只吃 `env(safe-area-inset-*)`，Android WebView 里它是 0 | padding 改 `max(env(safe-area-inset-top, 0px), var(--android-safe-top, 0px), 8px)`；窄屏下关闭按钮 28 → 36px |
| 平板上弹框太小 | 面板固定 820px，在 820–1100px 视口里要么溢出要么缩在角落 | `601–1100px` 断点用 `width: min(94vw, 900px)` |

该 issue 的第 2 条（Android 自定义字体输入字体名无效，需要枚举系统字体给用户选）不在本次范围，
单独跟踪。

### 5. 滚动恢复、列表缩进、代码块复制（#486）

| 子问题 | 根因 | 处理 |
|---|---|---|
| 切回文档滚动位置不稳定，光标有时整个跑出视区 | 只按保存的 `scrollTop` 像素值恢复。离场期间上方内容一旦改变高度（图片解码完成、表格重测、折叠展开），同一像素值就落在别的行上，所以每次结果不同 | `Editor.vue` 改以「顶部行号」为锚点：`getViewLine()` 本来就存了 `tabTopLineMemory`（含行内偏移比例），恢复时用 `scrollDeltaForLine()` 按当前布局算出该行应在的位置，760ms 的稳定窗口内反复校正；像素值只作首帧近似 |
| 有序列表续行比首行多缩进一点 | `#469` 的悬挂缩进用 em 估算（`markCols * 0.58`），与实际「marker + 一个空格」的宽度差零点几个字符 | `cm-live-render.ts` 改用 `ch`：等宽编辑区里 `padding-left / text-indent` 取 `(缩进 + marker 字符数 + 1)ch`，任何字号下都落在正文起始列 |
| 代码块「复制」粘到通达信变成一行 | Windows 传统编辑器按 CRLF 解析 `CF_UNICODETEXT`，WebView 写进去的是纯 LF | `code-copy.ts` 新增 `crlfForWindowsClipboard()`：仅 Windows 桌面把 `\n` 归一成 `\r\n`（先并 `\r\n`，避免 `\r\r\n`），三条复制路径（预览、实时编辑、纯文本块）共用 |

### 6. 自动编号把编辑位置顶出视口（#489）

在长笔记下部用 `Ctrl+5` 插一个 5 级标题、开始输入标题文字时，编辑位置会突然跳到可视范围之外。

| 环节 | 事实 |
|---|---|
| 触发点 | `Editor.vue` 的 350ms 内容同步里，`settings.autoNumberHeadings` 为真就调一次 `autoNumberHeadings(doc, …, 'add')` |
| 原来的返回值 | `from: 0, to: doc.length, insert: 整篇文档` —— **全文替换** |
| 为什么跳 | 新标题获得 `1.2.1.1.1 ` 前缀后变长，行在视口底部时跨过软换行边界、行高 +1，而 `scrollTop` 不变，光标被挤到视口下方；程序化 dispatch 不会自己滚动 |
| 为什么卡 | 全文替换让 CodeMirror 丢掉全部 decoration、重测整篇（笔记里的大表格尤其明显），撤销历史也退化成"一步撤整篇" |

修复两处：

- `lib/editor-commands.ts`：`autoNumberHeadings` 返回**最小差异区间**（裁剪公共前缀/后缀）。给单个标题补前缀时变成一处 10 字符的纯插入，文档其余部分不产生变更。
- `Editor.vue`：那次 dispatch 补 `EditorView.scrollIntoView(selTo, { y: 'nearest', yMargin: 16 })` —— 光标真被挤出视口时拉回，在视口内则不动。

原先断言"`insert` 等于整篇文档"的 4 个单测改为对「应用 edit 后的文档」断言，新增一例专门覆盖 #489 的场景（编辑区间必须落在最后一行内）。

### 7. 构建脚本产出多个版本的 MSI

`tauri build` 只往 `bundle\msi` 追加、从不清理，第 5 步又用 `*.msi` 通配复制，于是历史安装包被
一起搬进 `local_build_output`。

- 读 `app/package.json` 得到 `APPVER`，构建前清空 `bundle\msi\*.msi`；
- 只复制 `SoloMD_<APPVER>_*.msi`；
- 复制后清扫 `local_build_output` 里版本或架构不匹配的 MSI / portable zip / 暂存目录。

### 验证

| 项 | 结果 |
|---|---|
| `pnpm test` | 572 passed / 0 failed（新增 `code-copy.test.ts` 7 项、`android-insets.test.ts` 6 项、`image-referrer.test.ts` 3 项、#489 回归用例 1 项） |
| `vue-tsc --noEmit` | 无错误 |
| 版本一致性 | `package.json` / `tauri.conf.json` / `Cargo.toml` / `Cargo.lock` 均为 5.0.11 |
| MSI 构建 | `build.bat` 通过，产出 `SoloMD_5.0.11_x64_en-US.msi`（14.90 MiB）与 `SoloMD_5.0.11_x64-portable.zip`；构建过程中旧的 `5.0.10` MSI / zip 被自动清扫 |

---

## [5.0.10] — 2026-10-27

修 5.0.9 里的一个 P0：分栏模式下右侧预览正常、左边编辑区整块空白。根因是上游 5.0.7 批次带进来的
一个 CodeMirror 选择器，本仓库在 5.0.9 首次合入；同一提交里的 Android SAF 图片路径修复一并带上。

### 1. 编辑区空白（#477）

分栏模式下右侧预览渲染正常，左侧连行号都没有；实时与源码模式同样空白，多开几个标签也一样。

| 环节 | 事实 |
|---|---|
| 出错代码 | `Editor.vue` 的 `activeLineExtension()` 写了 `'&dark .cm-content .cm-line.cm-activeLine'` |
| 为什么炸 | `&dark` 只在 `EditorView.baseTheme` 里合法；放进 `EditorView.theme()` 会在建 view 时抛 `RangeError: Unsupported selector: &dark` |
| 为什么必现 | `settings.highlightCurrentLine` 默认 `true`，`buildExtensions()` 无条件调用 `activeLineExtension(true)`，`EditorView` 构造中断 |
| 为什么右半边正常 | 预览是独立组件，不经过 CodeMirror |
| 何时进来 | 上游 `b6ab0768`（5.0.7 批次，#467 的暗色活动行着色）；5.0.5 没有这一行，5.0.9 首次合入 |

修复与上游 `84888e29` 一致：

- `activeLineExtension` 从 `Editor.vue` 移到 `lib/themes.ts`，选择器改 `&.cm-dark` —— `mkTheme()` 的
  `{ dark: isDark(bg) }` 会给出 `cm-dark` class，暗色主题落到暗色分支，其余仍是浅色分支。
- 新增 `lib/themes.test.ts`：8 个内置主题 × 自定义两态各建一次 `EditorState`。原来的 540 个测试
  没有一例会实例化 CodeMirror 的 theme，所以全绿也没拦住这类问题。

### 2. Android SAF 相对路径图片（#476）

| 区域 | 内容 |
|---|---|
| `lib/image-resolve.ts` | `saf:` 路径参与 `.` / `..` / 连续斜杠归一；`/storage/emulated/0/…` 与 `/sdcard/…` 映射成 `saf:primary:…`；按当前工作区 tree 解析成 data URL 并做内存缓存 |
| `lib/cm-live-blocks.ts` | 实时模式的图片块走同一条解析链 |
| `app/src-tauri/src/saf_android.rs` | 新增 `saf_read_base64` 命令，返回 SAF 文件字节 |
| `MainActivity.kt` | 对应的 Java 侧实现 |

桌面端无感，只在 Android（SAF 工作区）生效。

### 验证

| 项 | 结果 |
|---|---|
| `node --test` | **543 / 543**（5.0.9 = 540） |
| `vue-tsc --noEmit` | 退出 0 |
| `vite build` | 入口 **945.38 kB**（gzip 301.45 kB），vendor **1,738.17 kB** 不变 |
| `cargo check` | 通过，仍只有 `TIP_PRODUCT_IDS` 一条上游自带 warning |
| 选择器对照 | `EditorView.theme({'&dark …'})` → `RangeError: Unsupported selector: &dark`；改成 `{'&.cm-dark …'}` → 正常 |

### 说明

- **不重打 5.0.9**：它已经发布并有下载，重打 tag 会让已下载的包与 tag 对不上，这版单独发 5.0.10。
- 关掉 `highlightCurrentLine` 理论上能躲开，但 `settings.ts` 的 `v507HighlightLineMigrated` 迁移会把
  它强制置回 `true`，所以这是默认必现，不是某些配置才踩。

---

## [5.0.9] — 2026-10-27

两条线：**多标签活动态重做**（本仓库），以及**同步上游 18 个提交** —— WebDAV 同步、Excel / WPS 表格粘贴、
有序列表编号、每份文档的滚动位置、文件树的一批交互、表格编辑器快捷键，外加 Ivory Amber 主题与
MiniMax M3.1 Flash 默认。

### 1. 多标签活动态

多开几个文件以后，标签条就是一排几乎一样的胶囊：当前那个坐在 `--fill-1`（浅色 5% / 深色 7% 的文字色）上，
与窗格自身底色只差一根头发，文件名用 `--text`、字重 540。不看正文就分不出正在编辑哪一份。

现在按 VS Code 的层次重做：

| 项 | 改前 | 改后（浅色 / 深色） |
|---|---|---|
| 底色 | `--fill-1` 5% / 7% | `--tab-active-bg` **10% / 13%**，悬停 14% / 17% |
| 文件名 | `--text`，字重 540 | `--tab-active-fg` **#12110F / #FBFAF7**，字重 500 |
| 区分标记 | 无 | 顶边 2px accent 线（`#B4561B` / `#F4A26B`），`::before` 画在圆角内 |

- 字重只从 450 提到 500：再重就会改变文件名宽度，切换标签时整条 tab 条跟着左右抖。
- 四个 token 写进 `tokens.css` 的三层。派生层用 `color-mix(--text)` 与 `--accent`，Nord / Solarized /
  Monokai / Dracula / Ivory Amber 与 marketplace 主题自动跟随，不需要逐个列颜色。
- `docs/v5-ui-spec.md` 的 token 表去掉 `--fill-2` 旧的「active tab」用途，补上这四个。

### 2. 上游 5.0.6 批次（#455–#466）

| 区域 | 内容 |
|---|---|
| WebDAV 同步 | 设置页新增一节 + `webdav_sync.rs`（#458） |
| 表格 | 从 Excel / WPS 复制的选区粘进编辑器直接转 Markdown 表格（#460） |
| 有序列表 | 标题打断后编号重新开始，手工改过的序号也按同一规则归一（#466） |
| 阅读位置 | 预览模式下每份文档各自记住读到哪（#456） |
| 实时模式 | 代码块内的块级扫描全部失效，vue fence 里的 `<div>` 不再被当 HTML 渲染（#457）；表格可以中断引用块（#464） |
| 设置页 | 搜索结果按方向键移动时滚到可视范围（#465） |
| 快捷键 | 快捷键列表可绑定「切换预览模式」（#459） |
| 移动端 | iPad 底部安全区（#461） |
| Mermaid | 内嵌链接的悬停提示（#462） |

### 3. 上游 5.0.7 批次（#383–#406、#467–#475）

| 区域 | 内容 |
|---|---|
| 阅读位置 | 切换文档后滚动位置不再丢失（#467）；实时 / 源码 / 预览之间切换也各自记住（#406） |
| 标签页 | 右键菜单补「复制路径」（#385）；溢出按钮的全量列表加筛选框，关闭类操作跳过已固定的标签（#398） |
| 查找 | `Ctrl/⌘+F` 再按一次关闭面板，有选区时留在框内（#389） |
| 表格 | 插入表格可直接输入行列数（#387）；表格编辑器支持方向键 / Tab 移动与增删行列的快捷键（#383） |
| 有序列表 | 序号与正文分列对齐，另给几种编号样式（#469） |
| 章节编号 | 标题按层级自动编号，可选开关（#474） |
| 文件树 | 单击改为双击打开（#403）；已打开的文件加标记（#399）；文件夹节点显示笔记数（#404）；右键「展开 / 折叠」（#400）；「最近打开的文件夹」可清空（#405） |
| 只读文档 | 保存失败提示更醒目，关闭时弹「另存为」而不是静默丢弃（#468） |
| 缩放 | 缩放后屏幕中央淡出一个比例提示（#475） |
| 设置 | AI 改写提供商下拉框不再撑破卡片（#470） |

### 4. 其他上游改动

| 提交 | 内容 |
|---|---|
| `7cd9ebfd` | 社区主题 **Ivory Amber** |
| `4422d284` | MiniMax 默认模型改为 **M3.1 Flash** |
| `972e825a` | 中英双语的问题反馈模板 |
| `cce80c45` | winget 清单去掉 `.txt` 关联 |
| `1dc84185` | macOS 的 dmg 容器签名后公证并装订 |
| `1fa85707` | 官网 5.0.5 文案、What's New、FactPack、llms.txt |

### 5. 合并处置

冲突 10 处：

| 文件 | 处置 |
|---|---|
| `README.md` / `README.zh.md` / `web/public/sponsors.json` | 取本仓库侧 |
| `app/package.json` / `tauri.conf.json` / `Cargo.toml` / `Cargo.lock` | 取本仓库侧（合并时仍 5.0.5，bump 在最后一笔） |
| `app/src/components/Editor.vue` | 取上游 #389 的完整 Mod-f 切换，删掉本地的 `toggleSearchPanel()` 与 `onPlainFindBarKeydown()` —— `cm-find-panel.ts` 已接管这个键，两套并存会互相抵消 |
| `app/src/components/SettingsPanel.vue` | 保留本仓库的可拖拽高度，把上游新加的固定 `height: clamp(480px, 68vh, 660px)` 改成 `height: auto`（只留 `max-height`），否则量尺拖不动 |
| `app/src/lib/markdown.ts` | 两块都留：本地 #380 的 `file:` 协议放行 + 上游 #464 的表格中断引用块 |
| `app/src/App.vue` | 上游 iPad 不抢焦点（`if (!isMobile())`）+ 本地 `refreshMissingFiles()` |
| `app/src/components/PaneTabBar.vue` | 本地 `tab--missing` 与上游 `tab--pinned` 并存，两段 CSS 拼接 |
| `app/src/components/Preview.vue` | 保留本地的 #389 注释 |

### 验证

| 项 | 结果 |
|---|---|
| `vue-tsc --noEmit` | 退出 0 |
| `node --test` | **540 / 540 通过**（5.0.5 = 522） |
| `vite build` | 成功，入口 `index-*.js` **942.25 kB**（gzip 300.42 kB） |
| vendor 分包 | **1,738.17 kB / gzip 530.02 kB**，与上一版逐字节一致 |
| `cargo check` | 通过，1 warning：`TIP_PRODUCT_IDS` 未使用（上游自带） |
| `cargo build --bin SoloMD` | 成功 → `target/debug/SoloMD.exe` 47.8 MB |
| `astro build`（`web/`） | **111 个 HTML 页**；无 `/promote` 路由，`api/track` / `ref_download` 无载荷（历史博客正文除外） |

### 说明

- **版本号取 5.0.9**：上游在这轮里 bump 到 5.0.5 / 5.0.6 / 5.0.7，本仓库验证期间上游又发了 `v5.0.8`
  （只有版本号那一个提交），按撞号规则取下一个空号。
- **#455「设置窗口固定半屏」不采纳**：设置面板高度在本仓库是可拖拽的量尺（`--settings-h`，钳 280–1400），
  固定成 `clamp()` 会让手柄变成摆设。
- **#389 取上游实现**：Mod-f 的「开 / 关、有选区留在框内」逻辑上游已经完整做掉，本地那套 `toggleSearchPanel()`
  一并删除，同一个键不保留两套处理。
- 官网上游这轮只动了文案与 What's New，`web/` 里没有新增推广页或埋点路由。

---

## [5.0.5] — 2026-10-22

一条线：**同步上游 10 个提交** —— 应用内三档打赏与 ✨Supporter 徽章、Play Billing 8.0.0、
`#442`–`#454` 一批修复（含 Android R8 / EdgeToEdge、iPhone Duo 适配、图片尺寸语法），以及官网的 5.0.4 文案。

### 1. 应用内打赏与 Supporter 徽章

上游在这一版把「支持开发者」从一个链接做成了完整流程：

| 项 | 内容 |
|---|---|
| 入口 | 关于对话框 →「支持开发者」→ `SupportDialog.vue`；设置页同一条路径 |
| 档位 | 三档**一次性**打赏（非订阅、不自动续费），买任意一档即永久解锁 ✨Supporter 徽章 |
| 徽章 | 跨设备可恢复（`iap.rs`，macOS App Store / iOS / Android 三个商店通道） |
| 非商店构建 | 走 GitHub / 支付宝 / 微信，`iapUseStoreFlow` 决定显示哪一套 |
| 依赖 | Android Play Billing 升到 8.0.0（Google Play 合规要求） |

本仓库不做商店分发，这块跟随上游同步：代码与文案照收，应用内原有的赞助者 / 测试者致谢不变。

### 2. `#442`–`#454` 修复批次

| 区域 | 内容 |
|---|---|
| 图片尺寸 | 新增 `![alt\|50%](url)`、`![\|300](url)`、`![alt\|400x300](url)` 的管道尺寸语法；实时预览、HTML / PDF / 图片导出统一走 `parseImageAltSize()`（#446） |
| 代码块 | 独立 HTML 导出与打印补上软换行（`cb-wrap-on`）与行号（`cb-numbered-on`）的 CSS（#454） |
| 打印 | 打印遮罩按同一套代码块规则生成，行号列不再撑出页边 |
| 编辑 / 标签页 | `cm-live-blocks.ts`、`tabs.ts`、`welcome-tour.ts` 的若干小修 |
| 平台 | Android R8 混淆规则与 EdgeToEdge 边缘到边缘布局；iPhone Duo 的屏幕尺寸适配 |

### 3. 合并处置

冲突 10 处：

| 文件 | 处置 |
|---|---|
| `README.md` / `README.zh.md` / `web/public/sponsors.json` | 取本仓库侧 |
| `scripts/asc-upload-screenshots.py` | 本仓库早已删除，保持删除 |
| `app/src-tauri/src/lib.rs` / `runner.rs` | 取上游的 `iap` 注册 |
| `app/src/components/AboutDialog.vue` | 取本仓库侧：不留 promoters 名单与「帮忙推广」按钮 |
| `app/src/components/TableEditor.vue` | 两侧都要：上游的 `syncDomCellsToModel()` + 本地的提示复位 |
| `app/src/lib/markdown.ts` | 保留本仓库的 `.ts` 后缀导入，加上游的 `parseImageAltSize` |
| `app/src/lib/md-format.ts` | `FORMAT_KINDS` 取本仓库（含下标 / 上标）；函数段留本仓库 `toggleTag` + 上游 `toggleTagLines`（多行下划线），丢掉上游 `toggleTagWrap` 与重复的 `case 'underline'` |

三个不在冲突里、但会被 `vue-tsc` / `cargo` 当场拦下的问题：

| 问题 | 现象 | 处置 |
|---|---|---|
| `store_review` 被上游整文件带回 | 该模块的文件本仓库已删，`cargo check` 报模块不存在 | 删掉 `lib.rs` / `runner.rs` 里的 `mod` 与命令注册 |
| i18n `cmd.fmt.underline` 重复键 | 自动合并两边各留一份，15 个语言全报 TS1117 | 每个语言删一份 |
| `md-format.ts` 少一个 `}` | 拼接「本仓库函数 + 上游函数」时闭合括号落在上游那侧 | 补回 |

### 验证

| 项 | 结果 |
|---|---|
| `vue-tsc --noEmit` | 退出 0 |
| `node --test` | **522 / 522 通过** |
| `vite build` | 成功，入口 `index-*.js` **919.27 kB**（gzip 293.24 kB） |
| vendor 分包 | **1,738.17 kB / gzip 530.02 kB**，与上一版逐字节一致 |
| `cargo check` | 成功（3m37s），1 warning：`TIP_PRODUCT_IDS` 未使用（上游自带） |
| `astro build`（`web/`） | 成功，**111 个 HTML 页**；无 `/promote` 路由，无 `api/track` / `ref_download` 载荷（历史博客正文除外） |

### 说明

- **版本号取 5.0.5**：上游在这轮里也 bump 到了 5.0.4，与本仓库已经发布的 5.0.4 撞号。
- 官网上游新增的「In-App Tip Jar & Supporter Badge」板块、以及 What's New 里「致谢推广者」的条目，**都保留** —— 
  它们只存在于 `web/`。`tauri.conf.json` 的 `frontendDist` 指向 `app/dist`、`bundle.resources` 只有拼写词典，
  官网整棵目录不进安装包；`AboutDialog` 的赞助者 / 测试者名单也是运行时从 `solomd.app/sponsors.json` 拉取。
  实测构建产物里 `promoters` / `推广者` / `Tip Jar` / `打赏` 均为 0 命中。
- 应用内那个打赏弹窗（`SupportDialog`）会出现在包里 —— 它是功能入口，不是官网文案。

---

## [5.0.4] — 2026-10-20

一条线：**把格式栏的表格入口补齐** —— 尺寸对话框与网格编辑器各归各位，表格编辑器的对齐组补上说明；
**同步上游 17 个提交**（LanguageTool 语法检查、1013 反馈批次、Word 导出与平台修复、CodeMirror 源码模式回归，
以及打印 / 导出 / 字体 / Mermaid / 输入法修复）。

### 1. 格式栏的表格入口

表格图标的悬停面板原本只有网格拖拽与「可视化编辑…」两条通道，而后一条**接错了线**：它派发的是
`insert.table`，弹出来的还是插入尺寸对话框，网格编辑器从工具栏根本进不去。现在四条通道各司其职 ——

| 操作 | 结果 |
|---|---|
| 点表格图标 | 打开尺寸对话框（`insert.table`） |
| 悬停网格按住拖拽 | 直接插入对应尺寸的表格 |
| 「自定义表格…（3 × 2）」 | 打开尺寸对话框（新增一行） |
| 「可视化编辑…」 | 打开**网格编辑器**（`editor.tableEditor`），编辑光标所在的那张表 |

- **括号里的数字取 `INSERT_TABLE_DEFAULT_COLS/ROWS`（3 × 2）**，即对话框实际打开时的默认值。
  `#387` 定下对话框不记忆上次尺寸，所以这里不能填网格读数 —— 那会承诺一个对话框不会显示的尺寸。
  新键 `formatBar.tableCustom`，带 `{cols}` / `{rows}` 占位符，15 个语言。
- 「可视化编辑…」排在「自定义表格…」之后，顺序与插入的先后习惯一致（先定尺寸，再改内容）。
- `editor.tableEditor` 只编辑**光标所在**的表格，不在表格内时走既有提示 `tableEditor.notInTable`。

### 2. 表格编辑器对齐组的提示

四个对齐按钮此前只有字形、没有 `title`，悬停什么都不显示（行 / 列的增删按钮本来就有）。补齐 4 个键，
15 个语言：`tableEditor.alignDefault` / `alignLeft` / `alignCenter` / `alignRight`。

留空的那一项读作**「默认对齐」而不是「左对齐」** —— 它的实际含义是分隔行不加冒号、由阅读器决定对齐方式，
写成「左对齐」会与实际行为不符。

### 3. 同步上游 17 个提交

分两轮落地：前 14 个提交（LanguageTool、1013 反馈批次、Word 导出与平台修复、CodeMirror 源码模式）先合入并
单独验证过一轮；随后上游又推了 3 个提交（打印与导出批次、字体 / Mermaid / 输入法、导出 CSS 单测），一并进这一版。

| 上游提交 | 内容 | 处置 |
|---|---|---|
| `874aa491` / `a3f159cb` | **LanguageTool 语法与风格检查**（本地服务、Premium、公共 API 三种接法；`cm-languagetool.ts` 装饰层、`lt-annotate.ts` 标注、设置页一节） | 取用（产品功能，+4,083 行） |
| `1aba1d7a` | 1013 反馈批次：CJK 双击分词（`Intl.Segmenter`）、非编辑区屏蔽默认右键菜单、设置搜索框焦点环、单文件时侧栏「上一级」按钮、纯文本编辑器 IME 组合键（#416）、分栏视图焦点滚动（#414）、切换笔记时关闭 Inbox / Bases / TypeLens 浮层（#411）、行内并排 `<img>`（#257）、PDF 导出遮罩 `pointer-events`（#378）、CJK 校对批量应用前确认 | 取用 |
| `493fc6bd` | CodeMirror **纯源码模式回归**修复；幻灯片加浅色主题与字号缩放 | 取用（回归修复） |
| `a7dc9457` | Word 导出列表编号与复制为 Word（#427）、iPadOS 设置页与外观（#425 #426）、macOS 文件夹授权（#428）、Windows ShellNew（#429）、DevTools 快捷键（#423） | 取用 |
| `8b4384ab` | 撤销上一版「下载链接回退到 5.0.0」 | 取用（官网） |
| `68b5d1fd` `d89a1081` `7d9ee76b` `fbdfae77` | 上游把版本号 bump 到 5.0.2，并同步官网、`Cargo.lock`、mcpb manifest | **以本仓库为准**，app 保持 5.0.4 |
| `f7f90a53` `78576de7` `1751eef2` `66dddd9c` | 上游 bump 到 5.0.3，官网文案同步，`release.sh` 里补 `Cargo.lock` / mcpb manifest 同步与 iOS `AccentColor`，MAS 版本默认取 `package.json` | 版本号同样以本仓库为准；脚本与官网文案取用 |
| `43d54e8c` | **打印与导出批次**：独立的「打印…」（`file.print`，菜单栏 / 命令面板 / 快捷键三处入口，默认不占键位）、实时预览里裸链接按链接样式渲染（#431）、复制为 Word 的列表排版（#432）、LaTeX `\[…\]` 与 `\(…\)` 定界符（#433）、Windows 最大化时关闭按钮的圆角（#434）、编辑器与预览的顶部留白（#435 #440）、自定义 CSS 进 HTML / PDF 导出（#439） | 取用 |
| `4284d196` | **字体 / Mermaid / 输入法**：Android 端读取 `/storage/emulated/0/Fonts` 下的自定义字体（#438）、Mermaid 标签里 `@` 与括号的引号处理、Windows 输入法组合期恢复（#276） | 取用 |
| `d553f67d` | 自定义主题导出 CSS 的单测；修 E2EE 集成测试的 import 路径 | 取用 |

上游对官网（`web/`）这轮只有文档与文案更新，没有带回遥测或推广相关内容 —— 合并后 `promote` 页面、
`api/track`、`ANALYTICS.md` 依旧不存在，隐私页也没有「匿名统计」表述。`app-store/` 本轮零改动。

### 4. 合并冲突处置

| 文件 | 处置 |
|---|---|
| `README.md` / `README.zh.md` / `web/public/sponsors.json` | 取本仓库侧 |
| `app/src/stores/settings.ts` | 两边都留：本地对 `telemetryEnabled` / `telemetryNoticeAck` 的清理迁移 + 上游新增的 `v503SourceModeMigrated`（把旧的 `livePreview=false` 迁到 `viewMode`） |
| `app/src/components/SettingsPanel.vue` | 设置搜索框焦点环的裁切，两边都动过：保留本地的 sticky 搜索行（`padding: 6px 24px 12px`、背景 `var(--bg)`），同时接受上游收紧的表头内边距，两者叠加后总间距 12px |
| `app/src/components/Slideshow.vue` | 保留本地已多语言化的模板，把上游新增的控件移植进来：主题切换、字号缩放（− / % / +）、两行帮助与改写的提示语，新增 7 个 `slideshowHelp` 键（15 个语言）；`readInitialThemeAndLang` 的返回值收敛为 `{theme}`，随之删掉已无用的 `isZh` |
| `app/package.json`、`src-tauri/Cargo.toml`、`Cargo.lock`、`tauri.conf.json` | 版本号取本仓库侧（5.0.4），不跟随上游的 5.0.2 / 5.0.3 |
| `app/src/composables/useExport.ts` | 取上游新增的 `forcePrintDialog` 参数（「打印…」需要强制弹系统打印框），只去掉夹在参数行后面的 `track('file_exported')` 调用 |
| `app/src/lib/cm-live-render.ts` | 取上游按**位置**判定链接目标的实现（`URL` 紧跟 `(` 才算目标），它同时覆盖本地 #395 的两种例外并新增裸链接样式；本地 `isLinkDestinationUrl()` 因此失效，`lib/link-destination.ts` 与其单测一并删除 |
| `app/src/lib/word-clipboard.ts`、`word-clipboard.test.ts` | 取上游版本：`#432` 把 `ol` / `ul` 整段转成挂缩进段落，取代本地只给 `<ol>` 补 `start="1"` 的做法 |

### 验证

| 项 | 结果 |
|---|---|
| `vue-tsc --noEmit` | 退出 0 |
| `node --test` | **514 / 514 通过**（含上游 LanguageTool、Mermaid 引号、导出 CSS 新增用例） |
| `vite build` | 成功，入口 `index-*.js` **907.01 kB**（gzip 289.71 kB） |
| vendor 分包 | **1,738.17 kB / gzip 530.02 kB**，与上一版逐字节一致 |
| `astro build`（`web/`） | 成功，**111 个 HTML 页**；无 `/promote` 路由，产物里没有 `api/track` / `ref_download` 载荷（仅历史博客文章正文提到过 `api/track`） |

### 说明

- **版本号取 5.0.4**：上游已发布 5.0.2 / 5.0.3，tag 已被占用。
- 本文件的叙事口径本版做了统一：只记录**本地做了什么、为什么这么做**。功能与产品方向以上游为准，
  这个仓库只保留自己需要的那部分改动。
- 上游的 `#378`（PDF 导出遮罩挡住窗口拖动）与本仓库记录的 `#378`（Windows 窗口阴影）是同一个 issue 编号下的
  两件事，互不覆盖，都在。
- 上游 `#431` 的裸链接样式与本地 `#395` 的两种情况是同一处代码：本版统一到上游按位置判定的写法，
  「自动链接」与「URL 当链接文本」两种例外仍然可见，本地那份 `link-destination.ts` 就此退场。
- `web/` 这一轮上游只改文案，`app-store/` 零改动；官网下载链接仍指向上游仓库的 release，沿用上游页面未作改动。

---

## [5.0.3] — 2026-10-14

一条线：**撤销 5.0.2 刚上的自研「修复格式」引擎**（一次点击连带改多处、不可控），**同步上游 5 个提交**，
并把 **`web/` 官网与 `app-store/` 商店素材恢复与上游保持一致** —— 同步之后再贴回本仓库对官网的本地改动。

### 1. 撤销自研的 Markdown「修复格式」引擎

5.0.2 把一套自研的 Markdown 语法修复引擎接到了工具栏的星形按钮上。**实测后决定整套撤掉**：一次点击会同时
改写多处，改了什么、对不对都没法逐条审阅。最典型的一次误判 ——

| 现象 | 原因 |
|---|---|
| 表格里**含引号的单元格**，修完「多处一列引号」 | 表格重建按 `\|` 切单元格，**没有把引号内的 `\|` 排除在分隔符之外**，该行被当成多一列，再按最宽行补齐 |

| 处置 | 内容 |
|---|---|
| 删除 | `app/src/lib/md-repair.ts` 与其 31 例测试（两者已随 5.0.2 发布）；以及尚未入库的报告层 `lib/repair-report.ts`、`stores/repairBanners.ts`、`components/RepairBanners.vue` |
| 摘除全部注册点 | `lib/keybindings.ts`、`composables/useShortcuts.ts`、`lib/app-menu.ts`（「格式 → 修复 Markdown 语法」）、`components/FormatBar.vue` |
| 还原 | 星形按钮回到 **`format.markdown`（Prettier 重排）** —— 这个命令原本、也是唯一的功能；`App.vue` 与 `stores/tabs.ts` 与 5.0.2 之前逐字节一致 |

**上一轮唯一保留的成果**：格式化命令的 6 条提示（`noDocument` / `markdownOnly` / `stale` / `already` / `done` /
`failed`）改走顶层 `format.*` 键，**15 个语言全部有译文**（原先无论界面语言都是英文）；同时删掉两个已死的键
`cmd.format.repair`、`formatBar.repair`。

⚠️ **不要再引入这种「一次点击整理多处」的修复 / 自动整理功能** —— 已明确否掉。

### 2. 同步上游 5 个提交

| 上游提交 | 内容 | 处置 |
|---|---|---|
| `371f37fd` | `fix(sidebar): show sidebar collapse button on Windows and Linux too` | **取用**（真实产品修复） |
| `78dc6479` | 致谢名单补一位测试者 | 取用（名单数据） |
| `1889ef67` / `46af04ee` | 上游把版本号 bump 到 5.0.1（含 `mcp-server`） | **以本仓库为准**，app 保持 5.0.3 |
| `73c88c2d` | 官网下载链接回退 5.0.0、等 5.0.1 发版 | 由第 3 节的整目录同步吸收 |

README（中英）与 `web/public/sponsors.json` 的冲突按 **本仓库一侧** 解决。

### 3. `web/` 与 `app-store/` 恢复与上游同步（同步的同时保留本地改动）

做法是**先整目录取上游**（`git checkout upstream/main -- web app-store`），再把本仓库对官网的本地改动
**逐处重新贴回**（补丁 `git apply` 打不上 —— 上游相关行已重构，改为逐条精确替换）。

| 目录 | 规模 |
|---|---|
| `app-store/` | **369 个纯新增、0 删除**：4.14.5–4.14.11 各语言发版说明 + `app-store/v5/` 商店素材（截图、`shared.json`） |
| `web/` | 59 个文件（24 新增 / 35 修改）：官网样式、v5 截图、i18n、隐私 / 安全 / 设置文档页 |

同步后**必须再贴回**的部分（否则会被上游内容覆盖）：

| 不纳入的内容 | 涉及文件 |
|---|---|
| 遥测服务端 | `web/functions/api/track.ts`、`web/functions/api/admin/stats.ts`、`web/ANALYTICS.md` |
| 推广计划页与组件 | `components/Promote.astro`、`pages/promote.astro`、`pages/zh/promote.astro`；`lib/supporters.ts` 里的 promoter 与 `PROMOTE_*` 常量 |
| 首页推广横幅 | `Hero.astro` 的 `PROMOTE_BANNER` 与 `.brand-update-banner` 样式 |
| 返利码埋点 | `Layout.astro` 里那段 `?ref=` → `/api/track` 的 `sendBeacon` 脚本 |
| 赞助组件里的推广块 | `Sponsor.astro` 的 `.promote-card` / `.promote-featured` / `.promote-quote`；致谢页的「推广者 / Promoters」分区 |
| 官网文案 | 隐私政策（中英）、安全白皮书（中英）、`FactPack`、`translations.ts`、对比页 —— 统计相关表述改为与实际行为一致 |

### 验证

- `vue-tsc --noEmit` 干净；`bash app/scripts/run-tests.sh` **490 / 490 通过 / 0 失败**（5.0.2 为 521：本轮 −31 例 `md-repair`）。
- `vite build` 成功，入口 `index-*.js` **869.39 kB**（5.0.2 因修复引擎为 874.51 kB；回到撤销前基线
  869.36 kB 之上 +0.03 kB，差量来自上游合并进的 `Sidebar.vue`）；稳定分包 **1,738.17 kB / gzip 530.02 kB**
  与各版本逐字节一致。
- 官网 `astro build`：**111 个 HTML 页面全部生成**；产物里 `/promote` 路由、`api/track` 与 `ref_download` 埋点**均已消失**。
- `cargo check` 通过（`solomd v5.0.3`）；上游合并只在 `Sidebar.vue` 动了一处 UI 条件，无 Rust 改动。

### 说明

- **本版把「上游同步」拆成了两笔提交**：一笔是纯上游内容（`web/` + `app-store/`），另一笔是对官网的
  本地改动。撤销修复引擎另有独立提交，互不混装，便于逐笔审阅。
- 官网那篇文章 `blog/v3-5-5-font-fix-self-hosted-analytics` 仍保留原样 —— 它是历史记录，写法上提到
  `api/track` 与 `web/ANALYTICS.md`，这两者在本仓库已不存在；如需一并改写请单独提。

---

## [5.0.2] — 2026-10-14

一条线：**本仓库自研改动，无上游同步**。六件事 —— 新增**页面内格式工具栏**（设置里可关）；
设置页高度改为可拖拽调整，基础页的 29 项设置搬进新的「编辑」分类；「设为默认编辑器」的提示不再固定英文；
窄窗口下标题栏不再压住菜单栏；标签页标出已经被删掉的文件；「修复格式」换成一个真的会修 **Markdown 语法**
的自研引擎（原先只是 Prettier 重排）。

### 1. 「设为默认 Markdown 编辑器」的提示不再固定英文

`set_as_default_markdown_editor` 原先直接返回**已经拼好的英文句子**
（`Ok("Set as default for 4 Markdown type(s)…")` / `Err("LaunchServices rejected the request…")`），
前端 `toasts.success(msg)` 原样弹出 —— 无论界面语言是什么，这条提示永远是英文。

| 层 | 改动 |
|---|---|
| `src-tauri/src/set_default.rs` | 返回值 `Result<String, String>` → `SetDefaultOutcome { ok, code, count, detail }`（`serde(rename_all = "camelCase")`）。**`code` 是语言中立的枚举串**：`doneMacos` / `failedMacos` / `doneWindows` / `failedWindows` / `doneLinux` / `failedLinux` / `failedUnsupported`。`detail` 只装**原始 OS 诊断**（OSStatus、注册表路径 + 错误、`xdg-mime` stderr），由前端插值成译文里的一个「值」，不再是一句话 |
| 同上（Windows 分支） | 拆出 `register() -> Result<u32, String>`：成功返回**成功的扩展名个数**，失败返回「出错的注册表路径 + OS 错误」（原先只写 `Can't create ProgId` —— 不说具体是哪个键）。Linux 分支的 `last_error` 也改为 `trim()` 后的原始 stderr，去掉 `Failed to run xdg-mime: ` 这层英文包装 |
| `components/SettingsPanel.vue` | 新增 `SET_DEFAULT_RESULT_KEY` 把 `code` 映射到 `settings.setDefault*` 键，`{count}` / `{detail}` 插值；`ok` 走 success toast，否则走 error toast；未知 code 落 `settings.setDefaultFailedUnknown` |
| `components/Slideshow.vue` | 顺手清掉同一类问题：放映帮助面板与底部提示原先是硬编码英文（`Slideshow Shortcuts`、`F fullscreen · ? help · Esc exit` 等），改走 `slideshowHelp.*` |
| `i18n/*.ts` ×15 | 新增 **25 个键**：8 × `settings.setDefault*`、16 × `slideshowHelp.*`、1 × `tabMenu.fileMissing`（见第 3 节） |

**边界（有意为之）**：本次**只**做功能文案（`setDefault` 的结果、放映帮助）。`toasts.error` / `toasts.warning`
一类**错误提示仍保持英文硬编码** —— `t()` 本身就有「当前语言 → 英文 → key」的兜底链，为错误信息补键纯属噪音。

### 2. 窄窗口下标题栏不再压住菜单栏

Windows 无边框标题栏里 `文件名 — SoloMD` 居中显示，菜单（文件 / 编辑 / …）从品牌图标向右展开。窗口拖窄时两者
在中间相遇，标题被菜单文字压住。实测 1756px 宽的窗口：标题自然宽 ≈577px 居中、菜单右边缘 ≈645px → 左间隙
**−55px**。

`components/Toolbar.vue` 的做法是让标题**在放不下时整体让位**（文件名在标签页上已经有了，不丢信息）：

| 做法 | 说明 |
|---|---|
| 量**真实文本宽** | 加一个**不参与布局的孪生 span**（`.titlebar__title-measure`：`position: fixed` + `visibility: hidden`，**不带** `max-width: 40%` 那道钳制），量出标题的自然宽度，而不是被 clamp 后的盒子宽 —— 这样 `a.md — SoloMD` 在长文件名会被隐藏的窗口上仍能留下 |
| 判据 | 居中框两侧到「菜单右边缘」与「窗口按钮左边缘」的间隙都 ≥ **12px** 才显示，否则 `v-if` 掉整条标题 |
| 触发 | `ResizeObserver` 盯标题栏盒子，`watch([titlebarTitle, settings.language])` 跟上「菜单宽随语言变、标题随活动标签变」；`onMounted` 里先量一次，避免窄窗口下先闪一帧 |

标题与测量元素**都在布局之外**，所以观察回调不可能把自己再触发一次（无 `ResizeObserver` 死循环）。

### 3. 标签页标出「文件已经不在了」

恢复到上次会话的标签页只带回了**文件名**，没带回文件本身。文件在资源管理器里被删 / 移走 / 改名后，标签照旧
显示最后已知的内容，没有一处提示它已经没了 —— 再从别处打开一个同名文件，两者无法区分。

| 层 | 改动 |
|---|---|
| Rust | 新增 `commands::fs_files_exist(paths: Vec<String>) -> Vec<bool>`（`Path::is_file()`），在 `runner.rs` 注册。**一次 IPC 问完所有标签**，而不是逐个 round trip（`fs_dir_exists` 只能判目录；`plugin-fs` 的 `exists()` 作用域只到 `$DOCUMENT`，用不了） |
| 状态 | 新增 `stores/missingFiles.ts`（Pinia）：**不挂到 Tab 上、不持久化** —— 这是对磁盘的**观测**，不是会话状态。每次启动 + 窗口获得焦点时重算，文件放回去就自动清除 |
| 触发 | `useFiles.refreshMissingFiles()`；`App.vue` 在 `onMounted` 与 `onWindowFocus` 调用；`tabs.markSaved()` 保存后立即清掉自己的标记（能保存当然说明文件在） |
| 排除 | 跳过 `saf:…`（SAF vault）与 Android `content://` —— 它们根本不是文件系统路径，`std::fs` 的「否」会是假话 |
| 样式 | `components/PaneTabBar.vue`：`.tab--missing .tab__name { text-decoration: line-through; color: var(--danger) }`（对齐 VS Code 的「红色 + 删除线」），`#218` 的「全部标签」下拉同样处理 |
| Tooltip | `{完整路径} - {t('tabMenu.fileMissing')}`（zh「已删除」/ en「deleted」） |

### 4. 页面内格式工具栏

正文上方新增一条格式工具栏（`components/FormatBar.vue`，高 38px），把最常用的排版动作放到手边；
原先挤在右上角工具条里的两个列表开关（**回车继承列表格式** / **自动编号**）移到这里，给标签页腾出宽度。
设置 → 编辑 →「显示格式工具栏」可关闭（默认开）。

| 分组 | 内容 |
|---|---|
| 1 | 加粗、下划线、斜体、删除线 |
| 2 | 标题（hover 展开 H1–H6）、下标、上标、引用 |
| 3 | 回车继承列表格式、自动编号、任务列表 |
| 4 | 行内代码、代码块、链接、图片、表格（hover 展开 6×4 网格，可鼠标滑选范围；或点「可视化编辑」打开表格编辑器） |
| 5 | 撤销、重做、修复格式 |

**不新造命令通道**：每个按钮都派发既有窗口事件（`solomd:format-markdown` / `solomd:menu-action` /
`solomd:editor-history` / `solomd:insert-markdown { snippet, paneId }`）。只有下划线 / 下标 / 上标是新的
`FormatKind` —— Markdown 没有这三种语法，改用**内联 HTML** `<u>` / `<sub>` / `<sup>`（渲染层是
`html: true`，`lib/sanitize-html.ts` 明确放行内联 HTML；为此加 markdown-it 插件是下策，`~x~` / `^x^`
本来就不会被渲染）。裸光标落在 `<u>foo</u>` 里时取词会把标签名也算进去（取成 `u>foo`），所以
`textRun()` 把范围裁回标签之间的内容。

| 层 | 改动 |
|---|---|
| `components/FormatBar.vue` | **新增**。整条 `@mousedown.prevent`：不夺编辑器焦点、不毁选区 |
| `lib/table-grid.ts` + `.test.ts` | **新增**：6×4 网格的取值与命中判定（`gridSizeAt` / `inGridSelection`），5 例单测 |
| `lib/md-format.ts` | 联合类型与 `FORMAT_KINDS` 加 `underline` / `subscript` / `superscript` |
| `components/Icons.vue` | 补 6 个图标：下划线 / 删除线 / 下标 / 上标 / 代码块 / 表格 |
| `App.vue` | `<FormatBar>` 挂在 `.main-col`（列向）里 `<Toolbar>` 与 `.workspace` 之间；`showFormatBar` 按「非手机 × markdown 标签 × 非预览/阅读 × 非 bases/inbox/typeLens/savedView」决定 |
| `components/Toolbar.vue` | 摘掉两个列表开关（已搬进 FormatBar），右上角不再被挤 |
| `stores/settings.ts` | `formatBar`（默认 true）+ `toggleFormatBar()` |
| `lib/md-format.test.ts` | +2 例：三种 HTML 标签的正反切换（含 `u>foo` 回归例）；另加遍历 `FORMAT_KINDS` 的守卫 —— `applyFormat` 的 `default:` 是标题分支，新 kind 漏写 `case` 会因为 `'#'.repeat(NaN) === ''` 给文本加一个**前导空格**，悄无声息 |

**位置**：不做拖拽 / 浮动。工具栏本来就能在设置里整个关掉，每个按钮也都有对应快捷键；浮动条会遮正文本身，
而拖拽手势还会与按钮的 `mousedown.prevent` 抢事件。若日后真要省这 38px，正确做法是加一个
「工具栏位置」设置项（编辑区上方 ⇄ 标签栏内），不是自由拖拽。

### 5. 设置页：高度可拖拽调整 + 新增「编辑」分类

**高度**：面板底部多了一条拖拽量尺（`role="separator"`，↑↓ 键步进 24px），高度存
`settings.settingsPanelHeight`（默认 **520**，钳 280–1400），超出时页面区内部自己出滚动条。

**根因值得记一笔**：`.settings__layout` 原先写的是 `flex: 1`，即 `flex: 1 1 0%` —— **basis 归零**，
里面那句 `height: min(600px, 78vh)` 一直是**死代码**，高度完全由 flex 撑满。于是「太高」与「调不动」
是同一个原因：改成 `flex: 1 1 auto` 之后显式高度才真正生效（无剩余空间时 grow 不动，小窗口由 shrink 回退）。
弹窗是垂直居中的，长高 d 会同时把顶边抬起 d/2，所以拖拽位移按 **×2** 换算，量尺才贴着指针走；
上限按「面板顶边到视口边缘」推算，与起始高度无关。拖拽期间的光标靠 `body.settings-grip--dragging`
（弹窗 teleport 到 body，scoped 选择器够不到）。

**新分类「编辑」**（基础 → **编辑** → 写作）：基础页只剩 语言 / 主题 / 字体 / 等宽字体 / 字号 / 界面字号 /
全局缩放，其余 **29 个 `<section>`**（自动换行往下全部）迁进 `editing`。除了类型联合与 `categories` 数组，
**还必须同时加进 CSS 显示白名单的两行**（`[data-active-cat="editing"] > [data-cat="editing"]` 与
`> section[data-cat="editing"]`）—— 漏一行该页全空。

**搜索框外框显示不全**：`.ds-modal__body` 是滚动容器，会在 padding 边缘裁切；搜索行顶部 padding 原为 0，
输入框 4px 的 `--ring` 顶边被切掉。改 `padding: 6px 24px 12px` + `position: sticky; top: 0`。
背景用 `--bg` 而**不是** `--bg-pop`（深色主题下两者有色差，会显成一条带）。

### 6. 「修复格式」：自研 Markdown 修复引擎 ⚠️ 已在 5.0.3 整套撤销

> **本节只作历史记录。** 该引擎因「一次点击连带改多处、不可控」已在 **5.0.3** 撤销，
> 星形按钮已回到 `format.markdown`（Prettier）。详见 5.0.3 第 1 节。

原先工具栏那颗星是 `format.markdown`（Prettier 重排），既不会修语法，toast 也是硬编码英文。现在换成
`lib/md-repair.ts` 的纯函数 `repairMarkdown(src) -> { text, fixed[], unparsed[] }`，按「能确定意图就改、
确定不了只报告」两档工作。

| 能自动修（`fixed`） | 说明 |
|---|---|
| 未闭合围栏 | 补到文件尾 |
| **短一截的关闭围栏** | 关闭处只写了 1~2 个反引号 —— 任何 Markdown 规范里这**都不是**围栏，块会一直张着，把后面的标题吞进代码块（mermaid 图因此报 `Parse error … got 'NODE_STRING'`）。按开围栏的缩进重写成完整标记 |
| 表格 | 缺竖线的行按最宽行补齐对齐；分隔行缺短横线时按表头重建 |
| 行内 | `](` 缺 `)`；链接目标含空格却没用 `<>` 包；单侧反引号 |

| 只报告（`unparsed`） | 为什么不改 |
|---|---|
| `**` 个数为奇数 | 不知道该往哪一侧补 |
| 有 `](` 时方括号不配对 | 正文里的裸 `[` 是 `array[0]` 这类正常写法，猜不得 |

| 层 | 改动 |
|---|---|
| `lib/md-repair.ts` | **新增**（纯函数：围栏遮罩 + 表格重建 + 行内三修）|
| `lib/md-repair.test.ts` | **新增 31 例**，含 mermaid「双反引号关闭围栏」的原始样例 |
| `composables/useCommands.ts` | 新命令 `format.repair`。⚠️ 此处 `useI18n` 必须解构成 **`tr`** —— 该文件已有局部 `const t = freshActiveTab()` 会遮蔽 |
| `lib/keybindings.ts` / `useShortcuts.ts` / `lib/app-menu.ts` | 注册命令（**无默认快捷键**），菜单「格式 → 修复 Markdown 语法」 |
| `components/FormatBar.vue` | 星形按钮改指向 `format.repair` |
| `i18n/*.ts` ×15 | `repair.*` 8 键（`fixed` / `unparsed` / `none` / …），修复结果提示随界面语言 |

**安全边界**：围栏遮罩保证**代码块内部的内容永不改写**；短围栏只在**已打开的围栏内**、且**与开围栏同字符**
时才判定（正文里的散反引号照旧不动，代码块里的波浪线行仍是内容，CommonMark 也这么认为）。
**一处已知取舍**（已写成测试名）：教人怎么写代码块的教学片段里，单独一行的两个反引号会被一并改写 ——
它与「打错的关闭围栏」在文本上完全同形，只能靠意图区分；修复是用户主动点的一次检查，此处偏向
「让文档能渲染」的一边。

### 验证

- `vue-tsc --noEmit` **干净** —— 15 个语言文件按 `I18n` 全量类型核对（缺键 / 多键都会报错）。
- `cargo check` 通过（`solomd v5.0.2`）。第 4–6 节无 Rust 改动，未再跑 cargo。
- `bash app/scripts/run-tests.sh`：**521 用例 / 521 通过 / 0 失败**（5.0.1 基线 482，本轮 +39：`md-repair` 31、`table-grid` 5、`md-format` 3）。
- `vite build` 成功。入口之外那个稳定的 **1,738.17 kB / gzip 530.02 kB** 分包与 5.0.0 / 5.0.1 基线
  **逐字节一致**；本轮新增的 UI 代码落在 `index-*.js`（874.51 kB）—— 判断体积回归要按模块看，
  别拿 1,738 那个块当唯一标尺。

### 说明

- **本版是重新打的一次。** 最初的 `v5.0.2` 标签 / CI 构建 / draft Release 在人工评审之前就被删除（内容从未
  对外发布），四项修复与页面内工具栏补齐后仍用同一个版本号重新打 —— 序号没有被浪费，`main` 上的提交也没有
  改动过历史。
- **「打开文件夹无法选择桌面」不再排查。** `pickerStartDir()` 保持现状：4.14.3 那条「起点目录必须真实存在」
  的修复已完整在位；而导航窗格顶部那个「桌面」是 shell 的**无路径命名空间根**，确认它必然报
  `MK_E_UNAVAILABLE`（中文「没有供标记使用的对象」）—— 这是 OS 对话框自己的行为，VS Code 的
  「打开文件夹」同样如此。结论已写在 `pickerStartDir()` 的源码注释里，别再重复投入。

---

## [5.0.1] — 2026-10-13

一条线：**同步上游 3 个提交**（5.0.0 发版之后的补丁：文件树两处 + MCP 反链一处）。**零冲突**。

### 上游同步

上游 `03d38a68..353f95aa`：**3 个提交**、**4 个文件**、+155 / −18。
分叉点 `03d38a68` 正是上次同步（5.0.0）合并的上游 tip，两侧边界干净。
这 4 个文件本仓库一侧**从未改过**（`git log 03d38a68..HEAD -- <4 files>` 为空），
因此 `git merge upstream/main` **一次干净通过，无冲突**，无异于常规重放。

| 上游提交 | 内容 | 落地文件 |
|---|---|---|
| `fix(file-tree): toggle folder when clicking chevron caret directly (#401)` | 直接点文件夹行上的 ▸ 箭头即可展开 / 收起（原先只有点行主体才响应） | `app/src/components/FileTree.vue` |
| `fix(file-tree): do not switch workspace when opening files inside it or clicking tree (#402)` | 在树里打开文件、或点击树本身时不再误切工作区 | `app/src/composables/useFiles.ts` |
| `fix(mcp): get_backlinks finds [[folder/note]] and [[note.md]], skips fenced code (#407)` | 反链匹配与 App 侧解析器对齐（大小写不敏感、带 / 不带扩展名、文件夹路径按整段匹配）；`extract_wikilinks` 不再扫围栏代码块 | `mcp-server/src/tools.rs`、`mcp-server/src/workspace.rs` |

`#407` 的意义：`get_backlinks` 原先拿**原始链接目标**对比**原始笔记名**，所以 `[[projects/sub/deep]]`
不算 `deep` 的反链，而传 `list_notes` 返回的 `deep.md` 也匹配不到任何东西。现在按 `#278` 起 App 侧
解析器的同一套规则匹配。

**排除项**：本轮上游未触及 `web/` / `app-store/` / `server.json`，无需回退；
合并后排除项**零回流**。MCP 源码属**产品功能**，原样跟进。

### 已发现的既有缺陷（不属本次同步，本轮未修）

`mcp-server` 的 `safety::tests::resolve_new_refuses_parent_dir_components` 在 **Windows 上必失败**：

```
thread 'safety::tests::...' panicked at src\safety.rs:167:9:
assertion failed: resolve_new(&ws, &abs).is_err()
```

**根因**（已用 `rustc` 探针实测）：`env::temp_dir()` 得到 8.3 短路径 `C:\Users\ADMINI~1\…`，
经 `canonicalize()` 返回 **verbatim 路径 `\\?\C:\…`**；而 Rust 的 `Path::components()`
对 verbatim 前缀**不做分隔符解析** —— 余下整条路径被当作**单个 `Normal` 组件**返回：

| 输入 | `components()` | `has_parent_dir` |
|---|---|---|
| `\\?\C:\…\dotdot/sub/../../x.md` | `[Prefix, RootDir, Normal(…7 段…), Normal("dotdot/sub/../../x.md")]` | **false** |
| `C:\…\ws\sub\..\..\x.md`（非 verbatim） | `[Prefix, RootDir, … , ParentDir, ParentDir, Normal("x.md")]` | true |
| `../x.md` | `[ParentDir, Normal("x.md")]` | true |

于是 `resolve_new()` 开头那行遍历拦截

```rust
if raw.components().any(|c| matches!(c, Component::ParentDir)) { return Err(...) }
```

对 verbatim 路径**静默失效**。上游 CI 只跑 `app/src-tauri` 的 `cargo test --lib/--bin`，
**不跑 `mcp-server`**，所以这个失败在 CI 里从未暴露。
MCP 源码按**产品功能**处理，跟随上游修复；本轮**不擅自改**，另行向上游报。

### 验证

- `vue-tsc --noEmit` **干净**。
- `vite build` 入口 chunk **1,738.17 kB / gzip 530.02 kB**，与 5.0.0 基线**逐字节一致**（无包体回归）。
- `bash app/scripts/run-tests.sh`：**482 用例 / 482 通过 / 0 失败**。
- `cargo test`（`mcp-server`）：**34 通过 / 1 失败** —— 唯一失败即上述 Windows verbatim 既有缺陷，
  `safety.rs` 与合并前**逐字节相同**，可确认与本次同步无关。
- 排除项零回流：`git diff HEAD~1 HEAD -- web app-store server.json .github/workflows/` 为空；
  `TelemetryBanner.vue` 未回归。
- 版本号四处一致（`app/package.json` / `tauri.conf.json` / `Cargo.toml` / `Cargo.lock`）= **5.0.1**。

---

## [5.0.0] — 2026-10-13

一条线：**同步上游 129 个提交**（上游 4.14.11 → **5.0.0**，即 `feat/v5-ui` 大版本合并）。
v5 是一次界面重构：设计令牌层、52px 头部 + 整列侧栏、面板解剖、手机外壳、模糊命令匹配、
真正的「跟随系统」主题等。上游的推广、赞助、遥测、商店分发与 MCP 登记相关内容不纳入；
本仓库的 9 项自研修复（#395 #390 #381 #389 #387 #385 #384 #382 #378）与构建脚本全部保留。

### 上游同步

上游 `f0f22279..03d38a68`：**129 个提交**（106 个非 merge + 23 个 merge）、**659 个文件**有改动。
分叉点 `f0f22279` 正是上次同步（4.14.11）合并的上游 tip，两侧边界干净。

落地方式沿用上次：**真实 `git merge upstream/main`，在冲突处逐个取舍**。初始 34 个冲突文件，
回退 `web/` 与 `app-store/` 后剩 **24 个**，其中 18 个需人工取舍，其余重叠文件由 git 自动合并。
合并后相对本仓库 HEAD 净改动 **391 个文件**（新增 218 / 修改 172 / 删除 1）。

**排除（不纳入）**

| 项 | 上游 5.0 的内容 | 处置 |
|---|---|---|
| 遥测 | 重新引入 `TelemetryBanner.vue`、设置页「匿名用量」开关、`lib/telemetry.ts`、各处的 `track(...)` | 删除；`settings.ts` 保留迁移代码继续清理 `telemetryEnabled` / `telemetryNoticeAck` |
| star 提醒 / 推广 | `scheduleStarPrompt` 一类提醒、`AboutDialog` 的 promoters 区块与 promote 按钮 | 不纳入（原有的 sponsors / testers 感谢名单保留） |
| App Store / 商店分发 | `app-store/` 整目录、`scripts/asc-apply-metadata.py`、`asc-upload-screenshots.py`、`verify-mac-signed-interactive.py` | 整目录回退 + 脚本删除 |
| 官网 `web/` | 5.0 版站点、真实截图、whats-new、llms | 整目录回退（仍冻结在 4.14.x） |
| MCP Registry 登记 | `server.json` | 冻结；`mcp-server/src` 作为**产品功能**原样跟进（mcpb manifest 已随版本号到 5.0.0） |

**纳入（产品代码）**

界面 / 交互（v5 主体）

| 上游提交 | 内容 |
|---|---|
| `feat(v5): interface spec, 5.0 token layer, icon set` | CSS `@layer` 设计令牌层 + 新图标集 |
| `feat(v5): window frame` / `editor surface, pill tabs, stats pill` | 52px 头部、Windows 标题栏、整列侧栏、胶囊标签页 |
| `feat(v5): one menu style, dialogs, settings cards, palette, toasts` | 统一的菜单 / 对话框 / 设置卡片 / 命令面板 / toast |
| `feat(v5-panels)` | 右侧栏与整页视图的 5.0 面板解剖 |
| `feat(v5): phone shell` + `PhoneTabBar` / `KeyboardBar` / `SelectionBubble` | 手机外壳（笔记首页 / 搜索 / 编辑器 + 底栏）与 iPad 竖屏覆盖式侧栏 |
| `feat(v5): a find bar that belongs in 5.0` | `lib/cm-find-panel.ts`：查找条换成 v5 的 DOM（仍是 CodeMirror 的 search panel） |
| `feat(palette): fuzzy command matching` | 命令面板模糊匹配（含"不跨词命中"的修正） |
| `feat(theme): a real "System" theme that follows the OS appearance` | `followSystemTheme` + 主题校验 |
| `feat(preview): clickable task checkboxes write back to the source` | 预览里勾选任务清单回写源文件 |
| `perf(app): load KaTeX and highlight.js after the first paint` | `lib/render-deps.ts`：KaTeX / hljs 延迟加载；入口分包里给 `@vscode/markdown-it-katex` 加 katex stub |

功能修复（节选，共 54 个 `fix`）

| 内容 | 备注 |
|---|---|
| `fix(render): preserve URL-valued Markdown link labels (#395)` | **与本地 4.14.12 的方案一致**（按位置判断前一兄弟是 `(` 的 `LinkMark`）；本仓库保留抽取出来的 `lib/link-destination.ts` + 8 例单测 |
| `fix(table): guard table editor draft against backdrop click and background tab closure (#381, #390)` | 上游也独立做了；本仓库保留自己的「应用 / 丢弃 / 取消」浮层，**接入上游的 `solomd:table-close-request` 事件**（App.vue / useShortcuts 派发） |
| `fix(session): remember the caret per tab`、`fix(editor): a new note takes focus`、`fix(fs): save UTF-16LE/BE files as UTF-16`、`fix(docx): keep math in Word export`、`fix(export): embed relative images, drop front matter`、`fix(format): code block and bold/italic toggle off from inside`、`fix(commands): transforms read the editor's current text`、`fix(quick-switcher): stop offering renamed and deleted files`、`fix(backlinks): file-absolute link lines`、`fix(split): the panes line up again` 等 | 全部纳入 |

工程 / 测试

| 上游提交 | 内容 |
|---|---|
| `test: one command for the frontend unit tests, and CI runs them` | `app/scripts/run-tests.sh` + `.github/workflows/tests.yml`（node:test + Rust lib 测试） |
| `test-hooks.mjs`（随上一条） | **Node 解析钩子：无扩展名相对导入自动补 `.ts`** —— 正是本仓库之前那 8 个失败用例的根因，纳入后 **482/482 全绿** |
| `chore(deps): Tauri 2.12` | `@tauri-apps/*` 全线升到 2.12.x |
| `test: Windows regression suite` + `scripts/regress/*` | 上游的四平台手工回归套件（mac/win/linux/android，71 个用例）；**删除 `K05-telemetry-setting.js`**（它检验的正是本仓库已删掉的「匿名用量」开关），`lib/setup.js` 与 `README.md` 里的遥测措辞一并改掉 |
| `chore(v5): drop the unused StatusBar` | 上游删掉未被渲染的 `StatusBar.vue`；本仓库一侧同名文件未被改过，安全跟随（`PomodoroPill` / `WritingGoals` 已改挂在 `StatsPill` 下） |

### 冲突取舍

18 个需人工取舍的文件，几个关键判断：

| 文件 | 取舍 |
|---|---|
| `app/src/components/Editor.vue` | **两者都留**：v5 的查找面板（`createFindPanel`）与本仓库的 #389「Ctrl+F 切换」共存（`searchPanelOpen` 仍然有效） |
| `app/src/components/Preview.vue` | **保留本仓库的阅读模式排版**（#143/#384：衬线字、`--content-font-size` 不放大、两侧"纸页"阴影、`tbody` 隔行底纹），**拒绝上游 5.0 §5**（那次把阅读模式改回与编辑器同字体、只留更大的页边距） |
| `app/src/components/TableEditor.vue` | 保留本仓库的 #390/#381/#382（`baseline` 脏检查 + 自绘确认浮层 + 列选择条），**摘掉上游那套重复实现**（`initialTable` / `closeConfirm` / `DsModal` 确认框），只留上游的 `solomd:table-close-request` 监听并把 `:inert` 接到本仓库的浮层上 |
| `app/src/lib/keybindings.ts` | 取上游（v5 的 `category` 重分类 + 去掉重复项），再回植本仓库的 `insert.table` |
| `app/src/components/Toolbar.vue` | 取上游 v5 结构，再回植本仓库的 `openInsertTable()`（改走上游的 `closeAllDropdowns()`）与两个列表续行/自动编号 flat 按钮；这两个按钮按 v5 的窄屏约定加了 `!isNarrow`（`isNarrow` = 视口 ≤600px 的手机布局） |
| `app/src/lib/cm-live-render.ts` | 保留本仓库的 `isLinkDestinationUrl()`（行为与上游一致，但有独立单测） |
| `app/src/stores/settings.ts` | 两者都留：本仓库的遥测 key 清理 + 上游的系统主题校验 |
| `app/vite.config.ts` | 两者都留：本仓库的 `VENDOR_GROUPS` 手工分包 + 上游的 katex 插件 stub |
| `README.md` | 保留本仓库的 GitHub Releases / Windows-only 说明与 `chenghaitao` 链接；取上游「16 tools」措辞；删掉上游的 brew / install.sh / winget 安装段 |
| `app/src/i18n/zh.ts` | 9 个冲突块**全取上游**（`en.ts` 是权威键集，上游补了 `openLensTooltip` / `modes` / `removeTag` 等新键，缺键 `vue-tsc` 会报错），同时把上游翻译工具产出的双引号统一回单引号 |

### 验证

- `vue-tsc --noEmit` **干净**（16 个语言文件按 `Record<Lang, () => Promise<I18n>>` 全量核对）。
- `vite build` 入口 chunk **1,738.17 kB / gzip 530.02 kB**，与 4.14.13 基线**逐字节一致**（无包体回归；
  本仓库的 `VENDOR_GROUPS` 分包仍在生效，`vendor-editor` / `vendor-katex` / `vendor-preview` 均在）。
- `bash app/scripts/run-tests.sh`：**482 用例 / 482 通过 / 0 失败**。上次同步时那 8 个失败
  （无扩展名相对导入）是上游 `test-hooks.mjs` 解析钩子修好的。
- 排除项零回流：全仓 `app/src` 已无 `lib/telemetry` / `TelemetryBanner` / `track(` 引用；
  `web/`、`app-store/`、`server.json` 与本仓库 HEAD 逐字节相同。
- 本地自研零丢失：`build.bat` / `release.bat` / `scripts/bump-version.js` / `scripts/package-portable-win.ps1` /
  `lib/link-destination.ts`(+test) / `lib/insert-table.ts` / `InsertTableDialog.vue` / `lib/file-link.ts` 全部在位。
- 版本号四处一致（`app/package.json` / `tauri.conf.json` / `Cargo.toml` / `Cargo.lock`）= **5.0.0**。

---

## [4.14.12] — 2026-10-10

一条线：**一次修完 9 个待办 issue**（全部是本仓库自研，本版**不含任何上游同步**），外加设置界面的中文补全。
改动集中在编辑器 / 表格 / 文件链接三条线，另含一处窗口外观修正。

### 文件链接（#380）

| 面 | 内容 |
|---|---|
| `lib/markdown.ts` | 覆写 markdown-it 的 `validateLink`：其默认 `BAD_PROTO_RE` 把 `file:` 与 `javascript:` / `data:` 一起拒绝，本地文件链接连 `<a>` 都生成不出来，退化成原文。改为放行 `file:`，仍拦 `javascript:` / `vbscript:` / `data:text` |
| `lib/file-link.ts`（新） | `localPathFromHref()`：markdown-it 会把 href 百分号编码（手写的 `\` → `%5C`），点击时解码回真实路径 |
| `lib/image-resolve.ts` | 同样解包 `file:`，否则 `![](file:///F:/a.png)` 会从"显示原文"变成"坏图" |

href 刻意保留 `file:` 前缀（裸 `C:\…` 会被 sanitizer 的 `ALLOWED_URI_REGEXP` 拦掉，`file:` 两边都放行）。
新测试 `file-link.test.ts`（7 例）+ `markdown-file-link.test.ts`（5 例，走 `renderMarkdown()` 全链路）。

### 编辑器

| issue | 内容 |
|---|---|
| #395 | 实时编辑模式下 `[label](url)` 的 url 半边被多隐藏了一份：GFM autolink 把 URL 形状的 label 也标成 `Link` 内的 `URL` 节点。判据改为按位置判断（前一兄弟是 `LinkMark` 且文本为 `(`），抽成叶子模块 `lib/link-destination.ts` + 8 例回归测试 |
| #389 | Ctrl+F 改为**切换**：已打开时再按一次关闭并把焦点还给编辑器。CodeMirror keymap、plain 模式查找条、预览搜索三处行为统一。坑：同一元素上多个 `@keydown` 会被 Vue 合并成数组并可能互相遮蔽，Esc 与 Ctrl+F 需合并进一个 handler |

### 表格

| issue | 内容 |
|---|---|
| #390 / #381 | 表格编辑器在「有改动但未应用」就关闭时提醒。以打开时序列化的 `baseline` 判脏（不能拿 `props.source` 比，否则未对齐的原始表格一打开就算脏）；Esc / 背板点击 / ✕ / Cancel 全部走 `requestClose()`，脏则弹「应用 / 丢弃 / 取消」浮层。**#381 无需额外代码** —— 它的关闭路径即本轮改掉的同一条 |
| #382 | 表头**上方**新增一行「列号条」（真 `<tr>`，列宽自然跟随，不必跟横向滚动做同步），支持单击选单列 / `Shift` 扩选区间 / `Ctrl` 加选；对齐按钮改为「所选列对齐全部一致才高亮」。模型层新增纯函数 `setAlignMany(t, cols, align)`（越界索引跳过、无变化时返回原对象，避免弄脏 #390 的基线） |
| #387 | 插入表格改为对话框，可填行 / 列数（列 1–20、数据行 1–100，**表头另计**）。按用户要求**不做**「根据窗口调整表格」与「为新表格记住此尺寸」。新增 `lib/insert-table.ts` + `InsertTableDialog.vue`；`insert.table` 从 `INSERT_SNIPPETS` 移除（否则会 shadow 掉可绑定动作），四处入口（工具栏 / Paragraph 菜单 / 命令面板 / 快捷键）统一走 `solomd:open-insert-table-dialog` |

新快捷键 `insert.table` 默认 **`Mod+Alt+Shift+I`**（`Mod+Alt+I` 已被 Typora 预设占用）。

### 标签页 / 设置

- **#385**：标签页右键菜单加「复制路径」，复用已有的 `explorer.copyPath` 键（15 个语言均已翻译，无需新增）。
- **设置中文未翻译**：`zh.ts` 与 `en.ts` 逐键比对（walk 两棵树，`zh[k] === en[k]` 即未译），未译数 **128 → 27**。
  剩下的 27 处是品牌名（Pandoc / CodeMirror / GitHub / SM.MS）、快捷键（S / N / Del）、占位示例
  （`https://…`、`/Users/me/...`）与字面 Markdown 片段，**按设计保留英文**。
  本轮另新增 11 个键（表格编辑器脏检查 / 插入表格对话框 / 列选择），**15 个语言文件全部铺上真翻译**
  （`zh: I18n` 是全量类型，少一个文件 `vue-tsc` 就报错）。

### 窗口外观（#378）

- **导出保存面板底部的残留阴影**：`app/src-tauri/tauri.windows.conf.json` 的 `shadow: true` → **`false`**。
  tao 的 `shadow` 不是「让 DWM 画个阴影」，而是**把 HWND 撑大**（左右 / 下各 +`SM_CXSIZEFRAME + SM_CXPADDEDBORDER`
  ≈ 8px，上 1px），再用 `WM_NCCALCSIZE` 把客户区缩回去 —— 可见窗口因此比 HWND 小一圈。
  关掉后窗口没有任何描边，故在 `src/styles/main.css` 给 `#app` 补 `box-shadow: inset 0 0 0 1px var(--border)`
  （inset 不占布局）。
- **「弹窗时无法拖动标题栏」是预期行为，保留**：`tauri-plugin-dialog` 的 `save()` 总是把调用它的 webview 作为
  owner（`set_parent`），面板因此对主窗口模态。曾实现的「无 owner 非模态面板」已**整体回退**
  （`export_dialog.rs` / `save-panel.ts` 已删，四处调用点还原为 `saveDialog()`），别再往这个方向改。
- **2026-10-10 二次调查结论（不改代码）**：关掉 `shadow` 后仍偶发的底部灰带是**框架层现象** —— 原生保存面板
  弹出时主窗口被禁用，Windows/DWM 在这一刻重算边框而露出的原生带，数秒后自愈。取证见
  `.workbuddy/memory/2026-10-10.md`（续二）：灰带 ≈30px 且完全平坦、`#B7B6B2`、带内无任何本应用文字，
  全仓 CSS/JS 无规则可产生它；在本机其他 Rust/Tauri 应用同样复现，**用户已确认不处理**。
  事实与「将来若要修」的方向已写进 `win_chrome.rs` 模块注释（`shadow: false` 一节末尾的 Known limitation）
  与 `MEMORY.md`，**尤其不能摘 `WS_CAPTION` / `WS_THICKFRAME`** —— Win11 Snap Layouts 依赖它。

### 验证

- `vue-tsc --noEmit` 干净；`vite build` 入口 chunk **1,738.17 kB / gzip 530.02 kB**，与 4.14.11 基线一致（无包体回归）。
- `node --experimental-strip-types --test "src/lib/*.test.ts"`：**344 用例 / 336 通过 / 8 失败**，
  8 个全是仓库既有的失败（无扩展名相对导入，`node --test` 无法解析），与本版改动无关。
  本轮顺带把 `markdown-table.test.ts` 的导入补上 `.ts`，使它由失败转为 16/16 全绿。

---

## [4.14.13] — 2026-10-11

一条线：**阅读版式四项易读性优化**（上游 issue #384）外加**阅读模式控件顺序修正**。改动全部落在
`Preview.vue` 的样式与 `ReadingView.vue` 的模板顺序；本版**不含任何上游同步**。

### 阅读版式（#384）

全部落在 `Preview.vue` 的**非 scoped** `<style>` —— v-html 渲染出来的内容拿不到 scoped 属性，
所以该文件里的规则一律手动前缀 `.preview-content`。

| # | 现象 | 根因 | 改法 |
|---|---|---|---|
| 1 | 切到阅读模式字看起来突然变大 | `.preview-content--reading` 原为 `font-size: calc(var(--content-font-size, 15px) * 1.2)`，默认得到 **18px**，而编辑器默认 14px、预览 15px | 去掉 1.2×，直接继承预览字号。阅读模式的辨识度来自衬线字体、更宽的列与 1.8 行距，**不该靠放大字号** |
| 2 | 阅读区与非阅读区之间没有边界 | 阅读列与宿主同为 `--bg`，不像"一页纸" | 加左右柔和 `box-shadow`（两条 1px 实线 + 两条 `-14px 0 22px -14px` 渐变），色取 `color-mix(in srgb, var(--text) …)` → 浅色主题是暗影、暗色主题是光晕，一条规则通吃两套主题。开启「预览自适应宽度」（全出血）时置 `none`：两侧没有画布，阴影只会糊在窗口边框上 |
| 3 | 宽表格横向读行容易串行 | 无隔行色差 | `.preview-content tbody tr:nth-child(even)` 加 4.5% 底纹。只作用于 `tbody`，表头不上色 |
| 4 | 关掉「预览自适应宽度」改用固定宽度后，表格缩得很窄悬在列中间 | #367 把滚动容器设成 `display: block; width: max-content`，本意是"超宽表不把正文推走"，副作用却是**每张表都收缩到内容宽** | 改成 `width: 100%`，表格与正文同宽；超宽表仍由 `overflow-x: auto` 接住 |

### 阅读模式控件顺序

顺序 `[—][□][✕ 关应用][✎ 退出]` → **`[✕ 关应用][—][□][✎ 退出]`**。

- **背景**：Windows 无边框构建下，阅读模式会把工具栏（连同真正的标题栏按钮）一并卸载，所以这组浮动
  控件里必须镜像出窗口按钮；其中 ✕ 是**退出整个应用**的那个。原先它紧挨着浏览者寻找「离开阅读模式」
  的位置，而 ✕ 字形天然被读成「关掉当前视图」。
- **取舍**：把窗口三键整体放到最左、退出阅读放到最右，让两个易混按钮距离最大化 —— 在这里
  **「避免误点」优先于「贴合 Windows 标题栏在最右的惯例」**。
- 没动任何 handler（`winClose` 仍是 `getCurrentWindow().close()`）；macOS / iOS 不渲染窗口按钮，
  那里仍只有最右一个笔按钮，位置不变。
- 顺带更正文件头注释里早已过时的描述（还写着 "A small floating ✕ button (top right)"）。

### 附注：点 ✕ 会退出整个应用，这是预期行为

排查结论存档，避免以后当回归重查：

- 不是 bug。`winClose()` → `getCurrentWindow().close()` 自 **#221（`b20cfe74`，2026-08-12）** 起
  就是这个语义，与标题栏 ✕ 完全等价。它与 #384 无因果关系 —— #384 是纯 CSS 改动。
- 之所以让人困惑：**2026-09-25 之前，「退出阅读模式」那个按钮本身就是 ✕**（`<Icon name="close" />`），
  右上角曾经两个 ✕ 并排。`c30e50f8` 为消歧才把它换成笔图标，肌肉记忆停在了旧版。
- **不会丢失草稿**：关闭链路 `getCurrentWindow().close()` → `CloseRequested` →
  `runner.rs` 拦下并改发 `solomd://close-requested` → `App.vue` 先 `flushPendingEdits()`
  再 `tabs.persist()` + `tiles.persist()`，主窗口的标签会在下次启动 session restore 回来。
  只有第二窗口才弹未保存确认，因为它不参与 restore。

### 验证

- `vue-tsc --noEmit` 干净；`vite build` 入口 chunk **1,738.17 kB / gzip 530.02 kB**，与 4.14.12 基线
  逐字节一致（无包体回归）。
- `node --experimental-strip-types --test "src/lib/*.test.ts"`：**344 用例 / 336 通过 / 8 失败**，
  8 个全是仓库既有的失败（无扩展名相对导入，`node --test` 无法解析），与本版改动无关。

---

## [4.14.11] — 2026-10-09

一条线：**同步上游 43 个提交**（上游 4.14.10 之后 → 4.14.11），只取纯产品代码的功能与修复；
市场推广、赞助、遥测、商店与 MCP 分发登记相关内容不纳入；本地改动（列表续行开关、
启动懒加载、i18n 分包、文件新鲜度兜底巡检）全部保留。

### 上游同步

上游 `3a83d7e..f0f22279` 共 **43 个提交**、117 个文件有改动。分叉点 `3a83d7e` 正好是上次同步（4.14.10）
合并的上游 tip，两侧边界干净。

落地方式沿用 4.14.10 的做法：**直接 `git merge upstream/main`，在冲突处逐个取舍**。冲突只有 14 个文件，
其中 12 个属排除路径（`web/` 与 `server.json` 的整目录回退），**真正需要人工取舍的只有 2 个**
（`App.vue`、`useFileWatcher.ts`），其余 20 个重叠文件由 git 自动合并。

**纳入（38 个提交，纯产品代码）**

前端 i18n / 查找

| 上游提交 | 内容 |
|---|---|
| `8bb2be07` | 查找 / 替换面板跟随 UI 语言 |
| `1a23236a` | 已打开标签页里的查找面板跟随语言切换 |
| `665dffae` | 预览搜索的占位符与按钮标题改用真实 i18n 键 |
| `3a57614e` | 非 macOS 上「在文件管理器中显示」用对名字（Windows 显示"资源管理器"） |

编辑器

| 上游提交 | 内容 |
|---|---|
| `44309aa2` | 代码块与加粗 / 斜体可从内部反向切换关闭 |
| `3778ef13` | Tab 按有序列表标记宽度缩进列表项 |
| `7a06ed60` | 新建笔记在 CodeMirror 里获得焦点 |
| `91ba0404` | 分屏两栏重新对齐（5.0 回归）；列表不再把编辑器甩回去 |

快捷键 / 命令

| 上游提交 | 内容 |
|---|---|
| `9536421a` | redo 不再启动番茄钟 |
| `8a8ccc50` | Linux：Ctrl+B 不再在松键时自我撤销 |
| `5423d44b` | 命令转换读取编辑器当前文本，而不是陈旧副本 |
| `97429dbb` | 快速捕获默认热键不再抢公式编辑器的 Ctrl+Alt+M |

文件 / 磁盘 / 会话

| 上游提交 | 内容 |
|---|---|
| `4fcb1eec` | UTF-16LE/BE 文件另存为 UTF-16，而不是 UTF-8 |
| `41273552` | 不再弹假的「磁盘文件已变」对话框，也不会在读键中途弹 |
| `744a38d1` | 退出前最后半秒输入的内容重启后仍在 |
| `bcde170b` | Windows：退出真的退出、重启总有窗口、第二个窗口丢弃编辑前先询问 |
| `d807c1b0` | 快速切换不再列出已重命名 / 已删除的文件 |

导入 / 导出

| 上游提交 | 内容 |
|---|---|
| `e2078bb6` | DOCX 导入保留加粗、编号列表与任务状态 |
| `1057e217` | DOCX 链接保留 URL |
| `c66bee7e` | Word 导出保留数学公式 |
| `07e45820` | Linux 上文字版 PDF 保留 KaTeX 斜体字母（E, m, c, x, dx） |
| `1d4ffb28` | Linux 上「导出为图片 / 复制为图片」恢复可用 |
| `ee1b06e0` | Linux 上粘贴图片可用 |

面板 / 结构 / Mermaid

| 上游提交 | 内容 |
|---|---|
| `d803e5fd` | 反向链接支持文件绝对路径链接行，并可跳转 |
| `271d77c6` | 写新类型定义前先创建 `Types/` |
| `857fbe6a` | 收件箱切换标记后保存；mtime 精确到秒 |
| `566872c2` | 坏掉的 mermaid 图不再把错误气泡留在应用下方 |
| `d89cd697` | 分屏预览同一篇笔记时，两侧的 mermaid 图不再互相破坏 |

菜单 / 焦点 / 工具栏

| 上游提交 | 内容 |
|---|---|
| `5e75de6a` | Linux Edit 菜单有 Undo/Redo；原生菜单里的 `&` 正常显示 |
| `a168ac88` | 启动 / 分屏 / 幻灯片之后编辑器拿到键盘 |
| `723bb2c5` `154b4723` | 窄屏手机上工具栏菜单不越界（渲染后再测尺寸） |

后端（Rust）

| 上游提交 | 内容 |
|---|---|
| `901843c4` | keychain 命令不再冻结窗口 |
| `f6b7d877` | CJK 校对不再把扩展名和省略号当半角句号 |

MCP（产品功能，原样保留）

| 上游提交 | 内容 |
|---|---|
| `27fe16dd` | `export_note` 需要 `--allow-write`，且绝不静默覆盖（`safety.rs` / `tools.rs` / `workspace.rs` + 两个新测试） |

**排除（5 个提交）**

| 上游提交 | 内容 | 理由 |
|---|---|---|
| `20feffb7` | 版本号 4.14.11（4 个版本源） | 版本号由本仓库的 `bump-version.js` 统一改 |
| `56e41b78` `f0f22279` | App Store 发版说明 14 种语言（28 个文件） | 商店分发 |
| `cdf48cec` | 官网版本号 / whats-new / llms.txt | 官网分发 |
| `4ccc6006` | `solomd-mcp` 4.14.11 bundle manifest + Registry `server.json` | manifest 见下；`server.json` 是上游的 Registry 登记条目，冻结 |

### 合并取舍（本地特性怎么保下来的）

- **排除路径整体回退**：`web/`、`app-store/` 用 `git restore --source=HEAD` 回退，与合并前**逐字节零差异**；
  `server.json` 取本仓库版本（冻结在上游旧值，本仓库未登记任何 MCP Registry）。
- **`mcp-server/mcpb/manifest.json` 保留上游版**：这轮它不只是改版本号，还把 4 个工具
  （`export_note` / `get_outline` / `read_agent_trace` / `write_note`）的描述同步到新的 mcp-server 源码——
  正是上面 `27fe16dd` 的产品修复的一部分；版本 `4.14.11` 与本仓库相同，无需回退。
- **`App.vue`**：上游新加的 `focusActiveEditorSoon(...)`（产品，焦点修复）与 `scheduleStarPrompt()`
  （排除，star 提醒）挤在同一个 hunk 里——**保留焦点修复、摘除 star prompt**。
- **`useFileWatcher.ts`**：本地 30 秒兜底巡检 `startWatchdog()` 与上游新加的 `keydown` 捕获监听
  落在同一处，**两者都保留**。
- **`app-menu.ts`**：上游新增模块里的无扩展名导入 `'./keybindings'`，按本仓库约定补成
  `'./keybindings.ts'`，使其新增的 `app-menu.test.ts` 能被 `node --test` 直接跑。
- **MCP 源码是产品功能，原样保留**：与上几次「只改 manifest、零源码改动」不同，这轮上游对
  `mcp-server/src/` 有真实修复（`27fe16dd`），全部保留。
- **顺带补齐无扩展名导入（本仓库的 `node --test` 约定）**：`md-format.ts`、`docx-export.ts`、
  `diagram-export.ts`、`markdown.ts`、`stores/types.ts` 以及两个新测试文件里的相对导入补上 `.ts`，
  使本轮新增 / 改动的测试可以就地跑通（仓库本就开启 `allowImportingTsExtensions`，多处以 `.ts` 导入）。
- 其余重叠文件（15 个 i18n、`Editor.vue`、`SettingsPanel.vue`、`Toolbar.vue`、`useExport.ts`、
  `settings.ts`、`Cargo.toml`、`commands.rs`、`lib.rs`、`runner.rs`）自动合并，本地删除遥测、
  上游新增功能各落各区，无人工干预。

### 验证

- `vue-tsc --noEmit` 通过（`I18n` 类型由 `en` 推导，键不一致必报错）。
- `vite build` 通过（22.05s）。入口 chunk `index-DdF9T1vb.js` **1,738.17 kB / gzip 530.02 kB**，
  与合并前**完全一致**（1,738.17 / 530.02）——说明本轮并入的修复没有改变入口体积。
- 单元测试（本仓库的 `node --test` 跑法）本轮新增 / 改动的 13 个测试文件：**115 / 115 通过**。
- 本地改动零丢失：`git diff --name-only 3a83d7e..main`（268 个）对
  `git diff --name-only upstream/main`（282 个）做差集，**被吃掉的一侧为空**。
- 排除项零回流：`telemetry` / `TelemetryBanner` / `scheduleStarPrompt` / `starPrompt` /
  `store_review` / `request_store_review` 在 `app/` 下均无新增命中（`telemetry` 仅剩注释、
  欢迎文档的「无遥测」文案，以及 `settings.ts` 清理旧字段的代码）；`track(` 无任何调用；
  被删的 8 个文件（`lib/telemetry.ts`、`TelemetryBanner.vue`、`star-prompt.ts`、
  `web/functions/api/track.ts`、`admin/stats.ts`、`web/ANALYTICS.md`、
  `scripts/release-to-gitee.sh`、`mirror-gitee.yml`）合并后仍不存在。
- 本轮新增 i18n 键（`wholeWord` / `regexp` / `selectAll` / `replaceAll` / `revealExplorer` /
  `revealFileManager` / `quickCaptureHint`）15 种语言齐全。
- 无冲突标记残留。

## [4.14.10] — 2026-10-07

一条线：**同步上游 55 个提交**（横跨上游 4.14.8 / 4.14.9 / 4.14.10 三个版本窗口），把窗口期内的编辑器、
菜单、工具栏与启动性能修复整体纳入；市场推广、赞助、遥测、商店与 MCP 分发内容不纳入；
本地改动（列表续行开关、启动懒加载、i18n 分包）全部保留。

### 上游同步

上游 `3dbcbb0..3a83d7e` 共 **55 个提交**、181 个文件有改动（其中 140 个是 App Store 发版说明）。
分叉点 `3dbcbb0` 正好是上次同步（4.14.9）合并的上游 tip，两侧边界干净。

**这次落地方式与前几次不同**：不再用 `git merge -s ours` 记录合并 + 定向 cherry-pick，而是直接
`git merge upstream/main`，**在冲突处逐个取舍，然后把被排除的分发路径整体回退到合并前状态**。
原因是这一窗口的上游改动高度交织——55 个提交里 31 个纯产品提交集中在**同一批文件**上
（`Toolbar.vue` / `Editor.vue` / `App.vue` / `settings.ts` / i18n / `platform.ts`），
且上游这轮 commit 自己就在**反复推翻前一个提交的结论**（见下「编辑器引擎」一条）。
逐个 cherry-pick 会把同一处冲突解决三遍，且容易漏掉中间态；一次真实 merge 只解决一遍，
排除项靠最后一步显式的路径回退保证——**结果与「从未进入工作树」等价，且可 grep 证伪**。

**纳入（31 个提交，纯产品代码）**

编辑器 / Windows 实时编辑

| 上游提交 | 内容 |
|---|---|
| `ac94b790` | 快捷键：keydown 不带 `code` 时，标点组合键也能匹配上 |
| `69552b5e` | ⌘F / Ctrl+F 重新在编辑器里打开查找 |
| `47d278d4` | Windows：Ctrl+J 不再打开 WebView2 的下载页 |
| `f4025a15` | Windows 实时编辑：Ctrl+Home/End、Ctrl+Up/Down、三击与 Shift+点击可跨段（A3） |
| `0fee0164` | #374 代码块内多行选择不再跳进可编辑视图 |
| `51fbc1d0` | #368 在 Markdown 里点选中的文字会重新折叠选择 |
| `1d924beb` | #373 Vim 按键优先于其他 keymap |
| `41ef8157` | #376 Windows 右键菜单给出拼写建议 |
| `de2439df` | #375 可关闭「围栏语言自动补全」 |
| `da64eaf9` | 行间公式不再被底部裁掉（预览 / Windows 实时编辑 / 导出） |

编辑器引擎（上游在同一窗口里改了三次，最终态如下）

| 上游提交 | 内容 |
|---|---|
| `6641c01d` `376e9e7e` `41fd8820` | 新增 `auto` 引擎：WebView2 ≥ 154 用 CodeMirror，否则回退原生 textarea；中途 `376e9e7e` 曾把 CodeMirror 设为 Windows 默认，`41fd8820` 又因搜狗输入法在 WebView2 154 上掉字母而改回**原生为默认**——本仓库取最终态 |

界面 / 菜单 / 工具栏

| 上游提交 | 内容 |
|---|---|
| `e2abcce0` | 七菜单重构（bug/C1），原生菜单与 Windows menubar 共用一棵菜单树 |
| `27619fcb` | 命令面板里的功能都能从菜单到达 |
| `06c6c3df` | Typora / Word 快捷键预设（bug/B4）+ Typora 风格编辑命令 |
| `82d45e8a` | 单行工具栏（测试者提案 C2），五种视图模式收进一个下拉 |
| `e815c6c8` | #367 编辑区与预览之间的分隔条可拖动 |
| `b257a8ee` | #370 宽表格在 PDF / 打印 / HTML / 图片导出里换行收进页面 |
| `92c6b1d6` | 文件树的 × 真正隐藏树；打开文件不再把隐藏的树重新弹出 |
| `2e2ddffb` | 文件树按「路径写法无关」的键跟随当前打开的文件（新增 `path-key.ts`） |

启动性能（与本地这轮优化撞题，取上游实现）

| 上游提交 | 内容 |
|---|---|
| `b42e90d8` | 语法包 / 主题 / 快捷键查询改为按需加载 |
| `6cf545a0` | 关闭状态的对话框、隐藏面板改为首次打开时才载入（`useLazyComponent`） |
| `499f9200` | 挂载期不再为工具栏 / 标签条溢出强制布局 |

测试与开发工具（不进发布包）

| 上游提交 | 内容 |
|---|---|
| `67a82b94` | `ios-container` 测试改用 `node:test`（与本仓库约定一致） |
| `a3233d88` | Gitee 同步往返 e2e 测试（真实同步代码：推→拉→改→推→拉） |
| `bf49ac1a` `a7b937af` `b6324cca` `f020f728` | Windows 真输入法打字测试台、`?imetrace` 事件追踪（DEV 限定）、`?forceCodeMirror` QA 钩子、UI-steps 驱动 |
| `8da63163` | 测试者致谢（**仅 App 内 About 对话框的「感谢测试者」一节**；官网 thanks 页不在同步范围内） |

**排除（12 个提交 + 140 个文件）**

| 上游提交 | 内容 | 理由 |
|---|---|---|
| `6a9e09f6` `c4a58f3e` `cf037966` | 版本号 4.14.8 / 4.14.9 / 4.14.10 + App Store 发版说明（140 个文件） | 商店分发 |
| `51a29dd6` `05197291` `015b2a38` `a8e6ec42` | `solomd-mcp` 4.14.8~4.14.10 bundle manifest + Registry `server.json` | MCP **分发登记**（不带任何 MCP 源码改动，产品功能见下） |
| `3a83d7eb` `bff7ef22` `7111c273` `099cda42` | 官网版本号 / whats-new / llms.txt / llms-full.txt / MS Store 版本 pin | 官网分发 |
| `8be38f60` | Gitee 镜像只上传本次 release 的资产 | 上游镜像脚本（本仓库已删 `scripts/release-to-gitee.sh`） |

### 合并取舍（本地特性怎么保下来的）

- **遥测保持删除**：上游本轮新代码里重新出现了 `track()` 调用——`Toolbar.vue` 的 `pickViewMode()` /
  `toggleLivePreviewFromMenu()` / 主题按钮共 3 处。这些函数本身是新增的（在新 hunk 里，不产生冲突），
  已逐条摘除，`lib/telemetry.ts` 与 `TelemetryBanner.vue` 不会被重新 import。
- **星标 / 推广 / 赞助 / 商店评分**：`star-prompt.ts`、`web/src/pages/promote.astro`、`Promote.astro`、
  `supporters.ts`、`add-supporter.py`、`store_review.rs`（含 `request_store_review` 命令与 App Store
  评分弹窗）保持不存在；About 对话框只保留「感谢赞助者」与新增的「感谢测试者」，
  推广者列表与 `📣 帮忙推广` 按钮不引入；`Star on GitHub` 文案维持本仓库的 `GitHub`。
- **整目录回退到本仓库**：`web/`（官网）、`app-store/`、`README.md` / `README.zh.md`、
  `.github/` `.gitee/`、`scripts/update-sponsors-readme.py`。与合并前逐字节零差异。
- **MCP 是产品功能，原样保留**：上游本轮对 `mcp-server/` 的**全部**改动只有
  `mcp-server/mcpb/manifest.json` 里一个版本字符串，**零行源码改动**——所以 MCP 功能一点没丢：
  `mcp-server/src/**`、`README.md`、`build.rs`、`tests/`、`Cargo.lock` 与上游逐字节一致
  （唯一差异是本仓库自己加的 `[lints.rust] linker_messages = "allow"`），发布链路也照旧——
  `release.yml` 的 `build-mcp-sidecar.sh` 通过 Tauri `externalBin` 把 `solomd-mcp` **打进应用本体**，
  每个 release 另出 `solomd-mcp-linux-x64/arm64`、`win-x64/arm64` 独立包，
  配套 `install-mcp.sh` / `publish-mcp-crate.sh` / `build-mcpb.sh`。
  被挡在门外的是**上游自己的分发登记信息**，不是功能：`server.json` 里
  `name = io.github.zhitongblog/solomd`、`identifier` 指向上游 release 资产与其 sha256
  （本仓库未登记任何 MCP Registry），`build-mcpb.sh` 里 `REPO=zhitongblog/solomd` 也是从上游取二进制；
  而 mcpb manifest 的 `version` 在打包时由 `build-mcpb.sh <X.Y.Z>` 用命令行参数**直接覆盖**
  （`m["version"] = os.environ["VER"]`，工具清单同样由活的 `tools/list` 重写），
  所以仓库里这个值只是「上次打包留下的痕迹」，不是构建输入。
  本次仍把这份 manifest 的版本从冻结的 4.14.4 对齐到 **4.14.10**（它描述的是本仓库自己出的
  `.mcpb` 制品，跟着 app 版本走更诚实）；`server.json` 保持冻结——那是上游的 Registry 条目。
- **`Toolbar.vue`**：以上游的单行工具栏为基底（五种视图模式收进下拉），把本仓库的两个列表开关
  （项目符号续行 / 自动编号）补回插入下拉所在的 `toolbar__group` 内，并加上 `v-if="isMarkdown"`；
  上游新引入的 3 处 `track()` 摘除。
- **`Editor.vue`**：keymap 采用上游的 `baseKeymapCompartment` 结构（应用级和弦从 CodeMirror 的
  keymap 里过滤掉），本仓库的 `listContinuationKeymap()` 置于其前以优先于普通换行；
  导入合并上游的 `EditorMenuSpell` / `spell-suggest`。
- **`App.vue`**：整体采用上游的懒加载方案——本地此前用 `defineAsyncComponent` 只做了面板懒加载，
  上游的 `useLazyComponent` 连**关闭状态的对话框**（命令面板、快速切换、设置、搜索、关于…）也一并延迟，
  是超集，故取上游；本仓库已自动合并的「删除 `scheduleStarPrompt()` / `track('app_launched')` /
  `<TelemetryBanner />`」三处删除保持生效。
- **`main.ts`**：三方合并——iOS 容器重定位（本地保留）、上游新增的 WebView2 版本探测（挂载前必须已知）、
  本地 i18n 分包语言包加载，统一进一个 `Promise.all` + 1.5s 上界。
- **`code-languages.ts`**：上游与本地做了**同一件事**（把 13 个 lezer 语法包从 `support()` 改成
  `load()` 按需加载），取上游版本，注释改为上游措辞。
- **`ios-container.test.ts`**：上游把该测试改写成 `node:test`（`describe/it`），与本仓库约定一致，取上游。
- **`app-menu.ts`**：上游新增模块里唯一带无扩展名相对导入的（`from './keybindings'`），按本仓库约定
  补成 `'./keybindings.ts'`，使上游新增的 `app-menu.test.ts`（菜单覆盖测试）能被 `node --test` 直接跑。
- **版本号**：取 **4.14.10**（与上游同号，按本文件开头的约定）；上游的三个 bump 提交不引入，
  由 `scripts/bump-version.js 4.14.10` 统一改四处版本源。

### 验证

- `vue-tsc --noEmit` 通过。
- `vite build` 通过（32.5s）。入口 chunk `index-CeSBQsdm.js` **1,738.17 kB / gzip 530.02 kB**，
  与合并前本地的 1,737.95 kB 基本持平——说明本轮并入的启动优化与本地已有优化没有互相抵消。
- 单元测试（本仓库的 `node:test` 跑法）：**232 个用例，222 通过，10 失败**。10 个失败全部是
  **既有问题**（`node --test` 解析不了无扩展名的相对导入），对应测试文件与合并前逐字节一致；
  本轮新增/改动的测试（`app-menu` `editor-commands` `path-key` `plain-nav` `keybindings` `platform`
  `ios-container`）**108/108 通过**。
- Rust 侧 `cargo check` 通过（新增 `menu_spec.rs` 与 `webview_runtime_version` 命令）。
- 排除项零回流（逐项 grep 校验）：`telemetry` / `TelemetryBanner` / `track(`（除 `settings.ts` 里
  清理旧字段的注释）/ `starPrompt` / `store_review` / `request_store_review` / `promoters` /
  `solomd.app/promote` 在 `app/` 下均无新增命中；`git diff main -- web/ app-store/ mcp-server/
  server.json README.md README.zh.md .github/ .gitee/ docs/MARKETING.md` 输出为空。
- 无冲突标记残留（全仓库 `*.ts|*.vue|*.rs|*.json|*.md|*.py|*.sh` 扫描）。

## [4.14.9] — 2026-10-03

一条线：**同步上游 25 个提交**（上游 4.14.4 之后，横跨 4.14.5 / 4.14.6 / 4.14.7 三个版本窗口），
**只取纯产品代码的功能与修复**——市场推广、赞助、商店与 MCP 分发内容不纳入；本地改动全部保留。

### 上游同步

上游 `b799439..3dbcbb0` 共 25 个提交、167 个文件有改动。落地方式是 **`-s ours` 记录合并 + 只 cherry-pick
纯产品修复**：先把上游合并记进来但不带任何内容，再逐个挑选修复——营销 / 赞助 / 分发内容**从未进入工作树**。

**纳入（8 项，纯产品修复）**

| 上游提交 | 内容 |
|---|---|
| `ff3a650` | 导出：macOS 文字版 PDF 不再依赖打印机；Word / PDF 保留图片、图表与公式 |
| `0a2e2ca` | 编辑器：Windows 实时编辑的链接与跨段选择、列表自动重编号、菜单项、编辑器内 `Ctrl+,` |
| `561d1dd` | iOS：文件树支持删除 / 移动 / 重命名 |
| `1063e76` | iOS：工作目录可切换到 Files 里任意文件夹 |
| `7d37b8c` | iOS：在 Files 里显示 SoloMD 的文件夹，并就地编辑其中的文档 |
| `4228553` | iOS：升级后旧容器路径自动重定位（"文件夹不在原位置"） |
| `5982f72` | 脚本：komac 失败时 winget 不再误报 "PR opened" |
| `51abb49` | 脚本：某个包管理器渠道失败不再中断其余渠道 |

**排除：市场推广 / 赞助（6 项）**

| 上游提交 | 内容 | 理由 |
|---|---|---|
| `2a93f9a` | promoter 计划（"像赞助者一样署名"） | 推广 + 赞助 |
| `d1cb547` | App / About / Release / README 求 GitHub star | 推广 |
| `44c1162` | 官网 Hero 的 star 按钮 + 实时计数 | 推广 |
| `07767dd` | 把"零遥测"文案改成"opt-out 匿名统计" | 推广文案 + 遥测 |
| `06a39c3` | App Store 构建弹 Apple 评分框 | 推广 / 评价引导 |
| `1efb96d` | App Store 构建发送使用数据 | 遥测 |

**排除：商店 / MCP 分发（11 项）**

| 上游提交 | 内容 |
|---|---|
| `f39360a` `a871eff` `6d9e179` | 官网版本号 / whats-new / llms.txt 站点更新（4.14.5 / 4.14.6 / 4.14.7） |
| `a8acc83` | 官网 Microsoft Store 版本 pin |
| `b5c45b7` `b239fda` `6d85478` | 版本号 4.14.5 / 4.14.6 / 4.14.7（随商店发版说明） |
| `adf636f` `3dbcbb0` | MCP manifest / Registry 注册（4.14.6 / 4.14.7） |
| `2ce1fa2` `10b22b2` | TestFlight 构建的 `IOS_APP_VERSION` / `IOS_BUNDLE_VERSION` 覆盖 |

### 合并取舍（本地特性怎么保下来的）

- **遥测保持删除**：上游 `1efb96d` 会改本地早已删除的 `lib/telemetry.ts`、`TelemetryBanner.vue`；
  该提交整体不引入，`git grep` 确认这些文件仍不存在。
- **i18n**：`1063e76` 的 15 个语言文件里，incoming 侧同时含**保留的 `iosFolder`** 与被排除的 **`starPrompt`**，
  逐文件只保留 `iosFolder`、丢弃 `starPrompt`。
- **Rust**：`1063e76` 的 `lib.rs` / `runner.rs` 冲突里同样混入被排除的 `store_review`，
  只保留 `ios_folder`（`store_review.rs` 不引入）。
- **`main.ts`**：保留本仓库的按需语言包挂载，叠加上游的 iOS 路径重定位（iOS 侧限时 1.5s，语言包完整后再挂载）。
- **`Cargo.toml`**：`objc2-foundation` 增加 `NSURL` / `NSGeometry` 特性——这是保留的 `ios_folder.rs` 所需，
  虽然该特性原属被排除的 iOS 提交，这里按依赖需要保留。
- **MCP manifest**：`3fcd132`（winget 修复）附带把 `manifest.json` 版本抬到 4.14.5；因 MCP 分发不在同步范围内，
  已回退到已注册的 4.14.4，令 `mcp-server/` 与 `server.json` 保持零改动。

### 验证

- `vue-tsc --noEmit` 通过。
- `vite build` 通过（3392 个模块，约 14.5s）。
- 随修复带进来的 4 个单元测试用本仓库的 `node:test` 运行：**40 / 40 通过**。其中上游的
  `ios-container.test.ts` 原本 `import 'vitest'`（本仓库未装 vitest），已改写为 `node:test`；
  并把 `ios-container.ts` 的 `./platform` 补成 `./platform.ts`（仓库本就开启 `allowImportingTsExtensions`，
  多个 lib 文件已用 `.ts` 扩展名），使其可被 `node --test` 解析。
- 营销 / 赞助 / 分发标记零回流：`store_review`、`starPrompt`、`promote` 页与 `supporters` 均无新增；
  含这些关键词的文件集合与同步前**完全一致**。
- 无冲突标记残留。

## [4.14.8] — 2026-09-30

一条线：**同步上游 14 个提交**（上游 4.14.4 之后的一批），本地功能与改动点全部保留。

### 上游同步

合并上游 14 个提交（`e8f014e..b799439`）：50 个文件有改动，其中 21 个本地也动过，冲突只有 1 个文件。

**功能**

| 上游提交 | 内容 |
|---|---|
| `112ca0e` | 文件树拖拽时提示落点：移动到 / 放在之前 / 放在之后 / 已在其中 / 不能放（#361） |
| `3462ea3` `a282939` | 文件树支持 F2 重命名与 Del / ⌫ 删除，菜单里标出快捷键；双击或回车把焦点交给编辑器（#355） |
| `cb9dfa2` | 设置搜索隐藏空分类，并可在匹配项之间前后跳转（#352） |
| `06587b9` | 未保存对话框的按钮带键盘访问键（Windows/Linux 用 `Alt+键` 或直接按键）（#357） |
| `3a644a9` | 分屏可以不再同步：两栏独立滚动，预览只在保存后刷新 |
| `1176eb1` | 编辑器右键菜单新增「复制图片」（#362） |
| `b799439` | 官网首页展示全渠道下载量，并新增按渠道的管理面板 |
| `79c433b` | 官网新增「SoloMD 能在我的 Linux 上跑吗」文档页（流程图 + 发行版对照表） |

**修复**

| 上游提交 | 内容 |
|---|---|
| `c990101` | A4 可以被真正选中，PDF 目录页码因此能打开（#347） |
| `4ea3475` | 文件树里点击 `.html` 文件直接打开，不再每次新导入一份 `.md`（#356） |
| `a7a5a00` | 首行为空时，标题 / 列表 / 引用快捷键可用（#360） |
| `14dccbb` | Windows 实时编辑里大纲跳转落在标题本身，而不是上一行（#343） |
| `104e728` | Windows 实时编辑不再给多行段落加双倍行距，点击也不再跳动（#366） |

### 合并取舍（本地特性怎么保下来的）

- **站点不接统计接口，但把下载统计接回来**：上游把「全渠道下载量」写进了 `web/src/pages/admin/index.astro`，
  而本仓库早就删掉了这个文件——它的上一版整页都服务于 `/api/admin/stats` 遥测面板（连同 `/api/track`、
  `admin/stats.ts`、`ANALYTICS.md` 一并移除）。处理方式是**取上游的下载部分、丢掉遥测部分**：新的 admin 页
  保留 `GET /api/admin/downloads` 的 KPI、GitHub 分平台、逐日三块，删掉 App usage（Events / Devices /
  OS / Locale）、`load()` 与时间范围选择器；配套的 `web/functions/api/admin/downloads.ts`、
  `web/migrations/0003_downloads.sql`、`.github/workflows/download-stats.yml`、`scripts/collect-downloads.py`
  按上游保留。
- **i18n**：上游这轮 17 个新键**给 16 种语言都做了本地化**（不只是英文占位），中文文案直接沿用；
  未见 `telemetry` 段回流。
- 其余 20 个重叠文件（`Editor.vue`、`SettingsPanel.vue`、`settings.ts`、`main.css`、`pdf-options.ts` 与
  16 个 i18n 文件）由 git 自动合并：本地删除遥测、上游新增功能，两边落在不同区域，无人工干预。

### 验证

- `vue-tsc --noEmit` 通过（`I18n` 类型由 `en` 推导，键不一致必报错）。
- `vite build` 通过（3389 个模块，21 秒）。
- 本仓库删除的 7 个文件（`lib/telemetry.ts`、`TelemetryBanner.vue`、`web/functions/api/track.ts`、
  `admin/stats.ts`、`web/ANALYTICS.md`、`scripts/release-to-gitee.sh`、`mirror-gitee.yml`）合并后仍不存在；
  本仓库的 11 个文件（`build.bat`、`release.bat`、`scripts/bump-version.js`、
  `scripts/package-portable-win.ps1`、`scripts/release-notes.js`、`CHANGELOG.md`、`app/vite.config.ts`、
  `app/src/i18n/index.ts`、`lib/cm-list-continuation.ts`、`lib/list-continuation.ts`、
  `app/pnpm-workspace.yaml`）都在，且 `vite.config.ts`（+148）、`i18n/index.ts`（+106/-25）等核心改动
  相对上游仍有差异。
- 无冲突标记残留。

## [4.14.7] — 2026-09-28

一条线：**同步上游 48 个提交**（横跨上游 4.14.2 / 4.14.3 / 4.14.4 三个版本窗口），本地功能与
改动点全部保留。

### 上游同步

合并上游 48 个提交（`e71aee9..e8f014e`）：176 个文件有改动，其中 35 个本地也动过，冲突只有 6 个文件。

**功能**

| 上游提交 | 内容 |
|---|---|
| `78ab516` | 便携模式：设置存到 exe 旁边的 `data` 目录（#295） |
| `54a13fc` `1d3a91e` `3d907f9` | 文件树：按名称 / 创建 / 修改 / 手动排序（#342），跟随当前文件（#333） |
| `3d8fd70` `0e97dc8` | 俄语界面（#157），状态栏与专注会话提示一并翻译 |
| `92b9e2a` | 编辑器：Markdown 标记常显、当前行着色（#353 #344） |
| `3f12465` | Windows 可以不用 Vim 模式运行 CodeMirror（#328 #344） |
| `54adcb8` `036fdf4` | 右键菜单：剪切 / 复制 / 粘贴 / 全选（#210） |
| `c30e50f` | 阅读模式：最大化按钮，退出改用笔形图标（#221） |
| `0c33c3f` | 一个快捷键在实时编辑与仅编辑之间切换（#180） |
| `04e7fd1` | 设置项全局搜索（#352） |
| `1863797` `85a7baf` | 文字版 PDF：带标题的目录页；Windows 上不打印页眉页脚（#347） |
| `fadec45` | macOS Quick Look 渲染 Markdown，而不是纯文本（#351） |
| `f62f09c` `8f3d654` `34cc76d` | 工具栏：可隐藏纯键盘书写的按钮；AI 未启用时隐藏 AI 重写按钮（#346） |

**修复**

| 上游提交 | 内容 |
|---|---|
| `e1c27df` | 实时编辑里的 mermaid 图跟随深色主题（#354） |
| `ac422f6` | 图片路径含空格时能渲染（#345） |
| `69fa1ed` `149aab6` | HTML / 文字版 PDF / 图片版 PDF 导出在纸张上使用中性强调色（#332） |
| `dee125e` | 大纲跳转落在标题上，大纲跟随阅读位置（#350） |
| `0c8f053` | Android 选中的图片会真的插入（#349） |
| `d4ad860` | 文件夹内新建文件行与同级条目对齐（#321） |
| `118ba82` `fef2c36` | MiniMax 成本估算与 MiniMax-M3 定价 |
| 其余 | 外部打开拒绝更多可执行类型、站点 / README / 关于对话框统一赞助名单，以及 4.14.2~4.14.4 的版本号、商店说明、官网与包管理器（Homebrew / Chocolatey / winget / Scoop）杂项 |

### 合并取舍（本地特性怎么保下来的）

- **i18n 保持按需加载**：上游的 `i18n/index.ts` 一次性静态导入全部 15 种语言——正是本地那次
  「入口 chunk 4145 → 873 kB」优化要去掉的东西。这里保留本地结构，只把俄语加进 `LANGS` 与
  `loaders`；上游 #352 新增的 `getDict()`（设置搜索用）改为读本地的 `loaded` 表，英文常驻，
  语义不变。
- **`Editor.vue`** 冲突只在 import 段：上游的右键菜单、`isAndroid` / `isIOS`、`computeListContinuation`
  与本地 `ListContinuationOptions` 类型、`listContinuationKeymap` 取并集，其余自动合并。
- **`ru.ts`（上游新增）** 既缺本仓库的 4 个键（`listContinueOn` / `listContinueOff` /
  `autoNumberOn` / `autoNumberOff`，即两个列表续写与自动编号开关的悬停提示），又多出 `telemetry`
  段（本仓库的 `en` 里没有这一节，而 `I18n` 类型正是由 `en` 推导）。补键删段后 `vue-tsc` 的两个
  报错消失。
- **版本文件** 的 4 个冲突仍是纯版本号，取本地的 4.14.6（随后 release 会再覆盖）。这次 `Cargo.toml`
  的冲突块只含 `version =` 一行，没有连带吃掉本地的遥测注释 —— 已用 `Select-String` 复核。

### 验证

- `pnpm build`（`vue-tsc --noEmit` + vite）通过。
- `node --test src/lib/*.test.ts`：27 个测试文件 165 条用例，155 通过；失败的 10 个文件全部是既有的
  `ERR_MODULE_NOT_FOUND`（导入链缺 `.ts` 后缀，Node ESM 解析不到），无断言失败。
- 精确的「本地改动是否被合并吃掉」检查：本地 92 个改动文件在合并后仍全部带本仓库内容
  （`Compare-Object` 的 `<=` 侧为空）。
- 无 `lib/telemetry` 引用、无 `track(` 调用、无遥测文件；`lib/katex-standalone.ts` 的 Windows
  相对 `import.meta.glob` 补丁仍在。

## [4.14.6] — 2026-09-24

一条线：**同步上游 13 个提交**，并把与本地功能重叠的部分按「上游为主、本地特性叠加」的方式合并。

### 上游同步

合并上游 13 个提交（`595209a..e71aee9`），两侧改到了同一批文件，10 个文件冲突：

| 上游提交 | 内容 |
|---|---|
| `838ed88` | 代码块围栏语言补全（#297），语法包搬进 `lib/code-languages.ts` |
| `c764ea8` `118ac93` `dda2b4c` | PDF：分页不再切字、文字版 PDF 每页都能打印、长表格重复表头、表格内分页落在行之间 |
| `77ef464` `0168f60` | 导出：独立 HTML 内嵌本地图片、图表与公式（无 CDN），Word 里的图表（#332 #256 #313） |
| `8059e07` | 剩余菜单本地化、所有文件选择器都有合理起始目录、reveal-in-tree |
| `4a57e9d` `328d8d2` | 文件树：缩进辅助线、按选中项决定新建位置、删除确认、文件夹图标、双击打开选项（#338） |
| `516237f` | 回车续写列表（Windows 编辑 / 分栏的普通 textarea，#341） |
| `d8cd976` | 图片查看器：Esc 在任意焦点位置都能关闭（#339） |
| `9b9b754` `e71aee1` | 「用默认程序打开」真的能打开，并拒绝更多可执行类型（#331 #333） |

### 合并取舍（本地特性怎么保下来的）

- **mermaid 导出**：本地上一个版本在 `lib/mermaid-inline.ts` 里做过一遍（HTML / 剪贴板），上游的
  `lib/diagram-export.ts` 覆盖得更全（还管 PlantUML、Word 位图、WebKit canvas 污染问题），
  所以**删掉本地实现、改用上游的**；只把本地那半边——「复制为 HTML」用 2× PNG——作为
  `inlineDiagramsInHtml({ asPng: true })` 的选项加在上游文件里（注释里标了 fork addition）。
- **Esc 关闭图片查看器**：上游 #339 的修法与本地完全一致（监听 window 捕获阶段），而且把
  `removeAllListeners` 的 capture 参数也一并修了 —— 直接采用上游版本，本地改动作废。
- **文件树**：本地 4.14.4 做的缩进线 / 选中决定新建位置 / 删除确认，上游同样做了（另加文件夹图标与
  双击打开），采用上游版本。
- **回车续写列表**：采用上游 `lib/list-continuation.ts` 的规则（多级引用、围栏内不续写、光标在标记内
  不续写），在它上面叠加本地两个开关与多级编号：`computeListContinuation()` 增加
  `ListContinuationOptions` 参数，行首编号支持 `1.1` → `1.2`（`bumpNumberedToken`）。CodeMirror
  侧上游没有接线，本地补 `lib/cm-list-continuation.ts`（`insertNewlineContinueMarkup` 在本项目里
  并未被引用）。单测由上游 11 条 + 本地 7 条合并成 18 条。
- **入口体积优化**：上游的 `code-languages.ts` 仍是 13 个语法静态导入，本地的按需 `load()` 版本保留
  （`fence-languages.ts` 只读 `name`/`alias`，不受影响）。
- **不引入统计调用**：上游这些提交不带遥测，但采用上游 `useExport.ts` 会把本地删掉的 `track()` 调用带回来，
  已重新剔除（`lib/telemetry.ts` 在本仓库里不存在，否则构建直接失败）。

### 顺带修的本地问题

- `lib/katex-standalone.ts`（上游新增）用 `import.meta.glob('/node_modules/katex/dist/fonts/*.woff2')`
  取字体，在 Windows 上 Vite 会把它解析成 `/d:/...` 并生成
  `../../../../../../../d:/Code/...?url` 这种无法解析的路径，**本地构建直接失败**。改为相对写法
  `'../../node_modules/...'`（同样是相对导入者目录解析）。

### 发布说明与文档

- Release 正文不再指向上游站点：新增 `scripts/release-notes.js`，输出「本 tag 对应的 CHANGELOG 章节 +
  Install / Verify 固定段落」整份正文，workflow 直接用它（改草稿正文也能复用同一份输出）。
- **macOS 文案改为「由本地构建、暂不提供」**：14 个 README 的 macOS 小节 + Release 正文里的安装说明
  （CI 没有 macOS 任务，产物里从来就没有 dmg）。
- 新增 `scripts/release-notes.js`、`.github/workflows/release.yml` 的对应步骤。

## [4.14.5] — 2026-09-24

### Mermaid 图表的导出（HTML / 剪贴板）

此前 mermaid 只在三个地方被渲染成图：预览面板、图片版 PDF、文字版 PDF（打印）。**导出 HTML** 与
**复制为 HTML** 两条路径从来没做这件事，于是一个带 ```mermaid 的笔记导出后，图表会原样变成一段代码。
本次改动只修这两条路径，不动预览与 PDF 的既有行为。

- 新增 `app/src/lib/mermaid-inline.ts`，把原先散落三处的「把 ```mermaid 代码块换成图」收敛为
  `inlineMermaidBlocks(container, opts)` 与 `inlineMermaidInHtml(html, opts)` 两个入口；`pdf-export.ts`、
  `image-export.ts`、`useExport.ts` 里各自的渲染函数都变成它的薄封装，行为逐处保持：
  PDF 出错写错误行、图片出错保留代码块、打印出错写错误行。
- **导出 HTML**：内联 SVG。导出页始终是浅色纸张，因此图表固定 `default` 主题；mermaid 把主题样式写在
  `<svg>` 内部，所以文件仍是单文件、不联网也能看。模板同步补上 `.mermaid-block`（居中 / 限宽）与
  `.mermaid-error` 样式。
- **复制为 HTML**：贴进 Word / Google Docs / 邮件时内联 `<svg>` 会被丢弃，这里改成 2× PNG
  （复用 `svgToPngBlob`），背景与主题跟随应用，和预览里「复制图片」的做法一致。
- 没有 ```mermaid 的文档完全不触碰渲染器（mermaid 仍是按需加载的 ~590 kB chunk），字符串原样返回。

### 回车续写列表 + 图片预览按 ESC 退出

**回车续写列表（自动继承上一行格式）**

之前只有 Windows 的「实时编辑」模式会续写列表：`core` 逻辑写死在 `Editor.vue` 的 `computeSmartEnter()` 里，
而「编辑 / 分栏」的普通 textarea 路径、以及 CodeMirror（macOS / Linux / Vim）路径根本没有这个处理；
`1.1 AAA` 这类多级编号也不会续号（旧正则只认 `1. `）。现在：

- 逻辑抽到 `app/src/lib/list-continue.ts`（纯函数 + 18 条单测），三条编辑路径共用：
  普通 textarea（新增回车处理）、实时编辑的块编辑器（沿用原行为）、CodeMirror
  （`app/src/lib/cm-list-continue.ts` 提供一个 keymap，排在 `defaultKeymap` 之前）。
- **多级编号**：`1.1` ⏎ → `1.2`、`1.1.9` → `1.1.10`，只递增最后一级，并保留原分隔符风格
  （`1)` → `2)`、缩进也保留）。
- 工具栏新增两个 **Word 风格**的开关按钮（无下拉箭头，按下态即开关的值），默认都开：
  - **项目符号**（`markdownListContinue`）：回车是否继承上一行的列表 / 引用格式。关掉 = 回车就是普通换行。
  - **自动编号**（`markdownAutoNumber`）：有序列表是否自动算号。关掉 = 有序列表不再续行（无序列表 /
    任务列表 / 引用不受影响）。
- 已知取舍：多级编号要认 `1.1`，就无法区分「行首像 `1.5 is not a list` 的小数」——与
  「编号章节自动转标题」同一个启发式取舍，单测里明确断言了这一点；关掉「自动编号」即可完全关闭。

**图片预览按 ESC 退出**

`image-overlay.ts` 一直把 keydown 监听挂在遮罩层上，但打开预览时焦点并不在遮罩层里（文件树行 / 预览
面板仍然持有焦点），所以 Esc 从来没生效过（文件头部注释里写的 "close by Escape" 是假的）；`⌘/Ctrl +`
`-` `0` 缩放快捷键同样失效。改为在 `document` 上捕获阶段监听：Esc 先于应用层的其它 Esc 处理执行
（模态优先）。顺带修掉一个连带 bug：`removeAllListeners()` 之前不带 `capture` 移除监听，
capture 监听器会永久残留并继续吞掉 Esc。

**发布说明改为内联本文件的对应章节**

Release 正文原先固定写死两行链接指向 `solomd.app/whats-new` —— 那是上游的站点、讲的是上游的版本，
对本地构建来说恰好是最不该指向的地方；读者还得离开 GitHub 才能知道改了什么。现在
`.github/workflows/release.yml` 里新增一步，调用 `scripts/release-notes.js <tag>` 取出本文件里
`## [版本]` 那一节（到下一个 `## ` 标题为止）并内联进「### What's new / 更新内容」。该标签没有对应
章节时回退为仓库内 CHANGELOG 链接，任何情况下都不会让发布失败。

## [4.14.4] — 2026-09-24

三条线：**前端产物体积 / 冷启动**、**文件树体验**、**文档**。

**上游同步**：合并上游 2 个 chore 提交——4.14.1 的商店发布说明（14 种语言）、站点把
Microsoft Store 的版本号改到 4.14.1。两者都不涉及应用源码。

### 前端产物体积与冷启动

入口 chunk（WebView2 每次冷启动都要解析编译的那一个）从 **4048 kB 降到 873 kB**。

| 项 | 之前 | 之后 | 做法 |
|---|---|---|---|
| 入口 chunk | 4048 kB | **873 kB** | 见下面各条 |
| KaTeX | 两份完整副本（渲染体积 1283 kB） | 一份（`vendor-katex` 286 kB） | `resolve.alias` 把裸 `katex` 钉到 ESM 版 |
| 语言包 | 14 个字典共 ~1.1 MB 全打进入口 | 13 个独立 chunk（72–110 kB） | 每个语言一个动态 `import()` |
| CodeMirror 语法包 | 13 个语法共 ~390 kB 在入口 | 13 个按需 chunk | `LanguageDescription` 改成 `load()` |
| 面板 / 弹窗 | 14 个「只在打开时才渲染」的组件静态导入 | 各自成 chunk | `defineAsyncComponent` |

逐条说明：

- **KaTeX 重复打包（约 600 kB）**：`@vscode/markdown-it-katex` 只发 CommonJS，它的 `require('katex')`
  解析到 `dist/katex.js`，而本仓库自己的 `import katex from 'katex'` 拿到 `dist/katex.mjs`，Rollup
  把两份都打了进来。`app/vite.config.ts` 用 `{ find: /^katex$/, replacement: 'katex/dist/katex.mjs' }`
  统一到一份；锚定正则保证 `katex/dist/katex.min.css`、`katex/contrib/mhchem` 等子路径不受影响。
- **语言包按需加载**（`app/src/i18n/index.ts` + `app/src/main.ts`）：只有英文（所有查找的最终回退）
  留在入口，其余 13 个语言各自成 chunk；`main.ts` 在 `app.mount()` 之前先 `loadLocale()` 当前语言，
  所以中文用户不会看到闪一下英文。切换语言时由同一个 watcher 异步换字典。
- **语法高亮按需加载**（`app/src/lib/code-languages.ts`）：13 个 `LanguageDescription` 从
  `support:`（立即构造）改为 `load: () => import(...)`。lezer 支持「未加载的语言描述」——先跳过嵌套
  解析，等 promise 落地后自动重排（`ParseContext.getSkippingParser`），所以代码块是延迟几毫秒着色，
  而不是永远不着色。
- **`manualChunks` 只对白名单分组**（`app/vite.config.ts`）：vue / 编辑器核心 / 预览管线 / Tauri 等
  常驻依赖按家族分组；**没有**用万能兜底规则，否则 mermaid、tldraw 这类自己会懒加载的库会被压平回
  一个大文件（实测 mermaid core 会从 587 kB 涨到 1252 kB）。
- **按需渲染的界面改异步组件**（`app/src/App.vue`）：右栏面板、Bases / Inbox / TypeLens、UI 画廊等
  14 个本来由 `v-if` 门控的组件改为 `defineAsyncComponent`，首次渲染时才拉取代码。
- **`chunkSizeWarningLimit: 1800`**：剩下的超限 chunk 都是**按需加载的第三方整包**，无法再切——
  tldraw 1738 kB（白板）、OpenCC + pinyin-pro 1414 kB（中文转换）、jsPDF + html2pdf.js 985 kB（PDF
  导出）、mermaid core 587 kB（图表）。阈值设在这些之上，新冒出来的大 chunk 仍然会被警告。
- **过滤 `"use client"` 噪音**（`rollupOptions.onwarn`）：tldraw 依赖的 `@radix-ui/*` 每个包 ESM 首行
  都带 Next.js 的 `"use client"` 指令，Rollup 逐条告警（38 条/次）。按 warning code
  `MODULE_LEVEL_DIRECTIVE` + 指令名精确过滤，其它 Rollup 警告照旧输出。

### 文件树

- **层级参考线**：每层画一条虚线竖向参考线，外加连到父级的短横线（`indentGuides()`）。之前只靠
  `padding-left` 每层 +12px，层级深了分不清归属。参考线是绝对定位的，行的 padding、间距、拖拽命中区
  一律没变；内联的新建/重命名输入行同样有。
- **选中行**（`.ftree__item--selected`）：单击行、右键行、以及**当前打开的文档**都会更新选中状态；
  切换工作区或隐藏文件树时清空，避免指向一个用户已经看不到的旧目录。
- **新建文件的默认位置**（新增 `app/src/lib/new-file-target.ts`）：选中文件夹 → 建在该文件夹；选中
  文件 → 建在该文件所在文件夹；都没选 → 当前打开文档所在文件夹。保存对话框（`saveTabAs`）用它作为
  默认目录，文件树自己的 ＋ 按钮和右键菜单用它决定落在哪个文件夹（且只在选中项确实在树里时才采用，
  否则退回工作区根目录）。顺带修掉「右键选中文件时把文件当成目录」的隐患。
- **删除前确认**：原来的 `window.confirm` 换成应用内对话框（`DsModal`）——原对话框样式与全应用不一致、
  部分平台直接不弹、且文案硬编码英文。新文案区分文件/文件夹与「回收站 vs 不可撤销」，并补齐 14 种
  语言。原有的 8 秒撤销窗口（`usePendingDeletes`）保持不变。
- 新增单测 `app/src/lib/new-file-target.test.ts`（8 个用例，覆盖两种分隔符、无父目录、选中项失效等边界）。

### 文档

- 新增本文件 `CHANGELOG.md`：按版本记录本仓库的改动，并单列「与上游的功能差异」与「上游同步方式」。
- 14 个 `README*.md` 的链接统一指向本仓库（`chenghaitao/solomd`）：徽章、releases、issue、clone 地址。
  删除了上游站点的营销入口（Launch post / How we built it / Website / Security）、Gitee 镜像、
  `## Contact` 章节，以及 `install.sh` / `install.ps1` / `winget` / `brew --cask` 这些会装到上游构建的
  安装渠道；版本化资源链接（`SoloMD_4.0.0_*`，两个仓库里都已是 404）改为指向本仓库的 releases 页。
  每个 README 都加了一行 fork 说明并链到本文件。保留 `solomd.app/share/?repo=…`（应用运行时真的会
  复制这个链接）与 `/Applications/SoloMD.app/…` 这类文件系统路径。

## [4.14.3] — 2026-09-23

- **上游同步**：合并上游 4.14.1 及其后 8 个提交（#271 表格单元格挤压、#218 标签页列表下拉、#263/#306
  关闭按钮、#259 文件树长文件名用满侧栏宽度、#326 点击空白处定位光标、#325 附件目录默认隐藏等）。
  冲突只有两类：4 个版本文件（纯数字冲突）与 `PaneTabBar.vue`（上游的新标签与本地 i18n 的 `:title`）。
- **i18n 收尾**：菜单、工具提示、Android 目录选择器、编辑器查找条等最后一批硬编码字符串补齐；新增约
  25 个键 × 14 种语言（`export type I18n = typeof en` 让 `vue-tsc` 强制各语言键齐全）。
- **文件选择器起始目录**：所有 `open` / `save` 都传入**确实存在**的目录。Windows 上把不存在（或指向
  文件）的路径交给 `set_default_path`，rfd 会静默退回 shell 的虚拟桌面根，点确定报
  `MK_E_UNAVAILABLE`（中文：没有供标记使用的对象）且对话框关不掉。
- **Reveal in file tree 重写**：就地展开祖先并高亮（填充 + 描边 + 渐隐，纯色底在低对比主题里看不见），
  不再把工作区重新定位到文件所在目录；文件确实在工作区外时才改根。
- **`bump-version.js` 顺带更新 `Cargo.lock`**（上一版修复的收尾确认）。

## [4.14.2] — 2026-09-23

- **上游同步**：合并上游 4.14.0 之后的 6 个前端修复（#319 表格编辑器退格、#320 工具栏菜单高度、
  #321 文件树新建/重命名输入框位置、#329 手机工具栏换行、#330 Windows 查找框焦点）。零冲突。

## [4.14.1] — 2026-09-22

- **上游同步**：合并上游 4.14.0。
- **`bump-version.js` 同时更新 `Cargo.lock`**：此前发版后跑一次 cargo 就会把 lock 改写、工作区留下脏
  文件；现在按 `[[package]] name = "solomd"` 精确匹配那一条版本号。

## [4.13.4] — 2026-09-21

- **上游同步**：合并上游 4.13.3。
- **PDF 分页不再切断整行文字**：分页位置按行盒计算，之前会把一行字从中间切开。
- **HTML 导出内嵌本地图片**：导出文件里的图片改成 base64 内嵌。此前导出会把本地路径改写成
  `http://asset.localhost/…`——只有 SoloMD 自己的 webview 能解析，别的浏览器打开全是坏图。

## [4.13.3] — 2026-09-20

本仓库的第一个本地版本，基础是上游 4.13.2。

- **移除匿名遥测**：不是「可选关闭」，而是彻底删除。删掉 6 个文件
  （`app/src/components/TelemetryBanner.vue`、`app/src/lib/telemetry.ts`、`web/ANALYTICS.md`、
  `web/functions/api/track.ts`、`web/functions/api/admin/stats.ts`、`web/src/pages/admin/index.astro`），
  并清理 14 个语言文件、设置项、工具栏入口与站点文案里的相关描述。
- **#297 ``` 围栏语言联想**：输入 ``` 时给出语言列表（`lib/fence-languages.ts`、
  `lib/cm-fence-completion.ts`，含 174 行测试）。列表从 `lib/code-languages.ts` 派生，不另存一份。
- **#317 文件新鲜度兜底**：上游有「启动 + 窗口聚焦」两次扫描，本仓库再加一个每 30 秒的巡检，覆盖
  那些不发事件的改动（同步盘、外部编辑器）。
- **Windows 批处理脚本解析崩溃**：`build.bat` / `release.bat` 里含非 ASCII 字节时，cmd.exe 按控制台
  代码页解码会吞掉 CR，解析器错位并执行半截行。两个脚本改为纯 ASCII + CRLF。
- **构建与仓库卫生**：pnpm 允许 esbuild / core-js 跑安装脚本；本地产物（`local_build_output/`）加入
  `.gitignore`；删除上游的 Gitee 镜像 workflow（`mirror-gitee.yml`）与 Gitee 发布脚本（本仓库没有
  对应的 secrets，每次 push 都失败）。
- 两项后来被上游同等修复取代的改动（合入时取了上游版本，功能上无差异，仅存于历史）：
  「未被监听时磁盘文件变化后刷新标签页」、「无 CodeMirror 时焦点模式与实心光标可用」。

---

## 与上游的功能差异

### 未纳入的上游行为

| 上游行为 | 本仓库 |
|---|---|
| 匿名遥测（前端 POST 到 `solomd.app/api/track`，可在设置里关闭） | **完全移除**，应用与站点两侧的采集代码、横幅、后台页、站点文档一并删除 |
| Gitee 镜像：`mirror-gitee.yml` 工作流 + 发布脚本 | 删除（本仓库没有 `GITEE_*` secrets，该工作流每次 push 都失败） |
| README 里的站点营销入口（Launch post / How we built it / Website / Security）与 Gitee 镜像链接 | 已从各语言 README 移除，链接统一指向本仓库 |

保留但与本仓库定位无关的上游内容：Gitee 作为 **git 托管**的功能（`github_sync.rs` 及其设置界面、
`gitee_auth_e2e_test.rs`）、源码注释里的 Gitee issue 号。

### 本仓库新增的功能与修复

- ``` 围栏语言联想（#297）。
- 文件新鲜度 30 秒兜底巡检（#317 的本地部分）。
- 「在文件树中显示」就地展开 + 高亮重写。
- 全部文件选择器使用真实存在的起始目录（修 Windows 虚拟桌面死对话框）。
- i18n 收尾：菜单 / 工具提示 / Android 目录选择器 / 编辑器查找条等硬编码字符串补齐，14 种语言齐全。
- PDF 分页不切断整行；HTML 导出内嵌本地图片。
- 前端产物体积与冷启动优化（见 Unreleased 一节）。
- 文件树层级参考线、选中行、新建文件的默认位置、删除前确认对话框（见 Unreleased 一节）。

### 本仓库新增的工程与发布设施

上游没有这些文件：`build.bat`、`release.bat`、`scripts/bump-version.js`、
`scripts/package-portable-win.ps1`、`.gitattributes`、`app/pnpm-workspace.yaml`。

- `build.bat`：Windows 一键出 MSI + 便携 zip，产物进 `local_build_output/`（已在 `.gitignore`）。
  它会先把 `solomd-mcp` sidecar 编译到与 tauri 相同的位置，这样 bundling 阶段的
  `beforeBundleCommand` 变成空操作，绕开 Git Bash 里 `/usr/bin/link` 抢走 MSVC 链接器的问题。
- `release.bat <version> ["msg"]`：改版本号（`app/package.json` + `tauri.conf.json` + `Cargo.toml` +
  `Cargo.lock`）→ 提交 → 重建本地 tag → 推 `main` 和 tag。注意它**即使成功也返回退出码 1**
  （最后一句 `git ls-remote --exit-code` 探测残留 errorlevel），看输出而不是退出码。

### 上游同步方式

```bash
git fetch upstream --no-tags          # 绝不要带 --tags，也不要用 --force
git merge upstream/main               # 冲突基本集中在版本号文件与 14 个语言文件
```

判断「合并有没有丢掉本地改动」的精确做法（朴素的名字对比有假阳性：上游也改过的文件会从差异列表里
消失）：

```powershell
$forkChanged = git diff --name-only <上次合并点> <本地 HEAD> | Sort-Object   # 本仓库自己的改动
$differs     = git diff --name-only upstream/main HEAD | Sort-Object       # 合并后与上游的差异
Compare-Object $forkChanged $differs | Where-Object { $_.SideIndicator -eq '<=' }   # 必须为空
```

每次同步后顺带检查 `git ls-files | Select-String telemetry` 与 `Select-String mirror-gitee` 都必须
无输出——上游的新提交有可能把这些文件的引用带回来。
