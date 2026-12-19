# 版本来源与修改记录

中文补丁以 RStudio 官方版本为基础，主要修改界面文字和语言设置。原生程序 `rstudio.exe` 和 `rsession` 保持原样。

| 版本 | RStudio 原版 | 中文补丁 | 项目源码 |
| --- | --- | --- | --- |
| 12 月版 | 2026.12.0+298 | [发布说明](https://github.com/SVC1996-code/rstudio-zh-cn/releases/tag/v2026.12.0%2B298-zh_CN) | [查看源码](https://github.com/SVC1996-code/rstudio-zh-cn/tree/v2026.12.0%2B298-zh_CN) |
| 9 月版 | 2026.09.0+174 | [发布说明](https://github.com/SVC1996-code/rstudio-zh-cn/releases/tag/v2026.09.0%2B174-zh_CN-r3) | [查看源码](https://github.com/SVC1996-code/rstudio-zh-cn/tree/v2026.09.0%2B174-zh_CN-r3) |
| 8 月版 | 2026.08.1+195 | [发布说明](https://github.com/SVC1996-code/rstudio-zh-cn/releases/tag/v2026.08.1%2B195-zh_CN) | [查看源码](https://github.com/SVC1996-code/rstudio-zh-cn/tree/8a4e749ecbf370145617c8efe1953a15862046c1) |

[安装指南](docs/installation.md) · [源码获取方法](SOURCE) · [许可和声明](licenses/README.md) · [维护说明](docs/maintenance.md)

下方保留各版本的英文原始记录，包括源码版本、文件校验值和实际修改范围。

<details>
<summary>12 月版 · RStudio 与可视化编辑器</summary>

## December release for RStudio 2026.12.0+298

- [Release notes and downloads](https://github.com/SVC1996-code/rstudio-zh-cn/releases/tag/v2026.12.0%2B298-zh_CN) · [Project source](https://github.com/SVC1996-code/rstudio-zh-cn/tree/v2026.12.0%2B298-zh_CN) · [Checksum](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.12.0%2B298-zh_CN/SHA256SUMS.txt).
- The localized copy defaults to Simplified Chinese and retains an explicit language preference. The Windows installer can also retrieve the pinned official archive from Posit after the user selects the download option.
- The [Parrot Balsam release notes](https://docs.posit.co/ide/news/#rstudio-2026.12.0) correspond to tag `v2026.12.0+298`, commit `ba18049ddc46b417fa0fb7e08c5ff9ac10ba9438`. The [version manifest](translations/2026.12.0+298/version.json) pins the Windows ZIP, source tree, build tools, desktop lockfile and original files.
- GWT, Electron main and the four localized startup windows are rebuilt from the registered sources. The patch omits native modules, preload scripts and the main browser window. The Data Viewer source patch retains the startup restoration checks.
- The Panmirror revision `4a7db79d3620d1008e5b7b93ffa932885ef3411a` is pinned from `release/rstudio-parrot-balsam`. The Windows archive omits the source map. The unmodified build must match the entire official JavaScript file before applying the [registered patches](translations/2026.12.0+298/panmirror-source.json). The generated map stays in the build directory.
- License and notice records are in [licenses](licenses/README.md). Release provenance and build details are in [SOURCE](SOURCE) and [maintenance instructions](docs/maintenance.md).

</details>

<details>
<summary>9 月版 · 原版来源、白屏修复和历史文件</summary>

## Published upstream for RStudio 2026.09.0+174

- RStudio tag: `v2026.09.0+174`; commit: `870df5ed7859c758db7aed6f510a3edca3c74bd7`.
- Archive SHA-256: `2C76FAA56C4374314B06565E3AEF876F2F40E75F49ADDC2D960C0B0B9D595AFB`; URL in `translations/2026.09.0+174/version.json`.
- Panmirror commit: `828ae28e53b796fb95a33bd7f3c7c109e0709649`; branch evidence: `release/rstudio-autumn-hawkbit`.
- Archive, original bundle/map, lockfile and source evidence are pinned in `translations/2026.09.0+174/panmirror-source.json` and [SOURCE](SOURCE). Compatibility is not a bit-identical provenance claim.
- The table ID preservation patch is still necessary in this upstream; it preserves document-save behavior, not merely translated text.
- Multi-column zoom/restore pane invisibility reproduced twice in unmodified official 2026.09.0+174. No pane-state behavior patch was added; restarting restores visibility.

## September release files

Release: [September 2026 Simplified Chinese patch](https://github.com/SVC1996-code/rstudio-zh-cn/releases/tag/v2026.09.0%2B174-zh_CN-r3).
Project source: [fixed release tag](https://github.com/SVC1996-code/rstudio-zh-cn/tree/v2026.09.0%2B174-zh_CN-r3); the ZIP SOURCE records its resolved commit.
ZIP: `RStudio-2026.09.0+174-zh_CN-r3.zip`; digest in release `SHA256SUMS.txt`.
r3 fixes the r2 localization regression during Data Viewer startup restoration with explicit window/document guards. This is not an upstream RStudio defect. Translations, command IDs, bindings, scopes, user data and R types are unchanged. Upstream revisions and the r1 portable installer are retained.
Retrieve that tag and the September upstream sources and locked dependencies for Corresponding Source.

Historical r2 remains pinned to `9720f6a406e02217ca7c650e2d1d5c603c179611`; its known Data Viewer restore defect is fixed in r3, without replacing r2 assets. Historical r1 remains pinned to `88442a3226d06b154628fdaf2b2656e5e5de02e7`; the original 2026.09 Release remains pinned to `be462ae9001ef16a9576ba48b4dacedb8a2629b7`, with tested frontend implementation `9b12933c3de49d0a44fbd8f73eebc93aa6105f05`. No historical source association is retargeted to r3.

</details>

<details>
<summary>8 月版 · 原版来源、可视化编辑器和历史文件</summary>

## Historical 2026.08 upstream

- Project: RStudio IDE
- Copyright holder identified by upstream: Posit Software, PBC and contributors
- Repository: <https://github.com/rstudio/rstudio>
- Tag: `v2026.08.1+195`
- Commit: `8d474bc4cfad0e317095cd171e8ef44db6887068`
- Source archive SHA-256: `25E2AC0EFFCE6D62594B406C3AABFE1E5B2E354339EA8C57EC30147358E8D514`
- Upstream license: GNU Affero General Public License version 3

The upstream COPYING and third-party NOTICE files for this exact source are preserved under `licenses/`.

## Panmirror in the historical 2026.08 localization

- Repository: <https://github.com/quarto-dev/quarto>
- Fixed commit: `63eebf6039c74573f54a87edbc9d29b30d26ceab`
- Official RStudio build-branch evidence: `release/rstudio-yellow-yarrow` (not used as a floating checkout).
- Archive SHA-256: `1A40F26A6F55E4EE8D9A83EE1653692FAD609A9F9B58D391A76D6B0D6C07D7F8`
- Source registry: `translations/2026.08.1+195/panmirror-source.json`, including archive URL, lockfile and original bundle/sourcemap hashes, and exact patches.
- The original sourcemap's 293 first-party text files and 142 embedded assets match this source. This establishes source compatibility, not proof of bit-identical original build provenance. The Quarto CLI version is not the Panmirror source commit.

`Build-PanmirrorZhCn.ps1` applies registered patches in an isolated source tree, validates dependencies and display/internal-value contracts, and rebuilds the bundle and sourcemap. `Build-RStudioZhCn.ps1` verifies and includes these outputs. Changes cover command display/search separation, built-in cross-reference labels, symbol UI text, and preservation of raw table IDs through Pandoc/DOM round trips. The table-ID change is a document-save behavior fix, not merely translation. Detailed affected paths are in the registry and build reports; see [maintenance instructions](docs/maintenance.md).

## Historical published assets and Corresponding Source

```text
Release: v2026.08.1+195-zh_CN
Release URL: https://github.com/SVC1996-code/rstudio-zh-cn/releases/tag/v2026.08.1%2B195-zh_CN
Release target commit: 8a4e749ecbf370145617c8efe1953a15862046c1
ZIP: RStudio-2026.08.1+195-zh_CN.zip
SHA-256: 990525F6D89CBE18BA4B3B7C5057ABE7AB2980CB4C83C194A8557AD11B415593
```

The [release target source](https://github.com/SVC1996-code/rstudio-zh-cn/tree/8a4e749ecbf370145617c8efe1953a15862046c1) contains the tested frontend implementation saved in `d932f04` plus later policy, inventory and documentation changes. The published ZIP reuses those tested frontend outputs; it is not represented as a fresh rebuild of all files at the tag. Package installation scripts are included in source form.


The published [2026.08.1+195 RC1](https://github.com/SVC1996-code/rstudio-zh-cn/releases/tag/v2026.08.1%2B195-zh-cn-rc1) uses project tag `v2026.08.1+195-zh-cn-rc1` and commit [`3227b1d4175ae026fd12de756b297325eeef561f`](https://github.com/SVC1996-code/rstudio-zh-cn/tree/3227b1d4175ae026fd12de756b297325eeef561f). It does not include the later source additions, display fixes or rebuilt Panmirror described above. Its source association must not be retargeted to development HEAD.

The historical 2026.08 Release's Corresponding Source is obtained from its exact project target commit, the pinned RStudio and Panmirror sources above, and their locked dependencies. The locale, source registries, build scripts and dependency retrieval instructions are retained; see [SOURCE](SOURCE) and [maintenance instructions](docs/maintenance.md). Preserve all applicable upstream copyrights, licenses and notices. Review the actual dependency set for each distribution; existing RStudio notices do not alone establish coverage of every rebuilt dependency. These records are not a final legal conclusion.

No claim is made over RStudio, Posit, third-party names, or upstream code beyond the rights granted by their applicable licenses. Modified files are identified by repository history, source registries, build reports, and version metadata. No complete RStudio distribution or upstream source checkout is included in this repository.

</details>

<details>
<summary>项目自行编写的内容和对原版的修改</summary>

## Project-authored material

The PowerShell orchestration, repository validation, project documentation, path configuration, translation review metadata format, and CI configuration in this repository were authored for `rstudio-zh-cn`.

## Derivative and modified upstream material

- `translations/<version>/upstream/**/*_zh_CN.properties` translates and follows the key structure of upstream English/French GWT locale resources.
- `translations/<version>/upstream/**/zh-CN.json` translates and follows the key structure of the upstream Electron locale.
- `source-patches.json` describes exact changes to upstream Java, properties, XML, TypeScript, and schema files needed to register the locale or route hardcoded user-visible text through i18n.
- `source-additions.json` registers the project-maintained `RmdTemplateDisplayNames.java` overlay. The R Markdown display contract and tests preserve internal fields, choice values and YAML identifiers while routing display labels through locale resources.
- Compiled frontend assets are non-source forms produced from the corresponding pinned source and registered modifications. Native `rstudio.exe` and `rsession` are not rebuilt or modified.

</details>
