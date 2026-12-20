# 维护说明

只想用中文版？请看[安装指南](installation.md)。发现漏译或用词不合适，欢迎[反馈问题](https://github.com/SVC1996-code/rstudio-zh-cn/issues)，写明版本和出现这句话的位置即可。截图请遮住个人信息。

[修改翻译](#修改翻译) · [12 月版的构建与测试](#12-月版的构建与测试) · [9 月版的构建与测试](#9-月版的构建与测试) · [发布前检查](#发布前检查) · [适配新版](#适配新版-rstudio)

## 修改翻译

[界面中英对照表](translation-catalog.md) · [12 月版翻译文件](../translations/2026.12.0%2B298/upstream/)

1. 按版本找到对应的 `_zh_CN.properties` 或 `zh-CN.json`。先应用源码补丁，再对照英文原文修改。
2. 只改用户看到的文字。保留占位符、引号、换行、快捷键和格式，避免改变代码、数据或写入文档的值。
3. 更新翻译记录，运行仓库测试。下面用 9 月版举例，修改其他版本时请换成对应的版本号和目录。

```powershell
.\src\Update-TranslationProvenance.ps1 -Version '2026.09.0+174' -WorkspaceRoot 'E:\rstudio-zh-workspace'
.\tests\Test-Repository.ps1 -Version '2026.09.0+174' -WorkspaceRoot 'E:\rstudio-zh-workspace'
```

<details>
<summary>翻译格式、审校状态和例外情况</summary>

1. GWT 和 Electron 翻译条目应与应用源码修改后的英文条目一一对应。
2. 保留占位符的数量和含义、MessageFormat 引号、HTML 标签和实体、换行、制表符、转义和菜单快捷键。不要改内部标识、正则表达式或产品名称。
3. R、RStudio、Quarto、Shiny、Stan、Git、GitHub、Python、LaTeX、HTML、API、Posit Assistant 等技术名/品牌按语境保留。普通概念如“助手”可以翻译。
4. 新增 GWT 方法时，同步更新英文、法文和简体中文资源。法语译文不确定时保留英文。只有含义和动作都一致的英文才共用一个条目，避免全局替换。

`translated` 表示已翻译，`allowed-english` 用于有依据的英文名称、模板或原版空占位，`needs-review` 表示语境待确认，`missing` 表示缺少条目或译文。只有确实完成审校并记录来源和日期，才能标为 `reviewed`。

例外和影响发布的问题按语境、英文及中文逐一登记。三者有变化时重新判断。`releaseReady` 只说明没有缺译和阻碍发布的翻译问题，仍要完成构建和实际试用。保留并说明暂时不影响使用的 `needs-context` 项。

注意结合实际界面。文件导航中的 `anchorHomeText` 可能指主页或主目录。`authoringRPresentationsHelpDesc` 的命令名与英文帮助不一致。终端 `shellText` 和 `webSocketsText` 要结合完整的诊断信息翻译。保留历史来源和审校记录。

</details>

<details>
<summary>语言文件的读取方式和修改范围</summary>

- **GWT** 使用 `*_zh_CN.properties`，通过源码补丁注册简体中文，生成对应的界面并接入显示位置。
- **Electron** 使用 `zh-CN.json`，注册语言标识后重新编译界面。
- **源码修改** 在 `source-patches.json` 中登记查找内容、替换内容和预期次数。新增源码登记在 `source-additions.json`，不能直接用未登记的文件覆盖原版。
- **R Markdown** 由 `RmdTemplateDisplayNames` 根据格式、模板、选项和特定格式的语境选择显示文字。保留原分类标识，控件和无障碍标签共用译文，选项的实际值保持原样。
- **Panmirror** 根据固定提交、源码包和依赖锁文件的校验值重新构建可视化编辑器。不要直接改已编译的脚本。动态标题和说明要整句翻译，区分 Chunk 与 Cell。显示名称不影响英文搜索、关键词和命令动作。
- **内部值** 保留窗格标识、枚举、序列化值、配置键、语言和执行引擎名称、代码围栏、网址、引用标识与 YAML 值。树形列表只改内置分类标签，保留节点数据和用户标题。表格引用保存涉及行为变化，要单独测试。
- **发布范围** 只分发登记过的界面资源。保留原生的 `rstudio.exe` 和 `rsession`。界面遇到未知语境时显示英文或稳定标识，自动检查仍须报告未知或已变化的映射并停止。

源码匹配只能证明兼容性。要确认与官方文件逐字节一致，需比较实际构建结果的校验值。

</details>

<details>
<summary>目录结构和路径设置</summary>

| 路径 | 用途 |
| --- | --- |
| `translations/<version>/upstream/` | 按原版目录存放的翻译和新增源码，只含相关文件 |
| `version.json`（版本目录内） | RStudio 标签与提交、源码包、工具和关键文件的校验值 |
| `source-patches.json` / `source-additions.json` | 精确修改规则及新增文件登记 |
| `rmd-template-i18n-contract.json` | R Markdown 显示文字和内部值的对应规则 |
| `panmirror-source.json` | 可视化编辑器的源码版本、依赖锁文件和源码修改 |
| `translation-policy.json` / `translation-provenance.json` / `review-decisions.json` | 翻译例外、生成记录和人工审校记录 |
| `src/` / `tests/` | 构建脚本和回归测试 |
| `config/` | 默认布局及本机可覆盖的路径配置 |

请勿提交完整程序、下载的源码副本、构建目录、缓存、个人配置、日志、测试截图或审校导出文件。提交时注明版本、界面和测试结果，保留历史文件的来源记录。

工作目录默认为 `D:\R`。可用 `-WorkspaceRoot` 或环境变量 `RSTUDIO_ZH_CN_WORKSPACE` 更改。要分别指定各类文件的位置，可在 Git 忽略的 `config/paths.local.psd1` 中填写以下配置。

```powershell
@{
    DefaultWorkspaceRoot = 'E:\rstudio-zh-workspace'
    Roots = @{
        Tools = 'F:\rstudio-build-tools'
        RStudio = 'C:\PortableApps\RStudio'
    }
}
```

不能把整个磁盘设为工作目录。命令行指定的路径也会检查是否在允许范围内。

主要脚本用 `-Version` 选择版本。9 月版使用 `-Version '2026.09.0+174'`，8 月版使用 `-Version '2026.08.1+195'`。各版本分别使用独立的工作目录，以免混用源码和工具。

</details>

## 12 月版的构建与测试

[12 月版发布说明](https://github.com/SVC1996-code/rstudio-zh-cn/releases/tag/v2026.12.0%2B298-zh_CN) · [版本清单](../translations/2026.12.0%2B298/version.json)

在 Windows 上用 PowerShell 7 操作。先准备独立的 RStudio 2026.12.0+298 原版，再生成文件清单、构建和试装。测试时使用独立的配置和数据目录，避免影响日常使用的 RStudio。

<details>
<summary>准备原版、构建并试装</summary>

对应的 RStudio 版本代号是 Parrot Balsam。先从 `translations/2026.12.0+298/version.json` 的 `desktopArchiveUrl` 获取官方 ZIP，核对 `desktopArchiveSha256` 和 Posit 签名，再将原版放入全新的隔离工作区。以下示例在仓库根目录使用 PowerShell 7。工具目录按版本区分，避免覆盖 9 月版的工具锁。若使用 `config/paths.local.psd1`，请按其中的根目录设置各路径。

```powershell
$v = '2026.12.0+298'
$workspace = 'E:\rstudio-preview'
$original = Join-Path $workspace 'RStudio\2026.12.0-original'
$candidate = Join-Path $workspace 'RStudio\2026.12.0-zh-preview'
$tools = Join-Path $workspace "tools\$v"
$reports = Join-Path $workspace "installers\rstudio-zh-cn\$v"
$base = @{ Version = $v; WorkspaceRoot = $workspace }

.\src\New-OriginalFileInventory.ps1 @base -OriginalPath $original -ReportDirectory $reports
.\src\Bootstrap-BuildTools.ps1 @base -ToolsRoot $tools
.\src\Sync-RStudioSource.ps1 @base
.\tests\Test-Repository.ps1 @base
.\src\Build-RStudioZhCn.ps1 @base -ToolsRoot $tools -OriginalRStudioRoot $original -InstallerRoot $reports
$preview = .\packaging\New-PreviewPackage.ps1 -Version $v -PatchRoot "$reports\patch" -OutputDirectory "$reports\preview"
Expand-Archive -LiteralPath $preview.Zip -DestinationPath "$reports\trial"
$installer = Join-Path "$reports\trial" "RStudio-$v-zh_CN-preview\Install-RStudioZhCn.ps1"
& $installer -SourcePath $original -DestinationPath $candidate
.\src\Test-RStudioZhCn.ps1 @base -ToolsRoot $tools -OriginalPath $original -CandidatePath $candidate `
  -ReportDirectory $reports -UiReviewResult Pending
```

首次生成原版清单后，同一轮重试应保留清单，另选尚不存在的打包、解压和安装目录。运行候选检查需要配置 R 4.6.1 及其用户库。`Pending` 表示尚待界面复核。预览打包脚本只在本地生成补丁 ZIP 和校验文件，不创建标签或 Release。

</details>

<details>
<summary>核对翻译、启动窗口和可视化编辑器</summary>

- GWT 使用`2.13.1-parrot-balsam-2`。校验 SDK 文件后才写入上游要求的版本标记。属性键和来源记录按大小写区分，分别检查 Git 和 SVN 的差异提示。Markdown 的“源代码”模式与“运行脚本”使用不同的键。环境窗格只翻译 RStudio 生成的数据框和大对象摘要，保留原始内容与排序键。
- Electron 使用 Node 24.22.3、npm 11.19.1 和固定的 Desktop 依赖锁。四个启动窗口把词库编进脚本，所以 Forge 同时编译主进程和渲染进程。补丁只提取登记的窗口入口，保留原版预加载脚本、主窗口及原生模块。通过登记的源码补丁填入与官方构建一致的 `build-info.ts` 信息。`tests/electron-build-info.cjs` 将整个版本信息对象与官方脚本比较，阻止开发版占位数据进入预览。构建和安装后均执行 `tests/electron-renderer-locales.cjs`，检查 `zh_CN`、`zh-CN`、`en`、`fr`。
- 可视化编辑器使用第 2 版来源登记表。官方 Windows 版没有附带 source map。先在固定的 Quarto 提交上运行 `npm ci --ignore-scripts --no-audit --no-fund`，不加补丁构建 `panmirror.js` 并逐字节核对官方文件的 SHA-256。通过后再应用登记的补丁，检查显示规则和类型并重建。生成的 map 只保留在构建目录。第 1 版登记表仍沿用下文的 Yarn 和 source map 核验。
- 12 月版默认使用简体中文，已有的手动语言选择会保留。在英文界面选择 Tools → Global Options → General → Advanced，在底部的 User Interface Language 选择 Simplified Chinese (简体中文) 并确认。切回英文时，依次选择“工具 → 全局选项 → 常规 → 高级 → 用户界面语言”。
- 可视化编辑器的补充译文由 VisualModePanmirrorContext 调用 GWT 资源。保留会写入文档的默认内容、检索关键词和技术标识。Windows 下默认 Ctrl+Shift+F10 会重启 R。中文版在检测到快捷键冲突时只隐藏“交叉引用”的快捷键提示，验证入口使用“插入 → 交叉引用”。保留原始绑定和命令标识。
- 试用时隔离 `RSTUDIO_CONFIG_HOME`、`RSTUDIO_DATA_HOME`、Electron 用户数据和 R 用户目录。本机 Windows 版 R 4.6.1 的 `RSTUDIO_WHICH_R` 应指向与 `R.dll` 同目录的 `bin\x64\R.exe`。检查切换语言、恢复数据查看器、图形尺寸、Git 工作树、R Markdown 选项以及可视化编辑器保存后的 `tbl-` 引用。

</details>

<details>
<summary>检查程序包提供的界面文字</summary>

- 插件名称与说明来自 R 程序包的 `rstudio/addins.dcf`。用 `程序包::绑定名` 和该字段的原文共同匹配，在 `Addins.RAddin` 的显示方法中读取 `AddinsConstants`。本次覆盖 clipr 0.8.1 的 `clipr_result`、`clipr_output` 和 renv 1.3.1 的 `renv_addins_embed`。新版本文字不匹配、其他程序包或非中文界面均回退到原文。保留原始注册表、序列化、执行调用和键位标识。新增映射时要验证工具栏、插件浏览器、命令面板和快捷键列表，并同时测试中文名和英文名。
- 快捷键和命令面板共用 `AppCommand.shortcutScopeDisplay`。上游 `prettyCamel` 会在首个大写字母前插入空格。仅在匹配已知类别时去除两端空格，未知类别仍返回原字符串。测试插件浏览器预填的“插件”筛选，确认只列出插件命令，并检查按英文原名和范围搜索。
- RStudio 的性能分析窗口嵌入由 profvis 生成的 HTML。已登记的 `ProfvisDisplay.java` 在简体中文窗口加载后，借助 `ViewsSourceConstants` 处理已知控件的文字和标题。它只在同源的 profvis 组件中工作。数据表首次创建和调用详情更新时要再次处理，避免观察整棵文档或扫描源码内容。空白页、尚未加载的窗口、不同来源的文档及未知控件保留原状。保留 R 程序包、原始分析文件和单独导出的网页。
- `tests/package-display-fixtures.cjs` 在 12 月版仓库测试中运行。实机复核使用 profvis 0.4.0，分别检查带源码和不带源码的结果，打开选项、切换数据表、选择不同调用，确认函数名和文件名不变。候选检查还会校验实际编译产物中的关键译文。

</details>

### 12 月版安装包

发布包和预览包分别制作。正式包要检查本机原版、手动选择 ZIP 和自动下载三种安装方式。

<details>
<summary>准备安装包并核对安装结果</summary>

`packaging/New-ReleasePackage.ps1` 只在本地整理 Windows 安装包。它会核对本次选定的构建清单、版本、源码补丁和默认语言。重新构建后，先复核实际产物及来源，再更新脚本里的校验值。不要直接使用预览版的 ZIP。

在仓库根目录用 PowerShell 7 执行以下命令。沿用上文的 `$reports`，将 `$patch` 指向已核对的那份补丁，输出位置应当还不存在。

```powershell
$patch = Join-Path $reports 'patch'
$package = .\packaging\New-ReleasePackage.ps1 -PatchRoot $patch -OutputDirectory "$reports\package"
Get-FileHash -LiteralPath $package.Zip -Algorithm SHA256
Get-Content -LiteralPath "$reports\package\SHA256SUMS.txt"
```

只准备 ZIP 和 `SHA256SUMS.txt` 两个附件。完整解压，确认顶层只有 `双击安装.cmd`、`安装说明.txt` 和 `files`。用隔离目录分别测试自动识别原版、选择官方 ZIP 和从 Posit 下载。检查取消、安装目录冲突和快捷方式重名时的处理。安装器不会写入用户的语言设置。请分别用空白配置和原有英文配置启动，确认默认显示中文、手动选择的语言仍然保留。

在 Windows PowerShell 5.1 和 PowerShell 7 中分别运行 `tests/Test-PortableInstaller.ps1`，其中会调用 `tests/Test-ReleaseInstaller.ps1`。安装后继续用上文的候选检查脚本和界面复核清单验收。打包脚本不会创建标签或上传附件。

</details>

## 9 月版的构建与测试

以下命令适用于 RStudio 2026.09.0+174。先准备一份未修改的原版，安装前保留完整的文件清单。

<details>
<summary>从原版生成文件清单并构建</summary>

在 Windows 上用 PowerShell 7 从仓库根目录运行。请使用可信的官方安装包，确认版本与清单一致，根目录中有 `rstudio.exe` 和 `resources`。不要从已打补丁的目录生成原版清单。

```powershell
$workspace = 'E:\rstudio-zh-workspace'
$original = Join-Path $workspace 'RStudio\2026.09.0-original'
$reportDirectory = Join-Path $workspace 'installers\rstudio-zh-cn\2026.09.0+174'
if (-not (Test-Path -LiteralPath $original)) { throw '请先准备匹配的独立官方原版。' }
.\src\New-OriginalFileInventory.ps1 -Version '2026.09.0+174' -WorkspaceRoot $workspace `
  -OriginalPath $original -ReportDirectory $reportDirectory
.\src\Bootstrap-BuildTools.ps1 -Version '2026.09.0+174' -WorkspaceRoot $workspace
.\src\Sync-RStudioSource.ps1 -Version '2026.09.0+174' -WorkspaceRoot $workspace
.\tests\Test-Repository.ps1 -Version '2026.09.0+174' -WorkspaceRoot $workspace
.\src\Build-RStudioZhCn.ps1 -Version '2026.09.0+174' -WorkspaceRoot $workspace `
  -OriginalRStudioRoot $original -InstallerRoot $reportDirectory
```

**安装补丁前先生成原版文件清单。** `New-OriginalFileInventory.ps1` 调用 `Assert-OfficialRStudio`，拒绝已打补丁或关键文件校验失败的目录。输出文件 `ReportDirectory/original-files.sha256.csv` 记录相对路径、长度和 SHA-256，按固定顺序保存，采用 UTF-8 和 LF 换行，不含时间戳。同一轮重试时保留原清单，新一轮用新目录。请同时核实原版来源。

Bootstrap 准备并校验便携 JDK、Ant、Node、GWT 依赖和指定版本的 Yarn，生成工具锁文件。Sync 核对原版标签、提交、源码包和 Git 文件树，生成源码锁文件。版本、校验值或匹配次数不符时必须停止。

在新目录中应用源码修改、新增文件和语言资源，编译并链接 GWT，集成 Electron 和 Panmirror。清单与报告输出到 `ReportDirectory/patch`，构建目录默认为工作目录下的 `work/rstudio-zh-cn-build`。正式验收要从头构建全部组件。

</details>

<details>
<summary>单独构建可视化编辑器</summary>

默认流程会自动构建 Panmirror。需要单独构建时，先准备工具和原版，再使用以下命令。输出目录必须尚不存在。

```powershell
$workspace = 'E:\rstudio-zh-workspace'
$original = Join-Path $workspace 'RStudio\2026.09.0-original'
$buildRoot = Join-Path $workspace 'work\rstudio-zh-cn-build'
$toolsRoot = Join-Path $workspace 'tools'
$panmirrorBuild = Join-Path $buildRoot 'panmirror-clean'
.\src\Build-PanmirrorZhCn.ps1 -Version '2026.09.0+174' `
  -OutputRoot $panmirrorBuild -BuildRoot $buildRoot `
  -ToolsRoot $toolsRoot -OriginalRStudioRoot $original
.\src\Build-RStudioZhCn.ps1 -Version '2026.09.0+174' -WorkspaceRoot $workspace `
  -OriginalRStudioRoot $original -PanmirrorBuildRoot $panmirrorBuild
```

独立脚本不接受 `-WorkspaceRoot`。自定义配置时请传入实际的目录。`-ArchivePath` 只可复用校验值与登记表一致的下载缓存，不能沿用旧的 `dist` 或 `node_modules`。

先核对原 `yarn.lock`、官方脚本及源码映射文件和来源记录，再应用补丁。依次执行 `yarn install --frozen-lockfile --ignore-scripts --non-interactive`、显示与内部值检查、TypeScript 检查和 `yarn workspace panmirror build --sourcemap`。主构建再次核对提交、登记表、脚本、映射文件和报告的校验值。

</details>

<details>
<summary>试装并检查原版是否保持完整</summary>

完成上面的构建后，准备好配置中指定的 R 和用户库，再安装到新目录。

```powershell
$workspace = 'E:\rstudio-zh-workspace'
$original = Join-Path $workspace 'RStudio\2026.09.0-original'
$candidate = Join-Path $workspace 'RStudio\2026.09.0-zh-next'
$reportDirectory = Join-Path $workspace 'installers\rstudio-zh-cn\2026.09.0+174'
.\src\Install-RStudioZhCn.ps1 -Version '2026.09.0+174' -WorkspaceRoot $workspace `
  -SourcePath $original -DestinationPath $candidate `
  -PatchRoot (Join-Path $reportDirectory 'patch')
.\src\Test-RStudioZhCn.ps1 -Version '2026.09.0+174' -WorkspaceRoot $workspace `
  -OriginalPath $original -CandidatePath $candidate `
  -ReportDirectory $reportDirectory -UiReviewResult Pending
```

生成清单的位置、构建的 `-InstallerRoot` 和检查的 `-ReportDirectory` 必须一致，且在指定的 Installers 目录内。若原始 `original-files.sha256.csv` 缺失、为空、含重复或不安全路径、格式错误，必须停止。逐项核对原版文件数、长度和 SHA-256，确认只改了登记过的界面资源，同时检查语言文件、脚本、R、用户库和中文路径。实际界面验收通过后才可使用 `-UiReviewResult Pass`。

</details>

### 9 月版的打包方式

使用 Windows 自带的 PowerShell 5.1 即可安装。开发和打包使用 PowerShell 7。

<details>
<summary>准备 9 月版安装包</summary>

安装入口源码在 `packaging/portable/`。`packaging/New-UserPackage.ps1` 复用 9 月首次发布的 ZIP 内的许可材料，用 `-PatchRoot` 指定已验证的前端补丁。历史标签和附件名保留原样，见 [SOURCE](../SOURCE)。

请用 PowerShell 7 运行以下命令，输出目录必须尚不存在。

```powershell
./packaging/New-UserPackage.ps1 -BaseZip './RStudio-2026.09.0+174-zh_CN.zip' -PatchRoot './validated-september/patch' -OutputDirectory './package-september'
```

分别用 Windows PowerShell 5.1 和 PowerShell 7 运行 `tests/Test-PortableInstaller.ps1`，检查正常安装和拒绝错误输入的情况。自动测试不下载完整 RStudio。还要用正式 ZIP 在找不到 `pwsh` 的环境中实际安装并运行 R。启动文件仅对本次安装使用 `-ExecutionPolicy Bypass` 运行未签名脚本，保留原有执行策略。

</details>

## 发布前检查

先运行自动测试，再用最终安装包试装并检查实际界面。保留构建记录、原版文件清单和测试结果。

<details>
<summary>自动测试和翻译检查</summary>

`tests/Test-Repository.ps1` 检查语言条目、占位符、HTML、MessageFormat、转义、JSON、UTF-8、PowerShell、源码修改与新增文件、翻译来源、Panmirror 登记表、原版文件清单、凭据和大文件。GitHub Actions 通过后仍需完整构建并实际试用。

R Markdown 遇到缺失、已变化、过期或含糊的语境时必须报告失败。保留内部值指纹、默认值、类型、行为标记和 `option_list` 检查。不要用默认显示文字或重置基准值掩盖变化。

</details>

<details>
<summary>启动程序后逐项检查</summary>

根据试装路径、构建清单和资源校验值确认版本。仅核对 EXE 无法判断界面是否已更新。单独准备配置和临时文档，保留用户文件和全局 R 程序包。只退出本次启动的程序。

- 检查启动和退出、控制台计算、编辑器、环境、文件、绘图、程序包、帮助、终端、项目、设置、菜单、对话框和中英文切换。
- 测试编辑器和控制台的紧凑模式与恢复。验证可视化编辑器的固定命令、动态命令、英文搜索、键盘选择和插入，保留原始引擎名称和代码围栏。
- 测试插入表格、交叉引用的分类与筛选、文献引用面板、表情和特殊字符的搜索与插入，确认可按 UTF-8 保存。
- 保存、关闭并重新打开可视化编辑器。确认表格标识仍是 `tbl-*`，引用仍是 `@tbl-*`。抽查章节和公式引用，避免把中文标签写入内部标识。
- 分别检查 R Markdown 新文档和已有文档，覆盖不同格式。保存后读回 YAML，确认选项的值和类型均未改变。此项独立于 Quarto 表格测试。

记录通过、失败与未覆盖的情况，注明实际测试的联网来源、语言引擎和平台。仅看到进程、空列表或静态检查结果，不能证明交互正常。检查失败时查明原因并保留必要的断言。

`Measure-RStudioStartup.ps1` 和 `Monitor-RStudioMemory.ps1` 可测量启动时间和内存。`Restore-RStudioZhCn.ps1` 用于将指定备份恢复到尚不存在的目录。先核对路径，在独立目录中测试，避免影响日常安装。

</details>

<details>
<summary>发布清单和白屏问题复测</summary>

修改数据查看器的显示逻辑后，先测试 `window` 和 `document` 从缺失到可用的过程，确保没有轮询，原始数据未变。然后用最终 ZIP 实际安装，打开普通数据框并确认显示中文。保留数据查看器标签页，正常退出并重启。确认表格恢复、界面没有白屏，且控制台运行 `1+1` 得到 `2`。只新建查看器无法验证重启恢复。

- [ ] 仓库测试和 GitHub Actions 均通过。没有缺译或影响发布的翻译问题，已说明其他限制。
- [ ] [界面中英对照](translation-catalog.md)和[完整对照表](translation-lookup.md)只展示最新正式版的译文。每次更新时同步替换译文、版本号和示例，移除已停用的词条，不保留旧版用词或新旧对比。
- [ ] 核对源码和工具版本，完成完整构建、清单检查和试装，保存真实测试结果与构建记录。
- [ ] 测试常用功能、可视化编辑器、表格和引用的保存与重开。验证单独安装、卸载或恢复，确认原版文件未变。
- [ ] ZIP 只含安装所需的文件、登记的界面资源和许可证。独立解压并检查安装入口和文件校验值，排除凭据、缓存和个人路径。
- [ ] 计算 ZIP 的 SHA-256，记录源码提交和标签、RStudio 和 Panmirror 的来源及对应文件，保留旧版记录。
- [ ] 核对 LICENSE、NOTICE、SOURCE、UPSTREAM 及实际使用的依赖和版权许可，列出完整对应源码的获取方式。新依赖需要另行核对。
- [ ] 确认标签尚不存在，创建标签和发布页，上传附件并核对大小和校验值。同步更新安装说明和更新日志。

来源记录只说明可核实的事实。具体许可需另行审查。构建、试用、逐条审校和发布批准要分别确认。

</details>

## 适配新版 RStudio

为新版本单独准备翻译文件、原版和工具。保留旧版的源码、安装包和对应记录。

<details>
<summary>查看适配步骤</summary>

1. 新建 `translations/<version>/`，根据官方信息更新 `version.json` 中的版本、标签、提交、源码包、关键文件和工具校验值。
2. 同步源码并核对锁文件。使用 `Update-RStudioVersion.ps1` 或官方 `locdiff` 支持的流程，列出新增、变化和删除的条目。重新翻译含义有变化的内容。
3. 逐项检查源码修改、新增文件和 R Markdown 的显示规则。对照上面四类语境问题，先确认原版内部值发生了哪些变化，再更新相应规则。
4. 单独核对 Panmirror 的源码提交、压缩包、依赖锁文件、接口和补丁兼容性。源码需要精确到提交，不能用 Quarto 版本号或最新分支代替。
5. 更新受影响的翻译、例外规则和来源记录，运行完整检查并重新构建。
6. 复测常用界面、语言切换、动态搜索与插入、表格引用、YAML、安装和恢复。解决影响发布的问题，说明未覆盖的部分。
7. 按发布清单整理对应版本的 ZIP 和来源说明，保留历史发布文件和记录。

</details>

[更新日志](../CHANGELOG.md) · [版本来源记录](../UPSTREAM.md) · [源码获取方法](../SOURCE) · [返回首页](https://github.com/SVC1996-code/rstudio-zh-cn)
