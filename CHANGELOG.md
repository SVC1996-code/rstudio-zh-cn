# 更新日志

## 2026.12.0+298 · 预览

**适用于 Windows 版 RStudio Desktop 2026.12.0+298 的中文补丁尚未发布。** 可以先看[中文界面截图](README.md#新版预览)，或[查看已发布的版本](https://github.com/SVC1996-code/rstudio-zh-cn/releases)。

- 补齐部分插件命令和性能分析报告的中文提示，保留函数名、文件名和采样数据。
- 区分了 Markdown 的“源代码”模式和 R 的“运行脚本”命令。环境窗格里的数据框摘要、图形尺寸设置、Git 行内更改和 Julia 等界面也补充了译文。
- 补充可视化编辑器里搜索、链接、图片属性、引用和文献类型等提示。调整 R Markdown 选项的显示文字时，保留文档中保存的选项值。
- 选择 R 版本、连接会话、检查更新或启动遇到问题时，能看到更多中文提示。

<details>
<summary>本次适配和检查细节</summary>

- 适配 Parrot Balsam 的 GWT 和 Electron 资源。通过 Electron Forge 重建加载、连接、启动错误和选择 R 窗口，保留英语、法语以及两种简体中文语言标识。
- 新增 `clipr` 两条剪贴板命令和 `renv` 的“嵌入锁文件”译文，可按中文或英文原名搜索。加宽插件名称列，补齐插件浏览器、命令面板和快捷键列表的显示。修复快捷键范围和命令面板类别因前导空格漏译的问题。
- 只在 RStudio 内嵌的 profvis 报告中翻译控件、提示、采样间隔和表头。R 程序包和单独导出的网页保持原样。
- 补充 Git 工作树、编辑器顶层标记和环境窗格对象摘要的显示译文，保留对象内容和排序依据。按大小写分别校验 Git 和 SVN 的差异提示键。
- 保留数据查看器恢复保护，适配隐藏列和列索引。继续区分 R Markdown 的显示名与 YAML 值，保留可视化编辑器的表格引用 ID。
- 中文版检测到“交叉引用”与“重启 R”的快捷键冲突时，隐藏交叉引用的快捷键提示，保留原有按键绑定。
- 可视化编辑器按上游 npm 锁文件构建，先核对未修改的脚本与官方文件，再应用汉化补丁。详见[维护说明](docs/maintenance.md#202612-本地预览)。

</details>

### 此前的措辞调整

- 优化现有简体中文界面的措辞与术语一致性。
- 修正部分旧译文中的语义错误和直译表达，并统一 Profile/Profiler、Workbench、Git 状态、R Notebook、Knit、Presentation、Lockfile 等显示术语。
- 不涉及功能行为、命令身份、用户数据或内部格式变化。

## 2026-09-16 — v2026.09.0+174-zh_CN-r3

- 修复 r2 中启动恢复 Data Viewer 标签页时可能出现白屏的本地化回归。
- 内嵌窗口尚未初始化时显示注入执行过早；新增 window/document 存在检查，无轮询或异常吞噬。
- 验证新建与重启恢复 Data Viewer 均正常，不改变翻译内容、用户数据或 RStudio 内部 ID。

## 2026-09-16 — v2026.09.0+174-zh_CN-r2

- 扩充 Keyboard Shortcuts 中文显示名，补充 Workbench 命令及范围名称中文。
- 完善 Data Viewer 状态、统计、排序、筛选、固定列和摘要帮助等中文。
- 保持 command ID、快捷键绑定、内部 scope、用户数据及 R 类型标识不变。
- 保留 r1 的 Windows PowerShell 5.1 支持和双击安装体验。

## 2026-09-15 — v2026.09.0+174-zh_CN-r1

- 不改变汉化前端内容，主要改进普通用户安装体验。
- 支持 Windows PowerShell 5.1 / PowerShell 7，无需另外安装 PowerShell 7；双击 CMD 即可安装。
- 自动检测官方 RStudio，支持手动选择目录、更改安装位置，以及可选启动和当前用户桌面快捷方式。
- 保留版本、关键文件和 patch SHA 严格校验，不覆盖原版或已有目标目录。

## 2026-09-13 — v2026.09.0+174-zh_CN

- 适配 RStudio 2026.09.0+174 Autumn Hawkbit，继续支持 GWT / Electron / Panmirror。
- 新增 editor split / administrator-managed Assistant 等界面翻译。
- Panmirror 固定到 `828ae28e53b796fb95a33bd7f3c7c109e0709649`；继续保留表格 reference ID 保存行为修复。
- 修复 Pane Layout extra Source column 预览中的英文 Source。
- 完善 New R Markdown 的“文档 / 演示文稿”及主要 guidance 文案；内部 ID / YAML 保持不变。
- 旧版 2026.08.1+195 继续保留。
- 已知上游行为：多 Source 列连续 zoom/restore 后部分 pane 可能暂时不可见；官方原版可复现，重启可恢复，本项目未修改该行为。

## 2026-09-12 — v2026.08.1+195-zh_CN

- 发布正式前端补丁包 `RStudio-2026.08.1+195-zh_CN.zip`，不包含完整 RStudio。
- 完善导入、窗格、无障碍标签、对话框、项目、VCS 与程序包等界面本地化，修复 Source/Console compact 标题。
- 本地化 R Markdown 模板与选项显示，保持内部值和 YAML 标识。
- 从固定源码重建 Visual Editor / Panmirror，完善动态命令、Citation、Cross Reference、Emoji 和 Unicode 界面，保留英文关键词搜索。
- **文档保存行为修复：** 保留表格原始 ID 的 Pandoc AST/DOM 往返，避免 Visual 保存后丢失表格引用目标；不是纯翻译修改。

## 2026-09-01 — RStudio Simplified Chinese Localization 2026.08.1+195 RC1

- 发布首个公开 GitHub Release，tag 为 `v2026.08.1+195-zh-cn-rc1`。
- 提供严格锁定 RStudio Desktop `2026.08.1+195` 的前端补丁 ZIP 和独立安装脚本，不重新分发完整 RStudio。
- 完成最终 Release ZIP 的独立安装验证和核心 smoke test；repository validation 12/12 PASS。
- 修复 CI 中单行 `git ls-remote` 输出被 PowerShell 当作标量后仅解析首字符的问题。

## v2026.08.1-zh.1

- 首个候选版本，锁定 RStudio `2026.08.1+195` 与提交 `8d474bc4`。
- 新增 GWT `_zh_CN.properties` 和 Electron `zh-CN.json` official locale 资源。
- 通过精确 source patches 接入语言选项和少量原先硬编码的显示文本。
- 只重编译 GWT/Electron 前端，保留官方原生程序。
- 增加统一 workspace/path 配置、版本与哈希拒绝策略、repository validation 和候选运行测试。
- PowerShell 7 作为公开构建和 CI 基线。
