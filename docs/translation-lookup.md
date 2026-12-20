# RStudio 界面中英对照表

[常用操作](translation-catalog.md#常用操作) · [12 月版新增和调整](translation-catalog.md#12-月版新增和调整) · [8 月和 9 月版](#8-月和-9-月版的用词)

这份表按 **2026 年 12 月版** 整理。按 **Ctrl + F** 搜英文或中文，也可以从下表跳到对应的位置。

比如看到 **Hide column Species**，搜 **Hide column** 就能找到“隐藏列”。表里的 `{0}` 等代表列名、文件名或数字。部分选项只在特定系统或安装相应程序包后出现。

## 按功能查词

| 按用途查找 | 直接跳到 |
| --- | --- |
| 刚打开 RStudio | [启动和更新](#启动和更新) · [选择和切换 R 版本](#选择和切换-r-版本) · [菜单和窗格](#菜单和窗格) · [常用按钮和提示](#常用按钮和提示) · [全局选项](#全局选项) · [设置项说明](#设置项说明) |
| 写代码 | [编辑脚本](#编辑脚本) · [查找和替换](#查找和替换) · [运行代码和调试](#运行代码和调试) · [控制台和历史](#控制台和历史) · [终端](#终端) · [后台任务](#后台任务) · [键盘快捷键](#键盘快捷键) · [Vim 快捷键](#vim-快捷键) |
| 处理数据 | [环境和导入数据](#环境和导入数据) · [数据查看器](#数据查看器) · [图形和导出](#图形和导出) · [数据库连接](#数据库连接) |
| 管理文件和项目 | [文件和文件夹](#文件和文件夹) · [项目](#项目) · [程序包](#程序包) · [项目用的 R 和程序包](#项目用的-r-和程序包) · [Git 和 SVN](#git-和-svn) · [构建和测试](#构建和测试) |
| 写文档 | [文档和代码块](#文档和代码块) · [可视化编辑器](#可视化编辑器) · [插图和文献引用](#插图和文献引用) · [预览和演示](#预览和演示) · [发布和分享](#发布和分享) |
| 更多工具 | [插件](#插件) · [性能分析](#性能分析) · [帮助和教程](#帮助和教程) · [编程助手](#编程助手) |

## 刚打开 RStudio

### 启动和更新

| 英文 | 简体中文 |
| --- | --- |
| {0} Are you sure you want to quit? | {0} 确定要退出吗？ |
| {0} Please quit any unused running sessions and try again, or contact your administrator to update your license. | {0} 请退出不再使用的活动会话后重试，或联系管理员更新许可证。 |
| "{0}" Release ({1}, {2}) for {3} | “{0}” 正式版（{3}，{2}，提交 {1}） |
| About {0} | 关于 {0} |
| (active) | (活动) |
| Active RStudio License Not Found | 未找到有效的 RStudio 许可证 |
| , and startup scripts were not executed | ，并且未执行启动脚本 |
| An error occurred while checking for updates: | 检查更新时出错 : |
| An updated version of RStudio is available. Your browser will now be refreshed with the new version. All current work and data will be preserved during the update. | 有新的 RStudio 版本可用。浏览器将刷新以加载新版本。更新过程中会保留当前工作和数据。 |
| Application Updated | 应用程序已更新 |
| Approaching session memory limit. | 接近会话内存限制。 |
| Are you sure you want to quit the R session? | 确定要退出 R 会话吗？ |
| Are you sure you want to terminate R? | 确定要终止 R 吗？ |
| Automatic update notifications were disabled for {0}. | 已关闭版本 {0} 的自动更新通知。 |
| Backing up R session… | 正在备份 R 会话… |
| Browse… | 浏览… |
| Build | 构建号： |
| build of | 构建版本，基于 |
| Cancel | 取消 |
| Cannot Connect to R | 无法连接到 R |
| Cannot Connect to R Session | 无法连接到 R 会话 |
| Changes in session state | 会话状态变化 |
| Check for RStudio Updates | 检查 RStudio 更新 |
| Click on a request to see details. Click on the background to show these instructions again. Available commands: Esc: Close P: Play/pause E: Export I: Import +/-: Zoom in/out | 点击请求可查看详细信息；点击背景可再次显示这些说明。 可用命令： Esc: 关闭 P: 播放/暂停 E: 导出 I: 导入 +/-: 放大/缩小 |
| Close | 关闭 |
| Close Remote Session | 关闭远程会话 |
| computer's clipboard. As a result you must | 计算机剪贴板。因此，您必须 |
| conf: | 配置： |
| Connection Dequeued | 连接已取消 |
| Connection Error | 连接错误 |
| Connection Received | 收到连接 |
| Connection Responded | 连接响应 |
| Connection Terminated | 连接已终止 |
| Copy Problem Report | 复制问题报告 |
| Copy RStudio Version | 复制 RStudio 版本 |
| Copy Version | 复制版本 |
| Copy Version | 复制版本信息 |
| Could not connect to the R session on RStudio Server. {0} ({1}) | 无法连接到 RStudio Server 上的 R 会话。 {0}（{1}） |
| Could not copy problem report to clipboard. | 无法将问题报告复制到剪贴板。 |
| Could not find rsession executable. Try setting the "RSTUDIO_CPP_BUILD_OUTPUT" environment variable to the location where src/cpp was built. ( Working directory: {{workingDirectory}} ) | 找不到 rsession 可执行文件。请尝试将 RSTUDIO_CPP_BUILD_OUTPUT 环境变量设置为 src/cpp 的构建位置。 （工作目录：{{workingDirectory}}） |
| Could not locate an R installation on the system. | 无法在系统中找到 R 安装目录。 |
| Crash RStudio Desktop (DANGER) | 使 RStudio Desktop 崩溃（危险） |
| Danger! | 危险！ |
| Details | 详细信息 |
| Details: | 详细信息： |
| Details for warning {0} | 警告 {0} 的详细信息 |
| Dev Mode Config | 开发模式配置 |
| Dismiss warning {0} | 关闭警告 {0} |
| Don't Save | 不保存 |
| Downloading RStudio {0}… | 正在下载 RStudio {0}… |
| Do you want to close the remote session? | 是否关闭远程会话？ |
| Error | 错误 |
| Error Checking for Updates | 检查更新出错 |
| Error localizing document: | 本地化文档时出错： |
| Error Message | 错误消息 |
| Error parsing results: {0} | 解析结果时出错：{0} |
| Errors | 错误 |
| Error Starting R | 启动 R 时出错 |
| Exit status: {{status}} | 退出状态：{{status}} |
| Export | 导出 |
| Filtered result count | 筛选结果数量 |
| ) for | )，适用于 |
| for | 用于 |
| Force Quit Session… | 强制退出会话… |
| Forcibly terminate R session | 强制终止 R 会话 |
| from | 从 |
| Fully uninstall all versions of R from your machine, and reinstall the version you wish to use with RStudio. | 完整卸载计算机上的所有 R 版本，然后重新安装要与 RStudio 配合使用的版本。 |
| Further troubleshooting help can be found on our website: | 可在我们的网站上找到更多故障排除帮助： |
| Go Home | 返回首页 |
| GPU Setting Changed | GPU 设置已更改 |
| If posting this report online, use the Copy Problem Report button below to generate a textual version of this diagnostic. | 如果要在线发布此报告，请使用下方的“复制问题报告”按钮生成文本诊断信息。 |
| If you are using a firewall or antivirus software which guards access to local network ports, add an exclusion for the RStudio and rsession executables. | 如果防火墙或杀毒软件会限制本地网络端口，请为 RStudio 和 rsession 可执行文件添加排除项。 |
| If you've customized R session creation by creating an R profile (e.g. located at {{- rProfileFileExtension}}), consider temporarily removing it. | 如果您通过 R 配置文件（例如 {{- rProfileFileExtension}}）自定义了 R 会话的启动方式，可以尝试暂时移走该文件。 |
| Ignore Update | 忽略更新 |
| Import | 导入 |
| Info bars | 信息栏 |
| Initializing R | 正在初始化 R |
| Install and Restart | 安装并重启 |
| Investigate any errors above. | 检查上方的错误信息。 |
| {{ipcName}} callback NYI | {{ipcName}} 回调尚未实现 |
| is provided by Posit Software, PBC for testing purposes only and is not an officially supported release. | 由 Posit Software, PBC 提供，仅供测试，并非受官方支持的发行版。 |
| Keep Current Application | 保留当前应用 |
| Later | 稍后 |
| Launch error: {{- error}} | 启动错误：{{- error}} |
| Leave | 离开 |
| Leave page? | 要离开页面吗？ |
| Licensing Limit Reached | 已达到许可证限制 |
| Loading… | 正在加载… |
| Loading workspace | 正在加载工作区 |
| Login | 登录 |
| Login expired or signed out from another window. Select 'Login' for a new login tab. | 登录已过期，或已从另一个窗口退出。 选择“登录”以打开新的登录标签页。 |
| Login expired or signed out from another window. Select 'Login' for a new login tab. Return here to resume session. | 登录已过期，或已从另一个窗口退出。 选择“登录”以打开新的登录标签页，然后返回此处恢复会话。 |
| Looking for projects… | 正在查找项目… |
| Main | 主窗口 |
| Main toolbar hidden | 主工具栏隐藏 |
| Main toolbar visible | 主工具栏可见 |
| Make sure that R starts up correctly outside RStudio (using RGui, R.app, or R in a terminal). | 确认 R 可在 RStudio 外正常启动（使用 RGui、R.app 或终端中的 R）。 |
| Manage License | 管理许可证 |
| Manage License… | 管理许可证… |
| Memory Limit Exceeded. Save files and restart session. Session may be aborted if system runs low on memory. | 已超过内存限制。请保存文件并重启会话。 如果系统可用内存不足，会话可能会中止。 |
| Memory limit has been exceeded. The IDE session has been terminated. | 已超过内存限制，IDE 会话已终止。 |
| Module | 模块 |
| New File | 新建文件 |
| New RStudio Window | 新建 RStudio 窗口 |
| New Session | 新建会话 |
| New Session… | 新建会话… |
| Next Steps | 后续步骤 |
| not found. | 未找到。 |
| No Update Available | 无可用的更新 |
| OK | 确定 |
| Open a new R session | 打开新的 R 会话 |
| Open a New R Session | 打开新的 R 会话 |
| Open in new session | 在新会话中打开 |
| Open recent files | 打开最近使用的文件 |
| Open Source Component | 开源组件 |
| Open Source Components | 开源组件 |
| Other RStudio windows are still open. Close them, then choose Restart Now again to finish installing the update. | 其他 RStudio 窗口仍处于打开状态。请先关闭这些窗口，再次选择“立即重启”以完成更新安装。 |
| Other RStudio windows were still open when RStudio quit. Close them, then choose Help &gt; Check for Updates the next time RStudio starts to try again. | 退出 RStudio 时，其他 RStudio 窗口仍处于打开状态。请关闭这些窗口，下次启动 RStudio 后，选择“帮助”&gt;“检查 RStudio 更新”重试。 |
| Output | 输出 |
| Over session memory limit. | 超过会话内存限制。 |
| Please try the following: | 请尝试以下方法： |
| Please visit https&#58;//posit.co/download/rstudio-desktop/ to check if a new version is available. | 请访问 https&#58;//posit.co/download/rstudio-desktop/ 以检查是否有新版本。 |
| Posit Workbench Home | Posit Workbench 主页 |
| Posit Workbench Login Required | Posit Workbench 需要登录 |
| PRE-RELEASE BUILD | 预发布版本 |
| Problem report copied to clipboard. | 问题报告已复制到剪贴板。 |
| Process Output | 进程输出 |
| Project: (None) | 项目：（无） |
| Quit and Download… | 退出并下载… |
| Quit R Session | 退出 R 会话 |
| Quit RStudio | 退出 RStudio |
| Quit Session… | 退出会话… |
| Quit the current R session | 退出当前 R 会话 |
| Quit the Current R Session | 退出当前 R 会话 |
| Quit the current R session even if busy | 退出当前 R 会话即使繁忙 |
| Quit the Current R Session Even if Busy | 退出当前 R 会话（即使会话正忙） |
| Quitting R Session… | 正在退出 R 会话… |
| R can fail to start up for many reasons. The following may help you resolve the problem: | R 可能因多种原因无法启动。以下方法可能有助于解决问题： |
| R does not appear to be installed. Please install R before using RStudio. You can download R from the official R Project website. Would you like to go there now? | 系统中似乎没有安装 R。请先安装 R，再使用 RStudio。 可从 R Project 官方网站下载 R。 是否立即前往？ |
| Recent Log | 最近日志 |
| Recent Projects | 最近的项目 |
| Reconnect | 重新连接 |
| Reload | 重新加载 |
| Reloading… | 正在重新加载… |
| Reload UI | 重新加载界面 |
| Remind Later | 待会再提醒 |
| Remove startup customizations such as an {{- rProfileFileExtension}} file, if present. | 暂时移除启动自定义项，例如 {{- rProfileFileExtension}} 文件。 |
| R encountered a fatal error. | R 遇到致命错误。 |
| Restarting R… | 重新启动 R… |
| Restart Now | 立即重启 |
| Restoring R session… | 恢复 R 会话… |
| Restricted Mode: review project trust | 受限模式：检查项目的信任设置 |
| Restricted Mode: startup files were not executed for this project | 受限模式：未执行此项目的启动文件 |
| Retry | 重试 |
| Retrying in Safe Mode… | 正在以安全模式重试… |
| Return to RStudio Workbench Home | 返回 RStudio Workbench 主页 |
| R failed to start | R 启动失败 |
| R files (.R) currently open in another application, such as Xcode. You can change this later in Tools &gt; Global Options &gt; General &gt; Advanced. | R 文件（.R）目前由其他应用（如 Xcode）打开。您可以稍后在“工具”&gt;“全局选项”&gt;“常规”&gt;“高级”中更改此设置。 |
| R is not responding to your request to interrupt processing so to stop the current operation you may need to terminate R entirely. {0} Do you want to terminate R now? | R 未响应中断处理的请求。要停止当前操作，可能需要彻底终止 R。 {0} 是否立即终止 R？ |
| R is taking longer to start than usual. | R 的启动时间比平时更长。 |
| R Logo | R 标志 |
| R not found | 未找到 R |
| R Not Installed | 未安装 R |
| R produced no error output. | R 未输出错误信息。 |
| R reported: {{- output}} | R 返回了以下信息： {{- output}} |
| R session | R 会话 |
| R Session Aborted | R 会话中止 |
| R Session Disconnected | R 会话断开 |
| R Session Ended | R 会话结束 |
| R Session Error | R 会话错误 |
| RStudio {0} has been downloaded. RStudio will close while the update is installed and reopen when it is done. Restart RStudio now to finish installing it? | 已下载 RStudio {0}。安装更新时，RStudio 会关闭，安装完成后会重新打开。是否立即重启 RStudio 以完成安装？ |
| RStudio cannot write to required folders | RStudio 无法写入所需文件夹 |
| RStudio can't establish a connection to R. This usually indicates one of the following: | RStudio 无法与 R 建立连接。这通常表示存在以下情况之一： |
| RStudio could not check whether other RStudio windows are open, so the update was not installed. Close any other RStudio windows, then choose Restart Now again. | RStudio 无法确认是否还有其他窗口打开，因此未安装更新。请关闭其他所有 RStudio 窗口，再次选择“立即重启”。 |
| RStudio could not check whether other RStudio windows were open. Choose Help &gt; Check for Updates the next time RStudio starts to try again. | RStudio 无法确认是否还有其他 RStudio 窗口打开。请在下次启动 RStudio 后，选择“帮助”&gt;“检查 RStudio 更新”重试。 |
| RStudio could not download the update: | RStudio 无法下载更新： |
| RStudio could not read its desktop options file: {{configPath}} ({{reason}}) The file was moved to: {{backupPath}} Desktop options such as the zoom level, window size and fonts have been reset to their defaults. | RStudio 无法读取桌面版选项文件： {{configPath}} （{{reason}}） 该文件已移至： {{backupPath}} 缩放比例、窗口大小和字体等桌面版选项已恢复为默认值。 |
| RStudio desktop options were reset | 已重置 RStudio 桌面版选项 |
| RStudio Initialization Error | RStudio 初始化错误 |
| RStudio is already quitting or switching projects. Wait for that to finish, then try again. | RStudio 正在退出或切换项目。请等待操作完成后重试。 |
| RStudio is temporarily offline due to system maintenance. We apologize for the inconvenience, please try again in a few minutes. | 由于系统维护，RStudio 暂时离线。很抱歉给您带来不便，请几分钟后重试。 |
| RStudio is unable to communicate with R over a local network port, possibly because of firewall restrictions or anti-virus software. | RStudio 无法通过本地网络端口与 R 通信，可能受到防火墙或杀毒软件限制。 |
| RStudio may fail to start or may not work correctly until this is resolved. Please check that these folders have the expected ownership and permissions. | 在问题解决前，RStudio 可能无法启动或不能正常工作。请检查这些文件夹的所有者和权限。 |
| RStudio Pro License Status | RStudio Pro 许可证状态 |
| RStudio requires write access to the following folders, but writing to them failed: | RStudio 需要对以下文件夹拥有写入权限，但写入失败： |
| RStudio Server | RStudio 服务器 |
| RStudio Server Home | RStudio Server 主页 |
| RStudio Server Login Required | RStudio Server 需要登录 |
| RStudio Temporarily Offline | RStudio 暂时离线 |
| RStudio Version | RStudio 版本 |
| RStudio {{version}} is now available (you're using {{current}}) | RStudio {{version}} 现已可用（当前版本为 {{current}}） |
| RStudio {{version}} was not installed. | 未安装 RStudio {{version}}。 |
| RStudio will automatically check for updates the next time it starts. | RStudio 将会在下次启动时自动检查更新。 |
| Run RGui, R.app, or R in a terminal to ensure that R itself starts up correctly. | 运行 RGui、R.app 或终端中的 R，确认 R 本身可正常启动。 |
| R was found at {{- rPath}} but failed to start. | 已在 {{- rPath}} 找到 R，但启动失败。 |
| Safe Mode | 安全模式 |
| Save | 保存 |
| Saving workspace image | 正在保存工作区映像 |
| Screen reader not enabled | 未启用屏幕阅读器 |
| Select License… | 选择许可证… |
| Server | 服务器 |
| server quitSession responded false | 服务器的 quitSession 调用返回了 false |
| Session memory limit exceeded. Restart required. | 已超过会话内存限制，需要重启。 |
| Session Path | 会话路径 |
| Session suspension | 会话暂停 |
| Shared with Me | 与我共享 |
| Sign out | 退出登录 |
| Sign Out | 退出登录 |
| Sign out from RStudio | 退出 RStudio |
| Start New Session | 开始新会话 |
| Startup scripts were not executed. | 启动脚本未执行。 |
| Stay | 留在此页 |
| Stop Ignoring Updates | 停止忽略更新 |
| Suspend R Session | 挂起 R 会话 |
| Suspend R Session | 暂停 R 会话 |
| Switching to project | 正在切换到项目 |
| Tab key focus mode change | Tab 键焦点模式变化 |
| Task completion | 任务完成 |
| Task progress details | 任务进度详情 |
| Terminated by signal: {{signal}} | 进程因信号 {{signal}} 终止 |
| Terminate R | 终止 R |
| Terminate R… | 终止 R… |
| Terminate R Session | 终止 R 会话 |
| Terminate Running Jobs | 终止运行中的任务 |
| Terminating R… | 结束 R… |
| Terminating R will cause your R session to immediately abort. Active computations will be interrupted and unsaved source file changes and workspace objects will be discarded. | 终止 R 将立即中止当前 R 会话。正在进行的计算会被中断，未保存的源文件更改和工作区对象将被丢弃。 |
| The downloaded update is no longer available. Choose Help &gt; Check for Updates the next time RStudio starts to download it again. | 已下载的更新不再可用。请在下次启动 RStudio 后，选择“帮助”&gt;“检查 RStudio 更新”重新下载。 |
| The installer could not be started. Choose Help &gt; Check for Updates the next time RStudio starts to try again, or install the update from its installer. | 无法启动安装程序。请在下次启动 RStudio 后，选择“帮助”&gt;“检查 RStudio 更新”重试，或直接运行安装程序进行更新。 |
| The previous R session was abnormally terminated due to an unexpected crash. You may have lost workspace data as a result of this crash. RStudio may not have restored the previously active project as a precaution. You may switch back to it using the Projects menu. | 上一个 R 会话因意外崩溃而异常终止。 此次崩溃可能导致工作区数据丢失。 出于安全考虑，RStudio 可能没有恢复此前活动的项目。可通过“项目”菜单切换回该项目。 |
| The R session failed to start. | R 会话启动失败。 |
| The R session had a fatal error. | R 会话发生致命错误。 |
| The R session is currently busy. | R 会话当前正忙。 |
| The R session is initializing {{- mdash}} please wait a moment… | R 会话正在初始化 {{- mdash}} 请稍候… |
| The R session is taking an unusually long time to start, perhaps because of slow operations in startup scripts or slow network drive access. | R 会话启动时间异常，可能是启动脚本操作缓慢或网络驱动器访问缓慢造成的。 |
| The R session process exited with code {{- exitCode}}. | R 会话进程已退出，退出代码为 {{- exitCode}}。 |
| The session was terminated. | 会话已终止。 |
| The workspace was not restored | 未恢复工作区 |
| This | 这个 |
| This browser was disconnected from the R session because another browser connected (only one browser at a time may be connected to an RStudio session). You may reconnect using the button below. | 由于另一个浏览器建立了连接，此浏览器已与 R 会话断开（每次只能有一个浏览器连接到 RStudio 会话）。可使用下方按钮重新连接。 |
| This change will take effect after RStudio is restarted. Do you want to restart now? | 此更改将在 RStudio 重启后生效。是否立即重启？ |
| This page is asking you to confirm that you want to leave. Information you've entered, or state in a running application, may not be saved. | 此页面要求确认是否离开。已输入的信息或正在运行的应用状态可能不会保存。 |
| This R session was started in safe mode. | 此 R 会话以安全模式启动。 |
| This will cause RStudio to immediately crash. You may lose work. Trigger crash? | 这会使 RStudio 立即崩溃，并可能导致工作丢失。确定要触发崩溃吗？ |
| to | 改为 |
| Toolbar visibility change | 工具栏可见性变化 |
| Troubleshooting RStudio Startup | 排查 RStudio 启动问题 |
| Try again now | 立即重试 |
| Unable to find an active license. Please select a license file or restart RStudio to try again. | 无法找到活动许可证。 请选择许可文件或重新启动 RStudio 再次尝试。 |
| Unable to obtain a license. Please restart RStudio to try again. | 无法获得许可证。请重启 RStudio 后重试。 |
| Unhandled Exception | 未处理的异常 |
| Unimplemented | 尚未实现 |
| (Unknown) | (不详) |
| Unknown mode | 未知模式 |
| Unregistered live announcement: | 未注册的实时播报： |
| Update Available | 更新可用 |
| Update Credentials | 更新凭据 |
| Update No Longer Ignored | 不再忽略此更新 |
| Update Not Downloaded | 未能下载更新 |
| Update Ready to Install | 更新已就绪 |
| Update RStudio | 更新 RStudio |
| User-specified… | 用户指定… |
| Use RStudio | 使用 RStudio |
| Use RStudio to open R files? | 要使用 RStudio 打开 R 文件吗？ |
| (Use System Default) | (使用系统默认) |
| Version Copied | 版本已复制 |
| Version information copied to clipboard. | 版本信息已复制到剪贴板。 |
| View Open Source Components | 查看开源组件 |
| Waiting for session to start… | 正在等待会话启动… |
| Warning | 警告 |
| Warning {0} | 警告 {0} |
| Warning bar | 警告栏 |
| Warning bars | 警告栏 |
| Warning details | 警告详情 |
| Workspace image (.RData) | 工作区映像 (.RData) |
| Workspace Panes | 工作区窗格 |
| You may continue waiting here or monitor from | 您可以在此处继续等待，或从以下位置监控 |
| Your browser does not allow access to your | 您的浏览器不允许访问您 |
| You're using the newest version of RStudio. | 您正在使用最新版本的 RStudio。 |

[返回目录](#按功能查词)

### 选择和切换 R 版本

| 英文 | 简体中文 |
| --- | --- |
| {0} - in use | {0}（使用中） |
| {0} is not the R executable of an R installation. | {0} 不是有效的 R 可执行文件。 |
| {0} - runs emulated | {0}（模拟运行） |
| An error occurred while attempting to load the selected version of R. Please select a different R installation. | 加载所选 R 版本时出错。请选择其他 R 安装目录。 |
| Auto-detect (recommended) | 自动检测（推荐） |
| Browse… | 浏览… |
| Choose | 选择 |
| Choose a specific version of R: | 选择指定的 R 版本： |
| Choose R Executable | 选择 R 可执行文件 |
| Choose R Installation | 选择 R 安装目录 |
| Choose R Version | 选择 R 版本 |
| Chosen R Not Available | 所选 R 版本不可用 |
| Default: {0} | 默认版本：{0} |
| Default Version of R | 默认 R 版本 |
| Default version of R: | 默认 R 版本： |
| Desktop | 桌面 |
| Error Loading R | 加载 R 时出错 |
| Finding installations of R… | 正在查找已安装的 R 版本… |
| Help on R versions | R 版本帮助 |
| Install and Switch to R {0} | 安装并切换到 R {0} |
| Installation of R {0} failed. | R {0} 安装失败。 |
| Installation of R {0} failed: {1} | R {0} 安装失败：{1} |
| Install in: | 安装位置： |
| Installing R {0}; progress is shown in the Background Jobs pane. | 正在安装 R {0}，可在“后台任务”窗格中查看进度。 |
| Install R {0} | 安装 R {0} |
| Keep Chosen R | 保留所选版本 |
| No R executable was found at {{- rPath}}. | 在 {{- rPath}} 未找到 R 可执行文件。 |
| {{path}} could not be run: {{error}} | 无法运行 {{path}}：{{error}} |
| {{path}} does not exist | {{path}} 不存在 |
| {{path}} has no shared R library ({{library}}), which RStudio needs to run R | {{path}} 缺少 R 共享库（{{library}}），RStudio 需要此库才能运行 R |
| {{path}} is set up to run the default version of R rather than itself | 根据当前配置，运行 {{path}} 时会启动默认 R 版本 |
| Please select the version of R to use. | 请选择要使用的 R 版本。 |
| Previous Version of R | 上次使用的 R 版本 |
| R ({0}) | R（{0}） |
| R {0} ({1}) | R {0}（{1}） |
| R {0} is not supported by this version of RStudio. | 此版本的 RStudio 不支持 R {0}。 |
| R {0} was installed. | 已安装 R {0}。 |
| R {0} was installed so that it runs this Mac's default version of R whenever it isn't the default itself. RStudio can update the installation so that R {0} runs as itself (as rig's 'make-orthogonal' command does). This changes the installation for all users of this Mac, and macOS may ask for an administrator password. Update R {0} and switch to it? | 根据当前安装配置，如果 R {0} 不是这台 Mac 的默认 R 版本，启动它时实际运行的是默认版本。 RStudio 可以更新此配置，让 R {0} 独立运行，效果与 rig 的“make-orthogonal”命令相同。这会影响这台 Mac 上的所有用户，macOS 可能会要求输入管理员密码。 是否更新 R {0} 的安装配置并切换到该版本？ |
| R {0} will be installed in its own subfolder at this location, for your user account. After installation, RStudio will restart with this version of R. | R {0} 将安装在此位置下的独立子文件夹中，仅供当前用户使用。安装完成后，RStudio 将使用此版本的 R 重新启动。 |
| R at {{path}} has not been checked for this restart. | 尚未为本次重启检查 {{path}} 处的 R。 |
| {{reason}} RStudio is now using {{rPath}}. Keep the chosen version of R to try it again the next time RStudio starts, or use the default version of R from now on. | {{reason}} RStudio 当前使用 {{rPath}}。您可以保留所选版本，在下次启动 RStudio 时重试，也可以从现在起使用默认 R 版本。 |
| Rendering Engine: | 渲染引擎： |
| Rendering Engine Changed | 渲染引擎已更改 |
| Restart R Session | 重启 R 会话 |
| Restart the R session with another installed version of R | 使用已安装的其他 R 版本重启 R 会话 |
| Restart with Default R | 使用默认 R 版本重启 |
| Restart with Previous R | 使用之前的 R 版本重启 |
| R Executable | R 可执行文件 |
| R failed to start after RStudio switched to another version of R. You can go back to the version of R used before: | RStudio 切换到其他 R 版本后，R 启动失败。您可以切换回之前使用的 R 版本： |
| R failed to start with the version of R chosen in RStudio. You can restart with the default version of R, which RStudio then uses from now on. | 在 RStudio 中选择的 R 版本未能启动。您可以使用默认 R 版本重启，今后 RStudio 将一直使用默认版本。 |
| RStudio found no other version of R to restart with: the default version of R is the one that failed to start, or none could be found. | RStudio 找不到可用于重启的其他 R 版本。默认 R 版本就是启动失败的版本，或未找到默认版本。 |
| RStudio is already quitting or switching projects | RStudio 正在退出或切换项目 |
| RStudio requires an existing installation of R. | RStudio 需要已安装的 R。 |
| RStudio wants to update R {{version}} so it can run alongside other versions of R. | RStudio 需要更新 R {{version}} 的安装配置，以便它与其他 R 版本并存。 |
| RStudio will use {0} from now on. Restart the R session now to use it? | RStudio 今后将使用 {0}。 是否立即重启 R 会话以使用该版本？ |
| R version | R 版本 |
| Software | 软件 |
| Starting installation… | 正在准备安装… |
| Switch | 切换 |
| Switching to R {0}… | 正在切换到 R {0}… |
| Switch R Version | 切换 R 版本 |
| Switch R Version… | 切换 R 版本… |
| Switch to R {0} | 切换到 R {0} |
| The rendering engine has been changed. Please restart RStudio for these changes to take effect. | 渲染引擎已更改。 请重启 RStudio 以使更改生效。 |
| The R version to use by default. | 默认使用的 R 版本。 |
| the update of R was cancelled | 已取消更新 R |
| The version of R chosen in RStudio could not be used, so RStudio started with the default version of R instead. | 无法使用在 RStudio 中选择的 R 版本，RStudio 已改用默认 R 版本启动。 |
| This error was very likely caused by R attempting to load packages from a different incompatible version of R on your system. Please remove other versions of R and/or remove environment variables that reference libraries from other versions of R before proceeding. | 此错误很可能是 R 尝试加载由其他不兼容 R 版本安装的程序包造成的。继续前，请移除其他 R 版本，或清除引用其他版本程序包库的环境变量。 |
| Unable to switch to R {0}: {1} | 无法切换到 R {0}：{1} |
| unable to update {{path}}: {{error}} | 无法更新 {{path}}：{{error}} |
| Update R Installation | 更新 R 安装配置 |
| Use Default R | 使用默认 R 版本 |
| Use searchable R version selector | 使用可搜索的 R 版本选择器 |
| Use your machine's default 32-bit version of R | 使用本机默认的 32 位 R |
| Use your machine's default 64-bit version of R | 使用本机默认的 64 位 R |
| Version of R for RStudio to use: | RStudio 要使用的 R 版本： |
| Warn when a project requests a different version of R | 项目要求使用其他 R 版本时发出警告 |
| Whether the R version selector groups R installations by version and offers a type-down search, instead of a single flat menu. Applies to RStudio Pro and RStudio Workbench sessions that show the R version selector; ignored elsewhere. | 是否在 R 版本选择器中按版本对已安装的 R 分组，并支持输入时搜索。关闭时使用单层菜单。此设置仅适用于显示 R 版本选择器的 RStudio Pro 和 RStudio Workbench 会话。 |
| Whether to warn, and offer to switch, when the version of R recorded in a project's renv lockfile or project file differs from the version of R in use. | 当项目的 renv 锁文件或项目文件中记录的 R 版本与当前版本不同时，是否发出警告并提供切换选项。 |
| You can also customize the rendering engine used by RStudio. | 还可以自定义 RStudio 使用的渲染引擎。 |

[返回目录](#按功能查词)

### 菜单和窗格

| 英文 | 简体中文 |
| --- | --- |
| {0} minimized | {0} 最小化 |
| About RStudio | 关于 RStudio |
| About RStudio… | 关于 RStudio… |
| Accessibility | 辅助功能 |
| Accessibility Help… | 辅助功能帮助… |
| Accessibility Options… | 辅助功能选项… |
| Actual Size | 实际大小 |
| Add Source Column | 添加源代码列 |
| Adjust Center Splitter | 调整中间分隔条 |
| Adjust Left Splitter | 调整左侧分隔条 |
| Adjust Right Splitter | 调整右侧分隔条 |
| Adjust Sidebar Splitter | 调整侧边栏分隔条 |
| Adjust Source Column Splitter | 调整源代码列分隔条 |
| Admin Notification | 管理员通知 |
| Appearance Options… | 外观选项… |
| Are you sure you want to {0} screen reader support? The application will reload to apply the change. | 确定要{0}屏幕阅读器支持吗？应用程序将重新加载以应用更改。 |
| Assistant Options… | Assistant 选项… |
| Background Jobs | 后台任务 |
| Build | 构建 |
| Cannot Add Column | 无法添加列 |
| Cheat Sheets | 速查表 |
| Choose Working Directory | 选择工作目录 |
| Close | 关闭 |
| Close All | 全部关闭 |
| Close All Others | 关闭其他所有标签页 |
| Close the second view of this document | 关闭此文档的第二个视图 |
| Code | 代码 |
| Code Options… | 代码选项… |
| Configure Panes… | 配置窗格… |
| Confirm Toggle Screen Reader Support | 确认切换屏幕阅读器支持 |
| Console on Left | 控制台显示在左侧 |
| Console on Left | 控制台置于左侧 |
| Console on Right | 控制台显示在右侧 |
| Console on Right | 控制台置于右侧 |
| Console Options… | 控制台选项… |
| Debug | 调试 |
| Description | 说明 |
| Diagnostics | 诊断 |
| Documents | 文档 |
| Don't Save | 不保存 |
| Do you trust this project? | 是否信任此项目？ |
| Edit | 编辑 |
| Environment | 环境 |
| Error | 错误 |
| Error attempting to read key '{0}' ({1}) | 尝试读取密钥“{0}”时出错（{1}） |
| File | 文件 |
| Files | 文件 |
| Files detected: | 检测到以下文件: |
| First Tab | 第一个标签页 |
| Focus | 焦点 |
| Focused Element: | 焦点所在的元素： |
| Focus Main Toolbar | 聚焦主工具栏 |
| Focus Next Pane | 聚焦下一个窗格 |
| Focus Other Editor Split | 聚焦另一拆分视图 |
| Focus Previous Pane | 聚焦上一个窗格 |
| Folding | 折叠 |
| Help | 帮助 |
| Hide Sidebar | 隐藏侧边栏 |
| Hide Toolbar | 隐藏工具栏 |
| History | 历史 |
| Import Dataset | 导入数据集 |
| Keep restricted | 保持限制 |
| Last Tab | 最后一个标签页 |
| Log | 日志 |
| Log focused element | 记录聚焦元素 |
| Main menu | 主菜单 |
| Main menu and toolbar | 主菜单和工具栏 |
| Manage License… | 管理许可证… |
| Maximize {0} | 最大化 {0} |
| Memory | 内存 |
| Memory Usage Report… | 内存使用报告… |
| Minimize {0} | 最小化 {0} |
| Move Focus to Console | 将焦点移到控制台 |
| Move Focus to Console | 将焦点移动到控制台 |
| Move Focus to Console Panel | 将焦点移到控制台窗格 |
| Move Focus to Help | 将焦点移到帮助 |
| Move Focus to Source | 将焦点移到源代码 |
| Move focus to the other view of this document | 将焦点移至此文档的另一个视图 |
| Move Sidebar Left/Right | 将侧边栏移到左侧/右侧 |
| Move Sidebar Location Left/Right | 左/右移动边栏位置 |
| Move Tab Left | 标签页左移 |
| Move Tab Left | 将标签页靠左 |
| Move Tab Right | 标签页右移 |
| Move Tab Right | 将标签页靠右 |
| Move Tab to First | 标签页移到最前 |
| Move Tab to First | 将标签页移动到第一个 |
| Move Tab to Last | 标签页移到最后 |
| Move Tab to Last | 将标签页移动到最后一个 |
| Name | 名称 |
| New File | 新建文件 |
| Next Tab | 下一个标签页 |
| No | 否 |
| No, I do not trust this project | 否，不信任此项目 |
| On Error | 出错时 |
| Open Each File in New Columns | 在新列中分别打开每个文件 |
| Open First Tab | 打开第一个标签页 |
| Open Last Tab | 打开最后一个标签页 |
| Open Next Tab | 打开下一个标签页 |
| Open Previous Tab | 打开上一个标签页 |
| Open Selected in Source Pane | 在源代码窗格中打开所选项 |
| Package | 程序包 |
| Packages | 程序包 |
| Packages Options… | 程序包选项… |
| Pane Layout… | 窗格布局… |
| Pane Layout Options… | 窗格布局选项… |
| Panes | 窗格 |
| Plots | 图形 |
| Previous Tab | 上一个标签页 |
| Project Option Unchanged | 项目选项未更改 |
| Python Options… | Python 选项… |
| Reading RSA public key… | 正在读取 RSA 公钥… |
| Recent Files | 最近的文件 |
| Recent Projects | 最近使用的项目 |
| Release Notes | 发行说明 |
| Remove Editor Split | 取消编辑器拆分 |
| Rename | 重命名 |
| Request Log | 请求日志 |
| Restore Default Pane and Tab Layout… | 恢复默认窗格和标签页布局… |
| Restore Default Pane and Tab Layout (no prompt) | 恢复默认窗格和标签页布局（不提示） |
| RSA Public Key | RSA 公钥 |
| Run Region | 运行区域 |
| Save Selected | 保存选中内容 |
| Screen Reader Support | 屏幕阅读器支持 |
| Secondary Window | 二级窗口 |
| Session | 会话 |
| Set Working Directory | 设置工作目录 |
| Show Accessibility Diagnostics | 显示辅助功能诊断 |
| Show All Panes | 显示所有窗格 |
| Show a second view of this document below the current one | 在当前视图下方显示此文档的第二个视图 |
| Show a second view of this document beside the current one | 在当前视图右侧显示此文档的第二个视图 |
| Show Background Jobs | 显示后台任务 |
| Show Background Jobs Pane | 显示后台任务窗格 |
| Show Build | 显示构建窗格 |
| Show Build Menu | 显示构建菜单 |
| Show Build Pane | 显示构建窗格 |
| Show Code Menu | 显示代码菜单 |
| Show Connections | 显示连接 |
| Show Connections Pane | 显示连接窗格 |
| Show Current Memory Usage | 显示当前内存用量 |
| Show Databricks | 显示 Databricks |
| Show Databricks Pane | 显示 Databricks 窗格 |
| Show Debug Menu | 显示调试菜单 |
| Show Deploy Content | 显示部署内容 |
| Show Deploy Content Pane | 显示部署内容窗格 |
| Show Diagnostics | 显示诊断 |
| Show diagnostics for all source files in the current project | 在当前项目中显示所有源文件的诊断 |
| Show Diagnostics for Current Document | 显示当前文档的诊断 |
| Show Diagnostics for Current Project | 显示当前项目的诊断 |
| Show diagnostics for the active document | 显示活动文档的诊断 |
| Show Diagnostics (Project) | 显示诊断（项目） |
| Show DOM Elements | 显示 DOM 元素 |
| Show Edit Menu | 显示编辑菜单 |
| Show Environment | 显示环境窗格 |
| Show Environment Pane | 显示环境窗格 |
| Show File Menu | 显示文件菜单 |
| Show Files | 显示文件窗格 |
| Show Files Pane | 显示文件窗格 |
| Show Find in Files | 显示“在文件中查找” |
| Show Find in Files | 显示文件查找 |
| Show Folder in New Window | 在新窗口中显示文件夹 |
| Show GPU Diagnostics | 显示 GPU 诊断 |
| Show Help Menu | 显示帮助菜单 |
| Show Help Pane | 显示帮助窗格 |
| Show/Hide Sidebar | 显示/隐藏侧边栏 |
| Show/Hide Sidebar | 显示或隐藏侧边栏 |
| Show History | 显示历史窗格 |
| Show History Pane | 显示历史窗格 |
| Show internal request log | 显示内部请求日志 |
| Show Log Files | 显示日志文件 |
| Show Manipulator | 显示操控器 |
| Show Manipulator for Current Plot | 显示当前图形的交互控件 |
| Show Markers | 显示标记 |
| Show Markers Pane | 显示标记窗格 |
| Show Other Panes | 显示其他窗格 |
| Show Packages | 显示程序包窗格 |
| Show Packages Pane | 显示程序包窗格 |
| Show Plots | 显示图形窗格 |
| Show Plots Menu | 显示图形菜单 |
| Show Plots Pane | 显示图形窗格 |
| Show Posit Assistant | 显示 Posit Assistant |
| Show Posit Assistant Pane | 显示 Posit Assistant 窗格 |
| Show Presentation | 显示演示 |
| Show Presentation Pane | 显示演示窗格 |
| Show Session Menu | 显示会话菜单 |
| Show Sidebar | 显示侧边栏 |
| Show Source Cpp | 显示 Source Cpp |
| Show Source Cpp Pane | 显示源 Cpp 窗格 |
| Show SQL Results | 显示 SQL 结果 |
| Show SQL Results Pane | 显示 SQL 结果 |
| Show the compilation log for this document | 显示此文档的编译日志 |
| Show the manipulator for this plot | 显示此图形的操控器 |
| Show Toolbar | 显示工具栏 |
| Show Tools Menu | 显示工具菜单 |
| Show Trust Dialog | 显示信任对话框 |
| Show Tutorial | 显示教程 |
| Show Tutorial Pane | 显示教程窗格 |
| Show Viewer | 显示查看器 |
| Show Viewer Pane | 显示查看器窗格 |
| Show View Menu | 显示视图菜单 |
| Show warning bar | 显示警告栏 |
| Show Workbench Jobs | 显示 Workbench 任务 |
| Show Workbench Jobs Pane | 显示 Workbench 任务窗格 |
| Sidebar | 侧边栏 |
| Source | 源代码 |
| Source Column {0} | 源代码列 {0} |
| Source File | 源文件 |
| Speak | 朗读 |
| Spelling Options… | 拼写选项… |
| Split Editor | 拆分编辑器 |
| Split Editor Down | 向下拆分编辑器 |
| Split Editor Right | 向右拆分编辑器 |
| Startup files (.Rprofile, .Renviron, .RData) will be loaded normally. | 将正常加载启动文件（.Rprofile、.Renviron、.RData）。 |
| Startup files will not be loaded. The session will continue in restricted mode. | 不会加载启动文件，会话将以受限模式继续运行。 |
| Startup files will remain suppressed for this session. | 本次会话仍不加载启动文件。 |
| Switch Focus between Source/Console | 在源代码与控制台之间切换焦点 |
| Switch to Tab… | 切换到标签页… |
| Sync PDF View to Editor | 将 PDF 视图同步到编辑器 |
| Sync PDF view to editor location (Ctrl+Click) | 同步 PDF 视图到编辑器位置( Ctrl+Click) |
| Tab Key Always Moves Focus | Tab 键始终移动焦点 |
| Terminal | 终端 |
| The following {0} files have unsaved changes: | 以下 {0} 个文件有未保存的更改： |
| The following file has unsaved changes: | 以下文件有未保存的更改： |
| The screen reader support setting could not be changed. | 屏幕阅读器支持设置无法更改。 |
| The session will restart and startup files will be loaded normally. | 会话将重新启动，并正常加载启动文件。 |
| The Sidebar has no tabs assigned to it. | 侧边栏没有分配任何标签页。 |
| This project contains files that may be automatically loaded and executed when the R session starts. These files were not loaded because this project has not yet been marked as trusted. | 此项目包含可能在 R 会话启动时自动加载并执行的文件。由于此项目尚未标记为可信，这些文件未被加载。 |
| This project is restricted | 此项目受到限制 |
| This project was previously marked as untrusted. Startup files are not being loaded or executed. | 此项目之前被标记为不可信，因此未加载或执行启动文件。 |
| Toggle Editor Split | 切换编辑器拆分 |
| Toggle Full Screen | 切换全屏 |
| Toggle Maximize Console Pane | 切换控制台窗格最大化 |
| Toggle Maximize Source Pane | 切换源代码窗格最大化 |
| Toggle Maximize Tab Group One | 切换最大化标签组 1 |
| Toggle Maximize Tab Group Two | 切换第二个标签页组最大化 |
| Toggle Memory Usage Display in Environment Pane | 切换环境窗格中的内存使用情况显示 |
| Toggle the second view of this document | 切换此文档的第二个视图 |
| Toggle Toolbar | 切换工具栏 |
| Toggle Visibility of Toolbar | 切换工具栏的可见度 |
| Toggle Zoom for Current Pane | 切换当前窗格的缩放 |
| Toolbar hidden, unable to focus. | 工具栏已隐藏，无法聚焦。 |
| Tools | 工具 |
| Trust this project | 信任此项目 |
| Version Control | 版本控制 |
| View | 视图 |
| Viewer | 查看器 |
| weaving Rnw files | 编织 Rnw 文件 |
| Workbench | 工作台 |
| Workbench Jobs | Workbench 任务 |
| Yes | 是 |
| Yes, I trust this project | 是，信任此项目 |
| You are {0} over your {1} file storage limit. Please remove files to continue working. | 您的文件存储量已超出 {1} 的限额 {0}。请删除部分文件后再继续工作。 |
| You are nearly over your {0} file storage limit. | 您的文件存储量即将超过 {0} 的限制。 |
| You can't add more than {0} columns. | 最多只能添加 {0} 列。 |
| You changed the global option for {0} to {1}, however the current project is still configured to use {2}. Do you want to edit the options for the current project as well? | 您已将 {0} 的全局选项改为 {1}，但当前项目仍配置为使用 {2}。 是否也要编辑当前项目的选项？ |
| Zoom Build | 缩放构建 |
| Zoom Build | 缩放构建窗格 |
| Zoom Connections | 缩放连接窗格 |
| Zoom Console | 缩放控制台 |
| Zoom Console Pane | 缩放控制台窗格 |
| Zoom Environment | 缩放环境 |
| Zoom Environment | 缩放环境窗格 |
| Zoom Files | 缩放文件 |
| Zoom Files | 缩放文件窗格 |
| Zoom Help | 缩放帮助 |
| Zoom Help | 缩放帮助窗格 |
| Zoom History | 缩放历史窗格 |
| Zoom History | 缩放历史记录 |
| Zoom In | 放大 |
| Zoom Left / Center Column | 缩放左侧/中间列 |
| Zoom Left / Center Column | 缩放左侧或中间列 |
| Zoom Out | 缩小 |
| Zoom Packages | 缩放程序包 |
| Zoom Packages | 缩放程序包窗格 |
| Zoom Plots | 缩放图形 |
| Zoom Posit Assistant | 缩放 Posit Assistant |
| Zoom Presentation | 缩放演示窗格 |
| Zoom Presentation | 缩放演示文稿 |
| Zoom Right Column | 缩放右侧列 |
| Zoom Sidebar | 缩放侧边栏 |
| Zoom Source | 缩放源代码窗格 |
| Zoom Tutorial | 缩放教程 |
| Zoom Tutorial | 缩放教程窗格 |
| Zoom VCS | 缩放 VCS |
| Zoom VCS | 缩放版本控制窗格 |
| Zoom Viewer | 缩放查看器 |

[返回目录](#按功能查词)

### 常用按钮和提示

| 英文 | 简体中文 |
| --- | --- |
| {0} completed | {0} 已完成 |
| {0} &#91;Deprecated&#93; | {0} &#91;已弃用&#93; |
| '{0}' does not exist. | '{0}' 不存在。 |
| {0} hour | {0} 小时 |
| {0} hours | {0} 小时 |
| {0} minute | {0} 分钟 |
| {0} minutes | {0} 分钟 |
| {0} must be a valid number. | {0} 必须是有效数字。 |
| {0} must be greater than or equal to {1}. | {0} 必须大于或等于 {1}。 |
| {0} must be less than or equal to {1}. | {0} 必须小于或等于 {1}。 |
| {0} second | {0} 秒 |
| {0} seconds | {0} 秒 |
| Add… | 添加… |
| Adding dictionary… | 正在添加词典… |
| Add Shift to zoom (maximize) pane. | 按住 Shift 可缩放（最大化）窗格。 |
| All | 全部 |
| All Files | 所有文件 |
| and | 和 |
| An SSH key already exists at {0}. Do you want to overwrite the existing key? | {0} 已存在 SSH 密钥。是否覆盖现有密钥？ |
| Apply | 应用 |
| Are you sure you want to remove the {0} custom dictionary? | 确定要移除自定义词典 {0} 吗？ |
| at | 位于 |
| Back | 后退 |
| Browse… | 浏览… |
| Busy | 忙碌 |
| Cancel | 取消 |
| Check | 检查 |
| Checking installed packages | 检查已安装的程序包 |
| Choose | 选择 |
| Choose Account Type | 选择账户类型 |
| Clear | 清除 |
| Clear text | 清除文本 |
| click to run | 单击以运行 |
| Close | 关闭 |
| Close {0} tab | 关闭“{0}”标签页 |
| Close document tab | 关闭文档标签页 |
| Close popup | 关闭弹出窗口 |
| Cloud | 云端 |
| Confirm: | 确认： |
| Confirm Change | 确认更改 |
| Confirm Overwrite | 确认覆盖 |
| Confirm Remove | 确认删除 |
| Conflicts with command: | 与此命令冲突: |
| Connect… | 连接… |
| Connect Account | 连接账户 |
| Connecting a publishing account | 正在连接发布账户 |
| Converting Theme | 转换主题 |
| Copy | 复制 |
| Copy Image | 复制图像 |
| Copy Image Address | 复制图像地址 |
| Copy to Clipboard | 复制到剪贴板 |
| Could not allocate a new session. | 无法分配新会话。 |
| Could Not Change Setting | 无法更改设置 |
| Create | 创建 |
| Create New | 创建新 |
| Create Session | 创建会话 |
| Creating SSH Key… | 正在创建 SSH 密钥… |
| Custom dictionaries: | 自定义词典: |
| Customized | 自定义 |
| Customizing Keyboard Shortcuts | 自定义键盘快捷键 |
| Cut | 剪切 |
| (Default) | (默认) |
| Default | 默认 |
| Dependency installation failed | 依赖项安装失败 |
| Disable | 禁用 |
| Disconnect | 断开连接 |
| Dismiss infobar | 关闭信息栏 |
| Documentation not found. | 未找到文档。 |
| Don't show for this file | 不再对此文件显示 |
| Download | 下载 |
| Downloading additional languages… | 正在下载额外的语言… |
| Downloading dictionaries… | 正在下载词典… |
| Download R… | 下载 R… |
| Enable | 启用 |
| Error | 错误 |
| Error: {0} | 错误 : {0} |
| Error Disconnecting Account | 断开账户出错 |
| Error Downloading Dictionaries | 下载词典时出错 |
| Error downloading image | 下载图像时出错 |
| Error Icon | 错误图标 |
| Error: Multiple Directories | 错误：多个目录 |
| Exclusive {0} | 独占显示 {0} |
| Failed to find &lt;input&gt; element in table | 在表格中找不到 &lt;input&gt; 元素 |
| File name | 文件名 |
| Filter… | 筛选… |
| Filter keyboard shortcuts | 筛选键盘快捷键 |
| Folder | 文件夹 |
| for secure sharing of applications, reports, plots, and APIs. | 用于安全共享应用、报告、图形和 API。 |
| &#91;From Click&#93; | &#91;从点击&#93; |
| Generic Content | 一般内容 |
| Help on custom spelling dictionaries | 自定义拼写词典帮助 |
| Help on spelling dictionaries | 拼写词典帮助 |
| Hide {0} | 隐藏 {0} |
| Ignore: | 忽略 : |
| Ignored files | 忽略的文件 |
| Image file | 图像文件 |
| IMPORTANT: All documents published to RPubs are publicly visible. | 重要：发布到 RPubs 的所有文档均公开可见。 |
| Info | 信息 |
| Information | 信息 |
| Information about Posit Connect | Posit Connect 相关信息 |
| Information Icon | 信息图标 |
| Inspect Element | 检查元素 |
| Install | 安装 |
| Install keyring package to enable saving secrets | 安装 keyring 程序包以保存密钥 |
| Install More Languages… | 安装更多语言… |
| Install Required Packages | 安装必需的程序包 |
| Install TinyTeX | 安装 TinyTeX |
| Invalid Command | 无效命令 |
| is required but {0} is available | 是必需的，但当前可用版本为 {0} |
| Issues | 问题 |
| Key Already Exists | 密钥已经存在 |
| Keyring | 密钥环 |
| Keyring is an R package that provides access to the operating systems credential store to allow you to remember, securely, passwords and secrets. | Keyring 是一个 R 程序包，可访问操作系统凭据存储区，以安全保存密码和机密信息。 |
| Line | 行 |
| Loading file contents | 正在加载文件内容 |
| Loading session… | 正在加载会话… |
| Log in | 登录 |
| Manual Refresh Only | 仅手动刷新 |
| Masked by RStudio command: | 被 RStudio 命令覆盖: |
| Name | 名称 |
| Next | 下一个 |
| No | 否 |
| No bindings available | 没有可用的快捷键绑定 |
| No file selected | 未选择文件 |
| No Files Selected | 未选择文件 |
| (none) | (无) |
| (None) | (无) |
| Non-Matching Passphrases | 密码短语不匹配 |
| No such file | 没有此文件 |
| Not a valid number. | 不是有效的数字。 |
| Not Yet Implemented | 尚未实现 |
| OK | 确定 |
| Open | 打开 |
| Operation completed | 操作已完成 |
| Output | 输出 |
| Package not found. | 未找到程序包。 |
| ; Page | ；页码 |
| Passphrase (optional): | 密码短语（可选）： |
| Password | 密码 |
| Paste | 粘贴 |
| Personal access token | 个人访问令牌 |
| Personal Access Token | 个人访问令牌 |
| Please select one or more files to export. | 请选择一个或多个要导出的文件。 |
| Popup Blocked | 弹出窗口已被阻止 |
| Posit Connect is a server product from Posit | Posit Connect 是 Posit 提供的服务器产品， |
| Preparing Keyring | 正在准备密钥环 |
| Press {0} to copy the key to the clipboard. | 按 {0} 将密钥复制到剪贴板。 |
| Prev | 上一个 |
| Public Folder | 公开文件夹 |
| Question | 问题 |
| Question Mark Icon | 问号图标 |
| Quit | 退出 |
| R Data Frame | R 数据框 |
| Reconnect… | 重新连接… |
| &#91;REDACTED&#93; | &#91;已隐去&#93; |
| Refresh Automatically | 自动刷新 |
| Reload | 重新加载 |
| Reload Now | 立即重新加载 |
| Remember with keyring | 使用 keyring 记住此密钥 |
| Remove | 移除 |
| Remove… | 移除… |
| Removing dictionary… | 正在移除词典… |
| requires updated versions of the following packages: {0}. Do you want to install these packages now? | 需要更新以下程序包：{0}。 是否立即安装这些程序包？ |
| Reset | 重置 |
| Reset… | 重置… |
| Restore {0} | 恢复 {0} |
| RPC Error | RPC 错误 |
| Save | 保存 |
| Save image as | 图像另存为 |
| Save image as… | 图像另存为… |
| Saving… | 正在保存… |
| Scope | 范围 |
| Select All | 全选 |
| Settings | 设置 |
| Shortcut | 快捷键 |
| Show: | 显示: |
| Source Marker Item Table | 源代码标记项表 |
| SSH key management | SSH 密钥管理 |
| SSL Certificates | SSL 证书 |
| Status code {0} returned by {1} when executing '{2}' | {1} 在执行“{2}”时返回了状态代码 {0} |
| Stop | 停止 |
| Syncing… | 同步中… |
| The download was cancelled. | 下载已取消。 |
| The download was interrupted. | 下载已中断。 |
| The passphrase and passphrase confirmation do not match | 密码短语与确认密码短语不一致 |
| This document is read only. | 此文档为只读。 |
| This document is read only. Generated from: | 此文档为只读，生成来源: |
| This feature has not yet been implemented. | 此功能尚未实现。 |
| This file already exists. Do you want to replace it? | 此文件已存在。是否替换？ |
| This is a warning! | 这是警告！ |
| Try Again | 再试一次 |
| Unable to continue (another publish is currently running) | 无法继续（另一个发布任务正在运行） |
| Unable to establish connection with {0} when executing '{1}' | 执行“{1}”时无法与 {0} 建立连接 |
| Unable to establish connection with session on {0}. Please try logging in again in a new tab, then return to resume your session. | 无法与 {0} 上的会话建立连接。请在新标签页中重新登录，然后返回以恢复会话。 |
| Unable to insert skeleton (the cursor is not currently inside an R function definition). | 无法插入骨架( 光标目前不在 R 函数定义内 )。 |
| Unexpected empty response from server | 服务器返回了意外的空响应 |
| Update Dictionaries… | 更新词典… |
| Update Existing | 更新现有 |
| Upload Error Occurred | 上传出错 |
| &#91;Use Default&#93; | &#91;使用默认&#93; |
| Username | 用户名 |
| Using keyring | 使用密钥环 |
| Using Keyring | 使用密钥环 |
| Version Control | 版本控制 |
| View File Tab | 查看文件标签页 |
| Vignette not found. | 未找到程序包文档。 |
| Warning | 警告 |
| Warning Icon | 警告图标 |
| We attempted to open an external browser window, but the action was prevented by your popup blocker. You can attempt to open the window again by pressing the "Try Again" button below. NOTE: To prevent seeing this message in the future, you should configure your browser to allow popup windows for {0}. | RStudio 尝试打开外部浏览器窗口，但被弹出窗口拦截器阻止。可点击下方的“重试”按钮再次尝试。若不想再看到此消息，请将浏览器配置为允许 {0} 打开弹出窗口。 |
| Working… | 正在处理… |
| Working on it… | 正在处理… |
| Would you like to install keyring? | 是否安装 keyring？ |
| Yes | 是 |
| You must enter a value. | 您必须输入一个值。 |
| You must restart RStudio for this change to take effect. | 您必须重新启动 RStudio 使这一变化生效。 |

[返回目录](#按功能查词)

### 全局选项

**A–F**

| 英文 | 简体中文 |
| --- | --- |
| {0} (disabled) | {0}（已禁用） |
| {0} (enabled) | {0} (已启用) |
| Accessibility | 辅助功能 |
| Account records appear to exist, but cannot be viewed because a | 账户记录似乎存在，但因缺少程序包而无法查看： |
| Add… | 添加… |
| Add column | 添加列 |
| Add Column | 添加列 |
| Additional source column | 额外来源栏 |
| Add Secondary Repository | 添加二级仓库 |
| Adjust the editor scroll speed sensitivity. Higher is faster. | 调整编辑器滚动速度灵敏度，数值越高速度越快。 |
| Advanced | 高级 |
| Allow automatic completions in console | 允许在控制台中自动补全 |
| Allow drag and drop of text | 允许拖放文本 |
| Allow scroll past end of document | 允许滚动超过文档末尾 |
| Always | 始终 |
| Always enable Rnw concordance (required for synctex) | 始终启用 Rnw concordance（synctex 必需） |
| Always except for list | 始终询问，但列表中的进程除外 |
| Always save history (even when not saving .RData) | 始终保存历史记录（即使不保存 .RData） |
| Always save R scripts before sourcing | 运行脚本前始终保存 R 脚本 |
| Always use LF line-endings in Unix Makefiles | Unix Makefile 始终使用 LF 行尾 |
| Announcements | 通知 |
| ANSI escape codes: | ANSI 转义代码: |
| Antialiasing: | 抗锯齿: |
| Appearance | 外观 |
| Apply | 应用 |
| Are you sure you want to clear your preferences? All RStudio settings will be restored to their defaults, and your R session will be restarted. | 确定要清除首选项吗？所有 RStudio 设置将恢复为默认值，并重新启动 R 会话。 |
| Are you sure you want to disconnect the '{0}' account on '{1}'? This won't delete the account on the server. | 确定要断开“{1}”上的“{0}”账户吗？这不会删除服务器上的账户。 |
| Are you sure you want to remove the {0} repository? | 确定要删除 {0} 仓库吗？ |
| Are you sure you want to reset keyboard shortcuts to their default values? | 确定要将键盘快捷键重置为默认值吗？ |
| Are you sure you want to restore the default pane and tab layout? This will reset all pane and tab layouts to their default values. This action cannot be undone. | 确定要恢复默认的窗格和标签页布局吗？所有窗格和标签页布局都将重置为默认值，且无法撤销。 |
| Ask | 询问 |
| Ask before killing processes: | 终止进程前询问: |
| Assistive Tools | 辅助工具 |
| A theme file with the same name, '{0}', already exists. Adding the theme will cause the existing file to be overwritten. Would you like to add the theme anyway? | 名为“{0}”的主题文件已经存在。添加主题将覆盖现有文件。仍要添加该主题吗？ |
| Audible bell | 声音提示 |
| A unique identifier representing the user and machine. | 代表用户和机器的独特标识符。 |
| Auto-detect code indentation | 自动检测代码缩进 |
| Auto-detect (recommended) | 自动检测（推荐） |
| Auto-indent code after paste | 粘贴后自动缩进代码 |
| Automatically activate project-local Python environments | 自动激活项目本地 Python 环境 |
| Automatically expand tracebacks in error inspector | 在错误检查器中自动展开回溯 |
| Automatically navigate editor to build errors | 自动在编辑器中定位构建错误 |
| Automatically notify me of updates to RStudio | 自动通知我 RStudio 更新 |
| Automatically save when editor loses focus | 编辑器失去焦点时自动保存 |
| Autosave | 自动保存 |
| Available repositories: | 可用仓库: |
| Backend: | 后端: |
| Basic | 基本 |
| Blinking cursor | 闪烁光标 |
| block | 块 |
| Bottom left panel | 左下窗格 |
| Bottom right panel | 右下窗格 |
| Browse… | 浏览… |
| Build | 构建 |
| Cancel | 取消 |
| Cannot Remove Active Theme | 无法删除活动主题 |
| C/C++ Development | C/C++ 开发 |
| Change… | 更改… |
| Check arguments to R function calls | 检查 R 函数调用参数 |
| Checking | 检查 |
| Check SSL certificates when publishing | 发布时检查 SSL 证书 |
| Check usage of '&lt;-' in function call | 检查函数调用中“&lt;-”的使用 |
| Choose Directory | 选择目录 |
| Choose Primary Repository | 选择主仓库 |
| Choose the layout of the panels in RStudio by selecting from the controls in each panel. Add up to three additional Source Columns to the left side of the layout. When a column is removed, all saved files within the column are closed and any unsaved files are moved to the main Source Pane. | 通过各窗格中的控件选择 RStudio 窗格布局。最多可在布局左侧添加三个源代码列。移除列时，其中已保存的文件会关闭，未保存的文件会移到主源代码窗格。 |
| Citation features are available within R Markdown visual mode. | 引用功能可在 R Markdown 可视化模式中使用。 |
| Citations | 引用 |
| Clean auxiliary output after compile | 编译后清理辅助输出 |
| Cleanup output after successful R CMD check | R CMD check 成功后清理输出 |
| Clear | 清除 |
| Clear Preferences | 清除首选项 |
| Clear User Prefs | 清除用户首选项 |
| Clickable web links | 可点击的网页链接 |
| Close pane if shell exits cleanly | Shell 正常退出时关闭窗格 |
| Close the pane | 关闭窗格 |
| Closing | 关闭 |
| Code | 代码 |
| Code assistance has been disabled in this project. | 此项目已禁用代码助手。 |
| Code Formatting | 代码格式化 |
| column | 栏 |
| Columns and Panes Layout | 列和窗格布局 |
| Completion | 补全 |
| Completion Delay | 补全延迟 |
| Conda Environment | Conda 环境 |
| Conda Environments | Conda 环境 |
| Confirm Clear Preferences | 确认清除首选项 |
| Confirm Remove | 确认删除 |
| Confirm Remove Account | 确认删除账户 |
| Connect… | 连接… |
| Connecting a publishing account | 正在连接发布账户 |
| Connection | 连接 |
| Connections | 连接 |
| Connect with WebSockets | 使用 WebSocket 连接 |
| Console | 控制台 |
| Continue comment when inserting new line | 插入新行时延续注释 |
| Converting a tmTheme to an rstheme | 将 tmTheme 转换为 rstheme |
| Converting Theme | 转换主题 |
| CRAN Mirrors: | CRAN 镜像 : |
| CRAN repositories modified outside package preferences. | CRAN 仓库已在程序包首选项之外被修改。 |
| Ctrl+Enter executes: | Ctrl+Enter 执行: |
| Current | 当前目录 |
| Current directory | 当前目录 |
| Custom: | 自定义 : |
| Custom CA bundle path | 自定义 CA 证书包路径 |
| Customized | 自定义 |
| Custom shell binary: | 自定义 shell 二进制 : |
| Custom shell command-line options: | 自定义 shell 命令行选项 : |
| dark | 深色 |
| Debugging | 调试 |
| (Default) | (默认) |
| Default Application for R Files | R 文件的默认打开应用 |
| Default text encoding: | 默认文本编码: |
| Default working directory (when not in a project): | 默认工作目录（未打开项目时）: |
| Desktop OpenGL | 桌面 OpenGL |
| Detect Missing Packages in This File | 检测此文件缺少的程序包 |
| Developing Packages | 开发程序包 |
| Development | 开发 |
| Diagnostics | 诊断 |
| Dictionaries | 词典 |
| Different color for error or message output (requires restart) | 为错误或消息输出使用不同颜色（需要重启） |
| Directory containing Zotero data files | 包含 Zotero 数据文件的目录 |
| disable | 禁用 |
| Disable | 禁用 |
| Discard pending console input on error | 发生错误时丢弃待处理的控制台输入 |
| Disconnect | 断开连接 |
| Disconnect Account | 断开账户 |
| Display | 显示 |
| Display render command in R Markdown tab | 在 R Markdown 标签页中显示渲染命令 |
| document | 文档 |
| Document | 文档 |
| Document Outline | 文档大纲 |
| Don't ask before killing: | 终止以下进程前不询问: |
| Don't close the pane | 不关闭窗格 |
| Double-click to select words | 双击选择单词 |
| Down | 下移 |
| Duplicate Theme In Another Location | 其他位置存在重名主题 |
| Duplicate Theme In Same Location | 同一位置存在重名主题 |
| Edit | 编辑 |
| Editing | 编辑 |
| Editor font: | 编辑器字体: |
| Editor font (loading…): | 编辑器字体（正在加载…）: |
| Editor font size: | 编辑器字体大小: |
| Editor scroll speed sensitivity: | 编辑器滚动速度灵敏度: |
| Editor theme: | 编辑器主题: |
| Editor Theme Preview | 编辑器主题预览 |
| Edit Project Options… | 编辑项目选项… |
| Edit Snippets… | 编辑代码片段… |
| Edit User Dictionary | 编辑用户词典 |
| Edit User Dictionary… | 编辑用户词典… |
| Edit User Prefs File | 编辑用户首选项文件 |
| empty | 空 |
| enable | 启用 |
| Enable | 启用 |
| Enable chunk background highlight | 启用代码块背景高亮 |
| Enable diagnostics within R function calls | 在 R 函数调用中启用诊断 |
| Enable / Disable Announcements | 启用或禁用通知 |
| Enable hyperlink highlighting in editor | 在编辑器中突出显示超链接 |
| Enable packages pane | 启用程序包窗格 |
| Enable Python integration | 启用 Python 集成 |
| Enable Quarto preview | 启用 Quarto 预览 |
| Enable shell escape commands | 启用 Shell 转义命令 |
| Enable version control interface for RStudio projects | 为 RStudio 项目启用版本控制界面 |
| Enable X11 clipboard monitoring | 启用 X11 剪贴板监视器 |
| English | 英语 |
| Ensure that source files end with newline | 确保源文件以换行符结尾 |
| Error | 错误 |
| Error Changing Setting | 更改设置出错 |
| Error Disconnecting Account | 断开账户出错 |
| Error finding Python interpreters: | 查找 Python 解释器时出错: |
| Evaluate chunks in directory: | 在以下目录中运行代码块: |
| Execute setup chunk automatically in notebooks | 在笔记本中自动执行 setup 代码块 |
| Execution | 执行 |
| Experimental Features | 实验性功能 |
| Failed to Add Theme | 添加主题失败 |
| Failed to Remove Theme | 删除主题失败 |
| Filename of SSH public key | SSH 公钥的文件名 |
| Files with these extensions still open in another application: {0} | 以下扩展名的文件仍由其他应用打开：{0} |
| Filter… | 筛选… |
| Finding interpreters… | 正在查找解释器… |
| Focus console after executing from source | 从源代码执行后聚焦控制台 |
| Fold sections hierarchically based on heading level | 按标题级别分层折叠章节 |
| Fold style: | 折叠样式: |
| Font options from the Appearance category | 来自外观类的字体选项 |
| Formatting | 格式化 |
| Formatting with Air | 使用 Air 格式化 |
| Format with an External Tool | 使用外部工具格式化 |
| Format with styler | 使用 styler 格式化 |
| French (Français) | 法语（Français） |

**G–P**

| 英文 | 简体中文 |
| --- | --- |
| General | 常规 |
| Geometric Precision | 几何精度 |
| Git executable: | Git 可执行文件: |
| Global Options… | 全局选项… |
| Graphics | 图形 |
| Graphics Device | 图形设备 |
| Gray | 灰色 |
| Hardware acceleration | 硬件加速 |
| Has SSH Key | 有 SSH 密钥 |
| Help font size: | 帮助字体大小: |
| Help on code snippets | 代码片段帮助 |
| Help on previewing PDF files | PDF 文件预览帮助 |
| Help on secure package downloads for R | R 程序包安全下载帮助 |
| Hide console automatically when executing notebook chunks | 执行笔记本代码块时自动隐藏控制台 |
| Hide menu bar until Alt-key pressed | 按下 Alt 键前隐藏菜单栏 |
| Hide object files in package src directory | 隐藏程序包 src 目录中的目标文件 |
| Highlight | 突出显示 |
| Highlight active document tab | 突出显示当前文档标签页 |
| Highlight focused panel | 突出显示获得焦点的窗格 |
| Highlight selected line | 突出显示当前行 |
| Highlight selected word | 突出显示所选单词 |
| History | 历史 |
| Home directory | 主目录 |
| Home Page | 主页 |
| How to create new connections to data sources. | 如何创建数据源的新连接。 |
| Idle period: | 空闲时间: |
| Ignore | 忽略 |
| Ignore ANSI codes (1.0 behavior) | 忽略 ANSI 代码（1.0 版行为） |
| Ignore project-specific appearance settings | 忽略项目专用的外观设置 |
| Ignore words in UPPERCASE | 忽略全大写单词 |
| Ignore words with numbers | 忽略含数字的单词 |
| In a popup | 弹出窗口 |
| Information about Posit Connect | Posit Connect 相关信息 |
| Initial directory: | 初始目录: |
| Inline | 行内 |
| Insert + instead of a pipe within ggplot2 chains | 在 ggplot2 链中插入 + 而非管道符 |
| Insert matching parens/quotes | 自动插入匹配的括号和引号 |
| Insert numbered sections and subsections | 插入带编号的章节和子章节 |
| Insert parentheses after function completions | 函数补全后插入括号 |
| Insert spaces around equals for argument completions | 参数补全时在等号两侧插入空格 |
| Install Missing Packages | 安装缺少的程序包 |
| Invalid Git Executable | 无效 Git 可执行文件 |
| Invalid Shell Executable | 无效的 Shell 可执行文件 |
| is already included | 已经包含 |
| Keybindings: | 键位绑定: |
| Keyboard idle time (ms): | 键盘空闲时间（毫秒）: |
| Keyboard Shortcuts | 键盘快捷键 |
| Key for making Zotero API calls | 用于调用 Zotero API 的密钥。 |
| Keyword and text-based completions are supported for several other languages including JavaScript, HTML, CSS, Python, and SQL. | 其他多种语言也支持关键字和文本补全，包括 JavaScript、HTML、CSS、Python 和 SQL。 |
| LaTeX Editing and Compilation | LaTeX 编辑和编译 |
| Learn more about markdown writer options | 详细了解 Markdown 写入选项 |
| Learn more about Quarto | 详细了解 Quarto |
| Learn more about using citations with visual editing mode | 详细了解在可视化编辑模式中使用引用 |
| light | 浅色 |
| Limit visible console output (requires restart) | 限制控制台可见输出（需要重启） |
| Line ending conversion: | 行尾转换: |
| Line height (%): | 行高（%）: |
| Loading… | 正在加载… |
| Local | 本地 |
| Local echo is more responsive but may get out of sync with some line-editing modes or custom shells. | 本地回显响应更快，但可能与某些行编辑模式或自定义 Shell 不同步。 |
| Local terminal echo | 本地终端回显 |
| Manage Column Display | 管理列显示 |
| Management | 管理 |
| Managing Packages | 管理程序包 |
| Maximum number of console output lines to read: | 读取控制台输出的最大行数: |
| Middle column splitter | 中间列分隔条 |
| Milliseconds after typing before speaking results: | 输入后等待朗读结果的毫秒数: |
| Miscellaneous | 其他 |
| Modern | 现代 |
| Modify Keyboard Shortcuts… | 修改键盘快捷键… |
| Most recently used settings for compiling a notebook from an R script. | 最近一次从 R 脚本编译 Notebook 时使用的设置。 |
| Most recently used settings for compiling a notebook using R Markdown. | 最近一次使用 R Markdown 编译 Notebook 时使用的设置。 |
| Multiple active sessions | 存在多个活动会话时 |
| My Library | 我的库 |
| Name: | 名称 : |
| Never | 从不 |
| New terminals open with: | 新终端打开方式: |
| No bindings available | 没有可用的快捷键绑定 |
| (No interpreter selected) | （未选择解释器） |
| (none) | (无) |
| (None) | (无) |
| none | 无 |
| None | 无 |
| (None available) | (无) |
| (None Detected) | （未检测到） |
| (No Preview) | (无预览) |
| NOTE: The Rnw weave and LaTeX compilation options are also set on a per-project (and optionally per-file) basis. Click the help icons above for more details. | 注意：Rnw 编织和 LaTeX 编译选项也可按项目（并可按文件）设置。单击上方帮助图标了解详情。 |
| (NOTE: This project has already been configured with its own Python interpreter. Use the Edit Project Options button to change the version of Python used in this project.) | （注意：此项目已配置专用的 Python 解释器。请使用“编辑项目选项”按钮更改此项目使用的 Python 版本。） |
| (Not Found) | (未发现) |
| Number of seconds to delay warning | 延迟警告的秒数 |
| OpenGL for Embedded Systems | 嵌入式系统的 OpenGL |
| Options | 选项 |
| OS Integration | 系统集成 |
| Other | 其他 |
| Other Languages | 其他语言 |
| Package Development | 程序包开发 |
| Package Management | 程序包管理 |
| Packages | 程序包 |
| Pane Layout | 窗格布局 |
| PDF Generation | PDF 生成 |
| PDF Preview | PDF 预览 |
| Platform Native | 平台原生格式 |
| Please select a CRAN Mirror. | 请选择一个 CRAN 镜像。 |
| Please select an account to disconnect. | 请选择要断开的账户。 |
| Please select or input a CRAN repository | 请选择或输入一个 CRAN 仓库 |
| Please use a complete file path. | 请使用完整的文件路径。 |
| Posix (LF) | POSIX (LF) |
| Preferences… | 首选项… |
| Preferences Cleared | 首选项已清除 |
| Presentations | 演示 |
| Preview PDF after compile using: | 编译后使用以下方式预览 PDF: |
| Primary CRAN repository: | 主要 CRAN 仓库: |
| Process Termination | 进程终止 |
| Project | 项目 |
| Project directory | 项目目录 |
| Prompt to install missing R packages discovered in R source files | 提示安装 R 源文件中发现的缺失程序包 |
| Provide R style diagnostics (e.g. whitespace) | 提供 R 代码风格诊断（例如空白） |
| Publishing | 发布 |
| Publishing Accounts | 发布账户 |
| Python Interpreter | Python 解释器 |
| Python interpreter: | Python 解释器: |
| Python Interpreters | Python 解释器 |

**Q–Z**

| 英文 | 简体中文 |
| --- | --- |
| {0}{1} words | {0}{1} 单词 |
| Quarto is the next generation of R Markdown. This version of RStudio includes a preview of Quarto which you can enable below. | Quarto 是下一代 R Markdown。此版本的 RStudio 包含 Quarto 预览功能，可在下方启用。 |
| Quarto Website Sync Editor | Quarto 网站同步编辑器 |
| R and C/C++ | R 和 C/C++ |
| R Diagnostics | R 诊断 |
| (Recommended) | (建议) |
| Reconnect… | 重新连接… |
| Reduce user interface animations | 减少用户界面动画 |
| Reformat command: | 重新格式化命令: |
| Relative line numbers | 相对行号 |
| Remove | 移除 |
| Remove… | 移除… |
| Remove ANSI codes | 删除 ANSI 代码 |
| Remove column | 移除列 |
| Remove Column | 移除列 |
| Remove duplicate entries in history | 删除历史记录中的重复条目 |
| Remove Theme | 删除主题 |
| Rendering engine: | 渲染引擎: |
| Repositories are being managed by a renv.lock file | 仓库由 renv.lock 文件管理 |
| Reset… | 重置… |
| Reset Keyboard Shortcuts | 重置键盘快捷键 |
| Resetting Keyboard Shortcuts… | 正在重置键盘快捷键… |
| Restart R | 重启 R |
| Restore Default Layout | 恢复默认布局 |
| Restore Default Pane and Tab Layout | 恢复默认窗格和标签布局 |
| Restore last cursor position when opening file | 打开文件时恢复上次光标位置 |
| Restore last used R version for projects | 恢复项目上次使用的 R 版本 |
| Restore most recently opened project at startup | 启动时恢复最近打开的项目 |
| Restore previously open source documents at startup | 启动时恢复之前打开的源代码文档 |
| Restore .RData into workspace at startup: | 启动时将 .RData 恢复到工作区: |
| Retrieving list of CRAN mirrors… | 正在获取 CRAN 镜像列表… |
| Retrieving list of secondary repositories… | 正在获取次要仓库列表… |
| Re-use idle sessions for project links | 为项目链接重复使用空闲会话 |
| R Notebooks | R Notebook |
| R Sessions | R 会话 |
| RStudio accessibility help | RStudio 辅助功能帮助 |
| RStudio is the default application for R files. | RStudio 已设为 R 文件的默认打开应用。 |
| RStudio theme: | RStudio 主题: |
| RStudio Viewer | RStudio 查看器 |
| Run Rprofile when resuming suspended session | 恢复暂停会话时运行 Rprofile |
| R version: | R 版本 |
| Save | 保存 |
| Save all files prior to building packages | 构建程序包前保存所有文件 |
| Save and restore environment variables | 保存和恢复环境变量 |
| Save workspace to .RData on exit: | 退出时将工作区保存到 .RData: |
| Saving | 保存 |
| Screen reader support (requires restart) | 屏幕阅读器支持（需要重启） |
| Secondary repositories: | 次要仓库: |
| section | 章节 |
| Sections and All Chunks | 章节和所有代码块 |
| Sections and Named Chunks | 章节和命名代码块 |
| Sections Only | 仅章节 |
| Select | 选择 |
| Select… | 选择… |
| Selected Libraries | 所选库 |
| Send automated crash reports to Posit | 自动向 Posit 发送崩溃报告 |
| sentence | 句子 |
| Serialization | 序列化 |
| Settings | 设置 |
| Show a notice in the Console when background file operations are reduced | 减少后台文件操作时在控制台显示提示 |
| Show ANSI colors | 显示 ANSI 颜色 |
| Show code completions: | 显示代码补全: |
| Show completions after characters entered: | 输入指定字符数后显示补全: |
| Show completions after keyboard idle (ms): | 键盘空闲后显示补全（毫秒）: |
| Show diagnostic information when publishing | 发布时显示诊断信息 |
| Show Diagnostics | 显示诊断 |
| Show diagnostics after keyboard is idle for a period of time | 键盘空闲一段时间后显示诊断 |
| Show diagnostics for C/C++ | 显示 C/C++ 诊断 |
| Show diagnostics for JavaScript, HTML, and CSS | 显示 JavaScript、HTML 和 CSS 诊断 |
| Show diagnostics for R | 显示 R 诊断 |
| Show diagnostics for YAML | 显示 YAML 诊断 |
| Show diagnostics whenever source files are saved | 每次保存源文件时显示诊断 |
| Show document outline by default | 默认显示文档大纲 |
| Show equation and image previews: | 公式和图像预览显示方式: |
| Show full path to project in window title | 在窗口标题中显示项目完整路径 |
| Show help tooltip after function completions | 函数补全后显示帮助提示 |
| Show help tooltip on cursor idle | 光标空闲时显示帮助提示 |
| Show indent guides | 显示缩进参考线 |
| Show in document outline: | 文档大纲中显示: |
| Show inline toolbar for R code chunks | 为 R 代码块显示行内工具栏 |
| Show .Last.value in environment listing | 在环境列表中显示 .Last.value |
| Show line numbers | 显示行号 |
| Show line numbers in code blocks | 在代码块中显示行号 |
| Show margin | 显示边距 |
| Show output inline for all R Markdown documents | 为所有 R Markdown 文档显示行内输出 |
| Show output preview in: | 输出预览显示在: |
| Show server home page: | 显示服务器主页 : |
| Show syntax highlighting in console input | 在控制台输入中显示语法高亮 |
| Show whitespace characters | 显示空白字符 |
| Sidebar column splitter | 侧边栏列分隔条 |
| Sidebar location | 侧边栏位置 |
| Sidebar on Left | 侧边栏在左侧 |
| Sidebar on Right | 侧边栏在右侧 |
| Sidebar Visible | 显示侧边栏 |
| Sign git commits | 为 Git 提交签名 |
| Simplified Chinese (简体中文) | 简体中文 |
| Sky | 天空 |
| Smooth scrolling | 平滑滚动 |
| Snippets | 代码片段 |
| Software | 软件 |
| Soft Wrap Long Lines | 长行自动换行 |
| Soft-wrap R Markdown files | R Markdown 文件自动换行 |
| Some settings may be overridden by project options. | 某些设置可能会被项目选项覆盖。 |
| Source column {0} splitter | 源代码列 {0} 分隔条 |
| spaced | 间距 |
| Spelling | 拼写检查 |
| Spelling Prefs | 拼写首选项 |
| SSH Public Key Filename | SSH 公钥文件名 |
| SSL Certificates | SSL 证书 |
| Strip trailing horizontal whitespace when saving | 保存时删除行尾水平空白 |
| Subpixel | 子像素 |
| Surround selection on text insertion: | 插入文本时包围所选内容: |
| SVN executable: | SVN 可执行文件: |
| Sync source editor to Quarto website preview navigation. | 使源代码编辑器与 Quarto 网站预览导航同步。 |
| Syntax | 语法 |
| System | 系统 |
| System Interpreter | 系统解释器 |
| System Viewer | 系统查看器 |
| Tab character width: | 制表符宽度： |
| Tab key always moves focus | Tab 键始终移动焦点 |
| Tab key always moves focus off | Tab 键始终移动焦点：关 |
| Tab key always moves focus on | Tab 键始终移动焦点：开 |
| Tab set | 标签组 |
| Tab width: | Tab 宽度: |
| Taking this action will delete the theme "{0}" and cannot be undone. Are you sure you wish to continue? | 此操作将删除主题“{0}”，且无法撤销。确定要继续吗？ |
| Terminal | 终端 |
| Terminal executable: | 终端可执行文件 : |
| Terminal occasionally runs a hidden command to capture state of environment variables. | 终端会偶尔运行隐藏命令，以捕获环境变量的状态。 |
| Text rendering: | 文本渲染: |
| The active Python interpreter has been changed by an R startup script. | 活跃 Python 解释器已被 R 启动脚本更改。 |
| The active theme "{0}" could not be found. It's possible it was removed outside the context of RStudio. Switching to the {1} default theme: ' | 找不到当前主题“{0}”。它可能已在 RStudio 之外被删除。正在切换到默认的{1}主题：' |
| The color theme to apply. | 要应用的颜色主题。 |
| The context for the user's spelling preferences | 用户拼写首选项的上下文 |
| The default (last) account used for publishing | 用于发布的默认账户（即最近使用的账户）。 |
| The default style for inserting citations. | 插入引用的默认样式。 |
| The default type for new bibliographies. | 新参考文献的默认类型。 |
| The directory path under which to place new projects by default. Shadows a uipref. | 默认用于存放新项目的目录路径。此状态值会覆盖对应的界面首选项。 |
| The editor theme is overridden by project settings. | 编辑器主题已被项目设置覆盖。 |
| '. The following error occurred: | '。发生了以下错误: |
| The given URL does not appear to be a valid CRAN repository. | 给定的 URL 似乎不是有效的 CRAN 仓库。 |
| The kind of handler to invoke when errors occur. | 发生错误时要调用的处理程序类型。 |
| Theme File Already Exists | 主题文件已经存在 |
| Theme Files (&#42;.tmTheme &#42;.rstheme) | 主题文件 (&#42;.tmTheme &#42;.rstheme) |
| The most recently used plot export options. | 最近使用的图导出选项。 |
| The most recently used viewer export options. | 最近使用的查看器导出选项。 |
| The number of columns a tab character occupies in R and C/C++ files, or 0 to use the tab width. When this differs from the tab width and spaces are not inserted for Tab, indentation in those files is written as tab characters followed by spaces. | 制表符在 R 和 C/C++ 文件中占用的列数。设为 0 时使用 Tab 键的缩进宽度。如果两种宽度不同，且按 Tab 键时不插入空格，这些文件将使用制表符加空格来缩进。 |
| The number of columns a tab character occupies in R and C/C++ files. When 0, a tab character is as wide as one level of indentation. When this differs from the number of spaces for Tab and spaces are not inserted for Tab, indentation in those files is written as tab characters followed by spaces. | 制表符在 R 和 C/C++ 文件中占用的列数。设为 0 时，制表符与一级缩进等宽。如果该值与 Tab 键对应的空格数不同，且按 Tab 键时不插入空格，这些文件将使用制表符加空格来缩进。 |
| The preferred width, in pixels, of the document outline pane. | 文档大纲窗格的首选宽度（像素）。 |
| The program '{0}' is unlikely to be a valid git executable. Please select a git executable called 'git.exe'. | 程序“{0}”似乎不是有效的 Git 可执行文件。 请选择名为“git.exe”的 Git 可执行文件。 |
| The program '{0}' is unlikely to be a valid shell executable. | 程序 '{0}' 不太可能是有效的 shell 可执行文件。 |
| There is an existing theme with the same name as the new theme, "{0}" in another location. The existing theme will be hidden but not removed. Removing the new theme later will un-hide the existing theme. Would you like to continue? | 其他位置已有同名主题“{0}”。现有主题将被隐藏但不会删除；以后删除新主题时，现有主题会重新显示。是否继续？ |
| There is an existing theme with the same name as the new theme in the current location. Would you like remove the existing theme, "{0}", and add the new theme? | 当前位置已有与新主题同名的主题。是否删除现有主题“{0}”并添加新主题？ |
| The repository | 仓库 |
| The selected Python interpreter appears to be invalid. | 所选 Python 解释器似乎无效。 |
| The tab key moves focus setting could not be updated. | 无法更新“Tab 键移动焦点”设置。 |
| The theme "{0}" cannot be removed because it is currently in use. To delete this theme, please change the active theme and retry. | 主题“{0}”当前正在使用，无法删除。要删除此主题，请先更改活动主题，然后重试。 |
| The Windows graphics device antialiases text only. Choose the Cairo or AGG backend to antialias lines and shapes. | Windows 图形设备仅对文本进行抗锯齿处理。如需平滑线条和形状的边缘，请选择 Cairo 或 AGG 后端。 |
| This action cannot be undone. | 此操作无法撤销。 |
| tight | 紧 |
| Toggle Detection of Missing Packages in This File | 切换此文件的缺失程序包检测 |
| Toggle GPU Driver Bug Workarounds | 切换 GPU 驱动程序问题解决方案 |
| Toggle GPU Exclusion List | 切换 GPU 排除列表 |
| Toggle Soft Wrap Mode | 切换自动换行模式 |
| Toggle the editor banner that warns when this file references R packages that are not installed | 启用或停用编辑器横幅；当此文件引用未安装的 R 程序包时，该横幅会发出警告 |
| Top left panel | 左上窗格 |
| Top right panel | 右上窗格 |
| Truncate lines to maximum length (characters): | 将行截断到最大长度（字符）: |
| Unable to add the theme ' | 无法添加主题 ' |
| Unable to remove the theme '{0}': {1} | 无法删除主题 '{0}': {1} |
| Unable to verify Zotero API key. You should verify that your API key is still valid, and if necessary create a new key. | 无法验证 Zotero API 密钥。 请确认 API 密钥仍然有效，并在必要时创建新密钥。 |
| &#91;Unknown&#93; | &#91;未知&#93; |
| Up | 上移 |
| URL: | URL : |
| Use a bold label and a blue overline to highlight the active document tab. | 使用粗体标签和顶部蓝线突出显示当前文档标签页。 |
| Use an external application to reformat code. | 使用外部应用程序重新格式化代码。 |
| Use Better BibTeX for citation keys and BibTeX export | 使用 Better BibTeX 生成引用键并导出 BibTeX |
| Use debug error handler only when my code contains errors | 仅当我的代码包含错误时使用调试错误处理程序 |
| (Use Default) | (使用默认) |
| Use devtools package functions if available | 可用时使用 devtools 程序包函数 |
| Use formatter: | 使用格式化工具: |
| Use Internet Explorer library/proxy for HTTP | 为 HTTP 使用 Internet Explorer 库/代理 |
| Use libraries: | 使用以下库: |
| Use native pipe operator, &#124;&gt; (requires R 4.1+) | 使用原生管道运算符 &#124;&gt;（需要 R 4.1+） |
| User dictionary: | 用户词典: |
| Use real time spell-checking | 使用实时拼写检查 |
| Use RStudio as the default application for R files | 将 RStudio 设为 R 文件的默认打开应用 |
| Use secure download method for HTTP | 为 HTTP 使用安全下载方式 |
| Use smooth scrolling | 使用平滑滚动 |
| Use tab for autocompletions | 使用 Tab 进行自动补全 |
| Use tab for multiline autocompletions | 使用 Tab 进行多行自动补全 |
| Use template for new C++ files: | 新建 C++ 文件使用模板: |
| Use the styler R package to reformat code. | 使用 styler R 程序包重新格式化代码。 |
| Use tinytex when compiling .tex files | 编译 .tex 文件时使用 tinytex |
| Using global setting: {0} | 使用全局设置：{0} |
| Using Python in RStudio | 在 RStudio 中使用 Python |
| Using R Notebooks | 使用 R Notebook |
| Using the AGG renderer | 使用 AGG 渲染器 |
| Using the RStudio terminal | 使用 RStudio 终端 |
| Using Zotero | 使用 Zotero |
| Validating CRAN repository… | 验证 CRAN 仓库… |
| Validating CRAN repository… | 正在验证 CRAN 仓库… |
| Verifying Key… | 正在校验密钥… |
| Verify Key… | 校验密钥… |
| Version Control | 版本控制 |
| Version Control {0} Version Control | 版本控制 {0} 版本控制 |
| Vertically align arguments in auto-indent | 自动缩进时垂直对齐参数 |
| View All Prefs | 查看所有首选项 |
| Viewer Pane | 查看器窗格 |
| View Rcheck directory after failed R CMD check | R CMD check 失败后查看 Rcheck 目录 |
| Virtual Environment | 虚拟环境 |
| Virtual Environments | 虚拟环境 |
| Visual | 可视化 |
| Warn about characters that look like ASCII but are not | 发现形似 ASCII 的非 ASCII 字符时发出警告 |
| Warn if a character looks like ASCII but is not (e.g. Cyrillic 'c') | 发现形似 ASCII 的非 ASCII 字符（如西里尔字母“с”）时发出警告 |
| Warn if variable is defined but not used | 变量已定义但未使用时警告 |
| Warn if variable used has no definition in scope | 使用的变量在作用域内没有定义时警告 |
| Warning: screen reader mode not enabled. Turn on using shortcut {0}. | 警告：屏幕阅读器模式未启用。请使用快捷键 {0} 启用。 |
| Warn when automatic session suspension is paused | 自动会话挂起暂停时发出警告 |
| Web | 网络 |
| WebSockets are generally more responsive; try turning off if terminal won't connect. | WebSocket 通常响应更快；如果终端无法连接，请尝试关闭此选项。 |
| When editor is idle: | 编辑器空闲时: |
| When enabled, hyperlinks in comments will be underlined and clickable. | 启用后，注释中的超链接会带下划线并可点击。 |
| When enabled, pressing Enter will continue comments on new lines. Press Shift + Enter to exit a comment. | 启用后，按 Enter 会在新行继续注释；按 Shift+Enter 可退出注释。 |
| When enabled, RStudio will automatically find and activate a Python environment located within the project root directory (if any). | 启用后，RStudio 会自动查找并激活项目根目录中的 Python 环境（如有）。 |
| When enabled, the active version of Python will be placed on the PATH for new terminal sessions. Only bash and zsh are supported. | 启用后，当前 Python 版本会加入新终端会话的 PATH。仅支持 bash 和 zsh。 |
| When enabled, the indentation for documents not part of an RStudio project will be automatically detected. | 启用后，将自动检测不属于 RStudio 项目的文档缩进。 |
| When shell exits: | Shell 退出时: |
| Whether or not the MinGW compiler with GCC 4.9 is used. | 是否使用带 GCC 4.9 的 MinGW 编译器。 |
| Whether the Insert Pipe Operator command should insert '+' instead of a pipe when the cursor is within a ggplot2 chain | 光标位于 ggplot2 链中时，“插入管道运算符”命令是否改为插入“+”。 |
| Whether the source editor animates scrolling, e.g. when moving the cursor or jumping to a line, instead of jumping instantly. | 在源代码编辑器中移动光标或跳转到指定行时，是否使用平滑滚动动画。 |
| Whether the user has an SSH key | 用户是否有 SSH 密钥 |
| Whether to clear hidden objects along with visible objects when clearing the workspace. Set automatically to remember last action. | 清空工作区时是否同时清除隐藏对象和可见对象。该值会自动保存上次操作。 |
| Whether to print a notice in the Console at startup when RStudio has reduced background file operations for the current project. | 如果 RStudio 已减少当前项目的后台文件操作，是否在启动时在控制台显示提示。 |
| Whether to show UI for publishing content. | 是否显示发布内容的 UI。 |
| Whether to show UI for publishing content to Posit Connect. | 是否显示将内容发布到 Posit Connect 的界面。 |
| Whether to use Better BibTeX when suggesting citation keys and writing citations to BibTeX bibliographies | 建议引用键并将引用写入 BibTeX 参考文献时，是否使用 Better BibTeX。 |
| Whether to warn about characters in R code that look like ASCII but are not, such as the Cyrillic letter 'c' or typographic quotes | 是否在 R 代码中发现形似 ASCII 的非 ASCII 字符时发出警告，例如西里尔字母“с”或弯引号。 |
| Whether we have automatically created an .Rprofile for this user. | 我们是否为该用户自动创建了 .Rprofile。 |
| Width of a tab character | 制表符宽度 |
| Window | 窗口 |
| Workspace | 工作区 |
| Wrap around when navigating to previous/next tab | 切换上一个或下一个标签页时循环 |
| You must restart RStudio for this change to take effect. | 必须重启 RStudio 才能使此更改生效。 |
| You must select at least one Zotero library | 您必须至少选择一个 Zotero 库 |
| Your preferences have been cleared, and your R session will now be restarted. A backup copy of your preferences can be found at: {0} | 您的首选项已清除，R 会话将重新启动。首选项备份位于： {0} |
| Zoom: | 缩放: |
| Zotero API Key | Zotero API 密钥 |
| Zotero API key successfully verified. | Zotero API 密钥已成功验证。 |
| Zotero connection type | Zotero 连接类型 |
| Zotero connection type (local or web) | Zotero 连接类型( 本地或网络) |
| Zotero Data Directory | Zotero 数据目录 |
| Zotero Data Directory: | Zotero 数据目录: |
| Zotero Library: | Zotero 库: |
| Zotero Web API Key: | Zotero Web API 密钥 : |

[返回目录](#按功能查词)

### 设置项说明

**A–F**

| 英文 | 简体中文 |
| --- | --- |
| A delay in milliseconds to wait before applying the zoom level after a mouse wheel event. | 滚动鼠标滚轮后，应用缩放级别前等待的毫秒数。 |
| A list of apps that should not be considered busy in the Terminal. | 终端中不应被视为繁忙的应用程序列表。 |
| All chunks | 所有代码块 |
| Allow source columns | 允许源列 |
| Always use --preclean when installing package | 安装程序包时始终使用 --preclean |
| Always use --preclean when installing package. | 安装程序包时始终使用 --preclean。 |
| An integer value, 1-200, to set the editor scroll multiplier. The higher the value, the faster the scrolling. | 用于设置编辑器滚动倍数的整数值（1–200）。值越大，滚动越快。 |
| ANSI escape codes in R console | R 控制台中的 ANSI 转义代码 |
| Auto-detect indentation in files | 文件自动检测缩进 |
| Auto-expand error tracebacks | 自动扩展错误追踪 |
| Auto hide menu bar | 自动隐藏菜单栏 |
| Auto-insert matching parentheses and brackets | 自动插入匹配的圆括号和方括号 |
| Automatically activate project Python environments | 自动激活项目 Python 环境 |
| Automatically refresh VCS status? | 是否自动刷新版本控制状态。 |
| Automatically run Setup chunk when needed | 需要时自动运行 setup 代码块 |
| Auto-refresh state from version control | 自动刷新版本控制状态 |
| Autosave mode on idle | 闲置时自动保存模式 |
| Backup unsaved changes | 备份未保存的更改 |
| C++ template | C++ 模板 |
| C++ template. | C++ 模板. |
| Change active editor tab with mouse wheel | 使用鼠标滚轮切换当前编辑器标签页 |
| Character | 字符 |
| Check arguments to R function calls | 检查 R 函数调用参数 |
| Check code for problems when saving | 保存时检查问题代码 |
| Check for new version at startup | 启动时检查新版本 |
| Check for unexpected assignments | 检查意外赋值 |
| Check SSL certificates when publishing | 发布时检查 SSL 证书 |
| Check values in the Environment pane for null external pointers | 在环境窗格中检查无效的外部指针值 |
| Clamp editor width to margin column | 将编辑器宽度限制到边距列 |
| Clang verbosity level (0 - 2) | Clang 详细程度（0–2） |
| Clean output after running Texi2Dvi | 运行 Texi2Dvi 后清理输出 |
| Clean up temporary files after R CMD CHECK | R CMD CHECK 之后清理临时文件 |
| Close Terminal pane after shell exit | shell 退出后关闭终端窗格 |
| Code formatter | 代码格式化工具 |
| Complete multi-line statements with Tab | 使用 Tab 完成多行语句 |
| Continue comments after adding new line | 添加新行后继续注释 |
| Control how text is rendered within the IDE surface. | 控制 IDE 界面中的文本渲染方式。 |
| Controls whether the Rename in Scope command acts only upon the current chunk, or upon all chunks in the document. Multiple executions of the command will toggle between the two selection types. | 控制“在作用域内重命名”命令仅作用于当前代码块，还是作用于文档中的所有代码块。多次执行该命令可在两种选择范围之间切换。 |
| Control the granularity of change highlighting in edit suggestion previews. Word-level highlighting marks whole changed words; character-level highlighting marks individual changed characters. | 控制编辑建议预览中更改内容的突出显示粒度。单词级会标记整个发生变化的单词；字符级会标记发生变化的单个字符。 |
| Create a Git repo in new projects | 在新项目中创建 Git 仓库 |
| Create an renv environment in new projects | 在新项目中创建 renv 环境 |
| Current chunk | 当前代码块 |
| Current line | 当前行 |
| Custom spelling dictionaries | 自定义拼写词典 |
| (Default) | (默认) |
| Default | 默认 |
| Default character encoding | 默认字符编码 |
| Default LaTeX program | 默认 LaTeX 程序 |
| Default list spacing in visual markdown editing mode | 可视化 Markdown 编辑模式的默认列表间距 |
| Default new project location | 新项目的默认位置 |
| Default open project location | 打开项目时的默认位置 |
| Default project user data directory | 默认项目用户数据目录 |
| Default spacing for lists created in the visual editor | 可视化编辑器所创建列表的默认间距 |
| Default Sweave engine | 默认 Sweave 引擎 |
| Default working directory for background jobs | 后台任务的默认工作目录 |
| Default working directory in background job dialog. | 后台任务对话框中的默认工作目录。 |
| Delete files to Trash/Recycle Bin | 将删除的文件移到废纸篓/回收站 |
| (Deprecated) When enabled, RStudio will detect R objects containing null external pointers when building the Environment pane, and avoid introspecting their contents further. This preference is no longer used. | （已弃用）启用后，RStudio 在构建环境窗格时会检测包含空外部指针的 R 对象，并避免继续检查其内容。此首选项已不再使用。 |
| Detect missing R packages in the editor | 在编辑器中检测缺少的 R 程序包 |
| Different color for error output in R console | R 控制台中错误输出的不同颜色 |
| Disabled aria-live announcements | 已禁用的 aria-live 通知 |
| Disable Electron accessibility support | 禁用 Electron 辅助功能支持 |
| Disable Electron accessibility support. | 禁用 Electron 辅助功能支持。 |
| Discard pending console input on error | 发生错误时丢弃待处理的控制台输入 |
| Display R Markdown documents in | R Markdown 文档显示位置 |
| Display the Source column in the Packages pane | 在程序包窗格中显示“来源”列 |
| Document author | 文档作者 |
| Document outline font size | 文档大纲字体大小 |
| Do nothing | 不执行任何操作 |
| Double click to select in the Console | 在控制台上双击选择 |
| Download R packages securely | 安全下载 R 程序包 |
| Editor font | 编辑器字体 |
| Editor font size (points) | 编辑器字体大小( 点) |
| Editor for code chunks in visual editing mode | 可视化编辑模式的代码块编辑器 |
| Editor line height | 编辑器行高 |
| Editor scroll speed sensitivity | 编辑器滚动速度敏感性 |
| Enable code snippets | 启用代码片段 |
| Enable data import | 启用数据导入 |
| Enable dragging text in code editor | 允许在代码编辑器中拖曳文本 |
| Enabled Terminal hooks? Required for Python terminal integration, which places the active version of Python on the PATH in new Terminal sessions. | 是否启用终端钩子。Python 终端集成需要此功能，它会将当前 Python 版本加入新终端会话的 PATH。 |
| Enable editor fonts on RStudio Server | 在 RStudio Server 上启用编辑器字体 |
| Enable preview of named and hexadecimal colors | 启用命名颜色和十六进制颜色预览 |
| Enable Python terminal hooks. When enabled, the RStudio-configured version of Python will be placed on the PATH. | 启用 Python 终端钩子。启用后，RStudio 配置的 Python 版本将加入 PATH。 |
| Enable Rnw concordance | 启用 Rnw concordance |
| Enable session protocol debug logging showing all session requests and events | 启用显示全部会话请求和事件的会话协议调试记录 |
| Enable soft-wrapping of console output | 启用控制台输出自动换行 |
| Enable support for screen readers | 启用屏幕阅读器支持 |
| Enable Terminal hooks | 启用终端钩子 |
| Enable terminal Python integration | 启用终端 Python 集成 |
| Enable the Julia console (experimental) | 启用 Julia 控制台（实验性） |
| Enable the Packages pane | 启用程序包窗格 |
| Enable version control if available | 启用可用版本控制 |
| Ensure files end with a newline when saving | 确保文件在保存时以新行结尾 |
| Environment variables which should be ignored when tracking changed to environment variables within a Terminal. Environment variables in this list will not be saved when a Terminal instance is saved and restored. | 跟踪终端中的环境变量变化时应忽略的环境变量。保存和恢复终端实例时，不会保存此列表中的环境变量。 |
| Errors and Warnings only | 仅错误和警告 |
| Errors only | 仅错误 |
| Errors, Warnings, and Messages | 错误、警告和消息 |
| Execute inline R code when previewing notebooks | 预览笔记本时执行行内 R 代码 |
| Extensions always shown in the Files Pane | 扩展名总是在文件窗格中显示 |
| External | 外部工具 |
| Files always shown in the Files Pane | 文件总是在文件窗格中显示 |
| Fixed-width font list for RStudio Server | RStudio Server 等宽字体列表 |
| Focus console after executing R code | 执行 R 代码后聚焦控制台 |
| Fold style in editor | 编辑器中的折叠样式 |
| Font size for visual editing mode | 可视化编辑模式的字体大小 |

**G–P**

| 英文 | 简体中文 |
| --- | --- |
| Global theme | 全局主题 |
| Gray lines | 灰色线条 |
| Handle errors only when user code present | 仅在用户代码出现时处理错误 |
| Help panel font size (points) | 帮助面板字体大小( 点) |
| Hide console when running R Markdown chunks | 运行 R Markdown 代码块时隐藏控制台 |
| Hide desktop menu bar until Alt key is pressed. | 隐藏桌面菜单栏，直到按下 Alt 键。 |
| Hide object files in the Files pane | 在文件窗格中隐藏对象文件 |
| Hierarchical section folding | 分级区域折叠 |
| Highlight changes in edit suggestions by: | 编辑建议中的更改突出显示方式: |
| Highlight code chunks in R Markdown files | 突出显示 R Markdown 文件中的代码块 |
| Highlight R function calls | 突出显示 R 函数调用 |
| Highlight selected line in editor | 在编辑器中突出显示选中的行 |
| Highlight selected word in editor | 在编辑器中突出显示选中的单词 |
| Highlight the selected line in RStudio's code editor. | 是否在 RStudio 代码编辑器中突出显示当前行。 |
| Highlight the selected word in RStudio's code editor. | 是否在 RStudio 代码编辑器中突出显示选中的单词。 |
| How long to wait before warning that automatic session suspension has been paused. Higher values for less frequent notices. | 自动会话挂起暂停后等待多长时间再发出警告。值越大，通知越不频繁。 |
| How many seconds to wait between automatic requeries of memory statistics (0 to disable) | 自动重新查询内存统计之间等待的秒数（设为 0 可禁用）。 |
| How to deal with changes to documents on idle. | 如何处理闲置文档的更改. |
| How to detect busy status in the Terminal. | 如何检测终端的繁忙状态。 |
| How to sort jobs in the Workbench Jobs tab in RStudio Pro and RStudio Workbench. | 在 RStudio Pro 和 RStudio Workbench 的 Workbench 后台任务标签页中如何排序任务。 |
| How to treat ANSI escape codes in the console. | 如何处理控制台中的 ANSI 转义代码。 |
| Idle period for document autosave (ms) | 文档自动保存的空闲期 |
| Ignore ANSI escapes | 忽略 ANSI 转义代码 |
| Ignored environment variables | 忽略环境变量 |
| Ignore project-specific appearance settings | 忽略项目专用的外观设置 |
| Ignore uppercase words in spell check | 在拼写检查中忽略大写单词 |
| Ignore whitespace in VCS diffs | 在 VCS diffs 中忽略空白 |
| Ignore words with numbers in spell check | 拼写检查时忽略含数字的单词 |
| Indentation guides | 缩进参考线 |
| Initial directory for new terminals. | 新终端初始目录。 |
| Initial working directory | 初始工作目录 |
| Initial working directory for new terminals | 新终端的初始工作目录 |
| Insert numbered LaTeX sections | 插入带编号的 LaTeX 章节 |
| Insert parentheses after functions | 在函数后插入括号 |
| Insert spaces around = in R code | 在 R 代码的等号两侧插入空格 |
| Insert spaces for Tab | 按 Tab 键时插入空格 |
| In source editor find panel, tab key moves focus directly from find text to replace text. | 在源代码编辑器的查找面板中，Tab 键是否从查找文本框直接将焦点移到替换文本框。 |
| Interval for requerying memory stats (seconds) | 重新查询内存统计的间隔（秒） |
| Jobs tab visibility | 后台任务标签页可见性 |
| Keybinding set for editor | 编辑器键位绑定方案 |
| Layout of panes in the RStudio workbench. | RStudio 工作台中的窗格布局。 |
| Line ending format | 行尾格式 |
| Lint document after load (ms) | 文档加载后的 Lint 延迟（毫秒） |
| List of aria-live announcements to disable. | 要禁用的 aria-live 通知列表。 |
| List of file extensions (beginning with ., not case sensitive) that are always shown in the Files Pane, regardless of whether hidden files are shown | 始终显示在“文件”窗格中的文件扩展名列表（以 . 开头，不区分大小写），无论是否显示隐藏文件。 |
| List of file names (case sensitive) that are always shown in the Files Pane, regardless of whether hidden files are shown | 始终显示在“文件”窗格中的文件名列表（区分大小写），无论是否显示隐藏文件。 |
| List of fixed-width fonts to check for browser support. | 要检查浏览器支持的固定宽字体列表。 |
| List of path components; file monitor will ignore paths containing one or more of these components. | 路径组件列表；文件监控器将忽略包含其中一个或多个组件的路径。 |
| List of path components ignored by file monitor | 文件监控器忽略的路径组件列表 |
| Load Vim keybindings from a vimrc file | 从 vimrc 文件加载 Vim 键位绑定 |
| Load workspace on start | 启动时加载工作区 |
| Make links in Terminal clickable | 使终端中的链接可点击 |
| Margin column | 边距列 |
| Max content width for visual markdown editor (px) | 可视化 Markdown 编辑器的最大内容宽度（像素） |
| Maximum characters per line in R console | R 控制台每行最大字符数 |
| Maximum content width for visual editing mode, in pixels | 可视化编辑模式的最大内容宽度（像素） |
| Maximum number of character in data viewer cells | 数据查看器单元格中最大字符数 |
| Maximum number of columns in data viewer | 数据查看器的最大列数 |
| Maximum number of console lines to announce | 屏幕阅读器朗读的最大控制台行数 |
| Maximum number of lines of console output announced after a command. | 执行命令后朗读的控制台输出最大行数。 |
| Mouse wheel zoom debounce delay (ms) | 鼠标滚轮缩放防抖延迟（毫秒） |
| Multi-line R statement | 多行 R 语句 |
| Multiple consecutive R lines | 连续多行 R 代码 |
| Navigate to build errors | 定位到构建错误 |
| Never | 从不 |
| (None) | (无) |
| None | 无 |
| Number of milliseconds to wait after last keystroke before updating live region. | 最后一次按键后等待多少毫秒再更新实时区域。 |
| Number of seconds for safe project startup | 项目安全启动判定时间（秒） |
| Number of seconds to delay warning | 延迟警告的秒数 |
| Number of spaces for Tab | Tab 对应的空格数 |
| Only use Air when an air.toml file is found | 只有在找到 air.toml 文件时才使用 Air |
| Open document outline by default | 默认打开文档大纲 |
| Path to custom CA bundle for publishing | 发布所用自定义 CA 证书包的路径 |
| Path to Git executable | Git 可执行文件路径 |
| Path to preferred R Markdown template | 首选 R Markdown 模板的路径 |
| Path to Subversion executable | Subversion 可执行文件路径 |
| PDF previewer | PDF 预览器 |
| Placement of footnotes within markdown output. | 脚注在 Markdown 输出中的位置 |
| Place visual markdown footnotes in | 可视化 Markdown 脚注位置 |
| Preferred emoji skintone | 首选的表情符号肤色。 |
| Preview LaTeX equations on idle | 光标空闲时预览 LaTeX 公式 |
| Project folder | 项目文件夹 |

**Q–Z**

| 英文 | 简体中文 |
| --- | --- |
| Quotes | 引号 |
| Quotes &amp; Brackets | 引号和括号 |
| Rainbow fills | 彩虹色填充 |
| Rainbow lines | 彩虹色线条 |
| Reduce background file operations on network and remote drives | 减少网络和远程驱动器上的后台文件操作 |
| Reduced animation/motion mode | 减少动画/动作模式 |
| Reduce use of animations in the user interface. | 减少动画在用户界面中的使用. |
| Reformat documents on save | 保存时重新格式化文档 |
| Re-indent code when pasting | 粘贴时重缩进代码 |
| Remember recently used items in Command Palette | 记住命令面板中最近使用的项目 |
| Remove ANSI escapes | 移除 ANSI 转义代码 |
| Remove duplicates from console history | 从控制台历史中删除重复 |
| Rename in scope operates on: | 作用域内重命名应用于: |
| Render ANSI escapes | 渲染 ANSI 转义代码 |
| Restore cursor position when reopening files | 重新打开文件时恢复光标位置 |
| Restore last opened documents on startup | 启动时恢复上次打开的文档 |
| Restore last project when starting RStudio | RStudio 启动时恢复上一个项目 |
| Restore project R version in RStudio Pro and RStudio Workbench | 在 RStudio Pro 和 RStudio Workbench 中恢复项目 R 版本 |
| R graphics antialiasing method | R 图形抗锯齿方法 |
| R graphics backend | R 图形后端 |
| R graphics backend. | R 图形后端。 |
| Root document for PDF compilation | 用于 PDF 编译的根文档 |
| Run diagnostics on R function calls | 对 R 函数调用运行诊断 |
| Run Plumber APIs in | Plumber API 运行位置 |
| Run R code diagnostics after (ms) | 在 (ms) 后运行 R 代码诊断 |
| Run R code diagnostics in the background | 在后台运行 R 代码诊断 |
| Run .Rprofile on resume | 恢复会话时运行 .Rprofile |
| Run Shiny applications in | Shiny 应用程序运行位置 |
| Run Shiny applications in the background | 在后台运行 Shiny 应用程序 |
| Save and reload R workspace on build | 构建时保存并重新加载 R 工作区 |
| Save and restore system environment in Terminal tab | 在终端标签中保存和恢复系统环境 |
| Save and write changes | 保存并写入更改 |
| Save documents when editor loses input focus | 编辑器丢失输入焦点时保存文档 |
| Save files before building | 在构建前保存文件 |
| Save R console history | 保存 R 控制台历史 |
| Save Retry Timeout | 保存重试超时 |
| Save R scripts before sourcing | 运行前保存 R 脚本 |
| Save workspace on quit | 退出时保存工作区 |
| Script folder | 脚本文件夹 |
| Scroll past end of file | 允许滚动超过文件末尾 |
| Seconds to wait before updating ARIA live region | 更新 ARIA 实时区域前的等待时间 |
| Session protocol debug logging | 会话协议调试日志 |
| Shell escape LaTeX documents | 为 LaTeX 文档启用 shell escape |
| Show chunk output inline in all documents | 在所有文档中行内显示代码块输出 |
| Show data preview in autocompletion help popup | 在自动补全帮助弹窗中显示数据预览 |
| Show data viewer filter UI by default | 默认显示数据查看器筛选界面 |
| Show data viewer summary panel by default | 默认显示数据查看器摘要面板 |
| Show diagnostic info when publishing | 发布时显示诊断信息 |
| Show diagnostics in C++ code | C++ 代码显示诊断 |
| Show diagnostics in other languages | 以其他语言显示诊断 |
| Show diagnostics in R code | 在 R 代码中显示诊断 |
| Show diagnostics in YAML code | 在 YAML 代码中显示诊断 |
| Show document outline in visual markdown editing mode | 在可视化 Markdown 编辑模式中显示文档大纲 |
| Show focus outline around focused panel | 围绕焦点面板显示焦点大纲 |
| Show full path to project in RStudio Desktop windows | 在 RStudio Desktop 窗口中显示项目完整路径 |
| Show function help tooltips on idle | 闲置时显示函数帮助工具提示 |
| Show function signature tooltips | 显示函数签名工具提示 |
| Show hidden files in Files pane | 在文件窗格中显示隐藏的文件 |
| Show in Document Outline | 在文档大纲中显示 |
| Show internal functions when debugging | 调试时显示内部函数 |
| Show invisible characters in editor | 在编辑器中显示隐形字符 |
| Show .Last.value in Environment pane | 在环境窗格中显示 .Last.value |
| Show line numbers in editor | 在编辑器中显示行号 |
| Show line numbers in RStudio's code editor. | 是否在 RStudio 代码编辑器中显示行号。 |
| Show line numbers in visual mode code blocks | 在可视化模式代码块中显示行号 |
| Show margin in editor | 在编辑器中显示边距 |
| Show margin in visual mode code blocks | 在可视化模式代码块中显示边距线 |
| Show memory usage in Environment Pane | 在环境窗格中显示内存使用情况 |
| Show relative, rather than absolute, line numbers in RStudio's code editor. | 是否在 RStudio 代码编辑器中使用相对行号。 |
| Show R Markdown render command | 显示 R Markdown 渲染命令 |
| Show style diagnostics for R code | 显示 R 代码的样式诊断 |
| Show the result of the last expression (.Last.value) in the Environment pane. | 在环境窗格中显示最后一个表达式的结果（.Last.value）。 |
| Show the Terminal tab | 显示终端标签页 |
| Show toolbar on R Markdown chunks | 在 R Markdown 代码块上显示工具栏 |
| Show top toolbar | 显示顶部工具栏 |
| Show user home page in RStudio Workbench | 在 RStudio Workbench 中显示用户主页 |
| Show which panel contains keyboard focus. | 显示哪个面板包含键盘焦点。 |
| Sign git commits | 为 Git 提交签名 |
| Soft-wrap at margin column | 在边距列处自动换行 |
| Soft-wrap R Markdown files | R Markdown 文件自动换行 |
| Soft-wrap source files | 源文件自动换行 |
| Sort file names naturally in Files pane | 在文件窗格中自然排序文件名 |
| Source with echo by default | 运行脚本时默认回显代码 |
| Spelling dictionary language | 拼写词典语言 |
| Start and End | 开始和结束 |
| Start Only | 仅开始 |
| Strip trailing whitespace when saving | 保存时删除行尾空白 |
| Style for indentation guides in the RStudio code editor. | RStudio 代码编辑器中缩进参考线的样式。 |
| Support accessibility aids such as screen readers. | 支持屏幕阅读器等无障碍辅助工具. |
| Surround selections with | 用以下符号包围所选内容 |
| Synchronize the Files pane with the current working directory | 与当前工作目录同步文件窗格 |
| Syntax highlighting in R console | R 控制台中的语法突出显示 |
| Tab key always moves focus | Tab 键始终移动焦点 |
| Tab key moves focus directly from find text to replace text in find panel | 在查找面板中，Tab 键从查找文本直接移到替换文本 |
| Tab key moves focus out of text editing controls instead of inserting tabs. | Tab 键将焦点移出文本编辑控件，而不是插入制表符。 |
| Terminal bell style | 终端铃声样式 |
| Terminal rendering engine: canvas is faster, dom may be needed for some browsers or graphics cards | 终端渲染引擎：canvas 更快；某些浏览器或显卡可能需要 DOM。 |
| Terminal tab rendering engine | 终端标签渲染引擎 |
| Text rendering | 文本渲染 |
| The column to wrap text at when writing markdown | 编写 Markdown 时的文本换行列 |
| The command-line options to pass to the custom shell command. | 传递到自定义 shell 命令的命令行选项。 |
| The CRAN mirror to use. | 要使用的 CRAN 镜像。 |
| The default character encoding to use when saving files. | 保存文件时使用的默认字符编码。 |
| The default directory to use in file dialogs when opening a project. | 打开项目时用于文件对话框的默认目录。 |
| The default editor font size, in points. | 默认编辑器字体大小（磅）。 |
| The default engine to use when processing Sweave documents. | 处理 Sweave 文档时使用的默认引擎。 |
| The default name to use as the document author when creating new documents. | 创建新文档时用作文档作者的默认名称。 |
| The default program to use when processing LaTeX documents. | 处理 LaTeX 文档时使用的默认程序。 |
| The default visual editing mode font size, in points | 可视化编辑模式的默认字体大小（磅） |
| The directory path under which to place new projects by default. | 默认用于存放新项目的目录路径。 |
| The editor line height, as a percentage of the font size. | 编辑器行高（以字体大小的百分比表示）。 |
| The encryption type to use for the SSH key file. | SSH 密钥文件使用的加密类型。 |
| The external command to be used when reformatting code. | 重新格式化代码时使用的外部命令。 |
| The folder in which RStudio should store project .Rproj.user data. | RStudio 用于存储项目 .Rproj.user 数据的文件夹。 |
| The font size to use for items in the document outline. | 文档大纲条目使用的字体大小。 |
| The formatter to use when reformatting code. | 重新格式化代码时使用的格式化工具。 |
| The fully qualified path to the custom shell command to use in the Terminal tab. | 终端标签页中使用的自定义 Shell 命令的完整路径。 |
| The help panel font size, in points. | 帮助窗格字体大小（磅）。 |
| The IDE's user-interface language. | IDE 的用户界面语言。 |
| The idle period, in milliseconds, after which documents should be auto-saved. | 文档自动保存前的空闲时间（毫秒）。 |
| The initial working directory for new R sessions. | 新 R 会话的初始工作目录。 |
| The keybindings to use in the RStudio code editor. | RStudio 代码编辑器使用的键位绑定方案。 |
| The language of the spelling dictionary to use for spell checking. | 拼写检查所用词典的语言。 |
| The line ending format to use when saving files. | 保存文件时使用的行尾格式。 |
| The list of custom dictionaries to use when spell checking. | 拼写检查时使用的自定义词典列表。 |
| The maximum amount of seconds of retry for save operations. | 保存操作的最大重试秒数。 |
| The maximum number of characters to display in a single line in the R console. | R 控制台单行显示的最大字符数。 |
| The maximum number of characters to show in a data viewer cell. | 在数据查看器单元格中显示的最大字符数。 |
| The maximum number of columns to show at once in the data viewer. | 在数据查看器中同时显示的最大列数。 |
| Theme | 主题 |
| The name of the color theme to apply to the text editor in RStudio. | 应用于 RStudio 文本编辑器的颜色主题名称。 |
| The name of the default Bioconductor mirror. | 默认 Bioconductor 镜像的名称。 |
| The name of the editor to use to provide code editing in visual mode | 可视化模式下用于编辑代码的编辑器名称 |
| The name of the fixed-width editor font to use with RStudio Server. | RStudio Server 使用的等宽编辑器字体名称。 |
| The number of columns of text after which the margin is shown. | 显示边距线前的文本列数。 |
| The number of milliseconds to delay before running code diagnostics in the background. | 在后台运行代码诊断前等待的毫秒数。 |
| The number of milliseconds to wait before linting a document after it is loaded. | 文档加载后等待多少毫秒再执行 Lint 检查。 |
| The number of seconds after which a project is deemed to have successfully started. | 经过多少秒后将项目视为已成功启动。 |
| The number of spaces to insert when pressing the Tab key. | 按 Tab 键时要插入的空格数。 |
| The path to the custom certificate authority (CA) bundle to use when publishing content. | 发布内容时使用的自定义证书颁发机构（CA）证书包路径。 |
| The path to the default Python interpreter. | 默认 Python 解释器的路径。 |
| The path to the Git executable to use. | 要使用的 Git 可执行文件路径。 |
| The path to the preferred R Markdown template. | 首选 R Markdown 模板的路径。 |
| The path to the SSH key file to use. | 要使用的 SSH 密钥文件的路径。 |
| The path to the Subversion executable to use. | 要使用的 Subversion 可执行文件的路径。 |
| The path to the terminal executable to use. | 要使用的终端可执行文件路径。 |
| The program to use to preview PDF files after generation. | 生成 PDF 后用于预览文件的程序。 |
| The Python type. | Python 类型。 |
| The Python version. | Python 版本。 |
| The root document to use when compiling PDF documents. | 编译 PDF 文档时使用的根文档。 |
| The style of folding to use. | 要使用的代码折叠样式。 |
| The terminal shell to use on POSIX operating systems (MacOS and Linux). | POSIX 操作系统（macOS 和 Linux）上要使用的终端 Shell。 |
| The terminal shell to use on Windows. | Windows 上要使用的终端 Shell。 |
| The theme to use for the main RStudio user interface. | RStudio 主用户界面使用的主题。 |
| The unit of R code to execute when the Execute command is invoked. | 当引用执行命令时要执行的 R 代码单位。 |
| The URL of the default Bioconductor mirror. | 默认 Bioconductor 镜像的 URL。 |
| The verbosity level to use with Clang (0 - 2) | Clang 使用的详细程度（0–2）。 |
| The visibility of the Jobs tab. | 后台任务标签页的可见性。 |
| The working directory to use when knitting R Markdown documents. | 编织 R Markdown 文档时使用的工作目录。 |
| Type of anti-aliasing to be used for generated R plots. | 生成 R 图形时使用的抗锯齿类型。 |
| Unit of R code execution | R代码执行单位 |
| Use a blinking cursor | 使用闪烁光标 |
| Use Air for code formatting | 使用 Air 格式化代码 |
| Use alternate library path when building package | 构建程序包时使用备用库路径 |
| Use code completion in the R console | 在 R 控制台中使用代码补全 |
| Use Ctrl+Mouse Wheel (Cmd+Mouse Wheel on macOS) to zoom the interface in and out. | 按住 Ctrl 并滚动鼠标滚轮（macOS 上为 Cmd+鼠标滚轮）缩放界面。 |
| Use current date when rendering document | 渲染文档时使用当前日期 |
| Use current date when rendering document | 渲染文档时使用当前日期。 |
| Use dark theme modal dialogs | 模态对话框使用深色主题 |
| Use durable writes when saving files | 保存文件时使用持久写入 |
| Use extended display for | 对以下内容使用扩展显示 |
| Use .gitignore for file monitoring | 使用 .gitignore 进行文件监控 |
| Use ISO-8601 date-time formatting | 使用 ISO-8601 日期时间格式化 |
| Use local echo in the Terminal | 在终端中使用本地回显 |
| Use native file and message dialog boxes | 使用系统原生文件和消息对话框 |
| Use newlines in Makefiles | Makefile 中使用新行 |
| Use overlay scrollbars in the data viewer | 在数据查看器中使用覆盖滚动条 |
| Use rainbow fenced divs | 使用彩虹色围栏 Div |
| Use rainbow parentheses | 使用彩虹色括号 |
| Use real-time spellchecking | 使用实时拼写检查 |
| Use relative line numbers in editor | 在编辑器中使用相对行号 |
| User Interface Language: | 用户界面语言: |
| Use Roxygen for documentation | 文档使用 Roxygen |
| User-provided name for the currently opened R project. | 用户为当前打开的 R 项目提供的名称。 |
| Use R's native pipe operator, &#124;&gt; | 使用 R 原生管道运算符 &#124;&gt; |
| Use strict transformers when formatting code | 格式化代码时使用严格转换器 |
| Use Tab to trigger autocompletion | 使用 Tab 启动自动补全 |
| Use the devtools R package if available | 可用时使用 devtools R 程序包 |
| Use tinytex to compile .tex files | 使用 tinytex 编译 .tex 文件 |
| Use tinytex to compile .tex files. | 使用 tinytex 编译 .tex 文件。 |
| Use UTC time zone | 使用 UTC 时区 |
| Use visual editing by default for new markdown documents | 新建 Markdown 文档默认使用可视化编辑 |
| Use websockets in the Terminal | 在终端中使用 Websockets |
| Vertically align function arguments | 垂直对齐函数参数 |
| View directory after R CMD CHECK | 在 R CMD CHECK 之后查看目录 |
| Warn when automatic session suspension is paused | 自动会话挂起暂停时发出警告 |
| Warn when R variable defined but not used | R 变量定义但未使用时警告 |
| Warn when R variable used but not defined | R 变量使用但未定义时警告 |
| When enabled, any pending console input will be discarded when an (uncaught) R error occurs. | 启用后，发生未捕获的 R 错误时，将丢弃所有待处理的控制台输入。 |
| When enabled, console output will be wrapped at the console width. | 启用后，控制台输出将按控制台宽度自动换行。 |
| When enabled, directories ignored by Git (.gitignore rules) and their contents will be excluded from project file monitoring and code indexing. | 启用后，Git 忽略的目录（按 .gitignore 规则）及其内容将从项目文件监控和代码索引中排除。 |
| When enabled, if the active project contains a Python virtual environment, then RStudio will automatically activate this environment on startup. | 启用后，如果当前项目包含 Python 虚拟环境，RStudio 将在启动时自动激活该环境。 |
| When enabled, R errors, warnings, and messages will receive an extended display with custom styles applied. | 启用后，将以应用了自定义样式的扩展形式显示 R 错误、警告和消息。 |
| When enabled, RStudio reduces background file monitoring, code indexing, and external-edit checks for projects detected to be on a network or remote filesystem. This improves responsiveness on slow drives, at the cost of less frequent automatic refreshing of file listings and version-control status. | 启用后，RStudio 会减少网络或远程文件系统上项目的后台文件监控、代码索引和外部编辑检查。这可提高慢速驱动器上的响应速度，但文件列表和版本控制状态的自动刷新频率会降低。 |
| When set, Air will only be used to format R documents located within a project or directory containing an air.toml file. | 启用后，Air 仅用于格式化位于含有 air.toml 文件的项目或目录中的 R 文档。 |
| When set and soft-wrapping is enabled, soft-wrap at the margin column instead of editor width. | 设置并启用自动换行后，在边距列而不是编辑器宽度处换行。 |
| When set, RStudio will automatically select and use an appropriate version of Air when formatting R code. | 设置后，RStudio 在格式化 R 代码时会自动选择并使用合适版本的 Air。 |
| When set, RStudio will build your package in a '_build' sub-directory of your current library paths. | 设置后，RStudio 会在当前库路径的 '_build' 子目录中构建程序包。 |
| When set, strict transformers will be used when formatting code. See the &#96;styler&#96; package documentation for more details. | 启用后，格式化代码时将使用严格转换器。详情请参阅 &#96;styler&#96; 程序包文档。 |
| When set, the editor width will be clamped to the size of the margin column. | 设置后，编辑器宽度将限制为边距列的宽度。 |
| When set, the selected formatter will be used to reformat documents on save. | 设置后，保存文档时将使用所选格式化工具重新格式化。 |
| When to preview LaTeX mathematical equations when cursor has not moved recently. | 光标一段时间未移动时，何时预览 LaTeX 数学公式。 |
| When to show the server home page in RStudio Workbench. | 何时在 RStudio Workbench 中显示服务器主页。 |
| Where to display R Markdown documents when they have completed rendering. | R Markdown 文档渲染完成后在哪里显示。 |
| Where to display Shiny applications when they are run. | 在哪里显示 Shiny 应用程序运行时。 |
| Whether a data preview is shown in the autocompletion help popup for datasets and values. | 是否在数据集和值的自动补全帮助弹窗中显示数据预览。 |
| Whether a git repo should be initialized inside new projects by default. | 是否默认在新项目中初始化 Git 仓库。 |
| Whether an renv environment should be created inside new projects by default. | 是否默认在新项目中创建 renv 环境。 |
| Whether double-clicking should select a word in the Console pane. | 双击是否在控制台窗格中选择一个单词。 |
| Whether modal dialogs should use dark styling when a dark editor theme is active. | 启用深色编辑器主题时，模态对话框是否使用深色样式。 |
| Whether RStudio Desktop will use the operating system's native File and Message dialog boxes. | RStudio Desktop 是否使用操作系统原生的文件和消息对话框。 |
| Whether RStudio should save and reload the R workspace when building the project. | 构建项目时 RStudio 是否保存并重新加载 R 工作区。 |
| Whether scrolling the mouse wheel over the editor tab bar changes the active editor tab. | 在编辑器标签栏上滚动鼠标滚轮时是否切换当前标签页。 |
| Whether section headers create nested folds based on their heading level (e.g. ## folds inside # sections). | 章节标题是否根据标题级别创建嵌套折叠（例如 ## 标题折叠在 # 章节内）。 |
| Whether the 'Auto Suspension Blocked' icon should appear in the R Console toolbar. | 是否在 R 控制台工具栏中显示“自动挂起已暂停”图标。 |
| Whether the Console can run Julia, through the JuliaConnectoR package. When set, Julia scripts and Julia chunks run in the Console's Julia. | 是否允许控制台通过 JuliaConnectoR 程序包运行 Julia。启用后，Julia 脚本和 Julia 代码块将使用控制台中的同一个 Julia 会话。 |
| Whether the data viewer draws its own overlay scrollbars; when disabled, native scrollbars are used instead. | 数据查看器是否自行绘制覆盖式滚动条；禁用后将改用系统滚动条。 |
| Whether the data viewer filter UI is shown by default when opening the data viewer. | 打开数据查看器时是否默认显示筛选界面。 |
| Whether the Insert Pipe Operator command should use the native R pipe operator, &#124;&gt; | “插入管道运算符”命令是否使用 R 原生管道运算符 &#124;&gt;。 |
| Whether the Summary side panel is shown by default when opening the data viewer. | 打开数据查看器时是否默认显示摘要侧面板。 |
| Whether to allow scrolling past the end of a file. | 是否允许滚动到文件的末尾。 |
| Whether to always enable the concordance for RNW files. | 是否总是启用 RNW 文件的对齐。 |
| Whether to always save the R console history. | 是否总是保存 R 控制台历史。 |
| Whether to always use code completion in the R console. | 是否总是在 R 控制台中使用代码补全。 |
| Whether to attempt completion of multiple-line statements when pressing Tab. | 按 Tab 键时是否尝试完成多行语句。 |
| Whether to attempt completion of statements when pressing Tab. | 是否尝试在按 Tab 时完成语句。 |
| Whether to automatically detect indentation settings from file contents. | 是否从文件内容中自动检测缩进设置。 |
| Whether to automatically discover and offer to install missing R package dependencies. | 是否自动发现并提示安装缺少的 R 程序包依赖项。 |
| Whether to automatically expand tracebacks when an error occurs. | 是否在发生错误时自动扩展溯源。 |
| Whether to automatically re-indent code when it's pasted into RStudio. | 将代码粘贴到 RStudio 时是否自动重新缩进。 |
| Whether to automatically run an R Markdown document's Setup chunk before running other chunks. | 运行其他代码块前，是否自动运行 R Markdown 文档的 Setup 代码块。 |
| Whether to automatically save scripts before executing them. | 是否在执行脚本之前自动保存脚本。 |
| Whether to automatically save when the editor loses focus. | 当编辑器失去焦点时是否自动保存。 |
| Whether to automatically wrap text when writing markdown | 编写 Markdown 时是否自动换行 |
| Whether to change the directory in the Files pane automatically when the working directory in R changes. | R 的工作目录发生变化时，是否自动更改“文件”窗格中的目录。 |
| Whether to check arguments to R function calls. | 是否检查 R 函数调用参数。 |
| Whether to check code for problems after saving it. | 保存后是否检查代码。 |
| Whether to check for new versions of RStudio when RStudio starts. | RStudio 启动时是否检查新版本。 |
| Whether to check for unexpected variable assignments inside R function calls. | 是否检查 R 函数调用中的意外变量赋值。 |
| Whether to check remote server SSL certificates when publishing content. | 发布内容时是否检查远程服务器 SSL 证书。 |
| Whether to clean output after running Texi2Dvi. | 运行 Texi2Dvi 后是否清理输出。 |
| Whether to clean up temporary files after running R CMD CHECK. | 运行 R CMD CHECK 后是否清理临时文件。 |
| Whether to close the terminal pane after the shell exits. | Shell 退出后是否关闭终端窗格。 |
| Whether to compute and show memory usage in the Environment Pane | 是否在环境窗格中计算和显示内存使用情况 |
| Whether to continue comments (by inserting the comment character) after adding a new line. | 在添加新行后是否继续注释(通过插入注释字符)。 |
| Whether to display dates and times in the UTC time zone instead of the local time zone. | 是否在协调世界时区而非当地时区显示日期和时间. |
| Whether to display dates and times using the ISO-8601 format (e.g. 2026-03-09 14:30) instead of the format inferred from the system region. | 是否使用 ISO-8601 格式（例如 2026-03-09 14:30）显示日期和时间，而不是使用从系统区域设置推断的格式。 |
| Whether to display error, warning, and message output in a different color. | 是否使用不同颜色显示错误、警告和消息输出。 |
| Whether to display the Source column in the Package's pane. | 是否在程序包窗格中显示“来源”列。 |
| Whether to echo R code when sourcing it. | 运行脚本时是否回显 R 代码。 |
| Whether to enable code snippets in the RStudio code editor. | 是否在 RStudio 代码编辑器中启用代码片段。 |
| Whether to enable moving text on the editing surface by clicking and dragging it. | 是否通过点击和拖动在编辑表面移动文本。 |
| Whether to enable real-time spellchecking by default. | 默认是否启用实时拼写检查。 |
| Whether to enable RStudio's Packages pane. | 是否启用 RStudio 程序包窗格。 |
| Whether to enable RStudio's version control system interface. | 是否启用 RStudio 版本控制界面。 |
| Whether to enable shell escaping with LaTeX documents. | 是否为 LaTeX 文档启用 shell escape。 |
| Whether to enable the ability to add source columns to display. | 是否启用添加源列以显示的能力。 |
| Whether to enable visual editing by default for new markdown documents | 是否为新建 Markdown 文档默认启用可视化编辑 |
| Whether to ensure that source files end with a newline character. | 是否确保源文件以新行字符结尾。 |
| Whether to evaluate a notebook's inline R code in the current R session when creating a notebook preview, so that inline code can use objects in the global environment. When disabled, inline code is evaluated in the background rendering process instead. | 创建笔记本预览时是否在当前 R 会话中计算行内 R 代码，以便使用全局环境中的对象。禁用后，行内代码将在后台渲染进程中计算。 |
| Whether to flash the cursor off and on. | 光标是否闪烁。 |
| Whether to flush saved files all the way to physical storage so that write failures (such as a full disk or an exceeded quota) are reported rather than silently lost. Disabling this can improve save performance on slow or networked filesystems, at the risk of not detecting some failed writes. | 是否将保存的文件完全刷新到物理存储，以报告磁盘已满或配额超限等写入失败，而不是静默丢失。禁用可提高慢速或网络文件系统的保存性能，但可能无法检测某些写入失败。 |
| Whether to focus the R console after executing an R command from a script. | 是否在从脚本执行 R 命令后聚焦 R 控制台。 |
| Whether to generate a warning if a variable is defined without being used in the current scope | 是否在定义了变量但未在当前作用域中使用时发出警告。 |
| Whether to generate a warning if a variable is used without being defined in the current scope. | 是否在使用当前作用域中未定义的变量时发出警告。 |
| Whether to handle errors only when user code is on the stack. | 是否仅在用户代码位于堆栈时处理错误。 |
| Whether to hide object files in the Files pane. | 是否在文件窗格中隐藏对象文件。 |
| Whether to hide the R console when executing inline R Markdown chunks. | 执行 R Markdown 代码块时是否隐藏 R 控制台。 |
| Whether to highlight code chunks in R Markdown documents with a different background color. | 是否使用不同的背景颜色突出显示 R Markdown 文档中的代码块。 |
| Whether to highlight fenced divs in a variety of colors. | 是否用多种颜色突出显示围栏 Div。 |
| Whether to highlight parentheses in a variety of colors. | 是否用多种颜色突出显示括号。 |
| Whether to highlight R function calls in the code editor. | 是否在代码编辑器中突出显示 R 函数调用。 |
| Whether to ignore appearance settings (such as the editor theme) configured at the project level, always using the global settings instead. | 是否忽略项目级别配置的外观设置（如编辑器主题），始终改用全局设置。 |
| Whether to ignore whitespace when generating diffs of version controlled files. | 在生成版本控制文件的 diffs 时是否忽略空白。 |
| Whether to ignore words in uppercase when spell checking. | 拼写检查时是否忽略全大写单词。 |
| Whether to ignore words with numbers in them when spell checking. | 拼写检查时是否忽略带有数字的单词。 |
| Whether to insert matching pairs, such as () and &#91;&#93;, when the first is typed. | 输入左侧符号时，是否自动插入匹配的符号对，如 () 和 &#91;&#93;。 |
| Whether to insert numbered sections in LaTeX. | 是否在 LaTeX 中插入带编号的章节。 |
| Whether to insert parentheses after function completions. | 是否在函数完成后插入括号。 |
| Whether to insert spaces around the equals sign in R code. | 是否在 R 代码中的等号符号周围插入空格。 |
| Whether to insert spaces when pressing the Tab key. | 按 Tab 键时是否插入空格。 |
| Whether to keep track of recently used commands in the Command Palette | 是否跟踪命令面板中最近使用的命令。 |
| Whether to load the workspace when the R session begins. | R 会话启动时是否加载工作区。 |
| Whether to load Vim key mappings from ~/.rstudio-vimrc, ~/.vimrc, or $XDG_CONFIG_HOME/vim/vimrc when Vim editor keybindings are enabled. | 启用 Vim 键位绑定时，是否从 ~/.rstudio-vimrc、~/.vimrc 或 $XDG_CONFIG_HOME/vim/vimrc 加载 Vim 键位映射。 |
| Whether to move deleted files to the system Trash/Recycle Bin instead of permanently deleting them. | 是否将删除的文件移到系统废纸篓或回收站，而不是永久删除。 |
| Whether to navigate to build errors. | 是否自动定位到构建错误。 |
| Whether to print the render command use to knit R Markdown documents in the R Markdown tab. | 是否在 R Markdown 标签页中打印用于编织 R Markdown 文档的渲染命令。 |
| Whether to remove duplicate entries from the R console history. | 是否从 R 控制台历史中删除重复的条目。 |
| Whether to restore the last opened source documents when RStudio starts up. | RStudio 启动时是否恢复上次打开的源文档。 |
| Whether to restore the last project when starting RStudio. | RStudio 启动时是否恢复上一个项目。 |
| Whether to restore the last version of R used by the project in RStudio Pro and RStudio Workbench. | 是否在 RStudio Pro 和 RStudio Workbench 中恢复项目上次使用的 R 版本。 |
| Whether to reuse sessions when opening projects in RStudio Workbench. | 在 RStudio Workbench 中打开项目时是否重复使用现有会话。 |
| Whether to run code diagnostics in the background, as you type. | 输入代码时是否在后台运行代码诊断。 |
| Whether to run diagnostics in R function calls. | 是否在 R 函数调用中运行诊断。 |
| Whether to run .Rprofile again after resuming a suspended R session. | 恢复已暂停的 R 会话后是否再次运行 .Rprofile。 |
| Whether to run Shiny applications as background jobs. | 是否将 Shiny 应用程序作为后台任务运行。 |
| Whether to save all open, unsaved files before building the project. | 是否在构建项目前保存所有已打开但未保存的文件。 |
| Whether to save the position of the cursor when a file is closed, restore it when the file is opened. | 是否在关闭文件时保存光标位置，并在重新打开文件时恢复。 |
| Whether to save the workspace to an .Rdata file after the R session ends. | R 会话结束后是否将工作区保存到 .RData 文件。 |
| Whether to show a toolbar on code chunks in R Markdown documents. | 是否在 R Markdown 文档的代码块上显示工具栏。 |
| Whether to show chunk output inline for ordinary R Markdown documents. | 是否在普通 R Markdown 文档中行内显示代码块输出。 |
| Whether to show diagnostic messages for C++ code as you type. | 是否在键入时显示 C++ 代码的诊断信息。 |
| Whether to show diagnostic messages for other types of code (not R, C++, or YAML). | 是否显示其他类型代码（R、C++ 或 YAML 以外）的诊断信息。 |
| Whether to show diagnostic messages for YAML code as you type. | 输入 YAML 代码时是否显示诊断信息。 |
| Whether to show diagnostic messages (such as syntax and usage errors) for R code as you type. | 是否显示您输入的 R 代码的诊断信息( 如语法和用法错误)。 |
| Whether to show function signature tooltips during autocompletion. | 自动补全时是否显示函数签名工具提示。 |
| Whether to show functions without source references in the Traceback pane while debugging. | 调试时是否在 Traceback 窗格中显示没有源引用的函数。 |
| Whether to show help tooltips for functions when the cursor has not been recently moved. | 光标最近未移动时，是否显示函数帮助提示。 |
| Whether to show hidden files in the Files pane. | 是否在文件窗格中显示隐藏文件。 |
| Whether to show invisible characters, such as spaces and tabs, in the RStudio code editor. | 是否在 RStudio 代码编辑器中显示空格和制表符等不可见字符。 |
| Whether to show line numbers in the code editors used in visual mode | 是否在可视化模式所用的代码编辑器中显示行号 |
| Whether to show preview for named and hexadecimal colors. | 是否显示命名颜色和十六进制颜色的预览。 |
| Whether to show style diagnostics (suggestions for improving R code style) | 是否显示样式诊断( 改进 R 代码样式的建议) |
| Whether to show the document outline by default when opening R Markdown documents. | 打开时是否默认显示文档大纲 R Markdown 文档。 |
| Whether to show the document outline by default when opening R Markdown documents in visual mode. | 以可视化模式打开 R Markdown 文档时，是否默认显示文档大纲 |
| Whether to show the full path to project in desktop window title. | 是否在桌面窗口标题中显示全部项目路径。 |
| Whether to show the margin guide in the RStudio code editor. | 是否在 RStudio 代码编辑器中显示边距参考线。 |
| Whether to show the margin guide in the visual mode code blocks. | 是否在可视化模式代码块中显示边距参考线 |
| Whether to show the Terminal tab. | 是否显示终端标签。 |
| Whether to show the toolbar at the top of the RStudio workbench. | 是否在 RStudio 工作台顶部显示工具栏。 |
| Whether to show the Workbench Jobs tab in RStudio Pro and RStudio Workbench. | 是否在 RStudio Pro 和 RStudio Workbench 中显示 Workbench 后台任务标签页。 |
| Whether to show verbose diagnostic information when publishing content. | 发布内容时是否显示详细诊断信息。 |
| Whether to sign git commits. | 是否对 Git 提交进行签名。 |
| Whether to soft-wrap R Markdown files (and similar types such as R HTML and R Notebooks) | 是否对 R Markdown 文件以及 R HTML、R Notebook 等类似文件自动换行。 |
| Whether to soft-wrap source files, wrapping the text for display without inserting newline characters. | 是否对源文件自动换行，仅改变显示而不插入换行符。 |
| Whether to sort file names naturally, so that e.g., file10.R comes after file9.R | 是否对文件名进行自然排序，例如让 file10.R 排在 file9.R 之后。 |
| Whether to strip trailing whitespace from each line when saving. | 保存时是否删除每行末尾的空白字符。 |
| Whether to track and save changes to system environment variables in the Terminal. | 是否跟踪和保存终端中系统环境变量的更改。 |
| Whether to use a custom editor font in RStudio Server. | 是否在 RStudio Server 中使用自定义编辑器字体。 |
| Whether to use local echo in the Terminal. | 是否在终端中使用本地回显。 |
| Whether to use newlines when saving Makefiles. | 保存 Makefile 时是否使用新行。 |
| Whether to use Roxygen for documentation. | 是否将 Roxygen 用于文档。 |
| Whether to use RStudio's data import feature. | 是否启用 RStudio 数据导入功能。 |
| Whether to use secure downloads when fetching R packages. | 获取 R 程序包时是否使用安全下载。 |
| Whether to use syntax highlighting in the R console. | 在 R 控制台中是否使用语法突出显示。 |
| Whether to use the devtools R package. | 是否使用 devtools R 程序包。 |
| Whether to use websockets to communicate with the shell in the Terminal tab. | 是否使用 Websockets 在终端标签中与 shell 通信。 |
| Whether to vertically align arguments to R function calls during automatic indentation. | 在自动缩进时是否将参数垂直对齐到 R 函数调用。 |
| Whether to view the directory after running R CMD CHECK. | 运行 R CMD CHECK 后是否查看目录。 |
| Whether to wrap around when going to the previous or next editor tab. | 切换上一个或下一个编辑器标签页时，是否在首尾之间循环。 |
| Whether to write canonical visual mode markdown when saving from source mode. | 从源代码模式保存时，是否写入规范的可视化模式 Markdown |
| Whether web links displayed in the Terminal tab are made clickable. | 终端标签中显示的网页链接是否可以点击。 |
| Whether web links in comments are clickable | 评论中的网页链接是否可以点击 |
| Whether web links in comments are clickable. | 注释中的网络链接是否可以点击。 |
| Which kinds of delimiters can be used to surround the current selection. | 哪些类型的分隔符可以用于包围当前选择。 |
| Which objects to show in the document outline pane. | 在文档大纲中要显示的哪个对象。 |
| Word | 单词 |
| Working directory for knitting | 编织工作目录 |
| Wrap around when going to previous/next tab | 切换标签页时首尾循环 |
| Wrap column for visual markdown editing mode | 可视化 Markdown 编辑模式的换行列 |
| Wrap text in visual markdown editing mode | 在可视化 Markdown 编辑模式中自动换行 |
| Write canonical visual mode markdown in source mode | 在源代码模式中写入规范的可视化模式 Markdown |
| Zoom with mouse wheel when holding Ctrl (Cmd on macOS) | 按住 Ctrl（macOS 上为 Cmd）时用鼠标滚轮缩放 |
| Zotero libraries | Zotero 库 |
| Zotero libraries to insert citations from. | 用于插入引用的 Zotero 库。 |

[返回目录](#按功能查词)

## 写代码

### 编辑脚本

**A–F**

| 英文 | 简体中文 |
| --- | --- |
| {0} - Active Following Session | {0} - 正在跟随会话 |
| {0} Column | {0} 栏 |
| {0}-copy{1} | {0}- 副本{1} |
| {0} Data Browser | {0} 数据浏览器 |
| {0} exists. Overwrite it? | {0} 已存在。 覆盖它? |
| {0} File name | {0} 文件名 |
| {0} File type | {0} 文件类型 |
| Add | 添加 |
| Add Cursor Above Current Cursor | 在当前光标上方添加光标 |
| Add Cursor Below Current Cursor | 在当前光标下添加光标 |
| Add to user dictionary | 添加到用户字典 |
| Add word to user dictionary | 在用户字典中添加单词 |
| All | 全部 |
| Always save files before build | 总是在构建前保存文件 |
| and | 和 |
| An error has occurred: {0} | 发生了错误 : {0} |
| Anonymous | 匿名 |
| API name: | API 名称 : |
| Application name: | 应用程序名称 : |
| Application type: | 应用程序类型 : |
| Apply | 应用 |
| &#91;Ask&#93; | &#91;问&#93; |
| Authoring R Presentations | 正在撰写 R 演示文稿 |
| Back | 后退 |
| Block Quote | 块引用 |
| Bold | 粗体 |
| Breakpoints cannot be set until the file is saved. | 在文件保存之前无法设置断点。 |
| Breakpoints can only be set inside the body of a function. | 断点只能设置在函数体内. |
| Breakpoints not supported in Plumber API files. | Plumber API 文件中不支持的断点。 |
| Bullet List | 项目符号列表 |
| C++ File | C++ 文件 |
| C++ Header | C++ 头文件 |
| Cancel | 取消 |
| Cancelling… | 正在取消… |
| Can't Move Doc | 无法移动文档 |
| C/C++ Header | C/C++ 头文件 |
| C File | C 文件 |
| Change | 更改 |
| Change All | 全部更改 |
| Change Spelling Language | 更改拼写检查语言 |
| Change Spelling Language… | 更改拼写检查语言… |
| Change to: | 更改为: |
| Checking… | 正在检查… |
| Check Spelling | 检查拼写 |
| Check Spelling… | 检查拼写… |
| Check spelling in document | 检查文档中的拼写 |
| Choose Encoding | 选择编码 |
| Class | 类 |
| Clear Output | 清除输出 |
| Clear Prerendered Output | 清除预渲染输出 |
| Close | 关闭 |
| Close All | 全部关闭 |
| Close All Documents | 关闭所有文档 |
| Close All Except Current | 关闭除当前项外的全部项 |
| Close All Others | 关闭其他所有标签页 |
| Close and Discard Changes | 关闭并丢弃更改 |
| Close Anyway | 仍然关闭 |
| Close Current Document | 关闭当前文档 |
| Close find and replace | 关闭查找和替换 |
| Close Other | 关闭其他标签页 |
| Close Other Documents | 关闭其他文档 |
| Close Source Window | 关闭源窗口 |
| Code Browser displayed | 显示代码浏览器 |
| Code Browser Second | 第二代码浏览器 |
| Code Editor Tab | 代码编辑器标签页 |
| Code Tools | 代码工具 |
| Collapse | 折叠 |
| Collapse All | 全部折叠 |
| Collapse All Folds | 折叠全部区域 |
| Collapse Fold | 折叠 |
| Command Not Available | 命令不可用 |
| Comment or uncomment the current line/selection | 注释或取消注释当前行/选区 |
| Comment/Uncomment Lines | 注释或取消注释行 |
| Comment / Uncomment Selection | 注释/取消注释选区 |
| Compare Results | 比较结果 |
| Compile Report ({0}) | 编译报告（{0}） |
| Compiling C/C++ code for R | 为 R 编译 C/C++ 代码 |
| Confirm Change File Type | 确认更改文件类型 |
| Confirm Open | 确认打开 |
| Content not publishable | 内容不可公布 |
| Copy | 复制 |
| Copy Lines Down | 向下复制代码行 |
| Could not resolve {0}. Please make sure this is an R package project with a BugReports field set. | 无法解析 {0}。请确认这是一个设置了 BugReports 字段的 R 程序包项目。 |
| Could not save {0}: {1} | 无法保存 {0}: {1} |
| Couldn't create a template from {0} at {1}. {2} | 无法使用 {0} 在 {1} 创建模板。 {2} |
| Couldn't move the tab to this window: {0} | 无法将标签页移到此窗口： {0} |
| Couldn't remove {0} | 无法删除 {0} |
| Count words in selection or document | 统计选区或文档的字数 |
| Create | 创建 |
| Create a blank C++ file in current directory | 在当前目录中创建空白的 C++ 文件 |
| Create a blank D3 script in current directory | 在当前目录中创建空白的 D3 脚本 |
| Create a blank Python script in current directory | 在当前目录中新建空白 Python 脚本 |
| Create a blank R script in current directory | 在当前目录中创建空白的 R 脚本 |
| Create a Blank R script in current directory | 在当前目录中创建空白 R 脚本 |
| Create a blank Stan program in current directory | 在当前目录中创建空白 Stan 程序 |
| Create a blank text file in current directory | 在当前目录中创建空白文本文件 |
| Create a new C++ file | 新建 C++ 文件 |
| Create a new C file | 新建 C 文件 |
| Create a new CSS file | 新建 CSS 文件 |
| Create a new cursor at start of each line in selection | 在选中的每行开头创建新光标 |
| Create a new cursor on each line in current selection | 在当前选中的每行创建新光标 |
| Create a new D3 Script | 新建 D3 脚本 |
| Create a new header file | 新建头文件 |
| Create a new HTML file | 新建 HTML 文件 |
| Create a new JavaScript file | 新建 JavaScript 文件 |
| Create a new Python script | 新建 Python 脚本 |
| Create a new Rd documentation file | 新建 Rd 文档文件 |
| Create a new R script | 新建 R 脚本 |
| Create a New R Script | 新建 R 脚本 |
| Create a new shell script | 新建 Shell 脚本 |
| Create a new SQL script | 新建 SQL 脚本 |
| Create a new SQL script in current directory | 在当前目录中新建 SQL 脚本 |
| Create a new Stan program | 新建 Stan 程序 |
| Create a new text file | 新建文本文件 |
| Create Empty Document | 创建空文档 |
| Create within directory: | 在目录中创建 : |
| Creating new document… | 正在创建新文档… |
| Creating Presentation… | 正在创建演示文稿… |
| Creating R Markdown Document… | 正在创建 R Markdown 文档… |
| Creating R Plumber API | 创建 R Plumber API |
| Creating Shiny applications | 创建 Shiny 应用程序 |
| Creating Stan script | 创建 Stan 脚本 |
| Creating Stan scripts | 创建 Stan 脚本 |
| CSS File | CSS 文件 |
| Current Working Directory | 当前工作目录 |
| Cut | 剪切 |
| D3 Script | D3 脚本 |
| Dataset | 数据集 |
| Description List | 说明列表 |
| Discard and Join | 丢弃并加入 |
| Document | 文档 |
| Document Directory | 文档目录 |
| Document Outline | 文档大纲 |
| Document Tab Move Failed | 文档标签移动失败 |
| Don't Run | 不运行 |
| Don't Save | 不保存 |
| Don't show this message again | 不再显示此消息 |
| Double-Click to Zoom | 双击放大 |
| Edit code snippets | 编辑代码片段 |
| Edit Code Snippets… | 编辑代码片段… |
| Edit Lines from Start | 从行首编辑多行 |
| Edit Snippets | 编辑片段 |
| (Empty Topic) | （空主题） |
| Encodings | 编码 |
| Engine options: | 引擎选项 : |
| Engine path: | 引擎路径 : |
| Enter line number: | 输入行号 : |
| Error | 错误 |
| Error Applying Snippets ({0}) | 应用代码片段时出错（{0}） |
| Error Autosaving File | 自动保存文件出错 |
| Error Creating New Document | 创建新文档出错 |
| Error Creating Plumber API | 创建 Plumber API 时出错 |
| Error Creating Shiny Application | 创建 Shiny 应用程序时出错 |
| Error navigating to file | 导航到文件出错 |
| Error Previewing SQL | 预览 SQL 时出错 |
| Error Reading Function Definition | 读取函数定义出错 |
| Error saving {0}: {1} | 保存 {0} 时出错：{1} |
| Error Saving File | 保存文件出错 |
| Error Saving Setting | 保存设置出错 |
| Error Searching for Function | 查找函数出错 |
| Error while opening file | 打开文件时出错 |
| Expand | 展开 |
| Expand All | 全部展开 |
| Expand All Folds | 展开全部区域 |
| Expand/Collapse Output | 展开/折叠输出 |
| Expand Fold | 展开折叠 |
| Expand Ragged Selection | 扩展不规则选区 |
| Expand selection | 扩展选择 |
| Expand Selection | 扩展选择 |
| Expand Selection to Line | 将选择扩展至行 |
| Expand selection to matching bracket | 扩展选中范围以匹配括号 |
| Expand snippet at cursor | 展开光标处的代码片段 |
| Expand To Matching | 展开至匹配位置 |
| Expand to Matching Bracket | 展开到匹配括号 |
| Extract a variable out of the current selection | 从当前选择中提取一个变量 |
| Extract Function | 提取函数 |
| Extract local variable | 提取本地变量 |
| Extract Variable | 提取变量 |
| Failed to check if results are available | 检查结果是否可用失败 |
| Failed to load content from the template at {0}: {1} | 无法加载 {0} 处的模板内容：{1} |
| File Changed | 文件已更改 |
| File Deleted | 文件已删除 |
| File Remove Failed | 文件删除失败 |
| Find and Add Next | 查找和添加下一个 |
| Find and add next occurrence | 查找并添加下一个匹配项 |
| for {0}. | 用于 {0}。 |
| Format | 格式 |
| Forward | 前进 |
| Found {0} | 发现 {0} |
| From Template | 从模板 |
| Function | 函数 |
| Function: | 函数 : |
| Function Name | 函数名称 |
| functions | 函数 |

**G–P**

| 英文 | 简体中文 |
| --- | --- |
| {0} is configured to weave {1} however the {2} package is not installed. | {0} 已配置为编织 {1}，但尚未安装 {2} 程序包。 |
| '{0}' is misspelled | '{0}' 拼写错误 |
| {0} Object Explorer | {0} 对象浏览器 |
| {0} on Save | 保存时{0} |
| global | 全局 |
| global default | 全局默认值 |
| Go back to the previous source location | 返回上一个源代码位置 |
| Go forward to the next source location | 前进到下一个源代码位置 |
| Go To Function Definition | 转到函数定义 |
| Go to Line | 跳转到行 |
| Go to Line… | 转到行… |
| Go to Next Section | 转到下一节 |
| Go to next section/chunk | 转到下一章节或代码块 |
| Go to Previous Section | 转到上一节 |
| Go to previous section/chunk | 转到上一章节或代码块 |
| Go to to the definition of the currently selected function | 转到当前所选函数的定义 |
| Header File | 头文件 |
| Height (inches): | 高度( 英寸 ) : |
| Hide | 隐藏 |
| HTML File | HTML 文件 |
| HTML Widget | HTML 组件 |
| Ignore All | 全部忽略 |
| Ignore word | 忽略单词 |
| Info | 信息 |
| Insert a new code section | 插入新的代码节 |
| Insert Assignment Operator | 插入赋值运算符 |
| Insert Pipe Operator | 插入管道运算符 |
| Insert Section | 插入章节 |
| Insert Section… | 插入节… |
| Insert Snippet | 插入代码片段 |
| Install {0} dependencies | 安装 {0} 依赖关系 |
| Installing tinytex | 正在安装 tinytex |
| Installing TinyTeX | 正在安装 TinyTeX |
| Invalid API Name | 无效的 API 名称 |
| Invalid application name | 无效的应用程序名称 |
| Invalid Application Name | 无效的应用程序名称 |
| Italic | 斜体 |
| JavaScript File | JavaScript 文件 |
| Join Edit Session | 加入编辑会话 |
| Join Lines | 连接行 |
| Jump To… | 跳转到… |
| Jump To Matching | 跳转到匹配位置 |
| Jump to matching bracket | 跳转到匹配括号 |
| Jump to Matching Bracket | 跳转到匹配括号 |
| Keep Output | 保留输出 |
| Line Wrapping | 换行 |
| Line wrapping in this document differs from the {0}: | 本文档中的行环绕与 {0}: |
| Main dictionary language: | 主词典语言: |
| match | 匹配 |
| matches | 匹配 |
| Method: | 方法 : |
| More… | 更多… |
| Move Lines Down | 下移代码行 |
| Move Lines Up | 上移代码行 |
| Multiple File (ui.R/server.R) | 多文件 (ui.R/server.R) |
| Name | 名称 |
| Name Not Specified | 未指定名称 |
| Namespace | 命名空间 |
| New Quarto {0}… | 正在新建 Quarto {0}… |
| New R Documentation File | 新建 R 文档文件 |
| (No {0} defined) | （未定义{0}） |
| (No documents) | (无文件) |
| No document tabs open | 没有打开的文档标签页 |
| No Failed Results | 没有失败的结果 |
| No file at path '{0}'. | 路径没有文件 '{0}'. |
| (No image at path {0}) | （路径 {0} 处没有图像） |
| No image at path {0} | 路径 {0} 处没有图像 |
| No LaTeX installation detected. Please install LaTeX before compiling. | 未检测到 LaTeX 安装。请先安装 LaTeX，再进行编译。 |
| No matches for '{0}' | 无匹配 '{0}' |
| No name | 无名称 |
| None | 无 |
| No outline available | 无可用的大纲 |
| No Parameters Defined | 无参数 |
| (No Preview) | (无预览) |
| (No selection) | (无选择) |
| (No Slides) | (无幻灯片) |
| Not in dictionary: | 不在词典中 : |
| Numbered List | 编号列表 |
| OK | 确定 |
| Open an existing file | 打开现有文件 |
| Open an existing file in a new column | 在新的列中打开现有文件 |
| Open File | 打开文件 |
| Open File… | 打开文件… |
| Open File in New Column… | 在新列中打开文件… |
| Opening file… | 正在打开文件… |
| Open Link (Command+Click) | 打开链接( Command+Click) |
| Open Link (Ctrl+Click) | 打开链接( Ctrl+ Click) |
| Outline | 大纲 |
| Output: | 输出 : |
| Overwrite | 覆盖 |
| Overwrite {0} | 覆盖 {0} |
| Paste | 粘贴 |
| Paste Last Yank | 粘贴上次复制的内容 |
| Paste with Indent | 按缩进粘贴 |
| Please select the code to extract into a function. | 请选择要提取到函数的代码。 |
| Preview{0} | 预览{0} |
| Print… | 打印… |
| Print Frame | 打印框架 |
| Print the current file | 打印当前文件 |
| project | 项目 |
| project default | 项目默认值 |
| Project Directory | 项目目录 |
| Python Script | Python 脚本 |

**Q–Z**

| 英文 | 简体中文 |
| --- | --- |
| {0} &lt;…truncated…&gt; ) | {0} &lt;…已截断…&gt; ) |
| {0} Scope | {0} 范围 |
| {0} Source Viewer | {0} 源查看器 |
| {0} (System default) | {0} (系统默认) |
| {0} - Unsaved Changes | {0} - 未保存的更改 |
| {0} URL Browser | {0} URL 浏览器 |
| Quote | 引用 |
| Rainbow Parentheses | 彩虹括号 |
| R Code Browser | R 代码浏览器 |
| R Console | R 控制台 |
| Rd File | Rd 文件 |
| R Documentation… | R 文档… |
| Rd template: | Rd 模板 : |
| (Read-only) | (只读) |
| Redo | 重做 |
| Reflow Comment | 重排注释 |
| Reflow selected comment lines so they wrap evenly | 重排所选注释行，使其均匀换行 |
| Reformat Current Document | 重新格式化当前文档 |
| Reformat Current Selection | 重新格式化当前选区 |
| Reformat Document | 重新格式化文档 |
| Reformat Document on Save | 保存时重新格式化文档 |
| Reformat Selection | 重新格式化所选内容 |
| Reformat the current document | 重新格式化当前文档 |
| Reformat the current line/selection | 重新格式化当前行/选区 |
| Refresh | 刷新 |
| Reindent Lines | 重新缩进行 |
| Reindent Selection | 重新缩进选区 |
| Reindent the current line/selection | 重新缩进当前行/选区 |
| Reload API | 重新加载 API |
| Reload App | 重新加载应用 |
| Remove Line | 删除行 |
| Remove Output | 删除输出 |
| Rename | 重命名 |
| Rename current document | 重命名当前文档 |
| Rename Current Document | 重命名当前文档 |
| Rename in Scope | 在作用域内重命名 |
| Rename symbol in current scope | 重命名当前作用域内的符号 |
| Rename Symbol in Scope | 重命名作用域内的符号 |
| Render | 渲染 |
| Render {0} | 渲染 {0} |
| Rendering R Markdown documents | 渲染 R Markdown 文档 |
| Reopen Current Document with Encoding… | 使用指定编码重新打开当前文档… |
| Reopen Document | 重新打开文档 |
| Reopen the current file with a different encoding | 用不同的编码重新打开当前文件 |
| Reopen with Encoding | 用编码重新打开 |
| Reopen with Encoding… | 使用编码重新打开… |
| Return Document to Main Window | 返回文档到主窗口 |
| Return to main window | 返回主窗口 |
| Revert | 还原 |
| Rnw files | Rnw 文件 |
| Rnw files for this project | 此项目的 Rnw 文件 |
| Row | 行 |
| R Script | R 脚本 |
| R source viewer | R 源查看器 |
| R Source Viewer | R 源查看器 |
| RStudio Source Editor | RStudio 源编辑器 |
| RStudio was unable to autosave this file. You may need to restart RStudio. | RStudio 无法自动保存此文件。 您可能需要重新启动 RStudio. |
| Run After | 之后运行 |
| Run All | 全部运行 |
| Run API | 运行 API |
| Run API options | 运行 API 选项 |
| Run App | 运行 App |
| Run app options | 运行应用程序选项 |
| Running shiny documents | 运行 Shiny 文档 |
| Run Previous | 运行上一个 |
| Run Tests | 运行测试 |
| Run the Plumber API | 运行 Plumber API |
| Run the Shiny application | 运行 Shiny 应用程序 |
| Save | 保存 |
| Save All | 全部保存 |
| Save all open documents | 保存所有已打开的文档 |
| Save All Source Documents | 保存所有源文档 |
| Save as | 另存为 |
| Save As | 另存为 |
| Save As… | 另存为… |
| Save changes and preview | 保存更改和预览 |
| Save changes and reload the Plumber API | 保存更改并重新加载 Plumber API |
| Save changes and reload the Shiny application | 保存更改并重新加载 Shiny 应用程序 |
| Save changes and run the current script | 保存更改并运行当前脚本 |
| Save changes and source the current script | 保存更改并运行当前脚本 |
| Save current document | 保存当前文档 |
| Save Current Document | 保存当前文档 |
| Save Current Document As… | 当前文档另存为… |
| Save Current Document with Encoding… | 使用指定编码保存当前文档… |
| Save current file to a specific path | 将当前文件保存到特定路径 |
| Save File | 保存文件 |
| Save File - {0} | 保存文件 - {0} |
| Save the current file with a different encoding | 以不同的编码保存当前文件 |
| Save with Encoding… | 使用编码保存… |
| Saving… | 正在保存… |
| Saving file… | 正在保存文件… |
| Searching for function definition… | 正在搜索函数定义… |
| Search objects | 搜索对象 |
| Section | 章节 |
| Section label: | 章节标签: |
| Select All | 全选 |
| Select Current Statement | 选择当前语句 |
| Selected File Too Large | 选中文件太大 |
| Selected words: {0} | 选中单词 : {0} |
| Select Engine | 选择引擎 |
| Select how you'd like to handle line wrapping below: | 请在下方选择处理自动换行的方式: |
| Select the entire R statement which contains the cursor, even when it spans several lines. | 选中光标所在的整条 R 语句，包括跨越多行的语句。 |
| Set as default encoding for source files | 设置为源文件的默认编码 |
| Shell Script | Shell 脚本 |
| Show | 显示 |
| Show all encodings | 显示所有编码 |
| Show Attributes | 显示属性 |
| Show code and output | 显示代码和输出 |
| Show Document in New Window | 在新窗口中显示文档 |
| Show document outline | 显示文档大纲 |
| Show Document Outline | 显示文档大纲 |
| Show in new window | 在新窗口中显示 |
| Show in New Window | 在新窗口中显示 |
| Show messages | 显示消息 |
| Show nothing (don't run code) | 不显示任何内容（不运行代码） |
| Show nothing (run code) | 不显示任何内容（运行代码） |
| Show output only | 仅显示输出 |
| Show Previews Inline | 行内显示预览 |
| Show warnings | 显示警告 |
| Show whitespace | 显示空白 |
| Shrink selection | 收缩选择 |
| Shrink Selection | 收缩选择 |
| Single File (app.R) | 单文件 (app.R) |
| Skip | 跳过 |
| Some of your source edits are still being backed up. If you continue, your latest changes may be lost. Do you want to continue? | 部分源代码编辑仍在备份。如果继续操作，最新更改可能丢失。是否继续？ |
| Source Document Error | 源文档错误 |
| Source File… | 运行文件… |
| Source File Not Saved | 源文件未保存 |
| Source options | 运行脚本选项 |
| Source the contents of an R file | 执行 R 文件的内容 |
| Source Viewer | 源查看器 |
| Speak Text Editor Location | 朗读文本编辑器位置 |
| Spellcheck | 拼写检查 |
| Spell check in progress… | 正在检查拼写… |
| Spell check is complete. | 拼写检查完成。 |
| Split Into Lines | 分割成行 |
| SQL Script | SQL 脚本 |
| Stan File | Stan 文件 |
| Subsection | 小节 |
| Sub-Subsection | 三级小节 |
| Suggestions | 建议 |
| Switch the dictionary used for spell checking | 切换拼写检查使用的词典 |
| Switch to tab | 切换到标签页 |
| Template Content Missing | 缺少模板内容 |
| Template Creation Failed | 模板创建失败 |
| Templates | 模板 |
| Test | 测试 |
| Text editor | 文本编辑器 |
| Text file | 文本文件 |
| Text File | 文本文件 |
| Textmate (default) | TextMate（默认） |
| The {0} command is only valid for R code chunks. | 那个 {0} 命令只对 R 代码块有效。 |
| The {0} is {1}-based line wrapping | {0} 使用基于 {1} 的自动换行 |
| The {0} is no line wrapping | {0} 不使用自动换行 |
| The API name must not be empty | API 名称不能为空 |
| The application name must not be empty | 应用程序名称不能为空 |
| The currently active source file is not saved so doesn't have a directory to change into. | 当前活动源文件尚未保存，因此没有可切换到的目录。 |
| The document '{0}' has unsaved changes. Do you want to save these changes? | 文档 '{0}' 有未保存的更改。 是否保存这些更改？ |
| The document could not be moved to a different window: {0} | 文档无法移动到不同的窗口 : {0} |
| The document uses {0}-based line wrapping | 文档使用基于 {0} 的自动换行 |
| The file {0} has been deleted or moved. Do you want to close this file now? | 文件 {0} 已被删除或移动。是否立即关闭此文件？ |
| The file {0} has changed on disk. Do you want to reload the file from disk and discard your unsaved changes? | 磁盘上的文件 {0} 已更改。是否从磁盘重新加载该文件并丢弃未保存的更改？ |
| The file '{0}' is too large to open in the source editor (the file is {1} and the maximum file size is {2}) | 文件“{0}”太大，无法在源编辑器中打开（文件大小为 {1}，最大允许大小为 {2}） |
| The options use syntax that is not currently supported by the editing UI. Please edit manually. | 这些选项使用了当前编辑界面不支持的语法，请手动编辑。 |
| The Rcpp package (version 0.10.1 or higher) is not currently installed | 当前未安装 Rcpp 程序包（需要 0.10.1 或更高版本） |
| There are no failed tests to compare. | 没有可供比较的失败测试。 |
| There are unsaved documents in this window. Are you sure you want to close it? | 此窗口中有未保存的文档。确定要关闭此窗口吗？ |
| The selected code could not be parsed. Are you sure you want to continue? | 无法解析所选代码。 确定要继续吗？ |
| The source file {0} does not exist. | 源文件 {0} 不存在。 |
| The source file '{0}' is large ({1}) and may take some time to open. Are you sure you want to continue opening it? | 源文件“{0}”较大（{1}），打开可能需要一些时间。确定要继续吗？ |
| The specified theme does not exist | 指定的主题不存在 |
| The specified theme is a default RStudio theme and cannot be removed. | 指定的主题是 RStudio 默认主题，无法删除。 |
| The template at {0} is missing. | {0} 处缺少模板。 |
| The tools required to build C/C++ code for R are not currently installed | 为 R 构建 C/C++ 代码所需的工具目前尚未安装 |
| This document has unsaved changes. These changes will be discarded when re-opening the document. Would you like to proceed? | 此文档有未保存的更改。重新打开文档时将丢弃这些更改。 是否继续？ |
| this file | 此文件 |
| This file was created as an R script however the file extension you specified will change it into another file type that will no longer open as an R script. Are you sure you want to change the type of the file so that it is no longer an R script? | 此文件原本创建为 R 脚本，但您指定的扩展名会将其改为其他文件类型，之后将不再以 R 脚本方式打开。 确定要更改文件类型，使其不再是 R 脚本吗？ |
| This item cannot be published. | 此项目无法发布。 |
| This server does not have LaTeX installed. You may not be able to compile. | 此服务器未安装 LaTeX，可能无法编译。 |
| This source file is read-only so changes cannot be saved | 此源文件为只读，无法保存更改。 |
| This will remove all previously generated output for {0} (html, prerendered data, knitr cache, etc.). Are you sure you want to clear the output now? | 这将删除此前为 {0} 生成的所有输出（HTML、预渲染数据、knitr 缓存等）。 确定要立即清除输出吗？ |
| Title | 标题 |
| Toggle Document Outline | 切换文档大纲 |
| Toggle Editor Token Information | 切换编辑器标记信息 |
| Toggle Rainbow Parentheses Mode | 切换彩虹括号模式 |
| Topic name: | 主题名称 : |
| (Top Level) | （顶层） |
| Total words: {0} {1} | 总计: {0} {1} |
| Turn the current selection into a function | 将当前选择转换为函数 |
| Type | 类型 |
| Typewriter | 等宽字体 |
| Unable to Edit | 无法编辑 |
| Undo | 撤销 |
| Unknown Rnw weave method '{0}' specified (valid types are {1}) | 指定了未知的 Rnw 编织方法“{0}”（有效类型为 {1}） |
| Unsaved Changes | 未保存的更改 |
| Untitled | 未命名 |
| Untitled Object Explorer | 无标题对象浏览器 |
| (Untitled Slide) | (无标题幻灯片) |
| Untitled Source Viewer | 无标题源查看器 |
| Untitled Text editor | 无标题文本编辑器 |
| Untitled URL Browser | 无标题 URL 浏览器 |
| Use {0}-based line wrapping for this document | 对此文档使用基于 {0} 的自动换行 |
| Use {0}-based line wrapping for this project | 对此项目使用基于 {0} 的自动换行 |
| Use custom figure size | 使用自定义图大小 |
| (Use document default) | (使用文档默认值) |
| Use paged tables | 使用页式表格 |
| Use the current {0} default line wrapping for this document | 对此文档使用当前的 {0} 默认自动换行 |
| Using Code Snippets | 使用代码片段 |
| Value | 值 |
| Variable Name | 变量名称 |
| Verbatim | 原样文本 |
| Warning | 警告 |
| Width (inches): | 宽度( 英寸) : |
| Word Count | 字数统计 |
| Work on a Copy | 使用副本继续编辑 |
| Wrap | 环绕 |
| Wrap at column: | 在此列自动换行: |
| Yank After Cursor | 粘贴到光标后 |
| Yank Before Cursor | 粘贴到光标前 |
| You have unsaved changes to {0}, but another user is editing the file. Do you want to discard your changes and join their edit session, or make your own copy of the file to work on? | 您对 {0} 有未保存的更改，但另一位用户正在编辑该文件。您要放弃更改并加入对方的编辑会话，还是创建该文件的副本后自行编辑？ |
| You must specify a topic name for the new Rd file. | 您必须指定新 Rd 文件的主题名称。 |
| You're actively following another user's cursor in '{0}'. If you close this file, you won't see their cursor until they edit another file. | 您正在“{0}”中跟随另一位用户的光标。 如果关闭此文件，在对方编辑其他文件前，您将无法再看到其光标。 |
| Your edits to the file {0} have not been saved | 您对文件 {0} 的编辑尚未保存 |
| Your edits to the files {0} have not been saved | 您对文件 {0} 的编辑尚未保存 |

[返回目录](#按功能查词)

### 查找和替换

| 英文 | 简体中文 |
| --- | --- |
| {0} occurrences of '{1}' | “{1}”共 {0} 处 |
| {0} occurrences replaced. | 已替换 {0} 处。 |
| All | 全部 |
| All Files | 所有文件 |
| Are you sure you wish to permanently replace all? This will | 确定要永久全部替换吗？此操作将 |
| Case sensitive | 区分大小写 |
| Class | 类 |
| Code Search Error | 代码搜索错误 |
| Common source files (R, C/C++, Markdown, Rnw, Rhtml, JS, YAML) | 常见源文件（R、C/C++、Markdown、Rnw、Rhtml、JS、YAML） |
| Conjecture | 猜想 |
| Corollary | 推论 |
| Custom Filter | 自定义筛选器 |
| Definition | 定义 |
| Enum | 枚举 |
| Enum value | 枚举值 |
| Equation | 公式 |
| Example | 示例 |
| Example: &#42;.R, &#42;.r, &#42;.csv. Separate multiple types with commas. | 示例: &#42;.R, &#42;.r, &#42;.csv. 以逗号分隔多个类型. |
| Exclude files | 排除文件 |
| Exclude files matching pattern | 排除与模式匹配的文件 |
| Exercise | 练习 |
| Figure | 图形 |
| Filter by file or function name | 按文件名或函数名筛选 |
| Find | 查找 |
| Find… | 查找… |
| Find All | 查找所有 |
| Find and Select All | 查找并选中所有 |
| Find And Select All | 查找并选中所有 |
| Find and select all matches | 查找并选中所有匹配项 |
| Find in Files | 在文件中查找 |
| Find in Files… | 在文件中查找… |
| Find in Files Results | 文件查找结果 |
| Finding definition… | 正在查找定义… |
| Finding usages… | 寻找用法… |
| Find Next | 查找下一个 |
| Find next occurrence | 查找下一个匹配项 |
| Find Next Occurrence | 查找下一个匹配项 |
| Find Output Tab | 查找输出标签页 |
| Find Previous | 查找上一个 |
| Find previous occurrence | 查找上一个匹配项 |
| Find Previous Occurrence | 查找上一个匹配项 |
| Find/Replace | 查找/替换 |
| Find / Replace Text… | 查找/替换文本… |
| Find Results | 查找结果 |
| Find source locations where this symbol is used | 查找使用此符号的源位置 |
| Find Usages | 查找用法 |
| Function | 函数 |
| Go to file/function | 转到文件/函数 |
| Go to File/Function | 转到文件/函数 |
| Go To File/Function… | 转到文件/函数… |
| Go To File/Function… | 转到文件或函数… |
| Heading level {0} | {0} 级标题 |
| In selection | 在选择中 |
| Invalid search term. | 无效的搜索内容。 |
| Lemma | 引理 |
| Listing | 代码清单 |
| Macro | 宏 |
| Match case | 匹配大小写 |
| Method | 方法 |
| Namespace | 命名空间 |
| Next | 下一个 |
| (No matches) | (无匹配) |
| No more occurrences. | 没有更多匹配项。 |
| Package documentation | 程序包文档 |
| Package Sources (R/ , src/) | 程序包源文件（R/、src/） |
| Package Tests (tests/) | 程序包测试（tests/） |
| Prev | 上一个 |
| Proposition | 命题 |
| Refresh Find in Files | 刷新文件查找 |
| Refresh Find in Files results | 刷新“在文件中查找”的结果 |
| Regex | 正则表达式 |
| Regular expression | 正则表达式 |
| replace | 替换 |
| Replace | 替换 |
| Replace All | 全部替换 |
| Replace all occurrences | 替换所有匹配项 |
| Replace and Find | 替换并查找 |
| Replace and Find Next | 替换和查找下一个 |
| Replace and find next occurrence | 替换并查找下一个匹配项 |
| Replace results for | 替换结果： |
| Replace results for whole word | 完整单词的替换结果： |
| Replace with: | 替换为: |
| R Scripts | R 脚本 |
| Search tabs | 搜索标签页 |
| Search these files: | 搜索这些文件 : |
| Section | 节 |
| Table | 表格 |
| Test | 测试 |
| Theorem | 定理 |
| Use Selection for Find | 使用所选内容查找 |
| Variable | 变量 |
| Whole word | 全词 |
| with '{0}' and cannot be undone. | 替换为“{0}”，且无法撤销。 |

[返回目录](#按功能查词)

### 运行代码和调试

| 英文 | 简体中文 |
| --- | --- |
| : {0} successful, {1} failed | ：{0} 个成功，{1} 个失败 |
| {0} Tab | {0} 标签页 |
| {0} (with echo) | {0}（带回显） |
| and cannot be undone. | 且无法撤销。 |
| Are you sure you want to cancel the replace? Changes already made will not be reverted. | 确定要取消替换吗？已完成的更改不会还原。 |
| Are you sure you want to remove all the breakpoints in this project? | 确定要移除此项目中的所有断点吗？ |
| Break in Code | 在代码中中断 |
| Breakpoints will be activated when an updated version of the {0} package is loaded | 加载更新版本的 {0} 程序包时将激活断点 |
| Breakpoints will be activated when the file or function is finished executing. | 文件或函数执行完毕后，断点将被激活。 |
| Breakpoints will be activated when the package is built and reloaded. | 构建并重新加载程序包时将激活断点。 |
| Breakpoints will be activated when this file is sourced. | 运行此文件时将激活断点。 |
| Break when any unhandled error occurs | 发生任何未处理错误时中断执行 |
| C++ Tab | C++ 标签页 |
| Cancel | 取消 |
| Clear All Breakpoints | 清除所有断点 |
| Clear All Breakpoints… | 清除全部断点… |
| Clear All Breakpoints… | 清除所有断点… |
| Clear markers | 清除标记 |
| Compiling PDF… | 正在编译 PDF… |
| Continue | 继续 |
| Continue Execution | 继续执行 |
| Continue execution until the next breakpoint is encountered | 继续执行直到遇到下一个断点 |
| Custom Filter Pattern | 自定义筛选模式 |
| Data Output | 数据输出 |
| Data Output Pane | 数据输出窗格 |
| Data Output Tab | 数据输出标签页 |
| Debugging Help | 调试帮助 |
| Debug lines may not match because the editor contents have changed. | 编辑器内容已更改，调试行可能不再匹配。 |
| Debug location is approximate because the source is not available. | 由于源代码不可用，调试位置仅为近似位置。 |
| Diagnostics | 诊断 |
| Dump Editor Contents… | 导出编辑器内容… |
| Error | 错误 |
| Error Disconnecting Account | 断开账户出错 |
| Error Inspector | 错误检查器 |
| Error Terminating Tests | 终止测试出错 |
| Execute | 执行 |
| Execute Code From Current Line to End of Document | 执行从当前行到文档末尾的代码 |
| Execute Code up to Current Line | 执行到当前行为止的代码 |
| Execute Current Code Section | 执行当前代码节 |
| Execute Current Line | 执行当前行 |
| Execute Current Paragraph | 执行当前段落 |
| Execute Current Statement | 执行当前语句 |
| Execute Next Line | 执行下一行 |
| Execute the current paragraph of code, delimited by blank lines. | 执行以空白行分隔的当前代码段落。 |
| Execute the entire R statement which contains the cursor. | 执行包含光标的全部 R 语句。 |
| Execute the line which contains the cursor | 执行包含光标的行 |
| Execute the next line of code | 执行下一行代码 |
| Execute the remainder of the current function or loop | 执行当前函数的剩余部分或循环 |
| Executing Python | 执行 Python |
| Exit debug mode | 退出调试模式 |
| Finish Function/Loop | 完成函数/循环 |
| Finish Function/Loop | 完成函数或循环 |
| Guide to debugging features | 调试特性指南 |
| Hide Traceback | 隐藏追踪 |
| Import Editor Contents… | 导入编辑器内容… |
| in | ，位置： |
| Interrupt and Clear Output | 中断和清除输出 |
| Interrupt R | 中断 R |
| Interrupt R Session | 中断 R 会话 |
| Invisible character {0} | 不可见字符 {0} |
| Markers | 标记 |
| Markers Tab | 标记标签页 |
| Message Only | 仅显示消息 |
| More than 1000 matching lines were found. Only the first 1000 lines are shown. | 找到超过 1,000 个匹配行，仅显示前 1,000 行。 |
| Next | 下一个 |
| (No markers) | (无标记) |
| Non-ASCII character {0} looks like '{1}' | 非 ASCII 字符 {0} 的外形与“{1}”相似 |
| (No results found) | (无结果) |
| Print the error message when an unhandled error occurs | 未处理错误发生时打印错误消息 |
| Raise Exception | 触发异常 |
| Raise Exception JS | 触发 JavaScript 异常 |
| remove | 删除 |
| Remove all the breakpoints in the current project | 删除当前项目中的所有断点 |
| Render | 渲染 |
| Re-Run Previous | 重新运行上一项 |
| Re-Run Previous Code Execution | 重新运行上一次执行的代码 |
| Re-run the previous code region | 重新运行上一个代码区域 |
| Rerun with Debug | 在调试模式下重新运行 |
| Restarting RStudio | 重新启动 RStudio |
| Restart R | 重启 R |
| Restart R and Clear Output | 重启 R 并清除输出 |
| Restart Required | 需要重新启动 |
| Restart R Session | 重启 R 会话 |
| Restart R session and clear chunk output | 重新启动 R 会话并清除代码块输出 |
| Restart R Session and Clear Chunk Output | 重新启动 R 会话并清除代码块输出 |
| Results for | 查找结果： |
| Results for whole word | 完整单词的结果： |
| Run | 运行 |
| Run All | 全部运行 |
| Run All Code in Current Source File | 运行当前源文件中的全部代码 |
| Run all of the code in the source file | 运行源文件中的所有代码 |
| Run Code Section | 运行代码节 |
| Run Current Function Definition | 运行当前函数定义 |
| Run Current Line or Selection | 运行当前行或选区 |
| Run Current Line or Selection (Without Moving Cursor) | 运行当前行或选区（不移动光标） |
| Run From Beginning To Line | 从开头运行到当前行 |
| Run From Line to End | 从当前行运行到末尾 |
| Run from the beginning of the source file up through the current line | 从源文件开始运行到当前行 |
| Run from the current line through the end of the source file | 从当前行运行到源文件的末尾 |
| Run Function Definition | 运行函数定义 |
| Run Line(s) without moving cursor | 运行行且不移动光标 |
| Run Script | 运行脚本 |
| Run Section | 运行代码节 |
| Run Selected Line(s) | 运行所选行 |
| Run the code section that contains the cursor | 运行包含光标的代码区域 |
| Run the current line or selection | 运行当前行或所选内容 |
| Run the current line or selection without moving the cursor | 运行当前行或选区，但不移动光标 |
| Run the top-level function definition, if any, that contains the cursor | 运行光标所在的顶层函数定义（如果有） |
| Search in: | 搜索范围 : |
| Set or remove a breakpoint on the current line of code | 设置或删除当前代码行上的断点 |
| Show Guide on Debugging with RStudio | 显示 RStudio 调试指南 |
| Show the error inspector when an unhandled error occurs | 未处理错误发生时显示错误检查器 |
| Show Traceback | 显示调用栈 |
| Source | 运行脚本 |
| Source Cpp | 编译 C++ |
| Source on Save | 保存时运行脚本 |
| Source Script | 运行脚本 |
| Source the active document | 运行当前文档 |
| Source the contents of the active document | 运行当前文档的内容 |
| Source the contents of the active document (with echo) | 执行当前文档的内容（显示命令） |
| Source with Echo | 运行并回显 |
| Sourcing Python scripts | 运行 Python 脚本 |
| SQL Results | SQL 结果 |
| Step Into Function | 步入子函数 |
| Step Into Function | 进入函数 |
| Step into the current function call | 步入当前函数调用 |
| Stop | 停止 |
| Stop Debugging | 停止调试 |
| Stop find in files | 停止在文件中查找 |
| Stop replace | 停止替换 |
| Stop Running Compiles | 停止运行编译 |
| Switch active marker list | 切换活动标记列表 |
| Terminating PDF compilation… | 正在终止 PDF 编译… |
| Terminating Tests… | 正在终止测试… |
| Tests | 测试 |
| There is a PDF compilation currently running. If you {0} it will be terminated. Are you sure you want to stop the running PDF compilation? | 当前有 PDF 编译任务正在运行。如果{0}，该任务将被终止。确定要停止正在运行的 PDF 编译吗？ |
| Toggle Breakpoint | 切换断点 |
| Toggle Breakpoint on Current Line | 切换当前行的断点 |
| Unable to terminate PDF compilation. Please try again. | 无法终止 PDF 编译，请重试。 |
| Unable to terminate tests. Please try again. | 无法终止测试，请重试。 |
| View error or warning within the log file | 在日志文件中查看错误或警告 |
| View Log | 查看日志 |
| View test results | 查看测试结果 |
| View the LaTeX compilation log | 查看 LaTeX 编译日志 |
| with | ，替换为： |
| You must specify a directory to search. | 您必须指定要搜索的目录。 |
| You need to restart RStudio in order for these changes to take effect. Do you want to do this now? | 需要重新启动 RStudio 才能使这些更改生效。是否立即重启？ |

[返回目录](#按功能查词)

### 控制台和历史

| 英文 | 简体中文 |
| --- | --- |
| {0} moves focus to the most recent Console error | 按 {0} 将焦点移至控制台中最近的错误 |
| active binding | 活动绑定 |
| Are you sure you want to clear all history entries? | 确定要清除所有历史记录条目吗？ |
| Are you sure you want to remove the selected entries from the history? | 确定要从历史记录中删除所选条目吗？ |
| argument | 参数 |
| array | 数组 |
| Automatically | 自动 |
| Back | 后退 |
| class | 类 |
| Clear All… | 全部清除… |
| Clear all history entries | 清空全部历史记录 |
| Clear console | 清除控制台中内容 |
| Clear Console | 清空控制台 |
| Clearing history… | 正在清除历史记录… |
| Code Completion | 代码补全 |
| column | 列 |
| Completion messages | 补全消息 |
| Completions | 补全列表 |
| Confirm Clear History | 确认清除历史 |
| Confirm Remove Entries | 确认删除条目 |
| Console | 控制台 |
| Console: Activate Julia | 控制台：激活 Julia |
| Console: Activate Python | 控制台: 激活 Python |
| Console: Activate R | 控制台: 激活 R |
| Console cleared | 控制台已清空 |
| Console command (requires restart) | 控制台命令（需要重启） |
| Console history | 控制台历史记录 |
| Console History | 控制台历史记录 |
| Console History Context | 控制台历史记录上下文 |
| Console History Search Results | 控制台历史记录搜索结果 |
| Console Output | 控制台输出 |
| Console output (requires restart) | 控制台输出（需要重启） |
| Console Tab | 控制台标签页 |
| Console Tab Debug | 控制台调试标签页 |
| Console Tab Job Progress | 控制台任务进度 |
| Console Tab Second | 第二个控制台标签页 |
| constructor | 构造函数 |
| Could not move focus to the Console error | 无法将焦点移至控制台错误 |
| Could not move focus to the Console output | 无法将焦点移至控制台输出 |
| data frame | 数据框 |
| Data preview | 数据预览 |
| Data Preview | 数据预览 |
| Data Preview: | 数据预览 : |
| dataset | 数据集 |
| data.table symbol | data.table 符号 |
| Delay before completing code (ms) | 显示代码补全前的延迟（毫秒） |
| destructor | 析构函数 |
| &#91;Detected output overflow; buffering the next {0} lines of output&#93; | &#91;检测到输出溢出；正在缓冲接下来的 {0} 行输出&#93; |
| Dismiss History Context | 关闭历史记录上下文 |
| Dismiss History Results | 关闭历史记录结果 |
| Done | 完成 |
| End: | 结束 : |
| enum | 枚举 |
| enum value | 枚举值 |
| environment | 环境 |
| Error | 错误 |
| Error: {0} | 错误 : {0} |
| Error: {0} | 错误：{0} |
| Error fetching R version | 获取 R 版本时出错 |
| Error Retrieving Help | 获取帮助出错 |
| Error Searching for Function | 查找函数出错 |
| Error While Retrieving History | 获取历史时出错 |
| Executing Julia code | 正在执行 Julia 代码 |
| Executing Python code | 执行 Python 代码 |
| file | 文件 |
| Filter command history | 筛选命令历史记录 |
| Find in Console | 在控制台中查找 |
| Finding definition… | 正在查找定义… |
| Focus Console Output | 聚焦控制台输出 |
| Focus Last Console Error | 聚焦控制台中最近的错误 |
| folder | 文件夹 |
| function | 函数 |
| Help | 帮助 |
| help topic | 帮助主题 |
| History | 历史 |
| History Entry Table | 历史条目表 |
| History Tab | 历史标签页 |
| Include all function arguments in completion list | 在补全列表中包含所有函数参数 |
| Insert Command into Document | 在文档中插入命令 |
| Insert into Source | 插入到源代码 |
| Insert the selected commands into the current document (Shift+Enter) | 将所选命令插入当前文档（Shift+Enter） |
| Interrupt Julia | 中断 Julia |
| Interrupt Python | 中断 Python |
| Interrupt R | 中断 R |
| Julia Disabled | Julia 已禁用 |
| Julia integration has been disabled by the administrator. | 管理员已禁用 Julia 集成。 |
| keyword | 关键字 |
| list | 列表 |
| Load {0} more entries | 再加载 {0} 个条目 |
| Load History | 加载历史记录 |
| Load History… | 加载历史记录… |
| Load history from an existing file | 从现有文件加载历史记录 |
| Load more entries… | 加载更多条目… |
| macro | 宏 |
| Manually (Ctrl+Space) | 手动（Ctrl+Space） |
| Manually (Tab, Ctrl + Space) | 手动（Tab、Ctrl+Space） |
| Maximum lines in R console | R 控制台中的最大行数 |
| Maximum lines of output to keep in the console: | 控制台最多保留的输出行数： |
| namespace | 命名空间 |
| Never | 从不 |
| No Console error to focus | 控制台中没有可聚焦的错误 |
| No Console output to focus | 控制台中没有可聚焦的输出 |
| No history entries currently selected. | 当前未选择任何历史记录条目。 |
| (No matches) | (无匹配) |
| (No matching commands) | (无匹配命令) |
| … Not all items shown | … 未显示全部项目 |
| Not all items shown | 部分项目未显示 |
| Number of characters for code completion | 触发代码补全的字符数 |
| object | 对象 |
| Opening help… | 正在打开帮助… |
| option | 选项 |
| package | 程序包 |
| Position {0} | 位置 {0} |
| Press F1 for additional help | 按 F1 获取更多帮助 |
| Remove Entries… | 删除条目… |
| Remove the selected history entries | 删除所选历史记录 |
| Removing items… | 正在删除条目… |
| Retrieve Completions | 获取补全 |
| R History | R 历史 |
| Save History As | 历史记录另存为 |
| Save History As… | 历史记录另存为… |
| Save history into a file | 将历史记录保存到一个文件中 |
| Searching for definition… | 正在搜索定义… |
| Search results: {0} | 搜索结果: {0} |
| Send Command to Console | 向控制台发送命令 |
| Send the selected commands to the R console (Enter) | 将所选命令发送到 R 控制台（Enter） |
| Send to Console | 发送到控制台 |
| Session Suspended | 会话已暂停 |
| Show code completions at the current cursor location | 在当前光标位置显示代码补全 |
| Show command in original context | 在原上下文中显示命令 |
| Show In Context | 在上下文中显示 |
| Showing command in context | 在上下文中显示命令 |
| snippet | 代码片段 |
| Start: | 开始 : |
| string | 字符串 |
| struct | 结构体 |
| The Julia console is turned off. Turn it on with "Enable the Julia console" in the Command Palette. | Julia 控制台已关闭。请在命令面板中选择“启用 Julia 控制台”将其开启。 |
| The maximum number of lines of output to keep in the console scrollback buffer. Very long lines are stored in chunks and may count as more than one line, so slightly fewer lines than this may be restored when a session resumes. | 控制台回滚缓冲区最多保留的输出行数。特别长的行会分段存储，可能计为多行，因此恢复会话时实际恢复的行数可能略少。 |
| The most recent Console error has no actions | 控制台中最近的错误没有可用操作 |
| The number of characters in a symbol that can be entered before completions are offered. | 输入符号中的多少个字符后提供补全建议。 |
| The number of milliseconds to wait before offering code suggestions. | 在提供代码建议前等待的毫秒数。 |
| To Console | 发送至控制台 |
| Too much console output to announce. | 控制台输出过多，无法朗读。 |
| To Source | 发送到源代码 |
| (unknown) | (未知) |
| Use code completion for other languages | 其他语言使用代码补全 |
| Use code completion for R | 对 R 使用代码补全 |
| variable | 变量 |
| vector | 向量 |
| When set, RStudio will include all function arguments in the completion list, even if those arguments have already appeared to be used in the current function invocation. | 设置后，RStudio 会在补全列表中包含所有函数参数，即使这些参数看起来已在当前函数调用中使用。 |
| When to use auto-completion for other languages (such as JavaScript and SQL) in the RStudio code editor. | 何时在 RStudio 代码编辑器中为 JavaScript、SQL 等其他语言使用自动补全。 |
| When to use auto-completion for R code in the RStudio code editor. | 何时在 RStudio 代码编辑器中为 R 代码使用自动补全。 |
| When triggered | 触发时 |
| When triggered ($, ::) | 触发时（$、::） |
| YAML key | YAML 键 |
| YAML value | YAML 值 |

[返回目录](#按功能查词)

### 终端

| 英文 | 简体中文 |
| --- | --- |
| &lt;Not applicable&gt; | &lt;不适用&gt; |
| {0} (busy) | {0}（忙碌） |
| {0}Error: {1}{2} | {0}错误: {1}{2} |
| Append Buffer | 追加缓冲区内容 |
| Are you sure you want to close all terminals? Any running jobs will be stopped | 确定要关闭所有终端吗？所有正在运行的任务都将停止。 |
| Are you sure you want to exit the terminal named "{0}"? Any running jobs will be terminated. | 确定要退出名为“{0}”的终端吗？所有正在运行的任务都将终止。 |
| Browser: | 浏览器: |
| Busy: | 忙碌: |
| Cancel | 取消 |
| Caption: | 说明: |
| Change terminal session name | 更改终端会话的名称 |
| Channel type not implemented | 尚未实现此通道类型 |
| Clearing Buffer | 清空缓冲区 |
| Clearing Final Line of Buffer | 清除缓冲区的最后一行 |
| Clear terminal | 清除终端 |
| Clear Terminal Buffer | 清除终端缓冲 |
| Clear Terminal Buffer | 清空终端缓冲区 |
| Close | 关闭 |
| Close {0} | 关闭 {0} |
| Close All Terminals | 关闭所有终端 |
| Close current terminal session | 关闭当前终端会话 |
| Close Terminal | 关闭终端 |
| Cmd+Click to open {0} | 按住 Cmd 并点击以打开 {0} |
| Cols x Rows ' | 列数 × 行数: |
| Command Prompt | 命令提示符 |
| Connected with RPC | 已通过 RPC 连接 |
| Connection Information | 连接信息 |
| Connect WebSocket: | 连接 WebSocket: |
| Copy current terminal's buffer to a new editor buffer | 将当前终端缓冲区复制到新的编辑器缓冲区 |
| Copy Terminal to Editor | 复制终端到编辑器 |
| Copy Terminal to Editor | 将终端内容复制到编辑器 |
| Create a new terminal | 创建一个新的终端 |
| Ctrl+Click to open {0} | 按住 Ctrl 并点击以打开 {0} |
| Current Terminal Session Information | 当前终端会话信息 |
| Custom | 自定义 |
| Default | 默认 |
| Desktop: | 桌面版: |
| Disconnected | 已断开连接 |
| Empty Terminal caption | 终端标题为空 |
| Error | 错误 |
| &#91;Exit code: | &#91;退出代码: |
| Exit Code: | 退出代码: |
| Failed to switch to RPC: | 切换到 RPC 失败: |
| Full screen: client= | 全屏: client= |
| Global Terminal Information | 全局终端信息 |
| Go to Current Directory | 转到当前目录 |
| Handle: | 句柄: |
| Interactive: | 交互模式: |
| Interrupt Current Terminal | 中断当前终端 |
| Interrupting child | 正在中断子进程 |
| Loaded TerminalSessions: | 已加载的终端会话: |
| Local-echo: | 本地回显: |
| Local-echo Match Failures | 本地回显匹配失败 |
| Make file paths in Terminal clickable | 允许点击终端中的文件路径 |
| Move Focus to Terminal | 将焦点移到终端 |
| Name already in use | 名称已被使用 |
| New Terminal | 新建终端 |
| Next Terminal | 下一个终端 |
| Next Terminal | 下一终端 |
| No Terminal ConsoleProcess received from server | 未从服务器收到终端 ConsoleProcess |
| Open file paths with Cmd+Click | 按住 Cmd 并点击以打开文件路径 |
| Open file paths with Ctrl+Click | 按住 Ctrl 并点击以打开文件路径 |
| Open New Terminal at File Location | 在文件位置打开新终端 |
| Open New Terminal Here | 在此处打开新终端 |
| Permanently Disconnected | 已永久断开连接 |
| Platform: | 平台: |
| Please enter a unique name. | 请输入一个未被使用的名称。 |
| Please enter the new terminal name: | 请输入新的终端名称: |
| Previous Terminal | 上一个终端 |
| &#91;Process completed&#93; | &#91;进程已完成&#93; |
| Rename Terminal | 重命名终端 |
| Restarted: | 已重启: |
| Send Ctrl+C to Current Terminal | 将 Ctrl+C 发送到当前终端 |
| Send Filename to Terminal | 将文件名发送到终端 |
| Send Interrupt | 发送中断 |
| Send Selection to Terminal | 将选区发送到终端 |
| Send the current line or selection to terminal | 将当前行或选区发送到终端 |
| Send to Terminal | 发送到终端 |
| Sequence: | 序号: |
| Session Created: | 会话创建时间: |
| Shiny Terminate Failed | Shiny 终止失败 |
| Show info on current terminal | 显示当前终端的信息 |
| Show next terminal | 显示下一个终端 |
| Show previous terminal | 显示上一个终端 |
| Switched to RPC | 已切换到 RPC |
| System Information | 系统信息 |
| Terminal | 终端 |
| Terminal Buffer (Server) | 终端缓冲区（服务器） |
| Terminal Creation Failure | 创建终端失败 |
| Terminal Diagnostics | 终端诊断 |
| Terminal Diagnostics… | 终端诊断… |
| Terminal executable: | 终端可执行文件 : |
| Terminal Failed to Connect | 终端连接失败 |
| Terminal failed to connect. Please try again. | 终端连接失败，请重试。 |
| Terminal jobs will be terminated. Are you sure? | 终端任务将被终止。确定要继续吗？ |
| Terminal List Count: | 终端列表数量: |
| Terminal Options… | 终端选项… |
| Terminal Reconnection Failure | 终端重新连接失败 |
| Terminal Tab | 终端标签页 |
| Terminate | 终止 |
| The R session and the terminal are currently busy. | R 会话和终端当前都正忙。 |
| The Shiny document {0} needs to be stopped before the document can be rendered. | 必须先停止 Shiny 文档 {0}，才能渲染该文档。 |
| The terminal is currently busy. | 终端当前正忙。 |
| The terminal is currently busy. {0} | 终端当前正忙。{0} |
| Timed out waiting for user input to be written, no longer holding later input | 等待写入用户输入超时，后续输入将不再等待 |
| Timeout connecting via WebSockets, switching to RPC | 通过 WebSocket 连接超时，正在切换到 RPC |
| Title: | 标题: |
| Track Env: | 跟踪环境: |
| Tried to switch to unknown terminal handle. | 尝试切换到未知的终端句柄。 |
| Unable to discover websocket protocol | 无法确定 WebSocket 协议 |
| Undetermined Terminal sequence | 无法确定终端序号 |
| Unknown | 未知 |
| User command | 用户命令 |
| WebSocket closed | WebSocket 已关闭 |
| WebSocket connected | WebSocket 已连接 |
| WebSocket connect error, switching to RPC | WebSocket 连接出错，正在切换到 RPC |
| WebSocket did not accept user input, switching to RPC | WebSocket 未接受用户输入，正在切换到 RPC |
| WebSockets: | WebSocket: |
| WebSocket stopped answering keep-alives, switching to RPC | WebSocket 未响应心跳检测，正在切换到 RPC |
| Whether file paths displayed in the Terminal tab can be opened with Ctrl+Click (Cmd+Click on macOS). | 是否允许按住 Ctrl 并点击“终端”选项卡中的文件路径来打开文件（macOS 上按住 Cmd 并点击）。 |
| Working Dir: | 工作目录: |
| Zombie: | 僵死进程: |
| Zombie, not reconnecting | 进程已僵死，不再重新连接 |

[返回目录](#按功能查词)

### 后台任务

| 英文 | 简体中文 |
| --- | --- |
| {0}: Chunks Currently Executing | {0}: 当前正在执行的代码块 |
| {0} jobs | {0} 任务 |
| {0} selection | {0} 个选中项 |
| are unfinished background jobs. | 有未完成的后台任务。 |
| Are you sure you want to remove completed background jobs from the list of jobs? Once removed, background jobs cannot be recovered. | 确定要从任务列表中移除已完成的后台任务吗？ 移除后将无法恢复这些后台任务。 |
| Background Jobs | 后台任务 |
| Background Jobs Still Running | 后台任务仍在运行 |
| Background Jobs Tab | 后台任务标签页 |
| Cancel | 取消 |
| Cancelled | 已取消 |
| Cannot retrieve job output | 无法获取任务输出 |
| Can't execute {0} | 无法执行 {0} |
| Clean up all completed background jobs | 清理所有已完成的后台任务 |
| Clear Background Jobs | 清除后台任务 |
| Copy job results: | 复制任务结果： |
| Current selection | 当前选择 |
| (Don't copy) | (不复制) |
| Environment | 环境 |
| Failed | 失败 |
| Idle | 空闲 |
| In Background Job | 在后台任务中 |
| is an unfinished background job. | 有一个未完成的后台任务。 |
| Job has not emitted output | 任务未输出 |
| No background jobs are currently running | 当前没有正在运行的后台任务 |
| Quitting the session will terminate these jobs. | 退出会话将终止这些后台任务。 |
| Remove Completed Background Jobs | 移除已完成的后台任务 |
| Remove jobs | 移除任务 |
| Replay job | 重新运行任务 |
| R Script | R 脚本 |
| RStudio cannot execute '{0}' because this notebook is already executing code. Interrupt R, or wait for execution to complete. | RStudio 无法执行“{0}”，因为此笔记本已在执行代码。请中断 R，或等待执行完成。 |
| Run a background local job | 运行一个后台本地任务 |
| Run a job on a cluster | 在集群上运行任务 |
| Run job with copy of global environment | 使用全局环境的副本运行任务 |
| Running | 正在运行 |
| Run Script as Background Job | 将脚本作为后台任务运行 |
| Run Selection as Background Job | 将所选内容作为后台任务运行 |
| Run Selection as Workbench Job | 将所选内容作为 Workbench 任务运行 |
| Run the current R script as a background job | 将当前 R 脚本作为后台任务运行 |
| Run the current R script on a cluster | 在集群上运行当前 R 脚本 |
| Run the selected code as a background job | 将所选代码作为后台任务运行 |
| Run the selected code as a Workbench job | 将所选代码作为 Workbench 任务运行 |
| Script Paths | 脚本路径 |
| Select Background Job | 选择后台任务 |
| Sort by Job State | 按任务状态排序 |
| Sort by Submission Time | 按提交时间排序 |
| Sort Workbench jobs by current state | 按当前状态排序 Workbench 任务 |
| Sort Workbench jobs by time submitted | 按提交时间排序 Workbench 任务 |
| Source as Background Job… | 作为后台任务运行脚本… |
| Source as Workbench Job… | 作为 Workbench 任务运行脚本… |
| Start | 开始 |
| Start Background Job | 启动后台任务 |
| Start Background Job… | 启动后台任务… |
| Start Workbench Job | 开始 Workbench 任务 |
| Start Workbench Job… | 启动 Workbench 任务… |
| Stop background job | 停止后台任务 |
| Succeeded | 已成功 |
| Terminate Jobs | 终止任务 |
| The Background Jobs tab cannot be closed while there {0} Wait until all background jobs have completed. | “后台任务”标签页暂时无法关闭，因为仍{0} 请等待所有后台任务完成。 |
| The following {0} jobs are still running. | 以下 {0} 个任务仍在运行。 |
| The following job is still running. | 以下后台任务仍在运行。 |
| To global environment | 复制到全局环境 |
| To results object in global environment | 复制到全局环境中的结果对象 |
| Unknown {0} | 未知（{0}） |
| View all background jobs | 查看所有后台任务 |
| Waiting | 等待中 |
| Workbench Jobs | Workbench 任务 |
| Working Directory | 工作目录 |

[返回目录](#按功能查词)

### 键盘快捷键

| 英文 | 简体中文 |
| --- | --- |
| Accessibility | 辅助功能 |
| Are you sure you want to reset keyboard shortcuts to their default values? This action cannot be undone. | 确定要将键盘快捷键重置为默认值吗？此操作无法撤销。 |
| Block Indent | 增加代码块缩进 |
| Block Outdent | 减少代码块缩进 |
| Build | 构建 |
| Center Selection | 将选区居中显示 |
| Clear Recently Executed Command List | 清除最近执行的命令列表 |
| Command Disabled | 命令已禁用 |
| Command Execution Failed | 命令执行失败 |
| Command Not Available | 命令不可用 |
| Command Palette Cleared | 命令面板已清除 |
| commands found, press up and down to navigate | 找到命令，按上下方向键导航 |
| Completion | 补全 |
| Copy Lines Down | 向下复制行 |
| Copy Lines Up | 向上复制行 |
| Cut or Delete | 剪切或删除 |
| Debug | 调试 |
| Decrement Number at Cursor | 递减光标处的数值 |
| Delete | 删除 |
| Diagnostics | 诊断 |
| Down | 下方向键 |
| Duplicate Selection | 复制所选内容 |
| Editing | 编辑 |
| Editor | 编辑器 |
| Execute | 执行 |
| Expand Selection down a Page | 向下扩展选区一页 |
| Expand Selection Up a Page | 向上扩展选区一页 |
| Expand to Line | 扩展选区至整行 |
| Expand To Matching | 扩展选区至匹配括号 |
| Files | 文件 |
| Find | 查找 |
| Find Next | 查找下一处 |
| Find Previous | 查找上一处 |
| Fold | 折叠 |
| Fold All | 折叠全部 |
| Fold Other | 折叠其他区域 |
| Forward Delete | 向前删除 |
| Go To End Of Current Scope | 移至当前作用域末尾 |
| Go to End of Document | 移至文档末尾 |
| Go to End of Line | 移至行尾 |
| Go To Line | 转到指定行 |
| Go to Next Character | 移至下一个字符 |
| Go to Previous Word | 移至上一个单词 |
| Go To Start Of Current Scope | 移至当前作用域开头 |
| Go to Start of Document | 移至文档开头 |
| Go to Start of Line | 移至行首 |
| Help | 帮助 |
| History | 历史 |
| Import | 导入 |
| Increment Number at Cursor | 递增光标处的数值 |
| Indent | 增加缩进 |
| Join Lines | 合并行 |
| Jump to Matching Bracket | 跳转至匹配括号 |
| Keyboard Shortcut Quick Reference | 键盘快捷键速查 |
| Keyboard Shortcuts | 键盘快捷键 |
| Keyboard Shortcuts… | 键盘快捷键… |
| Keyboard Shortcuts Help | 键盘快捷键帮助 |
| Left | 左方向键 |
| Main Menu (Server) | 主菜单（服务器） |
| Matching commands and settings | 匹配的命令和设置 |
| Modify keyboard shortcuts | 修改键盘快捷键 |
| Modify Keyboard Shortcuts… | 修改键盘快捷键… |
| Move Cursor Down a Page | 光标向下移动一页 |
| Move Cursor Up a Page | 光标向上移动一页 |
| Move Downwards one Line | 向下移动一行 |
| Move Lines Down | 下移代码行 |
| Move Lines Up | 上移代码行 |
| Move to Next Word | 移至下一个单词 |
| Move to Previous Character | 移至上一个字符 |
| Move Upwards One Line | 向上移动一行 |
| Multi-gesture shortcut pending | 等待多键快捷键的后续按键 |
| No results found. | 未找到结果。 |
| Off | 关 |
| On | 开 |
| Open Command Palette | 打开命令面板 |
| Open Link | 打开链接 |
| Other | 其他 |
| Outdent | 减少缩进 |
| Overwrite | 切换覆盖输入模式 |
| Package Development | 程序包开发 |
| Panes | 窗格 |
| Redo | 重做 |
| Remove Line | 删除行 |
| Remove to End of Line | 删除至行尾 |
| Remove to Line End (Including Selection) | 删除选区及其所在行的后部 |
| Remove to Line Start (Including Selection) | 删除选区及其所在行的前部 |
| Remove to Start of Line | 删除至行首 |
| Remove Word Left | 删除左侧单词 |
| Remove Word Right | 删除右侧单词 |
| Reset Keyboard Shortcuts | 重置键盘快捷键 |
| Resetting Keyboard Shortcuts… | 正在重置键盘快捷键… |
| Right | 右方向键 |
| Scroll Down a Line | 向下滚动一行 |
| Scroll Up a Line | 向上滚动一行 |
| Scroll View Down a Page | 向下滚动一页 |
| Scroll View Up a Page | 向上滚动一页 |
| Search commands and settings | 搜索命令和设置 |
| Search for commands and settings | 搜索命令和设置 |
| Select All | 全选 |
| Select Line Downwards | 向下选择一行 |
| Select Line Upwards | 向上选择一行 |
| Select Next Character | 选择下一个字符 |
| Select Next Word | 选择下一个单词 |
| Select Or Find Next | 选择单词或查找下一处 |
| Select Or Find Previous | 选择单词或查找上一处 |
| Select Previous Character | 选择上一个字符 |
| Select Previous Word | 选择上一个单词 |
| Select to Beginning of Document | 选择至文档开头 |
| Select to End of Document | 选择至文档末尾 |
| Select to End of Line | 选择至行尾 |
| Select to Line Start | 选择至行首 |
| Select to Matching Bracket | 选择至匹配括号 |
| Select to Start of Line | 选择至行首 |
| Setting | 设置 |
| Shortcut | 快捷方式 |
| Shortcut not bound | 未绑定快捷键 |
| Shortcuts | 快捷键 |
| Show Command Palette | 显示命令面板 |
| Show Keyboard Shortcut Commands | 显示键盘快捷键命令 |
| Sort Lines | 对行排序 |
| Source Control | 版本控制 |
| Source Editor | 源编辑器 |
| Source Navigation | 源代码导航 |
| Space | 空格 |
| Split Line | 拆分行 |
| Tabs | 标签页 |
| The command '{0}' cannot be used right now. It may be unavailable in this project, file, or view. | 命令“{0}”现在无法使用。该命令可能不适用于当前项目、文件或视图。 |
| The command '{0}' could not be executed. {1} | 无法执行命令“{0}”。 {1} |
| The command '{0}' does not exist. | 命令“{0}”不存在。 |
| The command '{0}' is not currently available. | 命令“{0}”当前不可用。 |
| The Command Palette's list of recently used items has been cleared. | 已清除命令面板中的最近使用项目列表。 |
| Toggle Comment | 切换注释 |
| Toggle Fold Widget | 切换当前区域折叠 |
| Toggle Parent Fold Widget | 切换上级区域折叠 |
| To Lower Case | 转换为小写 |
| To Upper Case | 转换为大写 |
| Transpose Letters | 交换相邻字符 |
| Tutorial | 教程 |
| Tutorial Popout | 在独立窗口中打开教程 |
| Type shortcuts to see if they are bound to a command. Close this message bar when done. | 按下快捷键可查看它是否已绑定到命令。完成后请关闭此消息栏。 |
| Undo | 撤销 |
| Unfold | 展开 |
| Unfold All | 展开全部 |
| Up | 上方向键 |
| Use Keyboard Shortcut | 使用键盘快捷键 |
| use keyboard shortcuts for: | 使用键盘快捷键 : |
| View | 视图 |
| Viewer | 查看器 |
| Viewer Popout | 在独立窗口中打开查看器 |
| Workbench | 工作台 |

[返回目录](#按功能查词)

### Vim 快捷键

| 英文 | 简体中文 |
| --- | --- |
| {0} is a folder, not a file. | {0} 是文件夹，无法作为文件打开。 |
| Actions | 操作 |
| Add new tab, for file | 为 文件 新建标签页 |
| Back, forward by paragraph | 向后、向前移动一个段落 |
| Back to beginning, end of previous word | 移至上一个单词的开头、结尾 |
| Begin, end recording macro to register | 开始、结束将宏录制到寄存器 |
| Change character, line | 修改字符、行 |
| Change current line | 修改当前行 |
| Change (cut, insert) text | 修改（剪切并插入）文本 |
| Change to end of line | 修改至行尾 |
| Close all tabs | 关闭所有标签页 |
| Close tab | 关闭标签页 |
| Copy/paste to/from register | 复制到寄存器或从寄存器粘贴 |
| Create mark x at cursor | 在光标处创建标记 x |
| Delete current line | 删除当前行 |
| Delete current, previous character | 删除当前字符、前一个字符 |
| Delete (cut) text | 删除（剪切）文本 |
| Delete to end of line | 删除至行尾 |
| Down, up (by screen lines) | 向下、向上移动（按屏幕行） |
| Evaluate R expression | 执行 R 表达式 |
| Ex Commands | Ex 命令 |
| Forward, backward to before character x | 向前、向后移至字符 x 之前 |
| Forward, backward to character x | 向前、向后移至字符 x |
| Forward to beginning, end of next word | 移至下一个单词的开头、结尾 |
| Go to line N | 转到第 N 行 |
| Go to next, previous search match | 转到下一个、上一个搜索结果 |
| Go to previous, next tab | 转到上一个、下一个标签页 |
| Increment, decrement next number | 递增、递减下一个数字 |
| Indent text | 缩进文本 |
| Indent, unindent lines | 增加、减少行缩进 |
| Insert contents of file | 插入文件内容 |
| Insert line after, before current | 在当前行之后、之前插入一行 |
| Insert text after cursor, line | 在光标、行之后插入文本 |
| Insert text before cursor, line | 在光标、行之前插入文本 |
| Invert current line case | 反转当前行的字母大小写 |
| Invert text case | 反转文本的字母大小写 |
| Join line with next | 与下一行合并 |
| Leave insert mode | 退出插入模式 |
| Left, down, up, right | 向左、向下、向上、向右移动 |
| Macros | 宏 |
| Operator Motions | 操作符移动 |
| Operators | 操作符 |
| Other | 其他 |
| Paste after, before cursor | 在光标之后、之前粘贴 |
| Perform operation N times | 执行操作 N 次 |
| Reflow text | 重新排版文本 |
| Registers | 寄存器 |
| Repeat last f/t command forward, backward | 向前、向后重复上一次 f/t 命令 |
| Repeat last operation | 重复上一次操作 |
| Replace character | 替换字符 |
| Replace in selection | 在选区中替换 |
| Replace (overwrite) mode | 替换（覆盖）模式 |
| Replace text with rep in file | 在文件中将文本替换为 rep |
| Replay macro in register | 重放寄存器中的宏 |
| Reselect last selection | 重新选择上一次选区 |
| RStudio does not support % (current file) or # (alternate file) in Vim file names: {0}. To use either character in a file name, put a backslash before it. | RStudio 不支持在 Vim 文件名中使用 %（当前文件）或 #（备用文件）：{0}。如需在文件名中使用这些字符，请在字符前加上反斜杠。 |
| Save, save and quit, without prompt | 保存、保存并退出（不提示） |
| Scroll current line to center, top, bottom | 滚动当前行至屏幕中央、顶部、底部 |
| Scroll down, up | 向下、向上滚动 |
| Scrolling | 滚动 |
| Search forward, back for text | 向前、向后搜索文本 |
| Search forward, back for text under cursor | 向前、向后搜索光标下的文本 |
| Search forward, back for word under cursor | 向前、向后搜索光标下的单词 |
| Searching | 搜索 |
| Select characters, lines, blocks | 选择字符、行、块 |
| Show help for topic under cursor | 显示光标下主题的帮助 |
| Show this screen | 显示此帮助页 |
| Sort selected lines | 对所选行排序 |
| Switch case | 切换字母大小写 |
| The file {0} could not be created. Check that its folder exists and that you have permission to write to it. | 无法创建文件 {0}。请检查所在文件夹是否存在，以及您是否有写入权限。 |
| The registers -, a-z, A-Z, and 0-9 are available. Use :registers to see current register contents. | 可用的寄存器有 -、a-z、A-Z 和 0-9。使用 :registers 查看当前寄存器内容。 |
| To first character on previous, next line | 移至上一行、下一行的第一个字符 |
| To first column | 移至第一列 |
| To first, last character on line | 移至行内第一个、最后一个字符 |
| To first, last line | 移至第一行、最后一行 |
| To line number | 移至第指定行 |
| To mark x | 移至标记 x |
| To matching brace/bracket | 移至匹配的花括号或方括号 |
| To top, middle, bottom of screen | 移至屏幕顶部、中部、底部 |
| Undo, redo | 撤销、重做 |
| Unindent text | 减少文本缩进 |
| Up, down by 1/2 screen | 向上、向下移动半屏 |
| Vim Keyboard Shortcuts | Vim 键盘快捷键 |
| Yank (copy) text | 复制文本 |
| Yank to end of line | 复制至行尾 |

[返回目录](#按功能查词)

## 处理数据

### 环境和导入数据

| 英文 | 简体中文 |
| --- | --- |
| {0} at {1}:{2} | {0}，位于 {1}:{2} |
| , {0} bytes | , {0} 字节 |
| {0} for {1} | {1}的{0} |
| {0} for {1}… | {1}的{0}… |
| {0} KiB used by R session (source: {1}) | R 会话占用 {0} KiB（来源：{1}） |
| {0} objects | {0} 个对象 |
| {0} obs. of {1} variables | {0} 条观测，{1} 个变量 |
| {0} (unevaluated promise) | {0}（尚未求值的延迟对象） |
| 1 object | 1 个对象 |
| All columns must have names in order to perform column operations. | 必须为所有列命名后才能执行列操作。 |
| all objects | 所有对象 |
| Are you sure you want to remove {0} from the environment? This operation cannot be undone. | 确定要从环境中删除{0}吗？此操作无法撤销。 |
| Asciify | 转换为 ASCII |
| Automatic | 自动 |
| Backslash | 反斜线 |
| Both | 两者 |
| Browse | 浏览 |
| Browse… | 浏览… |
| Character | 字符 |
| Character {0} | 字符 {0} |
| Choose File | 选择文件 |
| Clear objects from the workspace | 清空工作区中的对象 |
| Clear Workspace… | 清空工作区… |
| Code Creation Error | 代码创建错误 |
| Code Preview: | 代码预览 : |
| Collapse Object | 折叠对象 |
| Comma | 逗号 |
| Comment | 注释 |
| Comment: | 注释 : |
| Configure | 配置 |
| Configure… | 配置… |
| Configure Locale | 配置区域设置 |
| Confirm Load RData | 确认加载 RData |
| Confirm Remove Objects | 确认删除对象 |
| Copy Code Preview | 复制代码预览 |
| Could not change monitoring state | 无法更改监视状态 |
| Current | 当前 |
| Data | 数据 |
| Data Frame | 数据框 |
| Date | 日期 |
| Date and Time Format | 日期和时间格式 |
| Date Format | 日期格式 |
| Date Format: | 日期格式 : |
| Date Name: | 日期名称： |
| DateTime | 日期时间 |
| &#91;Debug source&#93; | &#91;调试来源&#93; |
| Decimal | 小数点 |
| Decimal Mark: | 小数标记 : |
| Default | 默认 |
| Delimiter: | 分隔符 : |
| Detecting data format | 检测数据格式 |
| Double | 双精度数值 |
| Double | 双引号 |
| Double (") | 双引号 (") |
| Downloading data… | 正在下载数据… |
| Do you want to load the R data file "{0}" into your global environment? | 要将 R 数据文件“{0}”加载到全局环境中吗？ |
| empty | 空 |
| Empty pie chart depicting no memory usage | 表示没有内存使用量的空饼图 |
| Encoding | 编码 |
| Encoding: | 编码 : |
| Encoding Identifier | 编码标识符 |
| Enter a comma separated list of factor levels | 输入一个逗号分隔的因子级别列表 |
| Environment | 环境 |
| Environment is empty | 环境为空 |
| Environment Tab | 环境标签页 |
| Environment Tab Second | 第二环境标签页 |
| Error | 错误 |
| Error Listing Objects | 列出对象出错 |
| Error opening call frame | 打开调用帧时出错 |
| Escape: | 转义： |
| Expand Object | 展开对象 |
| Explore object | 探索对象 |
| Factor | 因子 |
| Factors | 因子 |
| File/URL: | 文件/ URL : |
| First Row as Names | 第一行为名称 |
| Format: | 格式 : |
| Free system memory | 可用系统内存 |
| Free Unused R Memory | 释放未使用的 R 内存 |
| From Excel… | 从 Excel 导入… |
| From Local File… | 从本地文件导入… |
| From SAS… | 从 SAS 导入… |
| From SPSS… | 从 SPSS 导入… |
| From Stata… | 从 Stata 导入… |
| From Text (base)… | 从文本（base）… |
| From Text (base)… | 从文本导入（base）… |
| From Text (readr)… | 从文本（readr）… |
| From Text (readr)… | 从文本导入（readr）… |
| From Web URL… | 从网页地址导入… |
| Functions | 函数 |
| Global Environment | 全局环境 |
| Grid | 网格 |
| Grouping Mark: | 分组标记 : |
| Guess | 自动判断 |
| Has Trace | 含回溯 |
| Heading | 标题行 |
| Import | 导入 |
| Import Dataset | 导入数据集 |
| Import Dataset… | 导入数据集… |
| Import Dataset from Excel… | 从 Excel 导入数据集… |
| Import Dataset from File… | 从文件导入数据集… |
| Import Dataset from SAS… | 从 SAS 导入数据集… |
| Import Dataset from SPSS… | 从 SPSS 导入数据集… |
| Import Dataset from Stata… | 从 Stata 导入数据集… |
| Import Dataset from URL… | 从 URL 导入数据集… |
| Import Excel Data | 导入 Excel 数据 |
| Import from Web URL | 从 Web URL 导入 |
| Import Options: | 导入选项 : |
| Import Statistical Data | 导入统计数据 |
| Import Text Data | 导入文本数据 |
| Include | 包含 |
| Include hidden objects | 包含隐藏对象 |
| Incorrect Delimiter | 不正确的分隔符 |
| Input File | 输入文件 |
| Integer | 整数 |
| Is this a valid CSV file? | 这是有效的 CSV 文件吗？ |
| Is this a valid Excel file? | 这是有效的 Excel 文件吗？ |
| Is this a valid SPSS, SAS or STATA file? | 这是有效的 SPSS、SAS 或 STATA 文件吗？ |
| Large {0} ({1}) | 大型 {0}（{1}） |
| Large {0} ({1} elements, {2}) | 大型 {0}（{1} 个元素，{2}） |
| Length | 长度 |
| Limit: {0} MiB | 限制：{0} MiB |
| List | 列表 |
| Load '{0}' into an R object named: | 将“{0}”加载为 R 对象，对象名称: |
| Load R Object | 加载 R 对象 |
| Load workspace | 加载工作区 |
| Load Workspace | 加载工作区 |
| Load Workspace… | 加载工作区… |
| Locale: | 区域设置： |
| Locales in readr | readr 中的区域设置 |
| Logical | 逻辑 |
| MacOS System | macOS 系统 |
| Max Rows: | 最大行数 : |
| Memory | 内存 |
| memory in use | 正在使用的内存 |
| Memory in use: {0}% (source: {1}) | 内存使用率：{0}%（来源：{1}） |
| Memory in use: none (suspended) | 内存使用：无（已暂停） |
| Memory usage | 内存使用情况 |
| Memory Usage | 内存使用情况 |
| Memory Usage Report ({0}% in use) | 内存使用报告（已使用 {0}%） |
| Model: | 模型： |
| Name | 名称 |
| Name: | 名称 : |
| na.strings | NA 字符串 |
| No | 否 |
| None | 无 |
| Numeric | 数字 |
| Object Explorer | 对象浏览器 |
| Object Explorer displayed | 显示对象浏览器 |
| OK | 确定 |
| Only | 仅 |
| Open Data Viewer | 打开数据查看器 |
| Other… | 其他… |
| Other Delimiter | 其他分隔符 |
| Period | 点号 |
| Pie chart depicting the percentage of total memory in use | 显示总内存使用百分比的饼图 |
| Please enter an encoding identifier. For a list of valid encodings run iconvlist(). | 请输入编码标识符。要查看有效编码列表，请运行 iconvlist()。 |
| Please enter a single character delimiter. | 请输入单个字符分隔符。 |
| Please enter the format string | 请输入格式字符串 |
| Please enter the URL to import data from: | 请输入要从中导入数据的 URL: |
| Please provide a variable name. | 请提供变量名称。 |
| Preparing data import | 准备数据导入 |
| Preparing import from CSV | 准备从 CSV 导入 |
| Preparing import from Excel | 准备从 Excel 导入 |
| Preparing import from JDBC | 准备从 JDBC 导入 |
| Preparing import from JSON | 准备从 JSON 导入 |
| Preparing Import from Mongo DB | 准备从 Mongo DB 导入 |
| Preparing import from ODBC | 准备从 ODBC 导入 |
| Preparing import from SPSS, SAS and Stata | 准备从 SPSS、 SAS 和 Stata 导入 |
| Preparing import from XML | 准备从 XML 导入 |
| Previewing first {0} entries. | 正在预览前 {0} 条记录。 |
| Previewing first {0} entries. {1} parsing errors. | 正在预览前 {0} 条记录，发现 {1} 个解析错误。 |
| Quote | 引号 |
| Quotes: | 引号： |
| Range: | 范围 : |
| Reading data using haven | 使用 haven 读取数据 |
| Reading Excel files using readxl | 使用 readxl 读取 Excel 文件 |
| Reading rectangular data using readr | 使用 readr 读取表格数据 |
| Refresh Environment | 刷新环境 |
| Refresh Now | 立即刷新 |
| Refresh options | 刷新选项 |
| Refresh the list of objects in the environment | 刷新环境中的对象列表 |
| Removing objects… | 正在删除对象… |
| Retrieving preview data… | 正在获取预览数据… |
| Row names | 行名称 |
| Save workspace as | 工作区另存为 |
| Save Workspace As | 工作区另存为 |
| Save Workspace As… | 工作区另存为… |
| Save workspace image to | 将工作区映像保存到 |
| Save workspace to .RData on exit: | 退出时将工作区保存到 .RData |
| Search environment | 搜索环境 |
| Select all | 全选 |
| Select File to Import | 选择要导入的文件 |
| Semicolon | 分号 |
| Separator | 分隔符 |
| Session memory limit | 会话内存限制 |
| Session memory used: {0} MiB. {1}. Free system memory: {2} MiB ({3}%). | 会话内存占用：{0} MiB。 {1}。 可用系统内存：{2} MiB（{3}%）。 |
| Session memory used: {0} MiB, {1}. System memory used: {2} out of {3} MiB ({4}% free). | 会话内存占用：{0} MiB，{1}。系统内存占用：{2}/{3} MiB（可用 {4}%）。 |
| Sheet: | 工作表 : |
| Show Current Memory Usage | 显示当前内存使用情况 |
| Show Hidden Objects | 显示隐藏对象 |
| Show hidden objects in Environment pane | 在“环境”窗格中显示隐藏对象 |
| Show internals | 显示内部对象 |
| Show .Last.value | 显示 .Last.value |
| Show Object Explorer | 显示对象浏览器 |
| Single (') | 单引号 (') |
| Size | 大小 |
| Skip | 跳过 |
| Skip: | 跳过 : |
| Source | 来源 |
| Statistic | 统计 |
| Strings as factors | 将字符串转换为因子 |
| Swap space used | 已用交换空间 |
| Tab | 制表符 |
| The specified delimiter is not valid. | 指定的分隔符无效。 |
| Time | 时间 |
| Time Format | 时间格式 |
| Time Format: | 时间格式 : |
| Time Zone: | 时区： |
| Total system memory | 系统内存总量 |
| Traceback | 回溯 |
| Trim Spaces | 去除首尾空格 |
| Type | 类型 |
| Unknown | 未知 |
| unlimited | 无限制 |
| Update | 更新 |
| Updating preview | 更新预览 |
| Used by R objects | R 对象占用 |
| Used by session | 当前会话占用 |
| Used by system | 系统占用 |
| Use first column | 使用第一列 |
| Use numbers | 使用数字 |
| Value | 值 |
| Values | 值 |
| Variable Name Is Required | 需要变量名称 |
| Viewing Python objects | 查看 Python 对象 |
| Viewing Python Objects | 查看 Python 对象 |
| Whether to show objects whose names begin with a dot in the Environment pane. | 是否在“环境”窗格中显示名称以点开头的对象。 |
| Whitespace | 空白字符 |
| Windows System | Windows 系统 |
| Workbench limit | 工作台限制 |
| Yes | 是 |

[返回目录](#按功能查词)

### 数据查看器

| 英文 | 简体中文 |
| --- | --- |
| {0} column | {0} 列 |
| {0} columns | {0} 列 |
| ({0} hidden) | （已隐藏 {0} 列） |
| {0} levels | {0} 个水平 |
| {0} missing values | {0} 个缺失值 |
| {0}% NA | NA：{0}% |
| {0} of {1} | {0} / {1} |
| {0} of {1} columns | {0} / {1} 列 |
| ({0} omitted) | （省略 {0} 行） |
| {0} to {1} | {0} 至 {1} |
| , {0} total column | ，{0} 列 |
| , {0} total columns | ，{0} 列 |
| {0} unique | {0} 个唯一值 |
| About column summaries | 关于列摘要 |
| All | 全部 |
| All values are missing. | 所有值均为缺失值。 |
| Apply filter | 应用筛选 |
| ascending | 升序 |
| Clear filter | 清除筛选 |
| Close | 关闭 |
| column {0} | 第 {0} 列 |
| column {0}: {1} | 第 {0} 列：{1} |
| Column summaries | 列摘要 |
| Count: {0} ({1}%) | 数量：{0}（{1}%） |
| Data Browser | 数据浏览器 |
| Data Browser displayed | 显示的数据浏览器 |
| Data viewer options | 数据查看器选项 |
| Date and date-time columns draw a histogram over time. | 日期和日期时间列以直方图显示随时间的分布。 |
| descending | 降序 |
| Details | 详细统计 |
| Displayed {0} rows of {1} | 显示 {1} 行中的 {0} 行 |
| (Displaying up to 1,000 records) | （最多显示 1,000 条记录） |
| Each entry names a column and its type. Click an entry to scroll the grid to that column; the pin and sort icons work just like their counterparts in the grid header, the eye icon hides or shows the column (see Visibility below), and the funnel icon filters it (see Filter below). For date and date-time columns, hover the type label to see the timezone. | 每项显示列名和类型。点击条目可滚动到该列。固定和排序图标的作用与表头中的相同。眼睛图标用于隐藏或显示列（见下方“列的可见性”），漏斗图标用于筛选（见下方“筛选”）。将鼠标悬停在日期或日期时间列的类型标签上可查看时区。 |
| Edit filter for column {0} | 编辑列 {0} 的筛选条件 |
| Empty | 空字符串数 |
| End: {0} | 结束：{0} |
| Error loading summary | 加载摘要时出错 |
| Factor and character columns with few distinct values draw one bar per value: factors in level order, characters most frequent first. Hover a bar for details. | 不同值较少的因子列和字符列会为每个值绘制一根条形：因子按水平顺序排列，字符按频数从高到低排列。将鼠标悬停在条形上可查看详情。 |
| Failed to load summary. | 无法加载摘要。 |
| Filter | 筛选 |
| Filter {0} | 筛选 {0} |
| Filter column | 筛选此列 |
| Filter column {0} | 筛选列 {0} |
| (filtered) | （已筛选） |
| Filtered | 已筛选 |
| Filtered: {0} | 已筛选：{0} |
| (filtered from {0} total entries) | （筛选前共 {0} 条记录） |
| Go to column | 跳转到列 |
| Header | 列标题 |
| Hide all columns | 隐藏所有列 |
| Hide column | 隐藏列 |
| Hide column {0} | 隐藏列 {0} |
| Max | 最大值 |
| Max length | 最大长度 |
| Mean | 均值 |
| Median | 中位数 |
| Min | 最小值 |
| Mini-plot | 迷你图 |
| Min length | 最小长度 |
| No missing values | 无缺失值 |
| No summary available for this column. | 此列暂无可用摘要。 |
| Numeric columns draw a histogram of their finite values. | 数值列以直方图显示有限数值的分布。 |
| Open data viewer for this cell | 在数据查看器中打开此单元格 |
| Open object viewer for this cell | 在对象查看器中打开此单元格 |
| Pin column | 固定列 |
| Pin column {0} | 固定列 {0} |
| Range: {0} to {1} | 范围：{0}–{1} |
| Refresh data viewer | 刷新数据查看器 |
| Remove sort on column {0} | 取消列 {0} 的排序 |
| Reset View | 重置视图 |
| row names | 行名 |
| Scroll to column {0} | 滚动至列 {0} |
| SD | 标准差 |
| Search | 搜索 |
| Search data table | 搜索数据表 |
| Settings | 设置 |
| Show all columns | 显示所有列 |
| Show and scroll to column {0} | 显示并滚动到列 {0} |
| Show column | 显示列 |
| Show column {0} | 显示列 {0} |
| Show column summary | 显示列统计摘要 |
| Show Data Frame | 显示数据框 |
| Show Filter UI by default | 默认显示筛选界面 |
| Showing {0} to {1} of {2} entries | 显示第 {0} 至 {1} 条，共 {2} 条记录 |
| Show Summary panel by default | 默认显示摘要面板 |
| Sort column {0} ascending | 按列 {0} 升序排序 |
| Sort column {0} descending | 按列 {0} 降序排序 |
| Sorted by: {0} ({1}) | 排序依据：{0}（{1}） |
| Start: {0} | 起始：{0} |
| Summaries reflect the current filter and search | 摘要反映当前筛选和搜索后的数据 |
| Summary | 摘要 |
| Summary line | 摘要行 |
| Summary unavailable | 无法显示摘要 |
| The eye icon hides the column from the grid, or shows it again; the eye in the panel header hides every column, or shows every hidden one. A hidden column keeps its pin, sort and filter, and is shown again when you click its entry or jump to it with Go to column. In the grid, H hides the column under the keyboard cursor. | 点击眼睛图标可隐藏或显示某一列。点击面板顶部的眼睛图标可隐藏所有列，或显示所有已隐藏的列。隐藏列会保留其固定、排序和筛选设置。点击该列的摘要条目或使用“跳转到列”跳转到该列，即可重新显示。在数据表中按 H 可隐藏键盘光标所在的列。 |
| The funnel icon opens a filter for the column. Numeric and date/time columns brush a range on the histogram (or type one); factor, logical, and text columns pick or match a value. The grid updates as you adjust the filter. Use the checkmark to confirm and close, or the x to clear it; clicking away leaves the filter in place. | 漏斗图标用于打开该列的筛选器。数值和日期/时间列可在直方图上拖选范围，也可手动输入；因子、逻辑值和文本列可选择或匹配某个值。调整筛选条件时，数据表会同步更新。点击勾号确认并关闭，点击叉号清除筛选；点击其他位置会保留当前筛选条件。 |
| The numeric or date/time data range as &#91;min, max&#93; (a date-time range within a single day shows the date once with a time range), or the number of factor levels / distinct values -- plus the most frequent value when there are too many to chart. Distinct values are not counted for very large character columns. The right-hand side shows the percentage of missing values. | 以 &#91;最小值, 最大值&#93; 显示数值或日期/时间的数据范围（同一天内的日期时间范围仅显示一次日期，后接时间范围），或显示因子水平数、不同值的数量；值太多而无法绘图时，还会显示最高频值。对于非常大的字符列，不计算不同值的数量。右侧显示缺失值的百分比。 |
| The object could not be displayed. | 无法显示此对象。 |
| The triangle expands a panel of detailed statistics, computed on demand; for date-time columns this includes the timezone. | 点击三角形可展开详细统计面板，统计结果按需计算；日期时间列还会显示时区。 |
| Timezone | 时区 |
| Timezone: {0} | 时区：{0} |
| Toggle column summary panel | 展开或收起列摘要面板 |
| Toggle summary for column {0} | 展开或收起列 {0} 的统计摘要 |
| · top: {0} ({1}%) | · 最高频：{0}（{1}%） |
| Unique | 唯一值数 |
| Unpin column | 取消固定列 |
| Unpin column {0} | 取消固定列 {0} |
| Untitled Data Browser | 无标题数据浏览器 |
| Use overlay scrollbars | 使用覆盖滚动条 |
| Value: {0} | 值：{0} |
| Visibility | 列的可见性 |

[返回目录](#按功能查词)

### 图形和导出

| 英文 | 简体中文 |
| --- | --- |
| {0} (requires X11) | {0}（需要 X11） |
| {0} x {1} in | {0} × {1} 英寸 |
| {0} x {1} in, {2} x {3} pixels | {0} × {1} 英寸，{2} × {3} 像素 |
| {0} x {1} in, {2} x {3} pixels (too large to save; reduce the size or resolution) | {0} × {1} 英寸，{2} × {3} 像素（图形太大，无法保存，请减小尺寸或降低分辨率） |
| Are you sure you want to clear all of the plots in the history? | 确定要清除历史记录中的所有图形吗？ |
| Are you sure you want to remove the current plot? | 确定要移除当前图形吗？ |
| centimeters | 厘米 |
| Centimeters | 厘米 |
| Choose Directory | 选择目录 |
| Choose Image | 选择图像 |
| Clear All… | 全部清除… |
| Clear all Plots | 清除所有图形 |
| Clear All Plots… | 清除所有图形… |
| Clearing plots… | 正在清除图形… |
| Clear Plots | 清除图形 |
| Close | 关闭 |
| Compression: | 压缩方式： |
| Converting Plot… | 正在转换图形… |
| Copy as: | 复制为 : |
| Copy Current Plot to Clipboard… | 将当前图形复制到剪贴板… |
| Copy Plot | 复制图形 |
| Copy Plot to Clipboard | 将图形复制到剪贴板 |
| Copy the current plot to the clipboard | 将当前图复制到剪贴板 |
| Copy to Clipboard… | 复制到剪贴板… |
| Current Plot | 当前图形 |
| (Custom) | (自定义) |
| (Device Size) | (设备大小) |
| Directory… | 目录… |
| Draw plots at a fixed size, scaled down to fit the Plots pane | 按固定大小绘图，必要时缩小以适应“图形”窗格 |
| Draw plots at the size of the Plots pane | 按“图形”窗格的大小绘图 |
| Error | 错误 |
| Error Saving Plot | 保存图形时出错 |
| Export | 导出 |
| File Exists | 文件已存在 |
| File name: | 文件名 : |
| File Name Required | 需要文件名 |
| Finish | 完成 |
| Fit Plots to Pane | 使图形适应窗格大小 |
| Fit to Pane | 适应窗格大小 |
| Fixed Plot Size | 固定图形大小 |
| Fixed Size… | 固定大小… |
| Format | 格式 |
| Height | 高度 |
| Height: | 高度 : |
| Image format: | 图像格式 : |
| inches | 英寸 |
| Inches | 英寸 |
| Invalid Plot Size | 图形大小无效 |
| Landscape | 横向 |
| Locator active (Esc to finish) | 定位器已启用（按 Esc 完成） |
| LZW with predictor | LZW（使用预测器） |
| Maintain aspect ratio | 保持宽高比 |
| Manipulate | 交互操作 |
| New or selected plot | 新建或选中的图形 |
| Next plot | 下一幅图 |
| Next Plot | 下一个图形 |
| None | 不压缩 |
| Options: | 选项 : |
| Orientation | 方向 |
| Orientation: | 方向 : |
| PDF Size: | PDF 大小 : |
| pixels | 像素 |
| Pixels | 像素 |
| Plot | 图形 |
| Plot {0} of {1} | 第 {0} 张图，共 {1} 张 |
| Plot {0} of {1}: {2} | 第 {0} 张图，共 {1} 张：{2} |
| Plot Preview | 图形预览 |
| Plots | 图形 |
| Plots are drawn at this size and scaled down to fit the Plots pane. Exported plots default to this size. | 图形将按此尺寸绘制，必要时会缩小以适应“图形”窗格。导出图形时默认使用此尺寸。 |
| Plot size | 图形大小 |
| Plots Pane | 图形窗格 |
| Portrait | 纵向 |
| Preparing to export plot… | 正在准备导出图… |
| Preview | 预览 |
| Previous plot | 上一个图形 |
| Previous Plot | 上一个图形 |
| Publishing plots | 正在发布图形 |
| Quality: | 质量： |
| Refresh | 刷新 |
| Refresh current plot | 刷新当前图形 |
| Refresh Current Plot | 刷新当前图形 |
| Remove Current Plot… | 删除当前图形… |
| Remove Plot | 删除图形 |
| Remove Plot… | 删除图形… |
| Remove the current plot | 移除当前图形 |
| Removing plot… | 正在移除图形… |
| Resolution: | 分辨率： |
| Right click on the plot image above to copy to the clipboard. | 右键单击上方的图形图像，将其复制到剪贴板。 |
| Save | 保存 |
| Save as Image… | 另存为图像… |
| Save as PDF… | 另存为 PDF… |
| Save Plot as Image | 将图形另存为图像 |
| Save Plot As Image… | 将图形另存为图像… |
| Save Plot as PDF | 将图形另存为 PDF |
| Save Plot as PDF… | 将图形另存为 PDF… |
| Save the current plot as an image file | 将当前图保存为图像文件 |
| Save the current plot as a PDF file | 将当前图保存为 PDF 文件 |
| Screen ({0} DPI) | 屏幕分辨率（{0} DPI） |
| Selected Directory | 选中目录 |
| Server Error | 服务器错误 |
| Show Next Plot | 显示下一个图形 |
| Show plot manipulator | 显示图形交互控件 |
| Show Previous Plot | 显示上一个图形 |
| Size Preset | 大小预设 |
| The most recently used options for saving a plot as a PDF. | 最近一次将图形保存为 PDF 时使用的选项。 |
| The specified file name already exists. Do you want to overwrite it? | 指定的文件名已存在。是否覆盖？ |
| The width and height must be numbers between {0} and {1} {2}. | 宽度和高度必须是介于 {0} 和 {1} 之间的数值（单位：{2}）。 |
| Units | 单位 |
| Update | 更新 |
| Update Preview | 更新预览 |
| Use cairo_pdf device | 使用 cairo_pdf 设备 |
| Use device pixel ratio | 使用设备像素比 |
| Use Fixed Plot Size… | 使用固定图形大小… |
| Using the AGG renderer | 使用 AGG 渲染器 |
| View a larger version of the plot in a new window | 在新窗口中查看较大图形 |
| View plot after saving | 保存后查看图形 |
| When set, the plot dimensions will be scaled according to the current display's device pixel ratio. | 启用后，图形尺寸将根据当前显示器的设备像素比进行缩放。 |
| Whether plots in the Plots pane are drawn at a fixed size rather than the size of the pane, and that size. | 是否在“图形”窗格中按固定大小绘图，以及固定的尺寸。关闭时按窗格大小绘图。 |
| Width | 宽度 |
| Width: | 宽度 : |
| You must provide a file name for the plot image. | 必须为图形图像提供文件名。 |
| You must provide a file name for the plot pdf. | 必须为图形 PDF 提供文件名。 |
| ZIP with predictor | ZIP（使用预测器） |
| Zoom | 缩放 |
| Zoom Plot… | 缩放图形… |

[返回目录](#按功能查词)

### 数据库连接

| 英文 | 简体中文 |
| --- | --- |
| {0} Connection | {0} 连接 |
| {0} Installation | {0} 安装 |
| {0} via {1} | {0} 通过 {1} |
| Advanced Options | 高级选项 |
| Are you sure you want to disconnect? | 确定要断开连接吗？ |
| Are you sure you want to remove this connection from the connection history? | 确定要从连接历史记录中移除此连接吗？ |
| Checking for Updates… | 正在检查更新… |
| Configure | 配置 |
| Connect | 连接 |
| Connected | 已连接 |
| Connect from: | 连接方式: |
| Connecting | 连接中 |
| Connecting to | 正在连接到 |
| Connection | 连接 |
| Connection: | 连接 : |
| Connections | 连接 |
| Connections Tab | 连接标签页 |
| Connections Tab Connection | 连接标签页中的连接 |
| Connect to Existing Data Sources | 连接到现有数据源 |
| Copy to Clipboard | 复制到剪贴板 |
| Create a new connection | 新建连接 |
| Database connectivity | 数据库连接 |
| Disconnect | 断开连接 |
| Disconnect from a connection | 从连接断开 |
| Download and Install? | 下载并安装？ |
| Driver {0} was successfully uninstalled.. | {0} 驱动程序已成功卸载。 |
| Error | 错误 |
| Explore | 浏览 |
| Explore connection | 浏览连接 |
| Failed to check for updates | 检查更新失败 |
| Failure. | 失败。 |
| Filter by connection | 按连接筛选 |
| Filter by object | 按对象筛选 |
| Installation failed | 安装失败 |
| Installation for the {0} driver failed with status {1}. | {0} 驱动程序安装失败，状态为 {1}。 |
| Installation path: | 安装路径 : |
| License: | 许可证： |
| Loading objects | 正在加载对象 |
| New Connection | 新建连接 |
| New Connection… | 新建连接… |
| New R Notebook | 新建 R Notebook |
| New R Script | 新建 R 脚本 |
| (Not connected) | (未连接) |
| OK | 确定 |
| Options… | 选项… |
| Preparing | 准备 |
| Preparing connection | 正在准备连接 |
| Preparing Connections… | 正在准备连接… |
| Previewing table… | 正在预览表格… |
| R Console | R 控制台 |
| Refresh | 刷新 |
| Refresh Connection Data | 刷新连接数据 |
| Refresh data | 刷新数据 |
| Remove Connection | 删除连接 |
| Remove Connection… | 删除连接… |
| Remove connection from the connection history | 从连接历史中删除连接 |
| Status | 状态 |
| Success! The given parameters can be used to connect and disconnect correctly. | 成功！给定参数可用于正常连接和断开连接。 |
| Test | 测试 |
| Testing Connection… | 正在测试连接… |
| Test Results | 测试结果 |
| The {0} driver is being installed… | 正在安装 {0} 驱动程序… |
| The {0} driver is currently not installed. | 当前尚未安装 {0} 驱动程序。 |
| The {0} driver is now installed! | {0} 驱动程序已安装！ |
| The R session is currently busy. Wait for completion or interrupt the current session and retry. | R 会话当前正忙。请等待当前操作完成，或中断当前会话后重试。 |
| Type | 类型 |
| Uninstall… | 卸载… |
| Uninstall {0} Driver | 卸载 {0} 驱动程序 |
| Uninstallation complete | 卸载完成 |
| Uninstallation failed | 卸载失败 |
| Uninstall the {0} driver by removing files and registration entries? | 是否通过删除文件和注册表项来卸载 {0} 驱动程序？ |
| Using | 使用 |
| Using {0} | 使用 {0} |
| Using RStudio Connections | 使用 RStudio 连接 |
| Using the Databricks Connect integration | 使用 Databricks Connect 集成 |
| View all connections | 查看所有连接 |
| View table (up to 1,000 records) | 查看表格（最多 1,000 条记录） |
| Warning | 警告 |

[返回目录](#按功能查词)

## 管理文件和项目

### 文件和文件夹

| 英文 | 简体中文 |
| --- | --- |
| "{0}" failed to open {1} | "{0}" 未打开 {1} |
| {0} file upload… | 正在上传 {0} 个文件… |
| {0} RNotebook files were unable to be processed and opened. | {0} RNotebook 文件无法处理和打开。 |
| A blank {0} file named "{1}" was unable to be created. The server failed with the following error: {2} | 无法创建名为“{1}”的空白 {0} 文件。 服务器返回以下错误： {2} |
| Add Custom Dictionary (&#42;.dic) | 添加自定义词典 (&#42;.dic) |
| Alias | 别名 |
| Are you sure you want to move | 确定要将 |
| Are you sure you want to overwrite | 您确定要覆盖 |
| Are you sure you want to permanently delete | 确定要永久删除 |
| Blank File | 空白文件 |
| Blank File Creation Failed | 空白文件创建失败 |
| Browse… | 浏览… |
| Cancelling | 正在取消 |
| Cancelling… | 正在取消… |
| Change working directory to location of Files pane | 将工作目录更改为文件窗格的位置 |
| Change working directory to path of active document | 将工作目录更改为活动文档路径 |
| Change working directory to project root directory | 将工作目录更改为项目根目录 |
| Choose Destination | 选择目标 |
| Choose Directory… | 选择目录… |
| Choose File | 选择文件 |
| Choose Folder | 选择文件夹 |
| Clear List | 清空列表 |
| Completing | 正在完成 |
| Confirm Delete | 确认删除 |
| Confirm Overwrite | 确认覆盖 |
| Copy | 复制 |
| Copy… | 复制… |
| Copy {0} | 复制 {0} |
| Copy current document path | 复制当前文档路径 |
| Copy Document Path | 复制文档路径 |
| Copy Files… | 复制文件… |
| Copy Files To… | 复制文件到… |
| Copy Folder Path to Clipboard | 复制文件夹路径到剪贴板 |
| Copying {0}… | 正在复制 {0}… |
| Copy Path | 复制路径 |
| Copy selected file or folder | 复制选中的文件或文件夹 |
| Copy selected file or folder to another folder | 将选中的文件或文件夹复制到其它文件夹 |
| Copy To | 复制到 |
| Copy To… | 复制到… |
| Could not move "{0}" to the Trash/Recycle Bin. | 无法将“{0}”移到废纸篓/回收站。 |
| Create a New {0} File in Current Directory | 在当前目录中创建新的 {0} 文件 |
| Create a new blank file in current directory | 在当前目录中创建新的空白文件 |
| Create a New File in Current Directory | 在当前目录中创建新文件 |
| Create a new file in the current directory | 在当前目录中新建文件 |
| Create a new folder | 新建文件夹 |
| Create a New Folder… | 新建文件夹… |
| Creating file… | 正在创建文件… |
| Creating folder… | 正在创建文件夹… |
| Delete | 删除 |
| Delete Files… | 删除文件… |
| Delete selected files or folders | 删除选中的文件或文件夹 |
| Deleting files… | 正在删除文件… |
| Dictionaries (&#42;.dic) | 词典(&#42;.dic) |
| Directory: | 目录 : |
| Directory Contents | 目录内容 |
| Enter a name for the copy of '{0}': | 请输入“{0}”副本的名称: |
| Error | 错误 |
| Error navigating to {0}: {1} | 导航到 {0} 时出错： {1} |
| Error Opening Files | 打开文件出错 |
| Errors: | 错误： |
| Export | 导出 |
| Export… | 导出… |
| Export Files | 导出文件 |
| Export Files… | 导出文件… |
| Export selected files or folders | 导出选中的文件或文件夹 |
| File | 文件 |
| File Browser | 文件浏览器 |
| File Commands | 文件命令 |
| File display settings | 文件显示设置 |
| File does not exist | 文件不存在 |
| File Download Error | 文件下载错误 |
| File Listing Error | 文件列表错误 |
| Files | 文件 |
| File to upload: | 要上传的文件 : |
| File Upload Error | 文件上传错误 |
| Folder | 文件夹 |
| Folder… | 文件夹… |
| Folder name | 文件夹名称 |
| getIcon not supported | 不支持 getIcon |
| Go to directory | 转到目录 |
| Go To Folder | 转到文件夹 |
| Go To Working Directory | 转到工作目录 |
| Home | 主目录 |
| Illegal character: / | 非法字符: / |
| Illegal name | 非法名称 |
| Invalid Selection | 无效的选择 |
| Invalid target folder | 无效的目标文件夹 |
| mkdir not supported | 不支持 mkdir |
| Modified | 修改时间 |
| More | 更多 |
| More file commands | 更多文件命令 |
| Move | 移动 |
| Move… | 移动… |
| Move Deleted Files to Recycle Bin | 将删除的文件移至回收站 |
| Move Deleted Files to Trash | 将已删除的文件移至回收站 |
| Move Files… | 移动文件… |
| Move selected files or folders | 移动选中的文件或文件夹 |
| Moving files… | 正在移动文件… |
| multiple files including | 包含多个文件 |
| Multiple Items Selected | 选择了多个项目 |
| Name | 名称 |
| Name is empty | 名称为空 |
| Names should not start or end with spaces | 名称不应以空格开头或结束 |
| New Blank File | 新建空白文件 |
| New File | 新建文件 |
| New Folder | 新建文件夹 |
| One or more of the selected files could not be moved to the Trash/Recycle Bin. | 无法将一个或多个所选文件移到废纸篓/回收站。 |
| Open in Editor | 在编辑器中打开 |
| Open Next File on Filesystem | 在文件系统中打开下一个文件 |
| Open Previous File on Filesystem | 在文件系统中打开上一个文件 |
| Parent folder | 父文件夹 |
| Path to folder (use ~ for home directory): | 文件夹路径（使用 ~ 表示主目录）: |
| Please enter the new file name: | 请输入新文件名 : |
| Please enter the new folder name | 请输入新文件夹名称 |
| Please select a single file or folder to copy | 请选择要复制的单个文件或文件夹 |
| Please select a single file to rename. | 请选择一个要重命名的文件。 |
| Refresh | 刷新 |
| Refresh file listing | 刷新文件列表 |
| refresh not supported | 不支持刷新 |
| Rename | 重命名 |
| Rename Current File… | 重命名当前文件… |
| Rename File | 重命名文件 |
| Rename selected file or folder | 重命名所选文件或文件夹 |
| Renaming file… | 重命名文件… |
| Saving… | 正在保存… |
| Select all files | 选择全部文件 |
| Select and change to a new working directory | 选择并更改为新工作目录 |
| Selected | 已选择 |
| selected file(s) | 所选文件 |
| Selected path breadcrumb | 所选路径导航 |
| Set As Working Directory | 设置当前目录为工作目录 |
| Set Working Directory | 设置工作目录 |
| Set Working Directory… | 设置工作目录… |
| Set Working Directory to Current Document's Directory | 将工作目录设为当前文档所在目录 |
| Set Working Directory to Directory in Files Pane | 将工作目录设为“文件”窗格中的目录 |
| Set Working Directory to Project Directory | 将工作目录设为项目目录 |
| Show Current Document's Directory in Files Pane | 在“文件”窗格中显示当前文档所在目录 |
| Show Document's Directory | 显示文档所在目录 |
| Show Hidden Files | 显示隐藏文件 |
| Show the directory containing the current document in the Files pane | 在“文件”窗格中显示当前文档所在的目录 |
| Size | 大小 |
| Symbolic link | 符号链接 |
| Synchronize Working Directory | 同步工作目录 |
| Target directory: | 目标目录 : |
| the {0} selected files | 选中的 {0} 个文件 |
| The {0} will be downloaded to your computer. Please specify a name for the downloaded file: | {0} 将下载到您的计算机。请指定下载文件的名称： |
| the file | 文件 |
| The Public folder cannot be {0}. | Public 文件夹不能被{0}。 |
| these files? | 这些文件？ |
| The selected files are not all within the same directory (you can only ignore multiple files in one operation if they are located within the same directory). | 所选文件并非都位于同一目录（仅当多个文件位于同一目录时，才能一次性忽略它们）。 |
| The SSH key will be created at: | SSH 密钥将创建于： |
| The unzip system utility could not be found. unzip is required for decompressing .zip archives after upload. Would you like to upload the zip archive without unzipping? | 找不到系统工具 unzip。上传后解压 .zip 归档需要该工具。 是否在不解压的情况下上传该 zip 归档？ |
| The upload will overwrite | 上传将覆盖 |
| ? This cannot be undone. | ？ 此操作无法撤销。 |
| this file? | 此文件？ |
| TIP: To upload multiple files or a directory, create a zip file. The zip file will be automatically expanded after upload. | 提示: 如需上传多个文件或目录，请先创建 zip 文件；上传后该 zip 文件会自动解压。 |
| To Files Pane Location | 转到文件窗格位置 |
| To Project Directory | 转到项目目录 |
| To Source File Location | 转到源文件位置 |
| to the Trash/Recycle Bin? | 移到废纸篓/回收站吗？ |
| Type | 类型 |
| Unable to show file because file downloads are restricted on this server. | 无法显示文件，因为此服务器限制文件下载。 |
| Unexpected response from server | 服务器返回了意外响应 |
| unzip not found | 未找到 unzip |
| Upload | 上传 |
| Upload Files | 上传文件 |
| Upload Files… | 上传文件… |
| Upload files to server | 上传文件到服务器 |
| Uploading file… | 正在上传文件… |
| Use ISO-8601 date-time formatting | 使用 ISO 8601 日期时间格式 |
| Use UTC time zone | 使用 UTC 时区 |
| View File | 查看文件 |
| View in Web Browser | 在 Web 浏览器中查看 |
| View the current working directory | 在文件窗格中查看当前工作目录 |
| You must specify a file to upload. | 您必须指定要上传的文件。 |

[返回目录](#按功能查词)

### 项目

| 英文 | 简体中文 |
| --- | --- |
| {0} ignore packrat library | {0} 忽略 Packrat 库 |
| {0} ignore packrat sources | {0} 忽略 packrat 来源 |
| {0} Not Found | {0} 未找到 |
| {0} Project | {0} 项目 |
| {0} was not detected on the system path. To create projects from {0} repositories you should install {0} and then restart RStudio. Note that if {0} is installed and not on the path, then you can specify its location using the {1} dialog. | 在系统 PATH 中未检测到 {0}。 要从 {0} 仓库创建项目，请安装 {0}，然后重新启动 RStudio。 如果已安装 {0} 但不在 PATH 中，可以在“{1}”对话框中指定其位置。 |
| Add… | 添加… |
| Additional arguments: | 其他参数： |
| Add Source File | 添加源文件 |
| Advanced | 高级 |
| A file already exists at path '{0}'. | 文件已经在路径上存在 '{0}'. |
| (All Formats) | (所有格式) |
| Always save history (even if not saving .RData): | 始终保存历史记录（即使不保存 .RData）: |
| Always use --preclean when installing package | 安装程序包时始终使用 --preclean |
| Analyzing project sources… | 正在分析项目源文件… |
| An installation of {0} was not detected on this system. To create projects from {0} repositories you should request that your server administrator install the {0} package. | 此系统未检测到 {0}。 要从 {0} 仓库创建项目，请联系服务器管理员安装 {0} 程序包。 |
| Appearance | 外观 |
| Ask | 询问 |
| Associate a project with an existing working directory | 将项目与现有工作目录关联 |
| Automatically snapshot local changes | 自动快照本地更改 |
| Automatic text wrapping (line breaks): | 自动文本换行（换行符）: |
| Book | 书 |
| Book output format(s): | 书籍输出格式： |
| Browse… | 浏览… |
| Build binary package &amp;mdash; R CMD INSTALL additional options: | 构建二进制程序包 &amp;mdash; R CMD INSTALL 其他选项： |
| Build source package &amp;mdash; R CMD build additional options: | 构建源程序包 &amp;mdash; R CMD build 其他选项： |
| Build Tools | 构建工具 |
| Build tools can only be configured from within an RStudio project. | 只能在 RStudio 项目内配置构建工具。 |
| Change… | 更改… |
| Checking for git repository… | 正在检查 Git 仓库… |
| Checking out SVN repository… | 正在检出 SVN 仓库… |
| Check package &amp;mdash; R CMD check additional options: | 检查程序包 &amp;mdash; R CMD check 其他选项： |
| Choose Directory | 选择目录 |
| Clear Project List | 清空项目列表 |
| Clone a project from a Git repository | 从 Git 仓库克隆项目 |
| Clone Git Repository | 克隆 Git 仓库 |
| Cloning Git repository… | 克隆 Git 仓库… |
| Close Current Project | 关闭当前项目 |
| Close Project | 关闭项目 |
| Close the currently open project | 关闭当前打开的项目 |
| Closing project | 正在关闭项目 |
| Code Editing | 代码编辑 |
| Compile PDF root document: | 编译 PDF 根文档 : |
| Configure… | 配置… |
| Confirm New Git Repository | 确认新 Git 仓库 |
| Confirm Open Project | 确认打开项目 |
| Confirm Restart RStudio | 确认重新启动 RStudio |
| Create a git repository | 创建 Git 仓库 |
| Create a New Project… | 新建项目… |
| Create a new project in an empty directory | 在空目录中创建新项目 |
| Create a new Quarto blog project | 创建新的 Quarto 博客项目 |
| Create a new Quarto book project | 创建新的 Quarto 书籍项目 |
| Create a new Quarto manuscript project | 创建新的 Quarto 手稿项目 |
| Create a new Quarto project | 创建新的 Quarto 项目 |
| Create a new Quarto website project | 创建新的 Quarto 网站项目 |
| Create a new R package | 创建新的 R 程序包 |
| Create a new Shiny application | 创建新的 Shiny 应用 |
| Create a project | 新建项目 |
| Create New Project | 创建新项目 |
| Create package based on source files: | 基于源文件创建程序包： |
| Create Project | 创建项目 |
| Create project as subdirectory of: | 在以下目录中创建项目子目录: |
| Create project from: | 项目来源： |
| Create Project from Existing Directory | 从现有目录创建项目 |
| Create Quarto Blog | 创建 Quarto 博客 |
| Create Quarto Book | 创建 Quarto 书 |
| Create Quarto Manuscript | 创建 Quarto 手稿 |
| Create Quarto Project | 创建 Quarto 项目 |
| Create Quarto Website | 创建 Quarto 网站 |
| Create R Package | 创建 R 程序包 |
| Create Shiny Application | 创建 Shiny 应用 |
| Creating a project with {0} | 正在使用 {0} 创建项目 |
| creating project | 创建项目 |
| Creating project | 创建项目 |
| Creating project… | 正在创建项目… |
| (Current Document) | (当前文档) |
| Custom build script: | 自定义构建脚本 : |
| (Default) | (默认) |
| Dictionaries | 词典 |
| Directory '{0}' already exists and is not empty. | 目录 '{0}' 已经存在且不是空的。 |
| Directory name: | 目录名称: |
| Disable .Rprofile execution on session start/resume | 启动/恢复会话时不执行 .Rprofile |
| Do you want to initialize a new git repository for this project? | 是否要为此项目初始化新的 Git 仓库？ |
| Do you want to open the project {0}? | 是否打开项目 {0}？ |
| Editing | 编辑 |
| Edit options for the current project | 编辑当前项目的选项 |
| Editor theme: | 编辑器主题: |
| Edit Project Options… | 编辑项目选项… |
| Engine: | 引擎： |
| Ensure that source files end with newline | 确保源文件以换行符结尾 |
| Ensure the project URL is correct; if it is, contact the project owner to request access. | 请确保项目 URL 正确；如果正确，请联系项目所有者申请访问权限。 |
| Environments | 环境 |
| Error | 错误 |
| Error Creating Project | 创建项目出错 |
| Error installing {0} | 安装 {0} 出错 |
| Error Opening Project | 打开项目出错 |
| Error Reading Options | 读取选项出错 |
| Existing Directory | 现有目录 |
| External packages (comma separated): | 外部程序包（以逗号分隔）： |
| General | 常规 |
| Generate documentation with Roxygen | 用 Roxygen 生成文档 |
| Get help on Compile PDF root document | 获取“编译 PDF 根文档”的帮助 |
| Go to project directory | 转到项目目录 |
| Help on external packages | 外部程序包帮助 |
| Indexing | 索引 |
| Index source files (for code search/navigation) | 索引源文件(用于代码搜索/导航) |
| Initializing git repository… | 正在初始化 Git 仓库… |
| Initializing renv… | 初始化 renv… |
| Insert spaces for tab | 按 Tab 键时插入空格 |
| Installation of package '{0}' failed, and so the project cannot be created. Try installing the package manually with 'install.packages("{0}")'. | 安装程序包“{0}”失败，因此无法创建项目。请尝试使用“install.packages("{0}")”手动安装该程序包。 |
| Install package &amp;mdash; R CMD INSTALL additional options: | 安装程序包 &amp;mdash; R CMD INSTALL 其他选项： |
| Invalid package name {0} | 程序包名称 {0} 无效 |
| Invalid package name '{0}'. Package names must be at least two characters long, start with a letter, contain only letters, numbers, and periods, and not end with a period. | 程序包名称“{0}”无效。名称至少要有两个字符，必须以字母开头，只能包含字母、数字和句点，且不能以句点结尾。 |
| Kernel: | 内核 : |
| Learn more about markdown writer options | 详细了解 Markdown 写入选项 |
| Loading Quarto capabilities… | 正在加载 Quarto 功能… |
| Makefile directory: | Makefile 目录 : |
| Manuscript | 手稿 |
| Miscellaneous | 其他 |
| More… | 更多… |
| New Directory | 新建目录 |
| New Project | 新项目 |
| New Project… | 新建项目… |
| New Project Wizard | 新建项目向导 |
| No | 否 |
| No Active Project | 无活动项目 |
| (none) | (无) |
| (None) | (无) |
| none | 无 |
| OK | 确定 |
| Open a project | 打开项目 |
| Open a project shared with you | 打开与您共享的项目 |
| Open in new session | 在新会话中打开 |
| Open Project | 打开项目 |
| Open Project… | 打开项目… |
| Open project in a new R session | 在新 R 会话中打开项目 |
| Open Project in New Session… | 在新会话中打开项目… |
| Open Project with New R Session | 在新 R 会话中打开项目 |
| Open Shared Project | 打开共享项目 |
| Options | 选项 |
| Origin: | 来源 : |
| Package | 程序包 |
| Package directory: | 程序包目录： |
| Package name: | 程序包名称： |
| Packages to install in the environment | 要在环境中安装的程序包 |
| Package w/ Rcpp | 使用 Rcpp 的程序包 |
| Packrat is a dependency management tool that makes your R code more isolated, portable, and reproducible by giving your project its own privately managed package library. | Packrat 是一个依赖管理工具，它为项目提供独立管理的私有程序包库，使 R 代码更加隔离、可移植且可复现。 |
| PDF Generation | PDF 生成 |
| PDF Preview | PDF 预览 |
| Please enter a new directory name. | 请输入新的目录名称。 |
| Preferences | 首选项 |
| Preparing to open project… | 正在准备打开项目… |
| Preview book after building | 构建后预览书籍 |
| Preview site after building | 构建后预览站点 |
| Project '{0}' could not be opened: {1} | 无法打开项目“{0}”：{1} |
| Project '{0}' does not exist (it has been moved or deleted), or it is not writeable | 项目“{0}”不存在（可能已移动或删除），或不可写 |
| Project appearance settings are currently ignored because "Ignore project-specific appearance settings" is enabled in Global Options. | 当前会忽略项目外观设置，因为“全局选项”中已启用“忽略项目特定的外观设置”。 |
| Project build tools: | 项目构建工具： |
| Project directory name: | 项目目录名称： |
| Project display name (defaults to folder name): | 项目显示名称（默认为文件夹名称）： |
| Project Options | 项目选项 |
| Project Options… | 项目选项… |
| (Project Root) | (项目根目录) |
| Projects | 项目 |
| Project scratch path: | 项目临时路径： |
| Project Type | 项目类型 |
| Project working directory: | 项目工作目录： |
| Quarto Blog | Quarto 博客 |
| Quarto Book | Quarto 书 |
| Quarto create project failed | Quarto 创建项目失败 |
| Quarto Manuscript | Quarto 手稿 |
| Quarto Project | Quarto 项目 |
| Quarto Website | Quarto 网站 |
| Quit child processes on exit | 退出时终止子进程 |
| Reading options… | 正在读取选项… |
| Reduce background file operations on remote drives | 减少远程驱动器上的后台文件操作 |
| Re-knit current preview when supporting files change | 支持文件更改时重编当前预览 |
| Remove | 移除 |
| Repo: | 仓库： |
| Repository URL: | 仓库 URL : |
| Respect .gitignore when indexing files | 索引文件时遵循 .gitignore |
| Restore .RData into workspace at startup: | 启动时将 .RData 恢复到工作区 |
| R Package | R 程序包 |
| R Projects (&#42;.Rproj) | R 项目 (&#42;.Rproj) |
| R Projects (&#42;.RProj) | R 项目 (&#42;.RProj) |
| RStudio uses the renv package to give your projects their own privately-managed package library, making your R code more isolated, portable, and reproducible. | RStudio 使用 renv 程序包为项目提供独立管理的私有程序包库，使 R 代码更加隔离、可移植且可复现。 |
| Save Current Workspace | 保存当前工作区 |
| Saving | 保存 |
| Saving defaults… | 保存默认值… |
| Script Not Specified | 未指定脚本 |
| Share Project… | 共享项目… |
| Share this project with others | 与他人共享此项目 |
| Sharing | 共享 |
| Shiny Application | Shiny 应用 |
| Site directory: | 站点目录 : |
| Spelling | 拼写检查 |
| Start a project in a brand new working directory | 在全新的工作目录中创建项目 |
| Strip trailing horizontal whitespace when saving | 保存时删除行尾水平空白 |
| Supporting files include Rmd partials, R scripts, YAML config files, etc. | 支持文件包括 Rmd 片段、R 脚本和 YAML 配置文件等。 |
| Switch Projects | 切换项目 |
| Tab character width: | 制表符宽度： |
| Tab width: | Tab 宽度: |
| Text encoding: | 文本编码 : |
| The number of columns a tab character occupies in R and C/C++ files, or 0 to use the tab width. When this differs from the tab width and spaces are not inserted for Tab, indentation in those files is written as tab characters followed by spaces. | 制表符在 R 和 C/C++ 文件中占用的列数。设为 0 时使用 Tab 键的缩进宽度。如果两种宽度不同，且按 Tab 键时不插入空格，这些文件将使用制表符加空格来缩进。 |
| The project scratch path is used to store internal RStudio state for this project. You may want to customize this path if the project is located on a high-latency network filesystem. In this scenario, consider using a local filesystem for RStudio's project scratch path. | 项目临时路径用于存储此项目的 RStudio 内部状态。如果项目位于高延迟网络文件系统上，您可能需要自定义此路径。 在这种情况下，请考虑将本地文件系统用于 RStudio 的项目临时路径。 |
| Type: | 类型 : |
| Update | 更新 |
| Use condaenv with packages: | 使用 condaenv，并安装程序包： |
| (Use default) | (使用默认) |
| Use (Default) to inherit the global default dictionary. | 使用( 默认) 来继承全局默认字典。 |
| Use (Default) to inherit the global default setting. | 使用( 默认) 来继承全局默认设置。 |
| Use devtools package functions if available | 可用时使用 devtools 程序包函数 |
| Use global cache for installed packages | 对已安装的程序包使用全局缓存 |
| Use native pipe operator, &#124;&gt; (requires R 4.1+) | 使用原生管道运算符 &#124;&gt;（需要 R 4.1+） |
| Use packrat with this project | 在此项目中使用 Packrat |
| Use renv with this project | 在此项目中使用 renv |
| Username (if required for this repository URL): | 用户名（此仓库 URL 要求时）： |
| Use venv with packages: | 使用 venv，并安装程序包： |
| Using renv | 使用 renv |
| Verifying prerequisites… | 正在验证先决条件… |
| Website | 网站 |
| Workspace | 工作区 |
| Wrap at column: | 换行列： |
| Write canonical visual mode markdown in source mode: | 在源代码模式中写入规范的可视化模式 Markdown: |
| Write references at end of current: | 将参考文献写在当前内容末尾: |
| Yes | 是 |
| You must specify a name for the new project directory. | 您必须指定新项目目录的名称。 |
| You must specify an existing working directory to create the new project within. | 您必须指定一个已有的工作目录才能在其中创建新项目。 |
| You must specify a path to the custom build script. | 您必须指定自定义构建脚本的路径。 |
| You must specify a repository URL and directory to create the new project within. | 必须指定仓库 URL 以及用于创建新项目的目录。 |
| You need to restart RStudio in order for this change to take effect. Do you want to do this now? | 需要重新启动 RStudio 才能使此更改生效。是否立即重新启动？ |
| Your home directory cannot be treated as an RStudio Project; select a different directory. | 您的主目录不能用作 RStudio 项目；请选择其他目录。 |

[返回目录](#按功能查词)

### 程序包

| 英文 | 简体中文 |
| --- | --- |
| {0} {1}: Known Vulnerabilities | {0} {1}：已知漏洞 |
| {0} requires installation of an updated version of the shiny package. Do you want to install shiny now? | {0} 需要安装新版 shiny 程序包。 是否立即安装 shiny？ |
| Account records appear to exist, but cannot be viewed because a | 似乎存在账户记录，但无法查看，因为 |
| Add Local Repository | 添加本地仓库 |
| All packages are up to date. | 所有程序包均为最新版本。 |
| Are you sure you wish to permanently uninstall the '{0}' package | 确定要永久卸载程序包“{0}”吗？ |
| Available | 可用 |
| Browse | 浏览 |
| Browse… | 浏览… |
| Browse {0} | 浏览 {0} |
| Check for package updates | 检查程序包更新 |
| Check for Package Updates… | 检查程序包更新… |
| Check for Updates | 检查更新 |
| Checking installed packages | 检查已安装的程序包 |
| Clean Unused Packages | 清理未使用的程序包 |
| Configuring Repositories | 配置仓库 |
| Could not determine available packages | 无法确定可用的程序包 |
| Create Package Library | 创建程序包库 |
| Description | 说明 |
| Display Source column | 显示“来源”列 |
| Error | 错误 |
| Error checking Packrat library status | 检查 Packrat 库状态出错 |
| Error Creating Library | 创建库出错 |
| Error during {0} | 执行 {0} 时出错 |
| Error Listing Packages | 列出程序包时出错 |
| Error Opening NEWS | 打开 NEWS 错误 |
| Error Setting CRAN Mirror | 设置 CRAN 镜像出错 |
| Export Project Bundle to Gzipped Tarball | 将项目包导出为 gzip 压缩的 tarball |
| Filter by package name | 按程序包名称筛选 |
| from library '{0}' | （来自库“{0}”） |
| Help | 帮助 |
| Help Not Available | 帮助不可用 |
| Help on local Packrat repositories | 本地 Packrat 仓库帮助 |
| Install | 安装 |
| Install dependencies | 安装依赖项 |
| Installed | 已安装 |
| Install from: | 安装自 : |
| Install Missing Packages | 安装缺失的程序包 |
| Install Packages | 安装程序包 |
| Install Packages… | 安装程序包… |
| Install R package dependencies one at a time | 逐个安装 R 程序包依赖项 |
| Install R packages | 安装 R 程序包 |
| Install Shiny Package | 安装 Shiny 程序包 |
| Install to Library: | 安装到库 : |
| Install Updates | 安装更新 |
| is not available | 无法获取 |
| Library | 库 |
| Loaded | 已加载 |
| Local repositories: | 本地仓库: |
| Lockfile | 锁文件 |
| Name | 名称 |
| Next | 下一个 |
| No Package Selected | 未选择程序包 |
| One or more of the packages to be updated are currently loaded. Restarting R prior to install is highly recommended. RStudio can restart R before installing the requested packages. All work and data will be preserved during restart. Do you want to restart R prior to install? | 一个或多个待更新的程序包当前已加载。强烈建议在安装前重新启动 R。 RStudio 可以先重新启动 R，再安装所选程序包；重新启动期间会保留所有工作和数据。 是否在安装前重新启动 R？ |
| Open {0} website | 打开 {0} 的网站 |
| Opening NEWS… | 正在打开 NEWS… |
| Package | 程序包 |
| Package {0} required but is not installed. | 需要程序包 {0}，但尚未安装。 |
| Package archive: | 程序包归档： |
| Package Archive File ( | 程序包归档文件 ( |
| Package Not Loaded | 程序包未加载 |
| Package Repository ( | 程序包仓库 ( |
| Package Repository ({0}) | 程序包仓库 ({0}) |
| Packages | 程序包 |
| Packages {0}, {1}, and {2} others required but are not installed. | 需要程序包 {0}、{1} 及另外 {2} 个程序包，但尚未安装。 |
| Packages {0}, {1}, and {2} required but are not installed. | 需要程序包 {0}、{1} 和 {2}，但尚未安装。 |
| Packages {0} and {1} required but are not installed. | 需要程序包 {0} 和 {1}，但尚未安装。 |
| Packages Not Found | 未找到程序包 |
| Packages (separate multiple with space or comma): | 程序包（多个名称以空格或逗号分隔）: |
| Packages Tab | 程序包标签页 |
| Pane options | 窗格选项 |
| Previous | 上一个 |
| Project Library | 项目库 |
| Refresh Package listing | 刷新程序包列表 |
| Refresh Packages Pane | 刷新程序包窗格 |
| Remove | 移除 |
| Remove {0} | 移除 {0} |
| Remove Packages | 删除程序包 |
| required package is not installed. | 未安装所需的程序包。 |
| Required package versions could not be found: {0} Check that getOption("repos") refers to a CRAN repository that contains the needed package versions. | 找不到所需的程序包版本： {0} 请检查 getOption("repos") 是否指向包含所需程序包版本的 CRAN 仓库。 |
| requires an updated version of the {0} package. Do you want to install this package now? | 需要更新 {0} 程序包。 是否立即安装此程序包？ |
| Retrieving package installation context… | 正在获取程序包安装环境信息… |
| Select All | 全选 |
| Select None | 取消全选 |
| Select Package Archive | 选择程序包归档 |
| Select Repository | 选择仓库 |
| Show hidden repositories | 显示隐藏的仓库 |
| Show package NEWS | 显示程序包 NEWS |
| Source | 来源 |
| System Library | 系统库 |
| The {0} package is required for {1} weaving, however it is not currently installed. You should ensure that {0} is installed prior to compiling a PDF. Are you sure you want to change this option? | {1} 编织需要 {0} 程序包，但目前尚未安装。在编译 PDF 前应确保已安装 {0}。 确定要更改此选项吗？ |
| The CRAN mirror could not be changed. | 无法更改 CRAN 镜像。 |
| The package '{0}' cannot be loaded because it is not installed. Install the package to make it available for loading. | 无法加载程序包“{0}”，因为它尚未安装。请先安装该程序包。 |
| The package '{0}' is not installed. Install the package to make its help content available. | 程序包“{0}”尚未安装。安装后才能查看其帮助内容。 |
| The project is already up to date. | 项目已是最新状态。 |
| These packages are present in your library, but do not appear to be used by code in your project. Select any you'd like to clean up. | 这些程序包已存在于库中，但项目代码似乎没有使用它们。请选择要清理的程序包。 |
| ? This action cannot be undone. | ？此操作无法撤销。 |
| This package does not have a NEWS file or RStudio was unable to determine an appropriate NEWS URL for this package. | 此程序包没有 NEWS 文件，或 RStudio 无法确定该程序包的 NEWS URL。 |
| Unable to install packages (default library '{0}' is not writeable) | 无法安装程序包（默认库“{0}”不可写） |
| Uninstall Package | 卸载程序包 |
| Update | 更新 |
| Update Packages | 更新程序包 |
| Update Packages… | 更新程序包… |
| Updating Loaded Packages | 更新已加载的程序包 |
| Up to Date | 已是最新 |
| Use repository snapshot from specific date | 使用指定日期的仓库快照 |
| User Library | 用户库 |
| Version | 版本 |
| Whether to install R package dependencies one at a time. Not used in renv projects, where packages are always installed together so that renv can resolve dependencies and install in parallel. | 是否逐个安装 R 程序包的依赖项。此设置不适用于 renv 项目，其中的程序包始终一起安装，以便 renv 解析依赖关系并并行安装。 |
| Would you like to create a personal library '{0}' to install packages into? | 是否创建个人库“{0}”并将程序包安装到其中？ |
| You must specify one or more packages to install. | 必须指定要安装的一个或多个程序包。 |

[返回目录](#按功能查词)

### 项目用的 R 和程序包

| 英文 | 简体中文 |
| --- | --- |
| Action | 操作 |
| Add {0} {1} to the lockfile | 将 {0} {1} 添加到锁文件 |
| Bundle | 打包 |
| Bundle a Packrat Project | 打包 Packrat 项目 |
| Check Library Status… | 检查库状态… |
| Check the status of the Packrat library | 检查 Packrat 库的状态 |
| Clean Unused Packages… | 清理未使用的程序包… |
| Configure packrat options for this project | 配置此项目的 Packrat 选项 |
| Dismiss project notice | 关闭项目通知 |
| Export Project Bundle… | 导出项目包… |
| Help | 帮助 |
| Help on using packrat with R projects | 了解如何在 R 项目中使用 Packrat |
| Initialize Packrat… | 初始化 Packrat… |
| Install {0} {1} | 安装 {0} {1} |
| Introduction to renv | 介绍 renv |
| Learn how to use renv | 学会如何使用 renv |
| Learn more about Packrat | 详细了解 Packrat |
| Learn more about renv | 详细了解 renv |
| Library | 库 |
| Library Version | 库版本 |
| Lockfile Version | 锁文件版本 |
| Managing packages with packrat | 使用 Packrat 管理程序包 |
| No Selection Made | 未进行选择 |
| &#91;Not installed&#93; | &#91;未安装&#93; |
| &#91;Not recorded&#93; | &#91;无记录&#93; |
| No unused packages were found in the library. | 库中没有未使用的程序包。 |
| Options | 选项 |
| Package | 程序包 |
| Packages recorded in renv.lock are not installed. | renv.lock 中记录的程序包尚未安装。 |
| Packrat Clean | 清理 Packrat |
| Packrat Options… | Packrat 选项… |
| Packrat's packages are out of sync with the packages currently installed in your library. To resolve the conflict you need to either update Packrat to match your library or update your library to match Packrat. | Packrat 中的程序包与当前安装在库中的程序包不同步。要解决冲突，请更新 Packrat 以匹配库，或更新库以匹配 Packrat。 |
| Performing {0}… | 正在执行 {0}… |
| Remove {0} {1} | 删除 {0} {1} |
| Remove {0} {1} from the lockfile | 从锁文件中移除 {0} {1} |
| Remove unused packages from your packrat library | 从 Packrat 库中移除未使用的程序包 |
| Resolution: | 解决方式： |
| Resolve | 解决 |
| Resolve Conflict | 解决冲突 |
| Restore | 恢复 |
| Restore Library… | 恢复库… |
| Restore packages… | 恢复程序包… |
| Restore your project library from renv.lock | 根据 renv.lock 恢复项目库 |
| Snapshot | 快照 |
| Snapshot Library… | 创建库快照… |
| Snapshot the state of your project library | 记录项目库的当前状态 |
| The following changes will be made to the project library. | 将对项目库进行以下更改。 |
| The following packages have changed in Packrat. Select Restore to apply these changes to your project's private library. | 以下程序包已在 Packrat 中发生更改。选择“恢复”可将这些更改应用到项目的私有库。 |
| The following packages have changed in your project's private library. Select Snapshot to save these changes in Packrat. | 以下程序包已在项目的私有库中发生更改。选择“快照”可将这些更改保存到 Packrat。 |
| The following packages will be updated in the lockfile. | 以下程序包将在锁文件中更新。 |
| The Packrat library is up to date. | Packrat 库已是最新。 |
| This project is configured to use R {0}, but R {1} is in use. | 此项目已配置为使用 R {0}，当前使用的是 R {1}。 |
| This project's renv lockfile was created with R {0}, but R {1} is in use. | 此项目的 renv 锁文件由 R {0} 创建，当前使用的是 R {1}。 |
| Update {0} &#91;{1} -&gt; {2}&#93; in the lockfile | 在锁文件中将 {0} 从 {1} 更新到 {2} |
| Update Library (Restore) | 更新库（恢复） |
| Update Packrat (Snapshot) | 更新 Packrat（创建快照） |
| Use packrat with this project | 在此项目中使用 Packrat |
| Using Packrat | 使用 Packrat |
| You must choose to either update Packrat (snapshot) or update the project's private library (restore). | 请选择更新 Packrat（创建快照），或更新项目的私有库（恢复）。 |

[返回目录](#按功能查词)

### Git 和 SVN

| 英文 | 简体中文 |
| --- | --- |
| {0} changes | {0} 处更改 |
| {0} characters | {0} 字符 |
| {0} characters in message | 提交消息中有 {0} 个字符 |
| {0} chunk | {0} 个代码块 |
| {0} line | {0} 行 |
| {0} lines | {0} 行 |
| {0} selection | {0} 所选内容 |
| {0} (worktree) | {0}（工作树） |
| {0} (worktree, directory missing) | {0}（工作树，目录缺失） |
| 1 change | 1 处更改 |
| Accept my version for all conflicts | 所有冲突均接受本地版本 |
| Accept my version of the entire file, even non-conflicts | 接受整个文件的本地版本，包括非冲突内容 |
| Accept their version for all conflicts | 所有冲突均接受对方版本 |
| Accept their version of the entire file, even non-conflicts | 接受整个文件的对方版本，包括非冲突内容 |
| Add | 添加 |
| Added | 已添加 |
| Added {0} lines | 已添加 {0} 行 |
| Added 1 line | 已添加 1 行 |
| Add Files or Folders | 添加文件或文件夹 |
| Add Remote | 添加远程 |
| Add Remote… | 添加远程… |
| Add the selected files or folders | 添加选中的文件或文件夹 |
| After | 更改后 |
| (all branches) | (所有分支) |
| All changes in this file will be lost. Are you sure you want to continue? | 此文件中的所有更改都将丢失。 确定要继续吗？ |
| (all commits) | (所有提交) |
| All lines | 所有行 |
| All unstaged changes in this file will be lost. Are you sure you want to continue? | 此文件中所有未暂存的更改都将丢失。 确定要继续吗？ |
| A local branch named '{0}' already exists. Would you like to check out that branch in the new worktree? | 名为“{0}”的本地分支已存在。是否在新工作树中检出此分支？ |
| A local branch named '{0}' already exists. Would you like to check out that branch, or overwrite it? | 名为“{0}”的本地分支已存在。要检出该分支，还是覆盖它？ |
| Amend previous commit | 修订上一次提交 |
| Apply | 应用 |
| A remote branch named '{0}' already exists on the remote repository '{1}'. Would you like to check out that branch? | 远程仓库“{1}”中已存在名为“{0}”的远程分支。是否检出该分支？ |
| Author | 作者 |
| Before | 更改前 |
| Blame "{0}" on GitHub | 在 GitHub 上查看“{0}”的 Blame |
| Blame FILE on GitHub | 在 GitHub 上追溯 FILE |
| Blame view for this file on Github | 在 GitHub 上查看此文件的逐行归属 |
| Branch Name: | 分支名称 : |
| Cancel | 取消 |
| Change {0} of {1} | 第 {0} 处更改，共 {1} 处 |
| Changed {0} lines | 已修改 {0} 行 |
| Changed {0} lines; previously: | 已修改 {0} 行，原内容如下： |
| Changed 1 line | 已修改 1 行 |
| Changed 1 line; previously: | 已修改 1 行，原内容如下： |
| Changed files | 已更改的文件 |
| Changelist | 更改列表 |
| Changes | 更改 |
| Changes to the selected files will be lost, including staged changes. Are you sure you want to continue? | 所选文件的更改将丢失，包括已暂存的更改。 确定要继续吗？ |
| Changes to the selected files will be reverted. Are you sure you want to continue? | 将还原对所选文件的更改。 确定要继续吗？ |
| Changes to the selected file will be lost, including staged changes. Are you sure you want to continue? | 所选文件的更改将丢失，包括已暂存的更改。 确定要继续吗？ |
| Changes to the selected file will be reverted. Are you sure you want to continue? | 将还原对所选文件的更改。 确定要继续吗？ |
| Checkout | 检出 |
| Check out a branch into a new git worktree | 将分支检出到新的 Git 工作树 |
| Checkout a project from a Subversion repository | 从 Subversion 仓库检出项目 |
| Checkout a project from a version control repository | 从版本控制仓库检出项目 |
| Checkout Subversion Repository | 检出 Subversion 仓库 |
| Choose File | 选择文件 |
| Choose Folder | 选择文件夹 |
| Cleaning up working directory… | 正在清理工作目录… |
| Cleanup | 清理 |
| Clear Selection | 清除选择 |
| Close | 关闭 |
| commit | 提交 |
| Commit | 提交 |
| Commit… | 提交… |
| Commit {0} | 提交 {0} |
| commit depth {0} | 提交深度 {0} |
| Commit message | 提交消息 |
| Commit message: | 提交消息 : |
| Commit message length | 提交消息长度 |
| Commit pending changes | 提交待处理的更改 |
| Commit Pending Changes | 提交待处理的更改 |
| Commits {0} | 提交 {0} |
| Committing Large Files | 提交大文件 |
| Conflicted | 冲突 |
| Context | 上下文 |
| Copied | 已复制 |
| Create | 创建 |
| Create In: | 创建位置： |
| Create in a new worktree | 在新工作树中创建 |
| Create Project from Version Control | 从版本控制创建项目 |
| Create SSH Key | 创建 SSH 密钥 |
| Create SSH Key… | 创建 SSH 密钥… |
| Date (UTC) | 日期（UTC） |
| Delete | 删除 |
| Deleted | 已删除 |
| Delete the selected files or folders | 删除选中的文件或文件夹 |
| diff | 差异 |
| Diff | 差异 |
| Diff "{0}" | “{0}”的差异 |
| Diff Error | 差异比较错误 |
| Diff of | 比较差异 |
| Diff selected file(s) | 比较所选文件的差异 |
| Diff Selected Files | 比较所选文件的差异 |
| (directory missing) | （目录缺失） |
| Directory Name: | 目录名称： |
| Discard | 丢弃 |
| Discard | 放弃 |
| Discard All | 全部丢弃 |
| Error | 错误 |
| Error attempting to read key '{0}' ({1})' | 尝试读取密钥“{0}”时出错（{1}） |
| Error Fetching History | 获取历史出错 |
| Exclude files matched by .gitignore | 排除与 .gitignore 匹配的文件 |
| External | 外部 |
| File Conflict | 文件冲突 |
| Files to commit | 待提交的文件 |
| Filter: {0} | 筛选器：{0} |
| Filter by Directory… | 按目录筛选… |
| Filter by File… | 按文件筛选… |
| Filter: (None) | 筛选器：（无） |
| Getting ignored files for path… | 正在获取路径被忽略的文件… |
| Git change navigation | Git 更改导航 |
| Git changes | Git 更改 |
| Git Diff | Git 差异 |
| Git Ignore | Git 忽略 |
| Git Review | Git 审查 |
| Git/SVN Version Control Options… | Git/SVN 版本控制选项… |
| Git Tab | Git 标签页 |
| Go to change | 跳转到更改 |
| Go to Next Change | 跳转到下一处更改 |
| Go to Previous Change | 跳转到上一处更改 |
| Go to the next line changed since it was last staged or committed | 跳转到自上次暂存或提交以来有更改的下一行 |
| Go to the previous line changed since it was last staged or committed | 跳转到自上次暂存或提交以来有更改的上一行 |
| Help on using version control with RStudio | 了解如何在 RStudio 中使用版本控制 |
| History | 历史 |
| Ignore | 忽略 |
| Ignore… | 忽略… |
| Ignored | 已忽略 |
| Ignore Files or Folders | 忽略文件或文件夹 |
| Ignore the selected files or folders | 忽略选中的文件或文件夹 |
| Ignore Whitespace | 忽略空白 |
| Index (last staged or committed) | 索引（上次暂存或提交的版本） |
| Local Branch Already Exists | 本地分支已经存在 |
| (local branches) | (本地分支) |
| (locked) | （已锁定） |
| Log of | 查看日志 |
| Log of "{0}" | “{0}”的提交记录 |
| Mark the working copy as resolved | 将工作副本标为已解决 |
| Message Required | 需要提交消息 |
| Mine-All | 全部采用本地版本 |
| Mine-Conflict | 本地版本（仅冲突） |
| Missing | 缺失 |
| Modified | 已修改 |
| More | 更多 |
| New Branch | 新建分支 |
| New Worktree | 新建工作树 |
| New Worktree… | 新建工作树… |
| Next Change | 下一处更改 |
| (no branch) | (无分支) |
| (no branches available) | (无可用分支) |
| No changes | 没有更改 |
| No changes | 无变化 |
| No Changes to File | 文件无更改 |
| No Changes to Revert | 没有可还原的更改 |
| (No commit selected) | (未选择提交) |
| No Conflicts Detected | 未发现冲突 |
| No Items Selected | 未选中项目 |
| None of the selected paths appear to have conflicts. Do you want to resolve anyway? | 所选路径似乎都没有冲突。 仍要标记为已解决吗？ |
| Obstructed | 受阻 |
| Open {0} at its first change | 打开 {0} 并跳转到第一处更改 |
| Open at First Change | 跳转到第一处更改 |
| Open File | 打开文件 |
| Open Selected File at First Change | 打开所选文件并跳转到第一处更改 |
| Open selected file(s) | 打开选中的文件 |
| Open Selected Files(s) | 打开选中的文件 |
| Open the file at its first change | 打开文件并跳转到第一处更改 |
| Open the selected file at its first change | 打开所选文件并跳转到第一处更改 |
| Open Worktree | 打开工作树 |
| Open worktree in a new session | 在新会话中打开工作树 |
| Overwrite | 覆盖 |
| Parent | 父提交 |
| path | 路径 |
| Path | 路径 |
| paths | 路径 |
| Please provide a commit message. | 请提供提交消息。 |
| Please select one or more items to commit. | 请选择一个或多个要提交的项目。 |
| Previous Change | 上一处更改 |
| Progress details | 进度详情 |
| Project Setup… | 项目设置… |
| Public Key | 公钥 |
| Pull | 拉取 |
| Pull Branches | 拉取分支 |
| Pull options | 拉取选项 |
| Pull with Rebase | 拉取并变基 |
| Push | 推送 |
| Push Branch | 推送分支 |
| Reading file… | 正在读取文件… |
| Reading public key… | 正在读取公钥… |
| Recursively clean up the working copy (removing locks, etc) | 递归清理工作副本（移除锁等） |
| Refresh | 刷新 |
| Refresh File List from Source Control | 从版本控制刷新文件列表 |
| Refresh listing | 更新列表 |
| Refresh Now | 立即刷新 |
| Refresh options | 刷新选项 |
| Remote: | 远程 : |
| (Remote: {0}) | (远程：{0}) |
| Remote Branch Already Exists | 远程分支已存在 |
| Remote Name: | 远程名称 : |
| Remote URL: | 远程 URL : |
| Remove a git worktree and delete its directory | 移除 Git 工作树并删除其目录 |
| Removed {0} lines | 已删除 {0} 行 |
| Removed 1 line | 已删除 1 行 |
| Remove even if the worktree has uncommitted changes or is locked (git worktree remove --force --force) | 即使工作树有未提交的更改或已锁定，也强制移除（git worktree remove --force --force） |
| Remove Files or Folders | 删除文件或文件夹 |
| Remove the worktree at '{0}'? Its directory will be deleted. Make sure it is not open in another RStudio window or session first. | 是否移除“{0}”处的工作树？其目录也将被删除。请先确认其他 RStudio 窗口或会话均未打开该工作树。 |
| Remove Worktree | 移除工作树 |
| Remove Worktree… | 移除工作树… |
| Renamed | 已重命名 |
| Resolve | 解决 |
| Resolve… | 解决冲突… |
| Resolve conflicts in the selected files or folders | 解决选定文件或文件夹中的冲突 |
| Resolve the selected {0}{1} using: | 使用以下方式解决所选 {0}{1}： |
| Restore the lines at the cursor to the version last staged or committed | 将光标所在行恢复到上次暂存或提交时的版本 |
| Revert | 还原 |
| Revert… | 还原… |
| Revert "{0}"… | 还原 "{0}"… |
| Revert Change at Cursor | 还原光标处的更改 |
| Revert Changes | 还原更改 |
| Revert Changes to File | 还原文件更改 |
| Revert changes to the file | 还原对此文件的更改 |
| Revert selected changes | 还原选中的更改 |
| Revision | 修订版本 |
| RStudio: Review Changes | RStudio: 审查更改 |
| Search | 搜索 |
| Search by branch name | 按分支名称搜索 |
| Search version control history | 搜索版本控制历史 |
| Select items to commit: | 选择要提交的项目： |
| Setting ignored files for path… | 为路径设置被忽略的文件… |
| Setup version control for the current project | 为当前项目设置版本控制 |
| Show | 显示 |
| Show {0} | 显示 {0} |
| Show Change at Cursor | 显示光标处的更改 |
| Show Changelog for File | 显示文件的更改日志 |
| Show changes in the editor gutter | 在编辑器边栏显示更改 |
| Show Changes Side by Side | 并排显示更改 |
| Show Diff | 显示差异 |
| Show Differences for File | 显示文件的差异 |
| Show differences for the file | 显示文件的差异 |
| Show Git changes in editor gutter | 在编辑器边栏显示 Git 更改 |
| Show History | 显示历史 |
| Show less | 显示较少 |
| Show log of changes to the file | 显示文件更改的日志 |
| Show more | 显示更多 |
| Show Public Key… | 显示公钥… |
| Show RSA public key | 显示 RSA 公钥 |
| Show the version last staged or committed beside the document, with the changes between them highlighted | 并排显示当前文档和上次暂存或提交的版本，并突出显示两者的差异 |
| Show the version last staged or committed of the lines at the cursor | 显示光标所在行上次暂存或提交时的内容 |
| Show Vcs | 显示版本控制 |
| Show VCS Pane | 显示 VCS 窗格 |
| Some of the files to be committed are quite large (&gt;{0} in size). Are you sure you want to commit these files? | 部分待提交文件较大（大小超过 {0}）。确定要提交这些文件吗？ |
| Specifying ignored files | 指定被忽略的文件 |
| SSH key: | SSH 密钥: |
| SSH key type: | SSH 密钥类型 : |
| Stage | 暂存 |
| Stage {0} | 暂存 {0} |
| Stage All | 全部暂存 |
| Staged | 已暂存 |
| Staged or committed version, read-only | 已暂存或已提交的版本，只读 |
| Status | 状态 |
| Stop | 停止 |
| Subject | 主题 |
| SVN Add | SVN 添加 |
| SVN Cleanup | SVN 清理 |
| SVN Commit | SVN 提交 |
| SVN Delete | SVN 删除 |
| SVN Diff | SVN 差异 |
| SVN Ignore | SVN 忽略 |
| SVN Resolve | SVN 解决冲突 |
| SVN Revert | SVN 还原 |
| SVN Review | SVN 审查 |
| SVN Tab | SVN 标签页 |
| Switch branch | 切换分支 |
| Sync branch with remote | 与远程同步分支 |
| The branch '{0}' is checked out in the worktree at '{1}', but that directory no longer exists. Remove the worktree (More &gt; Remove Worktree) to make the branch available here. | 分支“{0}”已在“{1}”处的工作树中检出，但该目录已不存在。请通过“更多”&gt;“移除工作树”移除该工作树，然后即可在此处使用该分支。 |
| Theirs-All | 全部采用对方版本 |
| Theirs-Conflict | 对方版本（仅冲突） |
| The main RStudio window could not be reached to open the worktree. | 无法连接到 RStudio 主窗口，无法打开工作树。 |
| There are no changes to the file "{0}" to diff. | 文件“{0}”没有可供比较的更改。 |
| There are no changes to the file "{0}" to revert. | 文件“{0}”没有可还原的更改。 |
| There are no other worktrees to remove. | 没有其他可移除的工作树。 |
| The selected changes in this file will be lost. Are you sure you want to continue? | 此文件中所选的更改将丢失。 确定要继续吗？ |
| The selected path does not appear to have conflicts. Do you want to resolve anyway? | 所选路径似乎没有冲突。 仍要标记为已解决吗？ |
| The worktree at '{0}' does not contain an RStudio project file. Create one and open the worktree as a project? | “{0}”处的工作树中没有 RStudio 项目文件。是否创建项目文件并将该工作树作为项目打开？ |
| The worktree was created at '{0}'. Open it as a project now? | 已在“{0}”创建工作树。是否立即将其作为项目打开？ |
| This {0}{1} is extremely large ({2}{3}) and may cause RStudio to slow down or even hang. Are you sure you want to continue? | 此{0}{1}非常大（{2}{3}），可能会 导致 RStudio 变慢甚至无响应。 确定要继续吗？ |
| This file has a conflict. Would you like to mark it as resolved now? | 此文件存在冲突。是否立即将其标记为已解决？ |
| This file has no staged or committed version to compare with. | 此文件没有可供比较的暂存或提交版本。 |
| Unable to view {0} on GitHub. Are you sure that this file is on GitHub and is contained in the currently active project? | 无法在 GitHub 上查看 {0}。 请确认此文件已上传到 GitHub，且包含在当前活动项目中。 |
| Unmerged | 未合并 |
| Unstage | 取消暂存 |
| Unstage All | 全部取消暂存 |
| Unstaged | 未暂存 |
| Untracked | 未跟踪 |
| Unversioned | 未纳入版本控制 |
| Update | 更新 |
| Using {0} with RStudio | 在 RStudio 中使用 {0} |
| Using Version Control | 使用版本控制 |
| Using Version Control with RStudio | 在 RStudio 中使用版本控制 |
| vcsClone failed | vcsClone 失败 |
| Version control | 版本控制 |
| Version Control | 版本控制 |
| Version control conflict markers detected. Please resolve them before editing in visual mode. | 检测到版本控制冲突标记。请先解决冲突，再使用可视化模式编辑。 |
| Version control features can only be accessed from within an RStudio project. Note that if you have an existing directory under version control you can associate an RStudio project with that directory using the New Project dialog. | 只能在 RStudio 项目内使用版本控制功能。如果已有受版本控制的目录，可以使用“新建项目”对话框将 RStudio 项目与该目录关联。 |
| Version control system: | 版本控制系统 : |
| View "{0}" on GitHub | 在 GitHub 上查看“{0}” |
| View file @ {0} | 查看文件@ {0} |
| View file on GitHub | 在 GitHub 上查看文件 |
| View FILE on GitHub | 在 GitHub 上查看 FILE |
| View 'git blame' on GitHub | 在 GitHub 上查看 git blame |
| View history of previous commits | 查看以前的提交历史 |
| View History of Previous Commits | 查看以往提交的历史 |
| View public key | 查看公钥 |
| View this file on Github | 在 GitHub 上查看此文件 |
| Warning | 警告 |
| Whether to mark lines added, changed, or removed since they were last staged or committed in the editor gutter, for files in a Git repository. | 对于 Git 仓库中的文件，是否在编辑器边栏标记自上次暂存或提交以来新增、修改或删除的行。 |
| Working | 工作副本 |
| Working tree (your current edits) | 工作树（当前编辑的内容） |
| Worktree: | 工作树： |
| (worktrees) | （工作树） |
| Your branch is ahead of '{0}' by {1} commit. | 您的分支比“{0}”领先 {1} 个提交。 |
| Your branch is ahead of '{0}' by {1} commits. | 您的分支比“{0}”领先 {1} 个提交。 |
| Zoom {0} | 缩放 {0} |

[返回目录](#按功能查词)

### 构建和测试

| 英文 | 简体中文 |
| --- | --- |
| {0} Format | {0} 格式 |
| All Formats | 所有格式 |
| Automatically roxygenize when running: | 执行以下操作时自动运行 roxygenize： |
| Book | 书籍 |
| Build | 构建 |
| Build a binary package | 构建二进制程序包 |
| Build all | 全部构建 |
| Build All | 全部构建 |
| Build a source package | 构建源程序包 |
| Build Binary Package | 构建二进制程序包 |
| Build Book | 构建书籍 |
| Build book options | 书籍构建选项 |
| Build directory: | 构建目录： |
| Building package documentation | 正在生成程序包文档 |
| Building sites | 正在构建站点 |
| Build package documentation | 构建程序包文档 |
| Build Package Documentation | 构建程序包文档 |
| Build Source Package | 构建源程序包 |
| Build Tab | 构建标签页 |
| Build Website | 构建网站 |
| Cannot automatically update roxygen blocks that are not self-contained. | 无法自动更新不能自成一体的 roxygen 块。 |
| Check | 检查 |
| Check Package | 检查程序包 |
| Clean | 清理 |
| Clean all | 全部清理 |
| Clean All | 全部清理 |
| Clean and Install | 清理并安装 |
| Clean, install the package, and restart R | 清理、安装程序包并重新启动 R |
| Clear build | 清空构建输出 |
| Clear Build Pane Output | 清空构建窗格输出 |
| Collate field | 整理字段 |
| Configure | 配置 |
| Configure Again | 重新配置 |
| Configure arguments: | configure 参数： |
| Configure build tools | 配置构建工具 |
| Configure Build Tools… | 配置构建工具… |
| Document | 文档 |
| Error Terminating Build | 终止构建时出错 |
| Execute devtools::load_all | 执行 devtools::load_all |
| Execute devtools::load_all() | 执行 devtools::load_all() |
| Insert a roxygen comment for the current function | 为当前函数插入 roxygen 注释 |
| Insert Roxygen Skeleton | 插入 Roxygen 框架 |
| Install | 安装 |
| Install and Restart | 安装和重新启动 |
| Install options | 安装选项 |
| Install Package | 安装程序包 |
| Install the package and restart R | 安装程序包并重新启动 R |
| Install what the project builds (make install) | 安装项目的构建产物（make install） |
| Load All | 加载全部 |
| Make | 构建 |
| Make Install | 执行 make install |
| Make Target | 构建指定目标 |
| Make Target… | 构建指定目标… |
| More | 更多 |
| NAMESPACE file | NAMESPACE 文件 |
| Preparing Tests | 准备测试 |
| Preview | 预览 |
| Preview Book | 预览书籍 |
| Project | 项目 |
| Quarto Serve Error | Quarto 服务错误 |
| R CMD check | R CMD 检查 |
| Rd files | Rd 文件 |
| Reformatting code… | 正在重新格式化代码… |
| Reformatting code with styler | 使用 styler 重新格式化代码 |
| Render | 渲染 |
| Render Book | 渲染书籍 |
| Render Project | 渲染项目 |
| Render Website | 渲染网站 |
| Roxygen block | Roxygen 文档块 |
| Roxygen Options | Roxygen 选项 |
| roxygen tag | Roxygen 标签 |
| Run Configure | 运行 configure |
| Run Configure… | 运行 configure… |
| Run make for a target of the project's makefile | 对项目 Makefile 中的指定目标运行 make |
| Run Tests | 运行测试 |
| Run tests for file | 运行文件测试 |
| Run tests for package | 运行程序包测试 |
| Run tests using the testthat package | 使用 testthat 程序包运行测试 |
| Run testthat Tests | 运行 testthat 测试 |
| Run the project's configure script | 运行项目的 configure 脚本 |
| Run the project's tests (make test, or make check) | 运行项目测试（make test 或 make check） |
| Search in Build Pane | 在构建窗格中搜索 |
| Source and binary package builds | 源程序包和二进制程序包构建 |
| Stop Build | 停止构建 |
| Stop the current build | 停止当前构建 |
| Target: | 目标： |
| Terminating Build… | 正在终止构建… |
| Test | 测试 |
| Testing Tools | 测试工具 |
| Test Package | 测试程序包 |
| The directory "{0}" is already configured. Run configure there again, or build with the existing configuration? | 目录“{0}”已配置。 要在此目录中重新运行 configure，还是使用现有配置进行构建？ |
| This project has not been configured yet: the build directory "{0}" has no Makefile. Run the project's configure script now? | 此项目尚未配置，构建目录“{0}”中没有 Makefile。 是否立即运行项目的 configure 脚本？ |
| Unable to terminate build. Please try again. | 无法终止构建，请重试。 |
| Use Existing | 使用现有配置 |
| Use roxygen to generate: | 使用 roxygen 生成： |
| Using testthat | 使用 testthat |
| Vignettes | 程序包文档 |
| Website | 网站 |

[返回目录](#按功能查词)

## 写文档

### 文档和代码块

| 英文 | 简体中文 |
| --- | --- |
| {0} code chunk | {0} 代码块 |
| {0} requires the knitr package (version {1} or higher) | {0} 需要 knitr 程序包（{1} 或更高版本） |
| About the Quarto visual editor | 关于 Quarto 可视化编辑器 |
| Advanced | 高级 |
| An error occurred while looking for R Markdown templates. {0} | 查找 R Markdown 模板时发生错误。{0} |
| An updated version of the rmarkdown package is required to generate notebook HTML files. | 生成 Notebook HTML 文件需要更新版本的 rmarkdown 程序包。 |
| Apply CSS file | 应用 CSS 文件 |
| Apply theme | 应用主题 |
| Author: | 作者： |
| Author (optional): | 作者（可选）： |
| Cache chunk | 缓存代码块 |
| Cancel | 取消 |
| Can't find the YAML front matter for this document. Make sure the front matter is enclosed by lines containing only three dashes: ---. | 找不到此文档的 YAML 前置元数据。请确认前置元数据由仅包含三个连字符的行包围：---。 |
| Caption | 说明 |
| Change Chunk Type | 更改代码块类型 |
| Chunk | 代码块 |
| Chunk {0} | 代码块 {0} |
| Chunk Feedback | 代码块反馈 |
| Chunk HTML Output Frame | 代码块 HTML 输出框架 |
| Chunk HTML Page Output Frame | 代码块 HTML 页面输出框架 |
| Chunk Name: | 代码块名称： |
| Chunk options | 代码块选项 |
| Chunk Output in Console | 在控制台中显示代码块输出 |
| Chunk Output Inline | 行内显示代码块输出 |
| Chunk Pending Execution | 代码块等待执行 |
| chunks | 块 |
| Chunks Currently Running | 当前正在运行的代码块 |
| Clear All Output | 清除全部输出 |
| Clearing the Knitr cache will delete the cache directory for {0}. Are you sure you want to clear the cache now? | 清除 Knitr 缓存将删除 {0} 的缓存目录。 确定现在清除缓存吗？ |
| Clear Knitr Cache | 清除 Knitr 缓存 |
| Clear Knitr Cache… | 清除 Knitr 缓存… |
| Clear Output | 清除输出 |
| Clear Prerendered Output… | 清除预渲染输出… |
| Clear the knitr cache for the current document | 清除当前文档的 knitr 缓存 |
| Clear the output of the current notebook chunk | 清除当前 Notebook 代码块的输出 |
| Clear the prerendered output for the current document | 清除当前文档的预渲染输出 |
| close the Compile PDF tab | 关闭“编译 PDF”标签页 |
| Closing Compile PDF… | 正在关闭“编译 PDF”… |
| Collapse all code chunk output in the current file | 折叠当前文件中的所有代码块输出 |
| Collapse All Output | 折叠所有输出 |
| Color theme | 颜色主题 |
| Compile | 编译 |
| Compile a PDF from the current LaTeX or Sweave document | 从当前 LaTeX 或 Sweave 文档编译 PDF |
| Compile a report from the current R script | 从当前 R 脚本编译报告 |
| Compile PDF | 编译 PDF |
| Compile Report… | 编译报告… |
| Compile Report from R Script | 从 R 脚本编译报告 |
| Compile to PDF… | 编译到 PDF… |
| Compiling notebooks from R scripts | 从 R 脚本编译笔记本 |
| Compiling Reports from R Scripts | 从 R 脚本生成报告 |
| Couldn't determine the format options from the YAML front matter. Make sure the YAML defines a supported output format in its 'output' field. | 无法从 YAML 前置元数据中确定格式选项。请确认 YAML 的“output”字段定义了受支持的输出格式。 |
| Create | 创建 |
| Create a blank Quarto document in current directory | 在当前目录中新建空白 Quarto 文档 |
| Create a blank R HTML document in current directory | 在当前目录中新建空白 R HTML 文档 |
| Create a blank R Markdown document in current directory | 在当前目录中新建空白 R Markdown 文档 |
| Create a blank R Sweave document in current directory | 在当前目录中新建空白 R Sweave 文档 |
| Create a new Markdown document | 新建 Markdown 文档 |
| Create a new Quarto document | 新建 Quarto 文档 |
| Create a new R HTML document | 新建 R HTML 文档 |
| Create a new R Markdown document | 新建 R Markdown 文档 |
| Create a new R Markdown notebook | 新建 R Markdown 笔记本 |
| Create a new R Sweave document | 新建 R Sweave 文档 |
| Create an interactive HTML document with Observable JS components | 创建包含 Observable JS 组件的交互式 HTML 文档 |
| Create a standalone HTML document | 创建独立的 HTML 文档 |
| Create a standalone HTML presentation | 创建独立的 HTML 演示文稿 |
| Create a standalone HTML report that contains the code and output from your R script. | 创建包含 R 脚本代码和输出的独立 HTML 报告。 |
| Create a standalone report that contains the code and output from your R script. | 创建包含 R 脚本代码和输出的独立报告。 |
| Create Empty Document | 创建空文档 |
| Create R Notebook | 创建 R Notebook |
| Creating R Markdown documents | 创建 R Markdown 文档 |
| Creating R Notebooks | 创建 R Notebook |
| Crop figures with pdfcrop (if available) | 使用 pdfcrop 裁剪图形（如可用） |
| Date: | 日期： |
| (Default) | （默认） |
| Default Chunk Options | 默认代码块选项 |
| Default figure height in inches | 默认图形高度（英寸） |
| Default figure width in inches | 默认图形宽度（英寸） |
| Default Output Format: | 默认输出格式 : |
| Depth of headers for table of contents | 目录的标题层级 |
| Disconnect Account | 断开账户 |
| Document | 文档 |
| Download File | 下载文件 |
| Do you want to clear all the existing chunk output from your notebook? | 是否清除笔记本中现有的所有代码块输出？ |
| Edit {0} {1} Options | 编辑 {0} {1} 选项 |
| Edit Format Failed | 编辑格式失败 |
| Editor: | 编辑器: |
| Edit the R Markdown format options for the current file | 编辑当前文件的 R Markdown 格式选项 |
| Engine: | 引擎: |
| Error creating notebook: | 创建笔记本出错 : |
| Executing chunks | 正在执行代码块 |
| Executing Julia | 正在执行 Julia 代码 |
| Executing Julia chunks | 正在执行 Julia 代码块 |
| Executing Python | 正在执行 Python 代码 |
| Executing Python chunks | 正在执行 Python 代码块 |
| Expand all code chunk output in the current file | 在当前文件中扩展所有代码块输出 |
| Expand All Output | 展开所有输出 |
| Expand or collapse the output of the current notebook chunk | 展开或折叠当前 Notebook 代码块的输出 |
| Figures | 图形 |
| Figure scaling for Retina displays | Retina 显示屏图形缩放比例 |
| Find | 查找 |
| Find in Page | 在页面中查找 |
| Fold R code chunks | 折叠 R 代码块 |
| Font theme | 字体主题 |
| For more information on compiling reports, see the documentation at | 有关编译报告的更多信息，请参阅以下文档： |
| General | 常规 |
| Go to next chunk | 转到下一个代码块 |
| Go to Next Chunk | 转到下一个代码块 |
| Go to previous chunk | 转到上一个代码块 |
| Go to Previous Chunk | 转到上一个代码块 |
| Help on report types | 报告类型帮助 |
| Help on weaving Rnw files | Rnw 文件编织帮助 |
| HTML presentation viewable with any browser (you can also print to PDF with Chrome) | 可在任意浏览器中查看的 HTML 演示文稿（也可使用 Chrome 打印为 PDF） |
| Include table of contents | 包含目录 |
| Insert a new Bash chunk | 插入新的 Bash 代码块 |
| Insert a new code chunk | 插入新代码块 |
| Insert a new D3 chunk | 插入新的 D3 代码块 |
| Insert a new GraphViz chunk | 插入新的 GraphViz 代码块 |
| Insert a new Julia chunk | 插入新的 Julia 代码块 |
| Insert a new Mermaid chunk | 插入新的 Mermaid 代码块 |
| Insert a new Python chunk | 插入新的 Python 代码块 |
| Insert a new R chunk | 插入新的 R 代码块 |
| Insert a new Rcpp chunk | 插入新的 Rcpp 代码块 |
| Insert a new SQL chunk | 插入新的 SQL 代码块 |
| Insert a new Stan chunk | 插入新的 Stan 代码块 |
| Insert Chunk | 插入代码块 |
| Interactive | 交互式 |
| Interrupt | 中断 |
| Invalid Filename | 无效的文件名 |
| Invalid Pandoc format: {0} | 无效的 Pandoc 格式: {0} |
| Keep markdown source file | 保留 Markdown 源文件 |
| Keep tex source file used to produce PDF | 保留用于生成 PDF 的 TeX 源文件 |
| Kernel: | 内核: |
| Knit | 编织 |
| Knit{0} | 编织{0} |
| Knit Current Document | 编织当前文档 |
| Knit Directory | 编织目录 |
| Knit Document | 编织文档 |
| Knit options | 编织选项 |
| Knit Terminate Failed | Knit 终止失败 |
| Knit the current document | 编织当前文档 |
| Knit the document with a set of custom parameters | 使用一组自定义参数编织文档 |
| Knit to | 编织为 |
| Knit with Parameters… | 使用参数编织… |
| LaTeX Engine | LaTeX 引擎 |
| LaTeX typesetting | LaTeX 排版 |
| Learn more about Quarto | 详细了解 Quarto |
| Learn more about Quarto interactive documents | 详细了解 Quarto 交互式文档 |
| Learn more about Quarto presentations | 详细了解 Quarto 演示文稿 |
| Location: | 位置： |
| Markdown editing tools | Markdown 编辑工具 |
| Markdown File | Markdown 文件 |
| Markdown quick reference | Markdown 快速引用 |
| Markdown Quick Reference | Markdown 快速参考 |
| Modify Chunk Options | 修改代码块选项 |
| Name: | 名称 : |
| New Quarto Document | 新建 Quarto 文档 |
| New R Markdown | 新建 R Markdown |
| No | 否 |
| (None) | (无) |
| No occurrences found | 未找到匹配项 |
| Notebook | 笔记本 |
| Notebook Creation Failed | 笔记本创建失败 |
| Notebook Open Failed | 笔记本打开失败 |
| (No templates found) | （未找到模板） |
| Number section headings | 为章节标题编号 |
| OK | 确定 |
| One or more packages required for R Notebook creation were not installed. | 创建 R Notebook 所需的一个或多个程序包尚未安装。 |
| Open in Browser | 在浏览器中打开 |
| Open Markdown Quick Reference | 打开 Markdown 快速参考 |
| (optional) | (可选) |
| Output can't be cleared because there are still chunks running. Do you want to interrupt them? | 仍有代码块正在运行，因此无法清除输出。是否中断这些代码块？ |
| Output Format: | 输出格式 : |
| Output Options… | 输出选项… |
| PDF output requires a LaTeX installation (e.g. https&#58;//yihui.org/tinytex/) | 输出 PDF 需要安装 LaTeX（例如 https&#58;//yihui.org/tinytex/） |
| PDF output requires TeX (MiKTeX on Windows, MacTeX 2013+ on OS X, TeX Live 2013+ on Linux). | 输出 PDF 需要安装 TeX（Windows 上使用 MiKTeX，OS X 上使用 MacTeX 2013+，Linux 上使用 TeX Live 2013+）。 |
| PDF output via LaTeX (requires a LaTeX installation, e.g. https&#58;//yihui.org/tinytex/) | 通过 LaTeX 输出 PDF（需要安装 LaTeX，例如 https&#58;//yihui.org/tinytex/） |
| PDF output via Typst (bundled with Quarto; no additional software required) | 通过 Typst 输出 PDF（Quarto 已内置，无需安装其他软件） |
| PowerPoint previewing requires an installation of PowerPoint or OpenOffice | PowerPoint 预览需要安装 PowerPoint 或 OpenOffice |
| Presentation | 演示文稿 |
| Previewing Word documents requires an installation of MS Word (or Libre/Open Office on Linux) | 预览 Word 文档需要安装 Microsoft Word（Linux 上可使用 LibreOffice 或 OpenOffice） |
| Previewing Word documents requires an installation of MS Word (or Libre/Open Office on Linux). | 预览 Word 文档需要安装 MS Word（Linux 上使用 Libre/Open Office）。 |
| Preview the notebook ({0}) | 预览笔记本（{0}） |
| Print dataframes as | 数据框打印为 |
| Quarto Document | Quarto 文档 |
| Quarto Document… | Quarto 文档… |
| Rainbow Fenced Divs | 彩虹色围栏 Div |
| Recommended format for authoring (you can switch to PDF or Word output anytime) | 建议用于创作的格式（可随时切换为 PDF 或 Word 输出） |
| Recommended format for authoring (you can switch to PDF or Word output anytime). | 推荐用于编写文档的格式（可随时切换为 PDF 或 Word 输出）。 |
| Remove all code chunk output in the current file | 删除当前文件中的所有代码块输出 |
| Remove Inline Chunk Output | 删除行内代码块输出 |
| Render | 渲染 |
| Render Completed | 渲染完成 |
| Render Current Document | 渲染当前文档 |
| Render Document | 渲染文档 |
| Render figures with captions | 为图形添加图注 |
| Rendering notebook… | 正在渲染 Notebook… |
| Rendering notebook… (click to cancel) | 正在渲染 Notebook…（单击取消） |
| Render slide bullets incrementally | 逐项显示幻灯片项目符号 |
| Render the current document | 渲染当前文档 |
| Report output format: | 报告输出格式： |
| Report type: | 报告类型： |
| Restart R and Run All Chunks | 重启 R 并运行所有代码块 |
| Restart R session and run all chunks | 重新启动 R 会话并运行所有代码块 |
| Restart R Session and Run All Chunks | 重新启动 R 会话并运行所有代码块 |
| R Markdown cheat sheet | R Markdown 速查表 |
| R Markdown Cheat Sheet | R Markdown 速查表 |
| R Markdown Options | R Markdown 选项 |
| R Markdown Options… | R Markdown 选项… |
| R Markdown reference guide | R Markdown 参考指南 |
| R Markdown Reference Guide | R Markdown 参考指南 |
| R Markdown Templates Not Found | 未找到 R Markdown 模板 |
| Rmd Output Panel | Rmd 输出面板 |
| R Session Busy | R 会话忙 |
| RStudio could not determine how this document will be rendered. If the document specifies a custom render command in its YAML header, rendering will run that command, which can execute arbitrary code. Only continue if you trust this document. Render the document? | RStudio 无法确定此文档将如何渲染。如果文档在 YAML 标头中指定了自定义渲染命令，渲染时将运行该命令，而该命令可以执行任意代码。仅当您信任此文档时才应继续。是否渲染该文档？ |
| RStudio has finished rendering {0} to {1}. | RStudio 已将 {0} 渲染为 {1}。 |
| RStudio: Notebook Output | RStudio: 笔记本输出 |
| Run {0} | 运行 {0} |
| Run All Chunks Above | 运行上方所有代码块 |
| Run all chunks above the current one | 运行当前代码块上方的所有代码块 |
| Run All Chunks Below | 运行下方所有代码块 |
| Run all chunks below the current one | 运行当前代码块下方的所有代码块 |
| Run Chunk | 运行代码块 |
| Run Chunks | 运行代码块 |
| Run Current Chunk | 运行当前代码块 |
| Run Custom Render Command? | 运行自定义渲染命令？ |
| Run Document | 运行文档 |
| Run document options | 运行文档选项 |
| Run Next Chunk | 运行下一个代码块 |
| Running Julia chunks | 正在运行 Julia 代码块 |
| Running Python chunks | 正在运行 Python 代码块 |
| Run Setup Chunk | 运行设置代码块 |
| Run Setup Chunk Automatically | 自动运行 Setup 代码块 |
| Run the current code chunk | 运行当前代码块 |
| Run the initial setup chunk | 运行初始设置代码块 |
| Run the interactive document | 运行交互式文档 |
| Run the next code chunk | 运行下一个代码块 |
| Shiny Content | Shiny 内容 |
| Show Compile PDF | 显示 PDF 编译 |
| Show Compile PDF Pane | 显示“编译 PDF”窗格 |
| Show logo (square, at least 128x128) | 显示徽标（正方形，至少 128×128） |
| Show R Markdown | 显示 R Markdown |
| Show R Markdown Pane | 显示 R Markdown 窗格 |
| Slide transition | 幻灯片切换方式 |
| Slide transition speed | 幻灯片切换速度 |
| Specifying Knit parameters | 指定 Knit 参数 |
| Stop R Markdown Rendering | 停止 R Markdown 渲染 |
| Sweave Options… | Sweave 选项… |
| Switch chunk to Bash | 将代码块切换为 Bash |
| Switch chunk to Python | 将代码块切换为 Python |
| Switch chunk to R | 切换到 R |
| Switch chunk to Rcpp | 将代码块切换为 Rcpp |
| Switch chunk to SQL | 将代码块切换为 SQL |
| Switch chunk to Stan | 将代码块切换为 Stan |
| Switch markdown editing mode | 切换 Markdown 编辑模式 |
| Syntax highlighting | 语法高亮 |
| Template: | 模板 : |
| Templates | 模板 |
| The code in this chunk is scheduled to run later, when other chunks have finished executing. | 其他代码块执行完毕后，此代码块将按计划运行。 |
| The file '{0}' cannot be compiled to a PDF because TeX does not understand paths with spaces. If you rename the file to remove spaces then PDF compilation will work correctly. | 文件“{0}”无法编译为 PDF，因为 TeX 无法识别含空格的路径。请重命名文件并删除路径中的空格，然后再编译 PDF。 |
| Theme | 主题 |
| There are no parameters defined for the current R Markdown document. | 当前 R Markdown 文档未定义任何参数。 |
| The rendering of '{0}' is in progress. Do you want to terminate and close the tab? | 正在渲染“{0}”。是否终止渲染并关闭标签页？ |
| The rmarkdown package is not installed; notebook HTML file will not be generated. | 未安装 rmarkdown 程序包；不会生成笔记本 HTML 文件。 |
| The YAML front matter in this document could not be successfully parsed. This parse error needs to be resolved before format options can be edited. | 无法解析此文档中的 YAML 前置元数据。必须先解决此解析错误，才能编辑格式选项。 |
| This document specifies a custom render command in its YAML header: {0} Rendering will run this command, which can execute arbitrary code. Only continue if you trust this document. Run the command? | 此文档在 YAML 标头中指定了自定义渲染命令： {0} 渲染时将运行此命令，而该命令可以执行任意代码。仅当您信任此文档时才应继续。是否运行该命令？ |
| This notebook could not be opened. {0} | 此笔记本无法打开。 {0} |
| This notebook could not be opened. If the error persists, try removing the accompanying R Markdown file. {0} | 无法打开此笔记本。如果错误仍然存在，请尝试删除配套的 R Markdown 文件。 {0} |
| This notebook has the same name as an R Markdown file, but doesn't match it | 此 Notebook 与一个 R Markdown 文件同名，但内容不匹配 |
| This template contains multiple files. Create a new directory for these files: | 此模板包含多个文件。为这些文件创建一个新目录： |
| Title: | 标题： |
| Title (optional): | 标题（可选）： |
| Title Required | 必须填写标题 |
| Toggle Chunk Output Expansion | 切换代码块输出的展开状态 |
| Toggle Rainbow Fenced Divs Mode | 切换彩虹色围栏 Div 模式 |
| Toggle Visual Markdown Editor | 切换 Markdown 可视化编辑器 |
| Typeset LaTeX into PDF using: | 将 LaTeX 排版为 PDF 时使用: |
| Unable to Compile Report | 无法编译报表 |
| Unable to edit parameters (the R session is currently busy). | 无法编辑参数( R 会话目前繁忙)。 |
| Unable to parse markdown (please report at https&#58;//github.com/rstudio/rstudio/issues/new) | 无法解析 Markdown（请在 https&#58;//github.com/rstudio/rstudio/issues/new 报告） |
| Unknown LaTeX program type '{0}' specified (valid types are {1}) | 指定了未知的 LaTeX 程序类型“{0}”（有效类型为 {1}） |
| Unnamed chunk | 未命名代码块 |
| Unrecognized Pandoc token(s); {0} | 未识别的 Pandoc 符号 ; {0} |
| Unsupported extensions for markdown mode: {0} | Markdown 模式不支持的扩展: {0} |
| Untitled | 未命名 |
| Use smaller text on all slides | 在所有幻灯片中使用较小字号 |
| Use smart punctuation | 使用智能标点 |
| Use Visual Editor | 使用可视化编辑器 |
| Use visual markdown editor | 使用可视化 Markdown 编辑器 |
| Use widescreen dimensions | 使用宽屏尺寸 |
| Using R Markdown Parameters | 使用 R Markdown 参数 |
| Using R Markdown Templates | 使用 R Markdown 模板 |
| Using R Notebooks | 使用 R Notebook |
| Using Shiny with R Markdown | 使用 Shiny 与 R Markdown |
| Vertically center content on slides | 在幻灯片中垂直居中内容 |
| View the current {0} with Shiny ({1}) | 查看当前 {0} 与 Shiny ({1}) |
| View the R Markdown render log | 查看 R Markdown 渲染日志 |
| Waiting for notebook render to complete… | 正在等待笔记本渲染完成… |
| Weave Rnw files using: | 编织 Rnw 文件时使用: |
| Yes, Always | 是，始终允许 |
| Yes, Once | 是，仅此一次 |
| You must provide a title for the document | 您必须提供文档的标题 |

[返回目录](#按功能查词)

### 可视化编辑器

| 英文 | 简体中文 |
| --- | --- |
| {0}, {1} line | {0}，{1} 行 |
| {0}, {1} lines | {0}，{1} 行 |
| {0} Code Cell | {0} 代码单元格 |
| {0} Code Chunk | {0} 代码块 |
| {0} occurrences replaced. | 已替换 {0} 个匹配项。 |
| Activities | 活动 |
| Add to: | 添加到： |
| Advanced | 高级 |
| Align Column | 列对齐 |
| Alignment | 对齐 |
| All Types | 所有类型 |
| Alternative text: | 替代文本： |
| An error occurred. | 发生错误。 |
| An error occurred while loading citation data for this DOI. | 加载此 DOI 的引用数据时出错。 |
| An error occurred while searching PubMed. | 查询 PubMed 时发生错误。 |
| Animals &amp; Nature | 动物与自然 |
| An unexpected warning occurred. | 出现意外警告。 |
| An unknown error occurred. Please try again. | 发生未知错误。请重试。 |
| Any… | 快速插入… |
| Appearance: | 外观 : |
| Attributes | 属性 |
| (Auto) | (自动) |
| Auto Generate | 自动生成 |
| Automatic text wrapping (line breaks): | 自动文本换行（换行符）: |
| Bibligraphy file name | 参考文献文件名 |
| Block | 块 |
| Block containing other content | 包含其他内容的区块 |
| Block Format | 区块格式 |
| Blockquote | 块引用 |
| Blockquote | 块引用（Blockquote） |
| Bold | 粗体 |
| Browse… | 浏览… |
| Bulleted List | 项目符号列表 |
| Bullet List | 项目符号列表（Bullet List） |
| Bullets &amp; Numbering | 项目符号与编号 |
| Callout | 标注框 |
| Callout | 标注框（Callout） |
| Capitalize | 首字母大写 |
| Caption: | 标题： |
| Caption: | 说明 : |
| Center | 居中 |
| (Choose Format) | (选择格式) |
| Choose preferred skin tone: | 选择偏好的肤色： |
| (chunk {0}) | （代码块 {0}） |
| Citation data for this DOI couldn't be found. | 找不到此 DOI 的引用数据。 |
| Classes | 类 |
| Clear Formatting | 清除格式 |
| Code | 代码 |
| Code Block | 代码块 |
| Code Block… | 代码块… |
| Code Block… | 代码块（Code Block…） |
| Collapse All Chunks | 折叠所有代码块 |
| Collapse Chunk | 折叠代码块 |
| Columns: | 列数: |
| Comment | 批注（Comment） |
| Comment | 注释 |
| Content: | 内容 : |
| Content divided into tabs | 分置于多个选项卡中的内容 |
| Content framed for special emphasis | 以边框突出显示的内容 |
| Content in rows and columns | 按行和列排列的内容 |
| Copied to Clipboard | 已复制到剪贴板 |
| Create: | 创建： |
| CSS styles | CSS 样式 |
| Custom | 自定义 |
| Decimal | 小数 |
| Default | 默认 |
| (Default for presentation) | (演示文稿默认设置) |
| Default spacing between list items: | 列表项默认间距: |
| Definition | 定义列表 |
| Definition List | 定义列表 |
| Definition List | 定义列表（Definition List） |
| Delete %d Rows | 删除 %d 行 |
| Delete Table | 删除表格 |
| Description | 说明 |
| Display | 显示 |
| Display Math | 行间公式 |
| Display Math | 行间公式（Display Math） |
| Div… | 区块（Div…） |
| Div Attributes | Div 元素属性 |
| Document Outline | 文档大纲 |
| Edit Attributes | 编辑属性 |
| Edit Attributes… | 编辑属性… |
| Edit Equation ID | 编辑公式 ID |
| Editing comment | 编辑批注 |
| Editor content width (px): | 编辑器内容宽度（像素）: |
| Editor font size: | 编辑器字体大小: |
| (e.g. color: gray;) | （例如 color: gray;） |
| (e.g. .illustration) | （例如 .illustration） |
| (e.g. #overview) | （例如 #overview） |
| Emoji… | 表情符号（Emoji…） |
| emoji name | 搜索 Emoji |
| Enable Prosemirror DevTools | 启用 ProseMirror 开发工具 |
| Enter Prefix | 输入前缀 |
| Equation IDs must start with eq- | 公式 ID 必须以 eq- 开头 |
| Equations | 公式 |
| Error | 错误 |
| Example | 示例 |
| Executable {0} cell | 可执行 {0} 代码单元格 |
| Executable {0} chunk | 可执行 {0} 代码块 |
| Executable Cell | 可执行单元格 |
| Expand All Chunks | 展开所有代码块 |
| Expand Chunk | 展开代码块 |
| Find/Replace | 查找/替换 |
| Flags | 旗帜 |
| Food &amp; Drink | 食物与饮品 |
| Footnote | 脚注 |
| Footnote | 脚注（Footnote） |
| Format | 格式 |
| Format: | 格式 : |
| Format: | 格式： |
| General | 常规 |
| Go to Next Chunk | 转到下一个代码块 |
| Go to Next Section | 转到下一节 |
| Go to Previous Section | 转到上一节 |
| Header 1 | 标题 1 |
| Header 2 | 标题 2 |
| Header 3 | 标题 3 |
| Header 4 | 标题 4 |
| Header 5 | 标题 5 |
| Header 6 | 标题 6 |
| Heading | 标题 |
| Height: | 高度 : |
| Horizontal Line | 水平线（Horizontal Line） |
| Horizontal Rule | 水平分隔线 |
| HRef | 链接目标 |
| HTML Block | HTML 块 |
| HTML Block | HTML 块（HTML Block） |
| HTML Inline… | 行内 HTML… |
| IDs | ID |
| Include table header | 包含表头 |
| Incremental (one item at a time) | 递增显示（每次一项） |
| Inline | 行内 |
| Inline Math | 行内公式 |
| Inline Math | 行内公式（Inline Math） |
| Inline R Code | 行内 R 代码（Inline R Code） |
| Insert | 插入 |
| Insert:::Callout… | 插入:::标注框… |
| Insert %d Columns Left | 在左侧插入 %d 列 |
| Insert %d Columns Right | 在右侧插入 %d 列 |
| Insert:::Em Dash (—) | 插入:::长破折号（—） |
| Insert Emoji… | 插入 Emoji… |
| Insert:::En Dash (–) | 插入:::短破折号（–） |
| Insert:::Non-Breaking Space | 插入:::不换行空格 |
| Insert:::Slide Columns | 插入:::幻灯片分栏 |
| Insert:::Slide Notes | 插入:::幻灯片备注 |
| Insert:::Slide Pause | 插入:::幻灯片暂停 |
| Insert Table | 插入表格 |
| Insert Table… | 插入表格… |
| Insert Tabset | 插入标签集 |
| Insert:::Tabset… | 插入:::标签页组… |
| Insert Unicode… | 插入 Unicode… |
| In-text | 文中引用 |
| Invalid ID | 无效的 ID |
| Italic | 斜体 |
| Item Checkbox | 列表项复选框 |
| Item Checked | 列表项已选中 |
| Item display: | 列表项显示： |
| (key=value, one per line) | （key=value，每行一个） |
| keyword or codepoint | 关键词或码位 |
| Language | 语言 |
| LaTeX environment: | LaTeX 环境: |
| LaTeX Math | LaTeX 数学公式 |
| Learn more about automatic line wrapping | 详细了解自动换行 |
| Learn more about R Markdown visual editing mode | 详细了解 R Markdown 可视化编辑模式 |
| Learn more about visual mode line wrapping options | 详细了解可视化模式自动换行选项 |
| Left | 左对齐 |
| Lift Item | 减少列表项缩进 |
| Line Block | 行块（Line Block） |
| Line that spans across the page | 横跨页面的水平线 |
| List | 列表 |
| List Attributes… | 列表属性… |
| Listings | 代码清单 |
| List type: | 列表类型： |
| List using bullets for items | 使用项目符号的列表 |
| List using numbers for items | 使用编号的列表 |
| List with a definition for each item | 每个条目都带有定义的列表 |
| Loading Collections… | 正在加载收藏… |
| Loading Cross References | 正在加载交叉引用 |
| Looking Up DOI.. | 正在查找 DOI… |
| Markdown format changes require a reload of the visual editor. | Markdown 格式发生更改，需要重新加载可视化编辑器。 |
| Math set apart from the main text | 与正文分开显示的数学公式 |
| Math within a line or paragraph | 行或段落中的数学公式 |
| My Sources | 我的来源 |
| No Content Specified | 未指定内容 |
| No items | 暂无项目 |
| No matching packages | 未找到匹配的 R 包 |
| No matching symbols | 未找到匹配的符号 |
| (None) | （无） |
| Non-Incremental (all items at once) | 一次显示（所有项同时） |
| No Results | 未找到匹配项 |
| No results matching these search terms. | 未找到与这些关键词匹配的结果。 |
| Normal | 常规 |
| Note placed at the bottom of the page | 位于页面底部的注释 |
| Number delimiter: | 编号分隔符： |
| Numbered List | 编号列表 |
| Numbered List | 编号列表（Numbered List） |
| Number style: | 编号样式： |
| Objects | 物品 |
| - Optional | - 可选 |
| (optional) | (可选) |
| (Optional) | (可选) |
| (Optional) | （可选） |
| Other | 其他 |
| Pandoc HTML output does not support custom number delimiters, so the editor will always display the Period style | Pandoc HTML 输出不支持自定义编号分隔符，因此编辑器将始终显示句点样式 |
| Paragraph | 段落 |
| Part heading | 篇标题 |
| Pause after content | 显示内容后暂停 |
| People &amp; Body | 人物与身体 |
| Please enter a custom prefix for this reference. | 请为此交叉引用输入自定义前缀。 |
| Preferred skin tone | 首选肤色 |
| Prefix | 前缀 |
| Preserve leading spaces and line breaks | 保留行首空格和换行 |
| Prosemirror DevTools | ProseMirror 开发工具 |
| Raw | 原始内容 |
| Raw {0} | 原始内容 {0} |
| Raw Block… | 原始块… |
| Raw Block… | 原始块（Raw Block…） |
| Raw content block | 原始内容块 |
| Raw HTML content | 原始 HTML 内容 |
| Raw Inline… | 原始行内内容… |
| Raw Inline… | 原始行内内容（Raw Inline…） |
| Raw inline content | 原始行内内容 |
| Raw TeX content | 原始 TeX 内容 |
| R code within a line or paragraph | 行或段落中的 R 代码 |
| Reading Collections… | 正在读取收藏… |
| Redo | 重做 |
| Remove Format | 删除格式 |
| Right | 右对齐 |
| Rows: | 行数: |
| R Package | R 包 |
| Search | 搜索 |
| Searching PubMed…. | 正在搜索 PubMed… |
| Section heading | 章节标题 |
| Section quoted from another source | 引用其他来源的段落 |
| Sections | 章节 |
| Select All | 全选 |
| Shortcode | 短代码（Shortcode） |
| Shortcode | 短码 |
| Shortcode command | 短代码命令 |
| Show document outline by default | 默认显示文档大纲 |
| Show icon | 显示图标 |
| Show margin column indicator in code blocks | 在代码块中显示边距列指示线 |
| Sink Item | 增加列表项缩进 |
| Skin tone | 肤色 |
| Slide Columns | 幻灯片分列（Slide Columns） |
| Slide Notes | 幻灯片备注（Slide Notes） |
| Slide Pause | 幻灯片暂停（Slide Pause） |
| Slide speaker notes | 幻灯片演讲者备注 |
| Small Caps | 小型大写字母 |
| Small heading | 小标题 |
| Smileys &amp; Emotion | 笑脸与情感 |
| Source | 源代码 |
| Source code display | 显示源代码 |
| Span Attributes | Span 元素属性 |
| Special Characters | 特殊字符 |
| Starting number: | 起始编号： |
| Strikeout | 删除线 |
| Subscript | 下标 |
| Sub-section heading | 小节标题 |
| Superscript | 上标 |
| Switch to Visual Mode | 切换到可视化模式 |
| Symbol… | 符号（Symbol…） |
| Symbols | 符号 |
| (Tab {0}{1}) | （标签页 {0}{1}） |
| Table | 表格 |
| Table | 表格（Table） |
| Table… | 表格… |
| Table Align Column:::Center | 表格列对齐:::居中 |
| Table Align Column:::Default | 表格列对齐:::默认 |
| Table Align Column:::Left | 表格列对齐:::左对齐 |
| Table Align Column:::Right | 表格列对齐:::右对齐 |
| Table Caption | 表格说明 |
| Table:::Delete Column | 表格:::删除列 |
| Table:::Delete %d Columns | 表格:::删除 %d 列 |
| Table:::Delete Row | 表格:::删除行 |
| Table Header | 表头 |
| Table:::Insert Column Left | 表格:::在左侧插入列 |
| Table:::Insert Column Right | 表格:::在右侧插入列 |
| Table:::Insert %d Rows Above | 表格:::在上方插入 %d 行 |
| Table:::Insert %d Rows Below | 表格:::在下方插入 %d 行 |
| Table:::Insert Row Above | 表格:::在上方插入行 |
| Table:::Insert Row Below | 表格:::在下方插入行 |
| Table:::Next Cell | 表格:::下一个单元格 |
| Table:::Previous Cell | 表格:::上一个单元格 |
| Tables | 表格 |
| Tab names: | 标签名称 : |
| Tabs | 标签页 |
| Tabset | 选项卡组（Tabset） |
| Term | 术语 |
| TeX Block | TeX 块 |
| TeX Block | TeX 块（TeX Block） |
| TeX Inline | 行内 TeX |
| Text | 文本 |
| Text: | 文本 : |
| Theorems | 定理 |
| The visual editor is not available in untrusted projects. | 可视化编辑器不能用于不可信项目。 |
| Tight layout (less vertical space between list items) | 紧凑布局（减小列表项之间的垂直间距） |
| Tight List | 紧凑列表 |
| Title attribute: | 标题属性 : |
| Title/Tooltip: | 标题/工具提示： |
| Travel &amp; Places | 旅行与地点 |
| Two column layout | 双列布局 |
| Type: | 类型 : |
| type / to insert a block (code, math, figure, div, etc.) | 输入 / 可插入内容块（代码、公式、图形、Div 等） |
| type to search… | 输入以搜索… |
| Unable to activate visual mode (document contains example lists which are not currently supported) | 无法激活可视化模式（文档包含当前不支持的示例列表） |
| Unable to activate visual mode (error parsing code chunks out of document) | 无法激活可视化模式（解析文档代码块时出错） |
| Unable to activate visual mode (unsupported front matter format or non top-level YAML block) | 无法激活可视化模式（不支持的前置元数据格式或非顶层 YAML 块） |
| Unable to reach server to load citation data for this DOI. | 无法连接服务器以加载此 DOI 的引用数据。 |
| Unable to search PubMed. Please check your network connection and try again. | 无法查询 PubMed。请检查网络连接后重试。 |
| Underline | 下划线 |
| Undo | 撤销 |
| Unicode symbol / special character | Unicode 符号或特殊字符 |
| Units | 单位 |
| (Untitled) | （无标题） |
| Unwrap Div | 取消 Div 包裹 |
| Unwrap Span | 取消 Span 包裹 |
| Use Visual Editor | 使用可视化编辑器 |
| Use visual editor by default for new documents | 新文档默认使用可视化编辑器 |
| Use Visual Mode | 使用可视化模式 |
| Validation Error | 验证失败 |
| Visual | 可视化 |
| Visual Editor | 可视化编辑器 |
| visual editor {0} | 可视化编辑器 {0} |
| Visual Mode: Markdown Output | 可视化模式：Markdown 输出 |
| Visual Mode Preferences | 可视化模式首选项 |
| Visual mode will re-write your markdown source code using Pandoc's default markdown writer. Click here to learn more about markdown output from visual mode. | 可视化模式会用 Pandoc 的默认 Markdown 格式重新生成源代码。详细了解可视化模式的 Markdown 输出。 |
| Warning | 警告 |
| Whether or not the use of Visual Mode has been confirmed. | 是否已确认使用可视化模式。 |
| Width: | 宽度 : |
| Wrap at column: | 在此列自动换行: |
| Write canonical visual mode markdown in source mode: | 在源代码模式中写入规范的可视化模式 Markdown: |
| Xaringan presentations cannot be edited in visual mode. | Xaringan 演示文稿无法在可视化模式中编辑。 |
| YAML Block | YAML 块 |
| YAML metadata block | YAML 元数据块 |
| You are activating R Markdown visual editing mode. This mode enables you to compose markdown using a familiar word processor style interface. | 在可视化模式下，您可以像使用文字处理软件一样编辑 Markdown。 |
| You cannot enter visual mode while using realtime collaboration. | 使用实时协作时无法进入可视化模式。 |
| You can switch between visual and source mode at any time (editing location and undo/redo state will be preserved when you switch). | 您可以随时在可视化和源代码模式之间切换。切换时会保留编辑位置和撤销、重做记录。 |
| You must provide a value for image width. | 您必须提供图像宽度的值。 |
| You must provide a value for the citation id. | 您必须为引用 ID 提供值。 |
| You must provide a value for the link target. | 您必须为链接目标提供值。 |
| You must provide content to apply the raw format to. | 您必须提供内容来应用原始格式。 |
| You must specify at least two tab names | 您必须指定至少两个标签名 |

[返回目录](#按功能查词)

### 插图和文献引用

| 英文 | 简体中文 |
| --- | --- |
| Add to bibliography: | 添加到参考文献： |
| An error occurred while searching DataCite. | 查询 DataCite 时发生错误。 |
| An error occurred while searching for this DOI. | 查询此 DOI 时发生错误。 |
| Are you sure you want to write canonical markdown from source mode for all R Markdown files? This preference should generally only be used at a project level (to prevent re-writing of markdown source that you or others don't intend to use with visual mode). Change this preference now? | 确定要在源代码模式下为所有 R Markdown 文件写入规范 Markdown 吗？ 通常应仅在项目级别使用此首选项，以免重写您或他人无意在可视化模式中使用的 Markdown 源代码。 是否立即更改此首选项？ |
| Bibliography | 参考文献 |
| Book | 图书 |
| Book Chapter | 图书章节 |
| Book Part | 图书分部 |
| Book Section | 图书小节 |
| Book Series | 丛书 |
| Citation: | 引用： |
| Citation… | 文献引用… |
| Citation… | 引用（Citation…） |
| Citation from | 引用来源： |
| Citation from DOI | 来自 DOI 的引用 |
| Citation Id: | 引用 ID： |
| Content | 内容 |
| Copy Link to Clipboard | 复制链接到剪贴板 |
| Create bibliography file: | 创建参考文献文件： |
| Creating bibliography entries… | 正在创建参考文献条目… |
| Creating bibliography entry… | 正在创建参考文献条目… |
| Cross Reference | 交叉引用 |
| Cross Reference | 交叉引用（Cross Reference） |
| Dataset | 数据集 |
| Dissertation | 学位论文 |
| DOI Unavailable | DOI 无法获取 |
| Enter a PubMed query to search for citations. | 输入 PubMed 查询以搜索引用。 |
| Enter search terms to search Crossref | 输入关键词以搜索 Crossref |
| Enter search terms to search DataCite | 输入关键词以搜索 DataCite |
| Entry | 词条 |
| Figure | 图 |
| Figure / Image… | 插图或图片… |
| Figure / Image… | 图形／图像（Figure / Image…） |
| Figure or inline image | 图形或行内图像 |
| Figures | 图形 |
| Format: | 格式： |
| From DOI | 通过 DOI |
| Heading | 标题 |
| Image | 图像 |
| Image expressing idea, emotion, etc. | 表达想法、情感等的图像 |
| Image (File or URL): | 图像( 文件或 URL ) : |
| Image not found | 找不到图片 |
| Insert Citation | 插入引用 |
| Insert Citation Anyway | 仍要插入引用 |
| Insert Cross Reference | 插入交叉引用 |
| Insert:::Hard Line Break | 插入:::强制换行 |
| Invalid Citation | 引用无效 |
| Journal | 期刊 |
| Journal Issue | 期刊单期 |
| Journal Volume | 期刊卷 |
| Learn more about visual editing mode | 详细了解可视化编辑模式 |
| Line Block | 行块 |
| &#91;Link&#93; | &#91;链接&#93; |
| Link | 链接 |
| Link… | 链接… |
| Link… | 链接（Link…） |
| Link to: | 链接到 : |
| Link to another location | 指向其他位置的链接 |
| Lock ratio | 锁定比率 |
| Lock ratio | 锁定宽高比 |
| Looking up DOI… | 正在查找 DOI… |
| Looking up DOI…. | 正在查询 DOI… |
| Monograph | 专著 |
| No data for this DOI could be found. | 未找到此 DOI 对应的数据。 |
| No Matching Cross References Found. | 未找到匹配的交叉引用。 |
| or DOI | 或 DOI |
| Other | 其他 |
| Paste a DOI to search | 粘贴 DOI 进行搜索 |
| Paste or enter a DOI to find citation data. | 粘贴或输入 DOI 以查找引用数据。 |
| Please provide a validation citation Id. | 请提供有效的引用 ID。 |
| Please select a cross reference to insert. | 请选择要插入的交叉引用。 |
| Please select a unique citation Id. | 请选择唯一的引用 ID。 |
| Proceedings | 会议论文集 |
| Reading bibliography… | 正在读取文献… |
| Reference to a source | 对来源的引用 |
| Reference to related content | 对相关内容的引用 |
| Remove Link | 删除链接 |
| Remove Link | 移除链接 |
| Report | 报告 |
| Saving bibliography… | 正在保存参考文献… |
| Search Crossref for Citations | 在 Crossref 中搜索引用 |
| Search DataCite for Citations | 在 DataCite 中搜索引用 |
| Search for citation | 搜索引用 |
| Search for Cross Reference | 搜索交叉引用 |
| Searching Crossref…. | 正在搜索 Crossref… |
| Searching DataCite…. | 正在搜索 DataCite… |
| Search PubMed for Citations | 在 PubMed 中搜索引用 |
| Selected Citation Keys | 已选引用键 |
| Series | 系列出版物 |
| The citekey includes invalid characters such as a space or a special character. | 引用键包含空格或特殊字符等无效字符。 |
| This citation can't be added to the bibliography because it is missing required fields. | 此引用缺少必填字段，无法添加到参考文献列表。 |
| Unable to search DataCite. Please check your network connection and try again. | 无法查询 DataCite。请检查网络连接后重试。 |
| Unable to search for this DOI. Please check your network connection and try again. | 无法查询此 DOI。请检查网络连接后重试。 |
| Visual Mode: Zotero | 可视化模式：Zotero |
| Write references at end of current: | 将参考文献写在当前内容末尾: |
| You must provide a bibliography file name. | 您必须提供参考文献文件名。 |
| You must select a bibliography. | 您必须选择参考书目。 |

[返回目录](#按功能查词)

### 预览和演示

| 英文 | 简体中文 |
| --- | --- |
| '{0}' is not a known previewer for JavaScript files. Did you mean 'r2d3'? | “{0}”不是已知的 JavaScript 文件预览器。您是不是想用“r2d3”？ |
| Are you sure you want to clear all of the items in the history? | 确定要清除历史记录中的所有项目吗？ |
| Clear all viewer items | 清空全部查看器项目 |
| Clearing Knitr Cache… | 正在清除 Knitr 缓存… |
| Clearing the Knitr cache will discard previously cached output and re-run all of the R code chunks within the presentation. Are you sure you want to clear the cache now? | 清除 Knitr 缓存将丢弃先前缓存的输出，并重新运行演示文稿中的所有 R 代码块。 确定要立即清除缓存吗？ |
| Clearing viewer… | 正在清除查看器… |
| Clear Knitr Cache | 清除 Knitr 缓存 |
| Clear Knitr Cache… | 清除 Knitr 缓存… |
| Clear knitr cache for this presentation | 清除此演示文稿的缓存 |
| Clear Viewer | 清除查看器 |
| Close | 关闭 |
| Closing Presentation… | 正在关闭演示文稿… |
| Copy to Clipboard… | 复制到剪贴板… |
| Copy to the system clipboard | 复制到系统剪贴板 |
| Could Not Publish | 无法发布 |
| Create a new Quarto presentation | 新建 Quarto 演示文稿 |
| Create a new R presentation | 新建 R 演示文稿 |
| Download the page to a local file | 将页面下载到本地文件 |
| Download to Local File | 下载到本地文件 |
| Edit | 编辑 |
| Edit Presentation Source | 编辑演示文稿来源 |
| Edit source file | 编辑源文件 |
| Edit this slide of the presentation | 编辑演示文稿的当前幻灯片 |
| Error | 错误 |
| Error Clearing Cache | 清除缓存出错 |
| Error Previewing JavaScript | 预览 JavaScript 时出错 |
| Error Saving Presentation | 保存演示文稿时出错 |
| Export | 导出 |
| File on Local Computer… | 本地计算机上的文件… |
| File on RStudio Server… | RStudio Server 上的文件… |
| Find | 查找 |
| Find in Page | 在页面中查找 |
| Go back | 后退 |
| Go forward | 前进 |
| Go to the first slide | 转到第一张幻灯片 |
| Go to the next slide | 转到下一张幻灯片 |
| Go to the previous slide | 转到上一张幻灯片 |
| HTML Preview Panel | HTML 预览面板 |
| Knitting… | 编织… |
| Log | 日志 |
| More | 更多 |
| More presentation commands | 更多演示文稿命令 |
| New R Presentation | 新建 R 演示文稿 |
| No occurrences found | 未找到匹配项 |
| Open a browser to print the presentation | 在浏览器中打开并打印演示文稿 |
| Opening Presentation… | 正在打开演示文稿… |
| Open Page with Web Browser | 使用 Web 浏览器打开页面 |
| Preparing to export plot… | 正在准备导出图形… |
| Present | 演示 |
| Presentation | 演示文稿 |
| Presentation: {0} | 演示文稿: {0} |
| Presentation Frame | 演示文稿框架 |
| Presentation Preview | 演示文稿预览 |
| Presentation Slides Toolbar | 演示幻灯片工具栏 |
| Presentation Tab | 演示文稿标签页 |
| Presentation Toolbar | 演示文稿工具栏 |
| Present from Beginning | 从头开始演示 |
| Present from the first slide in an external web browser | 在外部 Web 浏览器中从第一张幻灯片开始演示 |
| Present in an external web browser | 在外部浏览器中演示 |
| Preview | 预览 |
| Preview: | 预览 : |
| Preview Document as HTML | 预览文档为 HTML |
| Preview failed | 预览失败 |
| Preview Images and Equations | 预览图像和方程式 |
| Previewing this file will run the following R code: {0} Only continue if you trust this file. Run this code? | 预览此文件将运行以下 R 代码 : {0} 只有在您信任此文件时才会继续。 运行这个代码? |
| Preview in Viewer Pane | 在查看器窗格中预览 |
| Preview in Window | 在窗口中预览 |
| Preview JS | 预览 JavaScript |
| Preview Notebook | 预览笔记本 |
| Preview SQL | 预览 SQL |
| Preview Tab | 预览标签页 |
| Preview the active JavaScript document | 预览活动 JavaScript 文档 |
| Preview the active SQL document | 预览活动 SQL 文档 |
| Print | 打印 |
| Quarto Presentation… | Quarto 演示文稿… |
| Refresh Presentation | 刷新演示文稿 |
| Refresh the presentation | 刷新演示文稿 |
| Refresh the presentation preview | 刷新演示文稿预览 |
| Refresh the preview | 刷新预览 |
| Refresh viewer | 刷新查看器 |
| Remove current viewer item | 移除当前查看器项目 |
| R Presentation | R 演示文稿 |
| R Presentations require the knitr package (version 1.2 or higher) | R 演示文稿需要 knitr 程序包（1.2 或更高版本） |
| Run Preview? | 运行预览？ |
| Save As | 另存为 |
| Save as an image file | 另存为图像文件 |
| Save as a standalone web page | 另存为独立的网页 |
| Save as Image… | 另存为图像… |
| Save As Web Page | 另存为网页 |
| Save as Web Page… | 另存为网页… |
| Save As Web Page… | 另存为网页… |
| Save File As | 文件另存为 |
| Save Presentation As | 演示文稿另存为 |
| Save source files and refresh viewer | 保存源文件和刷新查看器 |
| Save the page to another location | 将页面保存到其它位置 |
| Save the presentation as a standalone web page | 将演示文稿另存为独立的网页 |
| Saving as web page… | 正在保存为网页… |
| Saving File… | 正在保存文件… |
| Saving Presentation… | 正在保存演示文稿… |
| Saving standalone web pages | 正在保存独立网页 |
| Show a preview of the current document as HTML | 以 HTML 形式预览当前文档 |
| Show in new window | 在新窗口中显示 |
| Show presentation in full screen mode | 以全屏模式显示演示文稿 |
| Slide | 幻灯片 |
| Stop application | 停止应用程序 |
| Sync Editor | 同步编辑器 |
| Unable to Preview | 无法预览 |
| Unknown Console Directive | 未知的控制台指令 |
| Unknown Presentation Command | 未知的演示文稿命令 |
| URL Browser | URL 浏览器 |
| URL Viewer displayed | 已显示 URL 查看器 |
| View a larger version in a new window | 在新窗口中查看更大的版本 |
| Viewer | 查看器 |
| Viewer Content | 查看器内容 |
| Viewer Pane | 查看器窗格 |
| Viewer Pane Preview | 查看器窗格预览 |
| Viewer Tab | 查看器标签页 |
| View in Browser | 在浏览器中查看 |
| View the page with the system web browser | 用系统网页浏览器查看页面 |
| View the presentation in an external web browser | 在外部网页浏览器中查看演示文稿 |
| web page | 网页 |
| Zoom | 缩放 |

[返回目录](#按功能查词)

### 发布和分享

| 英文 | 简体中文 |
| --- | --- |
| {0} &#91;Deprecated&#93; | {0} &#91;已弃用&#93; |
| {0} Not Registered | {0} 未登记 |
| {0,number} environment variables will be published with this {1}. | 将随此 {1} 发布 {0,number} 个环境变量。 |
| 1 environment variable will be published with this {1}. | 将随此 {1} 发布 1 个环境变量。 |
| About Posit Connect | 关于 Posit Connect |
| Account Connect Failed | 账户连接失败 |
| Account Not Connected | 未连接账户 |
| Account Validation Failed | 账户验证失败 |
| Account Verified | 账户已验证 |
| A cloud service run by RStudio. Publish Shiny applications | 由 RStudio 运营的云服务，可将 Shiny 应用 |
| A cloud service run by RStudio. Publish Shiny applications and interactive documents to the Internet. | 由 RStudio 运营的云服务，可将 Shiny 应用和交互式文档发布到互联网。 |
| Add environment variables… | 添加环境变量… |
| Adding account… | 正在添加账户… |
| Add more… | 添加更多… |
| Add new account | 添加新账户 |
| All of the documents in the directory {0} will be published. | 将发布目录 {0} 中的所有文档。 |
| and interactive documents to the Internet. | 和交互式文档发布到互联网。 |
| Another deployment is currently in progress; only one deployment can be performed at a time. | 另一项部署正在进行；每次只能执行一项部署。 |
| API Not Publishable | API 不可发布 |
| Application | 应用程序 |
| Are you sure you want to remove all local deployment history for {0}? | 确定要移除 {0} 的所有本地部署历史记录吗？ |
| a scheduled report | 排定的报告 |
| Authentication failed. If you did not cancel authentication, try again, or contact your server administrator for assistance. | 身份验证失败。如果您没有取消身份验证，请重试或联系服务器管理员寻求帮助。 |
| A window will open momentarily to confirm your account. If it doesn't, click here to open it: | 稍后将打开一个窗口以确认您的账户。如果窗口未打开，请单击此处： |
| Build web applications with Shiny | 使用 Shiny 构建 Web 应用 |
| Cancel | 取消 |
| Cannot Add File | 无法添加文件 |
| Can't Find Servers | 找不到服务器 |
| Can't publish {0} | 无法发布 {0} |
| Check All | 全部选中 |
| Checking server connection… | 正在检查服务器连接… |
| Check SSL certificates when publishing | 发布时检查 SSL 证书 |
| Choose Account Type | 选择账户类型 |
| Choose this option if you want to be able to rebuild your {0} on the server. | 如果希望能够在服务器上重新构建 {0}，请选择此选项。 |
| Choose this option if you want to create {0} or rebuild your {1} on the server. | 如果希望在服务器上创建 {0} 或重新构建 {1}，请选择此选项。 |
| Choose this option to publish the content as it appears in RStudio. | 选择此选项可按内容在 RStudio 中显示的样子发布。 |
| Clear List | 清除列表 |
| Click Show on the token you want to use, then Show Secret and Copy to Clipboard. Paste the result here: | 在要使用的令牌上单击显示，然后单击显示密钥和复制到剪贴板。将结果粘贴到此处： |
| Click your name, then choose Tokens from your account menu. | 单击您的姓名，然后从账户菜单中选择令牌。 |
| Close | 关闭 |
| Collecting files… | 正在收集文件… |
| Compare Results | 比较结果 |
| Compare test results for Shiny application | 比较 Shiny 应用的测试结果 |
| Configure Application… | 配置应用程序… |
| Configure the application | 配置应用程序 |
| Confirm account on {0} | 确认账户 {0} |
| Confirm Remove Account | 确认删除账户 |
| Connect Account | 连接账户 |
| Connecting account… | 正在连接账户… |
| Connecting your Posit Connect Cloud account… | 正在连接您的 Posit Connect Cloud 账户… |
| Connecting your ShinyApps Account | 正在连接您的 ShinyApps 账户 |
| Connect or disconnect accounts | 连接或断开账户 |
| Connect Posit Connect Cloud Account | 连接 Posit Connect Cloud 账户 |
| Connect Publishing Account | 连接发布账户 |
| Connect ShinyApps.io Account | 连接 ShinyApps.io 账户 |
| Contact your Posit Connect server administrator if you need its URL. | 如果需要 Posit Connect 服务器的 URL，请联系服务器管理员。 |
| Content | 内容 |
| Content Not Publishable | 内容无法发布 |
| Content Publish Failed | 内容发布失败 |
| Could not cancel deployment | 无法取消部署 |
| Could not deploy application '{0}': {1} | 无法部署应用程序 '{0}': {1} |
| Could not determine application deployments for '{0}':{1} | 无法确定“{0}”的应用部署：{1} |
| Could not determine the list of files to deploy. | 无法确定要部署的文件列表。 |
| Could not determine the list of files to deploy. Try re-rendering and ensuring that you're publishing to a server which supports this kind of content. | 无法确定要部署的文件列表。请尝试重新渲染，并确保发布到支持此类内容的服务器。 |
| Could not find files to deploy: {0} | 找不到要部署的文件 : {0} |
| Could Not Publish | 无法发布 |
| Could not reload the Shiny application. {0} | 无法重新加载 Shiny 应用。 {0} |
| Could not stop the Shiny application. {0} | 无法停止 Shiny 应用。 {0} |
| Create a new Plumber API | 新建 Plumber API |
| Create a new Shiny web application | 新建 Shiny Web 应用 |
| Create an HTML document with interactive Shiny components. | 创建包含交互式 Shiny 组件的 HTML 文档。 |
| Create an interactive HTML document with Shiny components. | 创建包含 Shiny 组件的交互式 HTML 文档。 |
| Create an IOSlides presentation with interactive Shiny components. | 创建包含交互式 Shiny 组件的 IOSlides 演示文稿。 |
| Create new | 新建 |
| Create New Content | 创建新内容 |
| Current Plot | 当前图形 |
| Deploy | 部署 |
| Deploy data applications and documents online. Free plan available. | 在线部署数据应用和文档。提供免费方案。 |
| Deploying… | 正在部署… |
| Deployment In Progress | 正在部署 |
| Deployment Started | 开始部署 |
| document | 文档 |
| Document | 文档 |
| documents | 文档 |
| Do you want to stop the deployment process? If the server has already received the content, it will still be published. | 是否要停止部署过程？如果服务器已经收到内容，内容仍会被发布。 |
| Enable publishing documents, apps, and APIs | 启用文档、应用和 API 发布 |
| Enable publishing to Posit Connect | 启用发布到 Posit Connect |
| Enter the public URL of the Posit Connect server: | 输入 Posit Connect 服务器的公共 URL： |
| Environment variables | 环境变量 |
| Environment Variables | 环境变量 |
| Error | 错误 |
| Error code: | 错误代码： |
| Error Configuring Application | 配置应用程序出错 |
| Error Connecting Account | 连接账户出错 |
| Error Deploying Application | 部署应用程序出错 |
| Error Listing Applications | 列出应用程序出错 |
| Error retrieving accounts | 获取账户出错 |
| Error retrieving accounts: {0} | 获取账户出错 : {0} |
| Error retrieving application {0}. | 获取应用程序出错 {0}. |
| Error Stopping Deployment | 停止部署出错 |
| Failed to reload | 重新加载失败 |
| Failed to Stop | 停止失败 |
| Finished Document Not Found | 未找到已完成的文档 |
| Get started here. | 从这里开始。 |
| Go to your account on ShinyApps and log in. | 转到 您的 ShinyApps 账户并登录。 |
| If the error persists, contact the server's administrator. | 如果错误持续存在，请联系服务器管理员。 |
| IMPORTANT: All documents published to RPubs are publicly visible. | 重要提示：发布到 RPubs 的所有文档都将公开可见。 |
| In R Console | 在 R 控制台中 |
| Launch browser | 启动浏览器 |
| Lint Failed | Lint 失败 |
| Local deployment history for {0} successfully removed. | 已成功移除 {0} 的本地部署历史记录。 |
| Looking up details for | 正在查找详细信息： |
| Manage Accounts… | 管理账户… |
| More information may be available on the server's home page: | 服务器主页上可能提供了更多信息： |
| Need a ShinyApps.io account? | 还没有 ShinyApps.io 账户？ |
| New Plumber API | 新建 Plumber API |
| New Shiny Web Application | 新建 Shiny Web 应用程序 |
| No accounts connected. | 未连接任何账户。 |
| No application deployments were found for '{0}' | 未发现应用程序部署 '{0}' |
| No applications deployed from '{0}' appear to be running. | 从“{0}”部署的应用似乎都未在运行。 |
| No Deployments Found | 未找到部署 |
| No environment variables are currently available. | 目前没有环境变量。 |
| No HTML could be generated for the content. | 无法为此内容生成 HTML。 |
| No Running Deployments Found | 未找到运行中的部署 |
| OK | 确定 |
| Once you've authorized this computer to publish content to an account, you can publish any time without re-entering your credentials. | 授权此计算机向账户发布内容后，您以后无需重新输入凭据即可随时发布。 |
| Only documents rendered to HTML can be published to RPubs. To publish this document, click Knit or Preview to render it to HTML, then click the Publish button above the rendered document. | 只有渲染为 HTML 的文档才能发布到 RPubs。要发布此文档，请单击“编织”或“预览”将其渲染为 HTML，然后单击已渲染文档上方的“发布”按钮。 |
| Only files in the same folder as the document ({0}) or one of its sub-folders may be added. | 只能添加与文档（{0}）位于同一文件夹或其子文件夹中的文件。 |
| Only rendered documents can be published to RPubs. To publish this document, click Knit or Preview to render it to HTML, then click the Publish button above the rendered document. | 只有已渲染的文档才能发布到 RPubs。要发布此文档，请单击“编织”或“预览”将其渲染为 HTML，然后单击已渲染文档上方的“发布”按钮。 |
| Only rendered documents can be republished to RPubs. To republish this document, click Knit or Preview to render it to HTML, then click the Republish button above the rendered document. | 只有已渲染的文档才能重新发布到 RPubs。要重新发布此文档，请单击“编织”或“预览”将其渲染为 HTML，然后单击已渲染文档上方的“重新发布”按钮。 |
| Only self-contained documents can currently be published to RPubs. | 目前只有自包含文档才能发布到 RPubs。 |
| Only the document {0} will be published. | 将仅发布文档 {0}。 |
| Open in Browser | 在浏览器中打开 |
| Other Destination… | 其他目标… |
| Overwrite {0}? | 覆盖 {0}? |
| Pick an account | 选择账户 |
| Plot | 图形 |
| Plumber API Launch Failed | Plumber API 启动失败 |
| Plumber API Panel | Plumber API 面板 |
| Plumber APIs | Plumber API |
| Posit Connect Account | Posit Connect 账户 |
| Posit Connect is a server product from Posit for secure sharing of applications, reports, plots, and APIs. | Posit Connect 是 Posit 提供的服务器产品，用于安全共享应用、报告、图形和 API。 |
| Preparing for Publish… | 准备发布… |
| Presentation | 演示文稿 |
| Preview… | 预览… |
| Publish | 发布 |
| Publish: | 发布 : |
| Publish… | 发布… |
| Publish {0} | 发布 {0} |
| Publish {0}… | 发布 {0}… |
| Publish {0} with source code | 发布 {0} 及其源代码 |
| Publish all documents in the directory | 在目录中发布全部文档 |
| Publish Anyway | 仍然发布 |
| Publish Application… | 发布应用程序… |
| Publish Content Issues Found | 发现发布内容问题 |
| Publish Document | 发布文档 |
| Publish Document… | 发布文档… |
| Publish Failed | 发布失败 |
| Publish files from: | 发布文件来源 : |
| Publish finished {0} only | 仅发布已完成的 {0} |
| Publish from Account | 从账户发布 |
| Publish from account: | 从账户发布 : |
| Publishing | 发布 |
| Publishing Accounts | 发布账户 |
| Publishing content | 正在发布内容 |
| Publishing Options… | 发布选项… |
| Publishing to Posit Connect is disabled in the Publishing options. | “发布”选项中已禁用发布到 Posit Connect。 |
| Publish just this document | 只发布此文档 |
| Publish options | 发布选项 |
| Publish Plumber API… | 发布 Plumber API… |
| Publish the application or document | 发布应用程序或文档 |
| Publish To | 发布到 |
| Publish to account: | 发布到账户 : |
| Publish to Posit Connect | 发布到 Posit Connect |
| Publish to RPubs | 发布到 RPubs |
| Publish to Server | 发布到服务器 |
| Publish Wizard | 发布向导 |
| Quarto Website | Quarto 网站 |
| Reconnect Account | 重新连接账户 |
| Record a test for Shiny | 为 Shiny 应用录制测试 |
| Record Test | 记录测试 |
| Record test for Shiny application | 为 Shiny 应用录制测试 |
| Reload | 重新加载 |
| Reload Plumber API | 重新加载 Plumber API |
| Reload Shiny Application | 重新加载 Shiny 应用 |
| Reload the Plumber API | 重新加载 Plumber API |
| Reload the Shiny application | 重新加载 Shiny 应用 |
| Replace | 替换 |
| Republish | 重新发布 |
| Republish Document | 重新发布文档 |
| Review Issues | 查看问题 |
| RPubs is a free service from Posit for sharing documents on the web. | RPubs 是 Posit 提供的免费服务，用于在 Web 上共享文档。 |
| RPubs is a free service from RStudio for sharing documents on the web. Click Publish to get started. | RPubs 是 RStudio 提供的免费服务，用于在 Web 上共享文档。单击“发布”开始。 |
| RPubs is a free service from RStudio for sharing documents on the web. Click Publish to get started. | RPubs 是 RStudio 提供的免费网页文档共享服务。单击“发布”开始。 |
| RStudio could not retrieve server information. | RStudio 无法获取服务器信息。 |
| RStudio could not retrieve server information for the selected account. | RStudio 无法获取选中账户的服务器信息。 |
| RStudio failed to determine whether the account was valid. Try again; if the error persists, contact your server administrator. {0} {1} | RStudio 无法确定账户是否有效。请重试；如果错误仍然存在，请联系服务器管理员。 {0} {1} |
| RStudio is deploying {0}. Check the Deploy console tab in the main window for status updates. | RStudio 正在部署 {0}。请在主窗口的“部署”控制台标签页中查看状态更新。 |
| Run External | 在外部运行 |
| Run in Viewer Pane | 在查看器窗格中运行 |
| Run in Window | 在窗口中运行 |
| Running Plumber API | 运行 Plumber API |
| Running Shiny applications | 运行 Shiny 应用 |
| Run Plumber API in New Pane | 在新窗格中运行 Plumber API |
| Run Plumber API in RStudio Viewer | 在 RStudio 查看器中运行 Plumber API |
| Run Plumber API in Web Browser | 在 Web 浏览器中运行 Plumber API |
| Run Shiny Application in New Pane | 在新窗格中运行 Shiny 应用 |
| Run Shiny Application in RStudio Viewer | 在 RStudio 查看器中运行 Shiny 应用 |
| Run Shiny Application in Web Browser | 在 Web 浏览器中运行 Shiny 应用 |
| Run shinytest2 Test | 运行 shinytest2 测试 |
| Run Test | 运行测试 |
| Run test for file | 运行文件测试 |
| Run Tests | 运行测试 |
| Run tests for Shiny application | 运行 Shiny 应用的测试 |
| Run test using the shinytest2 package | 使用 shinytest2 程序包运行测试 |
| Run the Plumber API in an RStudio pane | 在 RStudio 窗格中运行 Plumber API |
| Run the Plumber API in an RStudio viewer window | 在 RStudio 查看器窗口中运行 Plumber API |
| Run the Plumber API in the system's default Web browser | 在系统默认 Web 浏览器中运行 Plumber API |
| Run the Shiny application in an RStudio pane | 在 RStudio 窗格中运行 Shiny 应用 |
| Run the Shiny application in an RStudio viewer window | 在 RStudio 查看器窗口中运行 Shiny 应用 |
| Run the Shiny application in the system's default Web browser | 在系统默认 Web 浏览器中运行 Shiny 应用 |
| scheduled reports | 排定的报告 |
| Select File | 选择文件 |
| Select one or more environment variables to publish with this {0}. | 选择一个或多个要随此 {0} 发布的环境变量。 |
| Server: {0} ({1}) Version: {2} About: {3} | 服务器：{0}（{1}） 版本：{2} 关于：{3} |
| Server Information Not Found | 服务器信息未找到 |
| Server Validation Failed | 服务器验证失败 |
| Setting up an account… | 正在设置账户… |
| Shiny App Background Launch Failed | Shiny 应用后台启动失败 |
| Shiny App Launch Failed | Shiny 应用启动失败 |
| Shiny Application | Shiny 应用 |
| ShinyApps Token and Secret | ShinyApps 令牌和密钥 |
| Shiny Document | Shiny 文档 |
| Shiny Documents | Shiny 文档 |
| Shiny Presentation | Shiny 演示文稿 |
| Shiny test options | Shiny 测试选项 |
| Shiny Web App… | Shiny Web 应用… |
| Shiny Web Applications | Shiny 网络应用程序 |
| Show diagnostic information when publishing | 发布时显示诊断信息 |
| Some issues were found in your content, which may prevent it from working correctly after publishing. Do you want to review these issues or publish anyway? | 内容中发现了一些问题，发布后可能无法正常工作。要查看这些问题，还是仍然发布？ |
| Stop deployment | 停止部署 |
| Stop deployment? | 停止部署？ |
| The command '{0}' failed. You can set up an account manually by using rsconnect::setAccountInfo; type ?rsconnect::setAccountInfo at the R console for more information. | 命令“{0}”失败。您可以使用 rsconnect::setAccountInfo 手动设置账户；请在 R 控制台中输入 ?rsconnect::setAccountInfo 获取更多信息。 |
| The content type '{0}' is not currently supported for publishing. | 目前不支持发布内容类型“{0}”。 |
| The content you tried to publish could not be checked for errors. Do you want to proceed? {0} | 无法检查您要发布的内容是否存在错误。是否继续？ {0} |
| The deployment could not be cancelled; it is not running, or termination failed. | 无法取消部署；部署可能未在运行，或终止操作失败。 |
| The directory '{0}' cannot be published as an API yet. Publishing needs a plumber.R or entrypoint.R file (for plumber), or a _server.yml file (for plumber2), in that directory. For plumber2, plumber2::create_server_yml() creates one. | 暂时无法将目录“{0}”发布为 API。使用 plumber 时，该目录中需要有 plumber.R 或 entrypoint.R 文件。使用 plumber2 时，需要有 _server.yml 文件，可通过 plumber2::create_server_yml() 创建。 |
| The item to be deployed ({0}) exceeds the maximum deployment size, which is {1}. Consider creating a new directory containing only the content you wish to deploy. | 要部署的项目（{0}）超过最大部署大小 {1}。请考虑新建一个只包含待部署内容的目录。 |
| The pasted command should start with rsconnect::setAccountInfo. If you're having trouble, try connecting your account manually; type ?rsconnect::setAccountInfo at the R console for help. | 粘贴的命令应以 rsconnect::setAccountInfo 开头。如果仍有问题，请尝试手动连接账户；在 R 控制台中输入 ?rsconnect::setAccountInfo 获取帮助。 |
| The server appears to be valid, but rejected the request to authorize an account. {0} {1} | 服务器似乎有效，但拒绝了账户授权请求。 {0} {1} |
| The server couldn't be validated. {0} | 无法验证服务器。{0} |
| The title must contain 4 - 64 alphanumeric characters. | 标题必须包含 4–64 个字母或数字字符。 |
| The title must contain at least 3 characters. | 标题必须至少包含 3 个字符。 |
| The URL '{0}' does not appear to belong to a valid server. Please double check the URL, and contact your administrator if the problem persists. {1} | URL“{0}”似乎不属于有效的服务器。请再次检查该 URL；如果问题仍然存在，请联系管理员。 {1} |
| this application | 此应用程序 |
| This copy of the content has been published to the server '{0}', but you currently do not have any accounts registered on that server. Connect an account on the server '{0}' to update the application, or publish the content to a different server. | 此内容副本已发布到服务器“{0}”，但您目前没有在该服务器上注册任何账户。 请连接服务器“{0}”上的账户以更新应用，或将内容发布到其他服务器。 |
| This document has already been published on RPubs. You can choose to either update the existing RPubs document, or create a new one. | 此文档已发布到 RPubs。您可以更新现有的 RPubs 文档，也可以创建新文档。 |
| This R Markdown document contains Shiny content, but was rendered to a static file. Shiny content in the document may not appear, and will not be interactive. | 此 R Markdown 文档包含 Shiny 内容，但已渲染为静态文件。文档中的 Shiny 内容可能不会显示，也无法进行交互。 |
| Title: | 标题 : |
| To publish content, you first need to connect RStudio to an account on the service you want to publish to. | 要发布内容，必须先将 RStudio 连接到目标服务的账户。 |
| To publish finished document to Posit Connect, you must first render it. Dismiss this message, click Knit to render the document, then try publishing again. | 要将完成的文档发布到 Posit Connect，必须先渲染文档。关闭此消息，单击“编织”渲染文档，然后再次尝试发布。 |
| To publish this content to a new location, click the Publish drop-down menu and choose Other Destination. | 要将此内容发布到新位置，请单击“发布”下拉菜单并选择“其他目标”。 |
| Try Again | 重试 |
| Unable to determine file to be published. Click Knit or Preview to render it again, then click the Publish button above the rendered document. | 无法确定要发布的文件。请单击“编织”或“预览”重新渲染，然后单击已渲染文档上方的“发布”按钮。 |
| Uncheck all | 全部取消选中 |
| Uncheck All | 全部取消选中 |
| Unsaved Document | 未保存的文档 |
| Unsaved documents cannot be published. Save the document before publishing it. | 无法发布未保存的文档。请先保存文档再发布。 |
| Unsupported Document Format | 不支持的文档格式 |
| Update: | 更新 : |
| Uploading {0} | 上传 {0} |
| Uploading document to RPubs… | 上传文档到 RPubs… |
| Use custom CA bundle | 使用自定义 CA 证书包 |
| Use custom CA bundle when publishing | 发布时使用自定义 CA 证书包 |
| Using shinytest2 | 使用 shinytest2 |
| Valid names contain 4 to 64 alphanumeric characters, dashes, and underscores. | 有效名称应包含 4 至 64 个字母或数字字符、连字符和下划线。 |
| Verifying Account | 正在校验账户 |
| Viewing publish accounts | 查看发布账户 |
| Waiting for Authentication | 正在等待认证 |
| Web Applications with shiny | 使用 Shiny 构建 Web 应用 |
| website | 网站 |
| Website | 网站 |
| What do you want to publish? | 您要发布什么？ |
| Whether to use a custom certificate authority (CA) bundle when publishing content. | 发布内容时是否使用自定义证书颁发机构（CA）证书包。 |
| Your account was authenticated successfully, but could not be connected to RStudio. Make sure your installation of the 'rsconnect' package is correct for the server you're connecting to. {0} {1} | 您的账户已成功通过身份验证，但无法连接到 RStudio。请确保安装的“rsconnect”程序包适用于要连接的服务器。 {0} {1} |
| Your content could not be published because of a problem on the server. | 您的内容由于服务器上的问题而无法发布。 |
| You should only publish documents that you wish to share publicly. | 请仅发布您希望公开共享的文档。 |
| You should only publish documents you wish to share publicly. | 您只应发布希望公开分享的文档。 |
| You've already published an application named '{0}' to {1} ({2}). Do you want to replace the existing application with this content? | 您已将名为“{0}”的应用发布到 {1}（{2}）。是否要用此内容替换现有应用？ |
| You've successfully authorized this computer. Click "Connect Account" to add this account to RStudio. | 您已成功授权此计算机。单击“连接账户”，将此账户添加到 RStudio。 |

[返回目录](#按功能查词)

## 更多工具

### 插件

| 英文 | 简体中文 |
| --- | --- |
| Addin | 插件 |
| Addins | 插件 |
| Browse addins | 浏览插件 |
| Browse Addins | 浏览插件 |
| Browse Addins… | 浏览插件… |
| Copies the console output of a selected expression to the system clipboard | 将所选表达式的控制台输出复制到系统剪贴板。 |
| Copies the results of a selected expression to the system clipboard | 将所选表达式的计算结果复制到系统剪贴板。 |
| Embed a Lockfile | 嵌入锁文件 |
| Embeds a lockfile in the document, via renv::use(). | 使用 renv::use() 在文档中嵌入锁文件。 |
| Error Executing Addin | 执行插件时出错 |
| Executing addins | 执行插件 |
| Filter addins: | 筛选插件: |
| Found {0} addins matching {1} | 找到 {0} 个与“{1}”匹配的插件 |
| Loading addins… | 正在加载插件… |
| No addins available | 无可用插件 |
| No addins found | 未找到插件 |
| Output to clipboard | 复制控制台输出到剪贴板 |
| Search for addins | 搜索插件 |
| Unable to execute {0} addin (R session is currently busy) | 无法执行 {0} 插件 （R 会话当前正忙） |
| Using RStudio Addins | 使用 RStudio 插件 |
| Value to clipboard | 复制计算结果到剪贴板 |

[返回目录](#按功能查词)

### 性能分析

| 英文 | 简体中文 |
| --- | --- |
| {0} Profile View | {0} 性能分析视图 |
| Agg. total time | 累计耗时 |
| Called from | 调用位置 |
| Call stack depth | 调用栈深度 |
| Code | 代码 |
| Code Profile results displayed | 已显示代码性能分析结果 |
| Console Tab Profiler | 控制台分析器标签页 |
| Data | 数据 |
| Error while opening profiler source | 打开性能分析源文件时出错 |
| Failed to Open Profile | 打开性能分析结果失败 |
| Failed to Save Profile | 保存性能分析结果失败 |
| Failed to Save Profile Properties | 保存性能分析属性失败 |
| Failed to Stop Profiler | 停止性能分析器失败 |
| File | 文件 |
| Flame Graph | 火焰图 |
| Go To Profile Sources | 转到性能分析源代码 |
| Guide to profiling features | 性能分析功能指南 |
| Hide internal function calls | 隐藏内部函数调用 |
| Hide lines of code with zero time | 隐藏耗时为零的代码行 |
| Hide memory results | 隐藏内存统计 |
| Label | 标签 |
| Memory | 内存 |
| Memory allocation (MB) | 内存分配量（MB） |
| Memory deallocation (MB) | 内存释放量（MB） |
| Memory (MB) | 内存（MB） |
| Open Profile… | 打开性能分析… |
| Open Profile… | 打开性能分析结果… |
| Open Profile in Browser | 在浏览器中打开性能分析 |
| Open Profile in Browser… | 在浏览器中打开性能分析结果… |
| Opens a profile from a file | 从文件打开性能分析结果 |
| Opens current profile in a web browser | 在 Web 浏览器中打开当前性能分析结果 |
| Open sources associated with the selection | 打开与所选项关联的源代码 |
| Options | 选项 |
| Percentage of peak memory deallocation and allocation | 占内存释放量或分配量峰值的百分比 |
| Percentage of tracked execution time | 占已记录执行时间的百分比 |
| Preparing profiler | 正在准备性能分析器 |
| Profile | 性能分析 |
| Profile Current Line or Selection | 分析当前行或选区的性能 |
| Profile Current Line or Selection Without Focus | 分析当前行或选区的性能但不转移焦点 |
| Profiler | 性能分析器 |
| Profiler Error | 性能分析器错误 |
| Profile Selected Line(s) | 分析所选行 |
| Profile the current line or selection | 分析当前行或选区的性能 |
| Profiling Code | 剖析代码 |
| Profiling Help | 性能分析帮助 |
| R Profiler | R 性能分析器 |
| Sample Interval: | 采样间隔： |
| Save Profile As… | 性能分析结果另存为… |
| Save Profile As… | 性能分析另存为… |
| Saves current profile into a file | 将当前性能分析结果保存到文件 |
| Show Guide on Profiling with RStudio | 显示 RStudio 性能分析指南 |
| Show Profile Menu | 显示性能分析菜单 |
| Show Profiler | 显示性能分析器 |
| (Sources not available) | （无可用源代码） |
| (source unavailable) | （无可用源代码） |
| Split horizontally | 上下排列 |
| Start Profiling | 开始性能分析 |
| Start profiling R code | 开始剖析 R 代码 |
| Stop Profiling | 停止性能分析 |
| Stop profiling R code | 停止分析 R 代码性能 |
| The profiler | 性能分析器 |
| Time | 耗时 |
| Time (ms) | 耗时（ms） |
| Total time | 总耗时 |
| Total time (ms) | 总耗时（ms） |

[返回目录](#按功能查词)

### 帮助和教程

| 英文 | 简体中文 |
| --- | --- |
| Browse available cheat sheets in your web browser | 在 Web 浏览器中浏览可用的速查表 |
| Browse Cheat Sheets… | 浏览速查表… |
| Clear Help History | 清除帮助历史 |
| Clear history | 清除历史记录 |
| Data manipulation with dplyr and tidyr | 使用 dplyr 和 tidyr 处理数据 |
| Data Manipulation with dplyr, tidyr | 使用 dplyr、tidyr 处理数据 |
| Data transformation with dplyr | 用 dplyr 转换数据 |
| Data Transformation with dplyr | 使用 dplyr 转换数据 |
| Data visualization with ggplot2 | 使用 ggplot2 实现数据可视化 |
| Data Visualization with ggplot2 | 使用 ggplot2 可视化数据 |
| Error installing learnr | 安装 learnr 出错 |
| Error installing shiny | 安装 shiny 出错 |
| Error Loading Tutorial | 加载教程时出错 |
| Filter tutorials | 筛选教程 |
| Find in Topic | 在主题中查找 |
| Find next (Enter) | 查找下一个（Enter） |
| Find previous | 查找上一个 |
| Go back | 后退 |
| Go forward | 前进 |
| Go To Help | 转到帮助 |
| Go to help for the currently selected function | 转到当前所选函数的帮助 |
| Help | 帮助 |
| Help on customizing LaTeX options | 自定义 LaTeX 选项帮助 |
| Help Pane | 帮助窗格 |
| Help Tab | 帮助标签页 |
| Help Tab Second | 第二帮助标签页 |
| Home | 主页 |
| Import data with readr | 使用 readr 导入数据 |
| Import Data with readr | 使用 readr 导入数据 |
| Installing learnr… | 正在安装 learnr… |
| Installing shiny… | 正在安装 shiny… |
| Interfacing Apache Spark with sparklyr | 使用 sparklyr 连接 Apache Spark |
| Interfacing Spark with sparklyr | 使用 sparklyr 连接 Spark |
| List manipulation with purrr | 使用 purrr 操作列表 |
| List manipulation with purrr | 使用 purrr 处理列表 |
| Loading tutorial… | 正在加载教程… |
| Next Help Topic | 下一个帮助主题 |
| Next topic | 下一个主题 |
| No occurrences found | 未找到匹配项 |
| No tutorials match the filter. | 没有符合筛选条件的教程。 |
| Package development with devtools | 使用 devtools 开发程序包 |
| Package Development with devtools | 使用 devtools 开发程序包 |
| Posit Support | Posit 支持 |
| Previous Help Topic | 上一个帮助主题 |
| Previous topic | 上一个专题 |
| Print Help Topic | 打印帮助主题 |
| Print topic | 打印主题 |
| Refresh | 刷新 |
| Refresh Help Topic | 刷新帮助主题 |
| Refresh topic | 刷新主题 |
| Refresh tutorial | 刷新教程 |
| Return to home | 返回主页 |
| R Help | R 帮助 |
| Roxygen quick reference | Roxygen 快速引用 |
| Roxygen Quick Reference | Roxygen 快速参考 |
| RStudio Community Forum | RStudio 社区论坛 |
| RStudio Docs | RStudio 文档 |
| RStudio IDE cheat sheet | RStudio IDE 速查表 |
| RStudio IDE Cheat Sheet | RStudio IDE 速查表 |
| RStudio was unable to install the learnr package. | RStudio 无法安装 learnr 程序包。 |
| RStudio was unable to install the shiny package. | RStudio 无法安装 shiny 程序包。 |
| Search help | 搜索帮助 |
| Search R Help | 搜索 R 帮助 |
| Show Help for Current Function | 显示当前函数的帮助 |
| Show Help in New Window | 在新窗口中显示帮助 |
| Show in new window | 在新窗口中显示 |
| Show R Help | 显示 R 帮助 |
| Starting a tutorial | 开始教程 |
| Starting tutorial | 开始教程 |
| Stop tutorial | 停止教程 |
| Troubleshooting Deployments | 排查部署问题 |
| Tutorial | 教程 |
| Tutorial Pane | 教程窗格 |
| Tutorial Tab | 教程标签页 |
| Using Code Diagnostics | 使用代码诊断 |
| Write Diagnostics Report | 写入诊断报告 |

[返回目录](#按功能查词)

### 编程助手

| 英文 | 简体中文 |
| --- | --- |
| &lt;unknown&gt; | &lt;未知&gt; |
| ❌ No version of Posit Assistant is available for this version of RStudio. | ❌ 此版本的 RStudio 没有可用的 Posit Assistant 版本。 |
| {0}: Automatic completions have been disabled. | {0}: 已禁用自动补全。 |
| {0}: Automatic completions have been enabled. | {0}: 自动完成已启用。 |
| {0}: Check Status | {0}: 检查状态 |
| {0}: Completion response received. | {0}: 已收到代码补全响应。 |
| {0}: Diagnostic Report | {0}: 诊断报告 |
| {0} has been disabled by the system administrator. | {0} 已被系统管理员禁用。 |
| {0} has been disabled in this project. | 此项目已禁用 {0}。 |
| {0} has been disabled via global options. | 已在全局选项中禁用 {0}。 |
| {0} has been disabled via project preferences. | {0} 已在项目首选项中禁用。 |
| {0} is not installed. | {0} 未安装。 |
| {0}: No completions available. | {0}: 没有可用的代码补全。 |
| {0}: Sign in | {0}: 登录 |
| {0}: Sign out | {0}: 退出登录 |
| {0}: Status | {0}: 状态 |
| {0}: Waiting for completions… | {0}: 正在等待代码补全… |
| Accept Next Edit Suggestion | 接受下一个编辑建议 |
| Accept Next Word | 接受下一个单词 |
| Accept the current assistant next edit suggestion, if any. | 接受当前助手下一个编辑建议(如果有的话)。 |
| Accept the next word of the current assistant suggestion, if any. | 接受当前 Assistant 建议中的下一个单词（如果有）。 |
| Activate | 激活 |
| AI Assistant | AI 助手 |
| AI Assistant: Status | AI 助手：状态 |
| AI completions delay | AI 代码补全延迟 |
| AI Suggestion | AI 建议 |
| An error occurred while attempting to launch {0}. | 尝试启动 {0} 时发生错误。 |
| An error occurred while starting the {0} agent. Error: {1} Output: {2} | 启动 {0} 代理时发生错误。 错误：{1} 输出：{2} |
| An error occurred while starting the assistant. | 启动助手时发生错误。 |
| An error occurred while starting the Copilot agent. | 启动 Copilot 代理时发生错误。 |
| A new version of Posit Assistant ({0}) is available. Would you like to update now? | Posit Assistant 有新版本（{0}）可用。是否立即更新？ |
| An unexpected error occurred while checking the status of the assistant. | 检查助手状态时发生意外错误。 |
| An unexpected error occurred while checking the status of the GitHub Copilot agent. | 检查 GitHub Copilot 代理状态时发生意外错误。 |
| An unknown error occurred. | 发生了未知错误。 |
| Assistant | 助手 |
| Assistant: Accept Next Edit Suggestion | 助手: 接受下一个编辑建议 |
| Assistant: Accept Next Word | Assistant：接受下一个单词 |
| Assistant: Check Status | Assistant：检查状态 |
| Assistant: Dismiss Next Edit Suggestion | Assistant：忽略下一项编辑建议 |
| Assistant: Request Completions | Assistant：请求补全 |
| Assistant: Request Suggestions | Assistant：请求建议 |
| Assistant: Show Diagnostics | Assistant：显示诊断 |
| Assistant: Sign In | Assistant：登录 |
| Assistant: Sign Out | Assistant：退出登录 |
| Assistant: Toggle Automatic Completions | Assistant：切换自动补全 |
| Authenticating… | 正在验证身份… |
| Automatically | 自动 |
| Automatically display next edit suggestions in editor | 自动在编辑器中显示下一次编辑建议 |
| Automatically show next edit suggestions | 自动显示下次编辑建议 |
| Bring to Front | 置于前台 |
| By using GitHub Copilot, you agree to abide by their terms of service. | 使用 GitHub Copilot 即表示您同意遵守其服务条款。 |
| Cancel | 取消 |
| Chat | 聊天 |
| Chat Provider | 聊天服务提供方 |
| Chat provider: | 聊天服务提供方: |
| Check for Posit Assistant Updates | 检查 Posit Assistant 更新 |
| Check for Posit Assistant Updates… | 检查 Posit Assistant 更新… |
| Checking for Posit Assistant installation… | 正在检查 Posit Assistant 是否已安装… |
| Checking for Posit Assistant updates… | 正在检查 Posit Assistant 更新… |
| Checking for Updates | 正在检查更新 |
| Checking status… | 正在检查状态… |
| Check the status of the assistant agent. | 检查 Assistant 代理的状态。 |
| Code Assistant | 代码助手 |
| Code Completion | 代码补全 |
| Code Suggestions | 代码建议 |
| Collapse next edit suggestions into editor gutter | 将下一步编辑建议折叠到编辑器边栏 |
| Completions | 代码补全 |
| Connection Error | 连接错误 |
| Control the behavior of the Tab key when both AI code suggestions and RStudio code completions are visible. | 当 AI 代码建议和 RStudio 代码补全同时可见时，控制 Tab 键的行为。 |
| Control the behavior of the Tab key when both Copilot code suggestions and RStudio code completions are visible. | 当 Copilot 代码建议和 RStudio 代码补全同时可见时，控制 Tab 键的行为。 |
| Control when code suggestions are displayed in the editor. | 控制何时在编辑器中显示代码建议。 |
| Copied! | 已复制！ |
| Copilot Completions | Copilot 代码补全 |
| Copilot Indexing | Copilot 索引 |
| Copilot Suggestion | Copilot 建议 |
| Copilot Suggestions | Copilot 建议 |
| Copy Error Message | 复制错误信息 |
| Copy failed | 复制失败 |
| Diagnostics | 诊断 |
| Dismiss | 关闭 |
| Dismiss Next Edit Suggestion | 忽略下一项编辑建议 |
| Dismiss the active edit suggestion | 忽略当前编辑建议 |
| Dismiss the current assistant next edit suggestion, if any. | 忽略当前 Assistant 的下一项编辑建议（如果有）。 |
| Display account and billing messages from GitHub Copilot | 显示 GitHub Copilot 的账户和计费消息 |
| Enable GitHub Copilot | 启用 GitHub Copilot |
| Enable next edit suggestions | 启用下一步编辑建议 |
| Error: {0} | 错误：{0} |
| Error {0}: {1} | 错误 {0}: {1} |
| Failed to check backend status: {0} | 无法检查后端状态：{0} |
| Failed to check update status: {0} | 无法检查更新状态：{0} |
| Failed to install Posit Assistant: {0} | 无法安装 Posit Assistant：{0} |
| Failed to restart: {0} | 重新启动失败：{0} |
| Failed to start backend: {0} | 无法启动后端：{0} |
| Failed to start Chat backend: {0} | 无法启动聊天后端：{0} |
| Generating diagnostics report… | 正在生成诊断报告… |
| GitHub Copilot completions delay | GitHub Copilot 代码补全延迟 |
| GitHub Copilot has been disabled in this project. | 此项目已禁用 GitHub Copilot。 |
| GitHub Copilot integration has been disabled by the administrator. | 管理员已禁用 GitHub Copilot 集成。 |
| GitHub Copilot: Status | GitHub Copilot：状态 |
| GitHub Copilot: Terms of Service | GitHub Copilot：服务条款 |
| Global Options… | 全局选项… |
| Hide Posit Assistant Button | 隐藏 Posit Assistant 按钮 |
| Ignore | 忽略 |
| Incompatible Version | 不兼容的版本 |
| Index project files with AI assistant | 使用 AI 助手索引项目文件 |
| Index project files with GitHub Copilot | 使用 GitHub Copilot 索引项目文件 |
| Install | 安装 |
| Installation Complete | 安装完成 |
| Installation Failed | 安装失败 |
| Installing Posit Assistant… | 正在安装 Posit Assistant… |
| Install Posit Assistant | 安装 Posit Assistant |
| Install Version {0} | 安装版本 {0} |
| Interrupt R | 中断 R |
| It isn't available in the installed Posit Assistant. | 已安装的 Posit Assistant 不支持此功能。 |
| (Loading…) | （正在加载…） |
| Managed by Administrator | 由管理员管理 |
| Manually | 手动 |
| Manually (Ctrl + Backslash) | 手动（Ctrl + 反斜杠） |
| No code assistant is currently active. Select an assistant above to enable code suggestions and other AI-powered features. | 当前没有启用代码助手。请在上方选择一个助手，以启用代码建议和其他 AI 功能。 |
| (None) | (无) |
| (no output available) | （无可用输出） |
| Not Installed | 尚未安装 |
| Not signed in. | 未登录。 |
| OK | 确定 |
| Older Posit Assistant Version Recommended | 建议使用较旧版本的 Posit Assistant |
| Posit AI Pass Next Edit Suggestions | Posit AI Pass 下一步编辑建议 |
| Posit Assistant ({0}) is available to install. | 可以安装 Posit Assistant（{0}）。 |
| Posit Assistant feature not installed. | 尚未安装 Posit Assistant 功能。 |
| Posit Assistant has been installed successfully. | Posit Assistant 已成功安装。 |
| Posit Assistant is a collaborative chat agent powered by your organization's model provider. | Posit Assistant 是由您所在组织的模型服务提供方支持的协作式聊天代理。 |
| Posit Assistant is a data analysis assistant that works across multiple environments — Positron and RStudio. It connects to your live R and Python sessions, sees your data, and helps you explore, visualize, build, and debug. | Posit Assistant 是一款可在 Positron 和 RStudio 等多种环境中工作的数据分析助手。它能够连接当前的 R 和 Python 会话、查看数据，并协助您探索、可视化、构建和调试。 |
| Posit Assistant is incompatible with your RStudio version. Please update Posit Assistant to the latest version. | 当前 Posit Assistant 版本与 RStudio 不兼容。请将 Posit Assistant 更新到最新版本。 |
| Posit Assistant is managed by your administrator and is not currently installed. | Posit Assistant 由管理员管理，目前尚未安装。 |
| Posit Assistant is managed by your administrator. Installs and updates are not available. | Posit Assistant 由管理员管理，无法自行安装或更新。 |
| Posit Assistant is not installed. Would you like to install it now? | 尚未安装 Posit Assistant。是否立即安装？ |
| Posit Assistant is open in a separate window. | Posit Assistant 已在单独的窗口中打开。 |
| Posit Assistant is waiting for the R console, which is busy running your code. | R 控制台正在运行您的代码，Posit Assistant 正在等待。 |
| Posit Assistant is waiting for the R console, which is running a Shiny app. | R 控制台正在运行 Shiny 应用，Posit Assistant 正在等待。 |
| Posit Assistant needs a model provider to power its responses. You can use Posit AI Pass — a subscription service from Posit that gives you access to open weight and commercial models through a single account. | Posit Assistant 需要模型服务提供方来生成回复。您可以订阅 Posit 提供的 Posit AI Pass，通过一个账户使用开放权重模型和商业模型。 |
| Posit Assistant needs a model provider to power its responses. You can use Posit AI Pass — a subscription service from Posit that gives you access to open weight and commercial models through a single account — or connect directly to specific providers like Anthropic, OpenAI, Google Gemini, and Amazon Bedrock. | Posit Assistant 需要模型服务提供方来生成回复。您可以订阅 Posit 提供的 Posit AI Pass，通过一个账户使用开放权重模型和商业模型，也可以直接连接 Anthropic、OpenAI、Google Gemini 或 Amazon Bedrock 等服务。 |
| Posit Assistant Not Enabled | 未启用 Posit Assistant |
| Posit Assistant Not Installed | 尚未安装 Posit Assistant |
| Posit Assistant State | Posit Assistant 状态 |
| Posit Assistant Tab | Posit Assistant 标签页 |
| Posit Assistant Update Available | Posit Assistant 有可用更新 |
| Posit Assistant update check interval (hours) | Posit Assistant 更新检查间隔（小时） |
| Posit Assistant updates are controlled by your administrator. | Posit Assistant 的更新由管理员控制。 |
| Posit Assistant version {0} is available for installation. Would you like to install it now? | 可以安装 Posit Assistant {0}。是否立即安装？ |
| Posit Assistant version {0} is available to install. Do you want to install it now? | 可以安装 Posit Assistant {0}。是否立即安装？ |
| Posit Assistant version {0} is currently recommended, which is older than your installed version. Would you like to install it? | 目前建议使用 Posit Assistant {0}，该版本比当前安装版本更旧。是否安装建议版本？ |
| Pressing Tab key will prefer inserting: | 按 Tab 键将倾向于插入 : |
| Print an assistant diagnostic report, indicating how the assistant agent has been configured. | 输出 Assistant 诊断报告，说明 Assistant 代理的配置方式。 |
| Process Exited | 进程已退出 |
| Project Options… | 项目选项… |
| Quick Reference | 快速参考 |
| Refresh | 刷新 |
| Reinstall | 重新安装 |
| Request and accept edit suggestions | 请求并接受编辑建议 |
| Request assistant completions at the cursor position. | 在光标位置请求 Assistant 补全。 |
| Request assistant suggestions at the cursor position. | 在光标位置请求 Assistant 建议。 |
| Request Completions | 请求补全 |
| Request Suggestions | 请求建议 |
| Restarting Posit Assistant… | 正在重新启动 Posit Assistant… |
| Restarting R. Posit Assistant will reconnect when R has restarted. | 正在重启 R。重启完成后，Posit Assistant 将重新连接。 |
| Restart Posit Assistant | 重新启动 Posit Assistant |
| Retry | 重试 |
| Return Here | 返回此处 |
| Return Posit Assistant to Main Window | 将 Posit Assistant 返回主窗口 |
| Return to main window | 返回主窗口 |
| Return to Main Window | 返回主窗口 |
| R is waiting for input in the Console. | R 正在等待控制台输入。 |
| RStudio is still checking whether Posit Assistant needs to be installed or updated. Please wait for the check to finish, then try again. | RStudio 仍在检查是否需要安装或更新 Posit Assistant。请等待检查完成后重试。 |
| RStudio received a Copilot response that it does not understand. {0} | RStudio 收到了无法识别的 Copilot 响应。 {0} |
| RStudio received an unexpected empty response from the {0} agent. | RStudio 从 {0} 代理收到了意外的空响应。 |
| RStudio received an unexpected response from the assistant. {0} | RStudio 收到了助手无法识别的响应。 {0} |
| Select a chat provider in Tools -&gt; Global Options… -&gt; Assistant. | 请在“工具 → 全局选项… → 助手”中选择聊天服务提供方。 |
| Select which AI assistant to use for chat functionality. | 选择用于聊天功能的 AI 助手。 |
| Select which AI assistant to use for code suggestions and assistance. | 选择用于代码建议和帮助的 AI 助手。 |
| Set to 0 to check for a new version every time the Posit Assistant starts. | 设为 0 时，每次 Posit Assistant 启动都会检查新版本。 |
| Show Assistant Diagnostics | 显示 Assistant 诊断 |
| Show code suggestions: | 显示代码建议: |
| Show code suggestions after keyboard idle (ms): | 键盘空闲后显示代码建议（毫秒）: |
| Show Error… | 显示错误… |
| Show Posit Assistant button in toolbar | 在工具栏中显示 Posit Assistant 按钮 |
| Show Posit Assistant in a separate window | 在独立窗口中显示 Posit Assistant |
| Show Posit Assistant in Separate Window | 在独立窗口中显示 Posit Assistant |
| Signed in: {0} | 已登录：{0} |
| Sign In | 登录 |
| Signing in… | 正在登录… |
| Signing out… | 正在退出登录… |
| Sign in to the assistant service. | 登录 Assistant 服务。 |
| Sign Out | 退出登录 |
| Sign out from the assistant service. | 退出 Assistant 服务。 |
| Starting Posit Assistant… | 正在启动 Posit Assistant… |
| State related to the Posit Assistant feature. | 与 Posit Assistant 功能相关的状态。 |
| Status | 状态 |
| Stop App | 停止应用 |
| The {0} agent did not respond. Please try again. | {0} 智能体未响应，请重试。 |
| The {0} agent is not running. | {0} 智能体未运行。 |
| The {0} agent is running, but you have not yet signed in. | {0} 代理正在运行，但您尚未登录。 |
| The assistant has not been enabled. | 该助手尚未启用。 |
| The assistant is not currently running. | 助手当前未运行。 |
| The delay (in milliseconds) before AI completions are requested after the cursor position has changed. | 光标位置改变后，等待多少毫秒再请求 AI 代码补全。 |
| The delay (in milliseconds) before GitHub Copilot completions are requested after the cursor position has changed. | 光标位置改变后，等待多少毫秒再请求 GitHub Copilot 代码补全。 |
| The GitHub Copilot agent has not been enabled. | 尚未启用 GitHub Copilot 代理。 |
| The GitHub Copilot agent is not currently running. | GitHub Copilot 代理当前未运行。 |
| The installed version of {0} is no longer supported. Please update RStudio. | 已安装的 {0} 版本不再受支持，请更新 RStudio。 |
| The minimum number of hours between checks for a new version of the Posit Assistant. Set to 0 to check every time. | 两次检查 Posit Assistant 更新之间的最小间隔小时数。设为 0 表示每次都检查。 |
| The Posit Assistant process has exited unexpectedly. | Posit Assistant 进程意外退出。 |
| There is no compatible version of Posit Assistant available for this version of RStudio. | 没有与此 RStudio 版本兼容的 Posit Assistant 版本。 |
| The R session is suspended. Posit Assistant will reconnect when the session resumes. | R 会话已挂起。会话恢复后，Posit Assistant 将重新连接。 |
| This project has been configured to use {0}. | 此项目已配置为使用 {0}。 |
| This version of RStudio is no longer supported by Posit Assistant. Please update RStudio to the latest version. | Posit Assistant 不再支持此版本的 RStudio。请将 RStudio 更新到最新版本。 |
| Timeout waiting for backend to start | 等待后端启动的超时 |
| Toggle assistant completions on and off in a session. | 在当前会话中启用或停用 Assistant 补全。 |
| Toggle Automatic Completions | 切换自动补全 |
| Toggle Posit Assistant | 切换 Posit Assistant |
| Toggle the visibility of the Posit Assistant pane. | 显示或隐藏 Posit Assistant 窗格。 |
| Unable to check for Posit Assistant updates. Please check your network connection and try again. | 无法检查 Posit Assistant 更新。请检查网络连接后重试。 |
| Unable to download update information, continuing with currently installed version | 无法下载更新信息，将继续使用当前安装的版本 |
| Unable to verify Posit Assistant compatibility. Please check your network connection and try again. | 无法验证 Posit Assistant 的兼容性。请检查网络连接后重试。 |
| Unable to verify Posit Assistant compatibility. Please check your network connection or try again. | 无法验证 Posit Assistant 的兼容性。请检查网络连接或重试。 |
| Unknown update status: {0} | 未知的更新状态：{0} |
| Unsupported Version | 不支持的版本 |
| Update | 更新 |
| Update complete. Reloading… | 更新完成，正在重新加载… |
| Update failed: {0} | 更新失败：{0} |
| Update Posit Assistant | 更新 Posit Assistant |
| Update process did not start. Please try again. | 更新进程未启动，请重试。 |
| Update Required | 需要更新 |
| Update timeout - the update process took too long. Please try again or check your network connection. | 更新超时——更新过程耗时过长。请重试或检查网络连接。 |
| Updating Posit Assistant… | 正在更新 Posit Assistant… |
| Use {0}+; to request and accept edit suggestions, {0}+Shift+; to dismiss. | 使用 {0}+; 请求并接受编辑建议，使用 {0}+Shift+; 忽略建议。 |
| Use a pre-release version of the Posit Assistant for testing purposes. Do not use for production work. | 使用 Posit Assistant 预发行版进行测试。请勿用于生产工作。 |
| Use code assistant: | 使用代码助手: |
| Use Current Version | 使用当前版本 |
| Use pre-release version of Posit Assistant (restart required) | 使用 Posit Assistant 预发行版（需要重启） |
| Use project directory as a Copilot workspace | 使用项目目录作为 Copilot 工作区 |
| Use the system certificate store (restart required) | 使用系统证书存储（需要重启） |
| Verifying {0} installation… | 正在验证 {0} 的安装… |
| When enabled, next edit suggestions will be automatically displayed. When disabled, suggestions will only be shown when hovering over the gutter icon. | 启用后，下一步编辑建议会自动显示；禁用后，仅在鼠标悬停于边栏图标上时显示建议。 |
| When enabled, next edit suggestions will only be shown as a gutter icon. Hover over the icon to preview the suggestion. | 启用后，下一步编辑建议仅显示为边栏图标；将鼠标悬停在图标上可预览建议。 |
| When enabled, RStudio will display next edit suggestions as provided by Copilot when available. | 启用后，RStudio 会在可用时显示 Copilot 提供的下一步编辑建议。 |
| When enabled, RStudio will display next edit suggestions as provided by the active AI assistant when available. | 启用后，RStudio 会在可用时显示当前 AI 助手提供的下一步编辑建议。 |
| When enabled, RStudio will index project files with GitHub Copilot. | 启用后，RStudio 将使用 GitHub Copilot 索引项目文件。 |
| When enabled, RStudio will index project files with the AI assistant. | 启用后，RStudio 将使用 AI 助手索引项目文件。 |
| When enabled, RStudio will show account and billing messages from GitHub Copilot in a message box. | 启用后，RStudio 会在消息框中显示 GitHub Copilot 的账户和计费消息。 |
| When enabled, RStudio will tell Copilot to use the current project's directory as a workspace. | 启用后，RStudio 将指示 Copilot 使用当前项目目录作为工作区。 |
| When enabled, RStudio will use GitHub Copilot to provide code suggestions. | 启用后，RStudio 将使用 GitHub Copilot 提供代码建议。 |
| When enabled, the AI assistant agents trust the operating system certificate store (e.g. the Windows Certificate Store or macOS Keychain) in addition to Node.js's built-in certificate authorities. Useful behind a TLS-inspecting proxy. Restart the R session for the change to take effect. | 启用后，AI 助手代理除信任 Node.js 内置证书颁发机构外，还会信任操作系统证书存储（例如 Windows 证书存储或 macOS 钥匙串）。适用于会检查 TLS 的代理；重启 R 会话后生效。 |
| When enabled, the Posit Assistant button is displayed in the main toolbar. | 启用后，主工具栏中会显示 Posit Assistant 按钮。 |
| You are already signed in as '{0}'. If you'd like to sign in as a different user, please sign out from this account first. | 您已经以“{0}”的身份登录。 如果要以其他用户身份登录，请先退出当前账户。 |
| You are currently signed in as: {0} | 当前登录身份：{0} |
| You are currently signed in as: {0} | 当前登录账户：{0} |
| You are currently signed in as {0}, but you haven't yet activated GitHub Copilot. | 当前已以 {0} 登录，但尚未激活 GitHub Copilot。 |
| You are not currently signed in. | 当前未登录。 |
| You are now signed in as '{0}'. | 您现在已以“{0}”的身份登录。 |
| You have Posit Assistant version {0} installed. Version {1} is available. | 已安装 Posit Assistant {0}，现有版本 {1} 可用。 |
| You have Posit Assistant version {0} installed. Version {1} is available. Do you want to update now? | 已安装 Posit Assistant {0}，现有版本 {1} 可用。是否立即更新？ |
| You have successfully signed out from {0}. | 您已成功退出 {0}。 |
| You have the latest version of Posit Assistant. | 您使用的已经是最新版本的 Posit Assistant。 |
| You have the latest version of Posit Assistant ({0}). If Posit Assistant isn't working correctly, you can reinstall it. | 已安装最新版本的 Posit Assistant（{0}）。如果运行异常，可以重新安装。 |
| You have version {0} installed, but version {1} is currently recommended. | 当前已安装版本 {0}，但目前建议使用版本 {1}。 |
| Your installed version of Posit Assistant ({0}) is no longer supported and no update is available. Please update RStudio to the latest version. | 不再支持已安装的 Posit Assistant（{0}），且目前没有可用更新。请将 RStudio 更新到最新版本。 |
| Your installed version of Posit Assistant ({0}) is no longer supported. Do you want to update to version {1} now? | 不再支持已安装的 Posit Assistant（{0}）。是否立即更新到版本 {1}？ |
| Your installed version of Posit Assistant ({0}) is no longer supported. Please update to version {1} to continue. | 不再支持已安装的 Posit Assistant（{0}）。请更新到版本 {1} 后继续使用。 |
| Your installed version of Posit Assistant ({0}) is no longer supported. The recommended version ({1}) is older than the version you have installed. Do you want to install it now? | 不再支持已安装的 Posit Assistant（{0}）。建议版本 {1} 比当前安装版本更旧。是否立即安装建议版本？ |
| Your installed version of Posit Assistant is no longer supported and no update is available. Please update RStudio to the latest version. | 不再支持已安装的 Posit Assistant，且目前没有可用更新。请将 RStudio 更新到最新版本。 |
| Your RStudio version is incompatible with Posit Assistant. Please update RStudio to the latest version. | 当前 RStudio 版本与 Posit Assistant 不兼容。请将 RStudio 更新到最新版本。 |

[返回目录](#按功能查词)

## 8 月和 9 月版的用词

如果用的是旧版，可以在这里查当时的说法。和 12 月版相同的内容，直接在上面的表里查就行。

| 英文 | 旧版中文 | 版本 |
| --- | --- | --- |
| Active RStudio License Not Found | 活动 RStudio 未找到许可证 | 8 月 |
| all | 全部 | 8 月、9 月 |
| An unknown error occurred. | 发生未知错误。 | 8 月、9 月 |
| An updated version of RStudio is available. Your browser will now be refreshed with the new version. All current work and data will be preserved during the update. | 最新版本 RStudio 可供使用。 您的浏览器现在会被新版本刷新。 所有目前的工作和数据将在更新期间保存。 | 8 月 |
| Any… | 任意… | 8 月、9 月 |
| Authoring R Presentations | 制作 R 演示文稿 | 8 月、9 月 |
| Automatic update notifications were disabled for {0}. | 已禁用自动更新通知 {0}. | 8 月、9 月 |
| Block Quote | 块引号 | 8 月 |
| Browse package &#91;{0}&#93; | 浏览程序包 &#91;{0}&#93; | 8 月、9 月 |
| Browse package on {0} &#91;{1}&#93; | 在 {0} 上浏览程序包 &#91;{1}&#93; | 8 月、9 月 |
| Browse package on Bioconductor | 在 Bioconductor 上浏览程序包 | 8 月、9 月 |
| Browse package on CRAN | 在 CRAN 上浏览程序包 | 8 月、9 月 |
| Browse package on GitHub | 在 GitHub 上浏览程序包 | 8 月、9 月 |
| By installing this software, you agree to the terms of use. | 安装此软件即表示您同意使用条款。 | 8 月、9 月 |
| Change R Version | 更改 R 版本 | 8 月、9 月 |
| Changes | 变动 | 8 月 |
| Citation… | 引用… | 8 月、9 月 |
| Code Profile results displayed | 显示代码配置文件结果 | 8 月 |
| community-forum | 社区论坛 | 8 月、9 月 |
| Configure version control options | 配置版本控制选项 | 8 月、9 月 |
| Control how text is rendered within the IDE surface. | 控制文本如何在 IDE 表面内渲染。 | 8 月 |
| Copied | 复制 | 8 月 |
| Create a blank C file in current directory | 在当前目录中创建空白 C 文件 | 8 月、9 月 |
| Create a blank CSS file in current directory | 在当前目录中新建空白 CSS 文件 | 8 月、9 月 |
| Create a blank header file in current directory | 在当前目录中创建空白头文件 | 8 月、9 月 |
| Create a blank HTML file in current directory | 在当前目录中新建空白 HTML 文件 | 8 月、9 月 |
| Create a blank JavaScript file in current directory | 在当前目录中新建空白 JavaScript 文件 | 8 月、9 月 |
| Create a blank Markdown document in current directory | 在当前目录中新建空白 Markdown 文档 | 8 月、9 月 |
| Create a blank shell script in current directory | 在当前目录中创建空白 shell 脚本 | 8 月、9 月 |
| Create project from: | 创建项目来源 : | 8 月 |
| Creating R Notebooks | 创建 R 笔记本 | 8 月 |
| Default version of R: | 默认 R 版本: | 8 月、9 月 |
| Deleted | 删除 | 8 月 |
| Details: | 细节 : | 8 月、9 月 |
| Diff Error | diff 错误 | 8 月 |
| Direct API access to other providers (Anthropic, OpenAI, Amazon Bedrock, and others) is also supported. | 还支持通过 API 直接访问其他提供方（Anthropic、OpenAI、Amazon Bedrock 等）。 | 8 月、9 月 |
| Dismiss Warning Bar | 关闭警告栏 | 8 月、9 月 |
| Display Math | 独立公式 | 8 月 |
| docs | 文档 | 8 月、9 月 |
| Each entry names a column and its type. Click an entry to scroll the grid to that column; the pin and sort icons work just like their counterparts in the grid header, and the funnel icon filters the column (see Filter below). For date and date-time columns, hover the type label to see the timezone. | 每项显示列名及其类型。点击条目可将数据表滚动到该列；固定和排序图标的作用与表头中的相同，漏斗图标用于筛选该列（见下方“筛选”）。对于日期和日期时间列，将鼠标悬停在类型标签上可查看时区。 | 9 月 |
| engine | 引擎 | 8 月、9 月 |
| error | 错误 | 8 月、9 月 |
| Error occurred during transmission | 传输时发生错误 | 8 月、9 月 |
| Error Opening Devtools | 打开 Devtools 出错 | 8 月、9 月 |
| Error Previewing SQL | 预览出错 SQL | 8 月 |
| Error saving {0}: {1} | 保存错误 {0}: {1} | 8 月 |
| Error while opening profiler source | 打开配置文件源时出错 | 8 月 |
| Failed to Open Profile | 打开配置文件失败 | 8 月 |
| Failed to Save Profile | 保存配置文件失败 | 8 月 |
| Failed to Save Profile Properties | 保存配置文件属性失败 | 8 月 |
| fatal | 致命 | 8 月、9 月 |
| Figure / Image… | 图 / 图像… | 8 月、9 月 |
| File type | 文件类型 | 8 月、9 月 |
| Focused Element: | 焦点元素 : | 8 月、9 月 |
| ) for | 用于 | 8 月、9 月 |
| From CSV | 从 CSV 导入 | 8 月、9 月 |
| Guide to using R Markdown | R 演示文稿制作指南 | 8 月、9 月 |
| Guide to using R Markdown | R Markdown 使用指南 | 8 月、9 月 |
| Help on R versions | R 版本的帮助 | 8 月、9 月 |
| Help on using Rcpp | 帮助使用 Rcpp | 8 月、9 月 |
| Help on using Spark with RStudio | 了解如何在 RStudio 中使用 Spark | 8 月、9 月 |
| If you've customized R session creation by creating an R profile (e.g. located at {{- rProfileFileExtension}} consider temporarily removing it. | 如果通过 R 配置文件（例如 {{- rProfileFileExtension}}）自定义了 R 会话创建，请暂时移除该文件。 | 8 月、9 月 |
| ignored | 忽略 | 8 月、9 月 |
| images | 图像 | 8 月、9 月 |
| Inaccessible feature warning | 不可访问功能警告 | 8 月、9 月 |
| index | 索引 | 8 月、9 月 |
| Invalid package name '{0}': package names must start with a letter, and contain only letters and numbers. | 程序包名称“{0}”无效：程序包名称必须以字母开头，并且只能包含字母和数字。 | 8 月、9 月 |
| Invalid package name '{0}'. Package names should start with a letter, and contain only letters and numbers. | 程序包名称“{0}”无效。程序包名称应以字母开头，并且只能包含字母和数字。 | 8 月、9 月 |
| kernel | 内核 | 8 月、9 月 |
| Knit Directory | Knit 目录 | 8 月 |
| Knit options | Knit 选项 | 8 月 |
| Learn More | 了解更多 | 8 月、9 月 |
| Lockfile | 锁定文件 | 8 月 |
| Lockfile Version | 锁定文件版本 | 8 月 |
| Make links in Terminal clickable | 在终端中单击链接 | 8 月 |
| No Changes to File | 没有更改文件 | 8 月 |
| No Changes to Revert | 无更改以还原 | 8 月 |
| No image at path {0} | 没有图像在路径 {0} | 8 月 |
| Non-Matching Passphrases | 非匹配密码句 | 8 月 |
| note | 说明 | 8 月、9 月 |
| Number of lines to show in console history: | 控制台历史记录显示行数: | 8 月、9 月 |
| Open Developer Console | 打开开发者控制台 | 8 月、9 月 |
| placeholder | 占位符 | 8 月、9 月 |
| Posit AI Next Edit Suggestions | Posit AI 下一步编辑建议 | 8 月 |
| Posit Assistant is managed by your administrator. Installs, updates, and uninstalls are not available. | Posit Assistant 由管理员管理，无法自行安装、更新或卸载。 | 9 月 |
| Posit Assistant needs a model provider to power its responses. Try Assistant for free with Posit AI — a managed service from Posit that gives you access to frontier LLMs through a single account. Just sign in and start chatting. | Posit Assistant 需要模型服务提供方来生成回复。您可以免费试用 Posit AI；这是由 Posit 管理的服务，通过一个账户即可使用前沿大语言模型。登录后便可开始聊天。 | 8 月 |
| Posit Assistant needs a model provider to power its responses. Try Assistant for free with Posit AI Pass — a managed service from Posit that gives you access to frontier LLMs through a single account. Just sign in and start chatting. | Posit Assistant 需要模型服务提供方来生成回复。您可以免费试用 Posit AI Pass；这是由 Posit 管理的服务，通过一个账户即可使用前沿大语言模型。登录后便可开始聊天。 | 9 月 |
| Presentation | 演示 | 8 月 |
| Preview Site | 预览网站 | 8 月、9 月 |
| Print C++ Completions | 输出 C++ 补全项 | 8 月、9 月 |
| Progress details | 进展详情 | 8 月 |
| Project display name (defaults to folder name): | 项目显示名称( 默认文件夹名称) : | 8 月 |
| Publish the current document | 发布当前文档 | 8 月、9 月 |
| Publish to RPubs… | 发布到 RPubs… | 8 月、9 月 |
| Refresh Workspace | 刷新工作区 | 8 月、9 月 |
| Remove package | 移除程序包 | 8 月、9 月 |
| Rerun with Debug | 使用调试重新运行 | 8 月、9 月 |
| R Notebooks | R 笔记本 | 8 月 |
| RStudio License | RStudio 许可证 | 8 月、9 月 |
| RStudio Logo | RStudio 标志 | 8 月、9 月 |
| RStudio Server Login Required | RStudio 需要服务器登录 | 8 月 |
| Run development server for Quarto site | 为 Quarto 站点运行开发服务器 | 8 月、9 月 |
| R version | R版本 | 8 月、9 月 |
| See All Shortcuts… | 查看所有快捷键… | 8 月、9 月 |
| Show Data | 显示数据 | 8 月、9 月 |
| Show Data Pane | 显示数据窗格 | 8 月、9 月 |
| Show in an external PDF viewer window | 在外部显示 PDF 查看器窗口 | 8 月、9 月 |
| Show nothing (run code) | 无显示( 运行代码) | 8 月 |
| Show Object Explorer | 显示对象资源管理器 | 8 月 |
| Show PDF in External Viewer | 在外部查看器中显示 PDF | 8 月、9 月 |
| Show Splash Screen | 显示启动画面 | 8 月、9 月 |
| Show splash screen when RStudio is starting | RStudio 启动时显示启动画面 | 8 月、9 月 |
| Show the What's New window automatically after updating RStudio | RStudio 更新后自动显示“新增功能”窗口 | 8 月、9 月 |
| Source Column {0} | 源列 {0} | 8 月 |
| Spark Log | Spark 日志 | 8 月、9 月 |
| support | 支持 | 8 月、9 月 |
| The Chromium devtools server could not be activated. | 无法激活 Chromium devtools 服务器。 | 8 月、9 月 |
| The file '{0}' is too large to open in the source editor (the file is {1} and the maximum file size is {2}) | 文件 '{0}' 太大到无法在源编辑器中打开(文件是 {1} 而最大文件大小为 {2}) | 8 月 |
| The maximum number of console actions to store and display in the console scrollback buffer. | 控制台回滚缓冲区中保存和显示的最大控制台操作数。 | 8 月、9 月 |
| The passphrase and passphrase confirmation do not match | 密码句和密码句确认不匹配 | 8 月 |
| The process cannot access the file because it is being used by another process | 另一个进程正在使用此文件，因此当前进程无法访问。 | 8 月、9 月 |
| The profiler | 剖析器 | 8 月 |
| There are no changes to the file "{0}" to diff. | 文件“{0}”没有可比较的更改。 | 8 月、9 月 |
| This will remove Posit Assistant and restart RStudio. Do you want to continue? | 此操作将移除 Posit Assistant 并重新启动 RStudio。是否继续？ | 8 月、9 月 |
| title | 标题 | 8 月、9 月 |
| Track Env ' | 跟踪环境: | 8 月、9 月 |
| Tried to send user input over null websocket | 尝试通过空的 WebSocket 发送用户输入 | 8 月、9 月 |
| type | 类型 | 8 月、9 月 |
| Typewriter | 打字机 | 8 月 |
| Unable to connect to service | 无法连接到服务 | 8 月、9 月 |
| Uninstall Posit Assistant | 卸载 Posit Assistant | 8 月、9 月 |
| Uninstall Posit Assistant… | 卸载 Posit Assistant… | 8 月、9 月 |
| Using R Markdown | 使用 R Markdown | 8 月、9 月 |
| Using R Notebooks | 使用 R 笔记本 | 8 月 |
| Using Spark with RStudio | 在 RStudio 中使用 Spark | 8 月、9 月 |
| Verbatim | 逐字记录 | 8 月 |
| Version control conflict markers detected. Please resolve them before editing in visual mode. | 检测到版本控制冲突标记。 请在以视觉模式编辑之前先解决它们. | 8 月 |
| Version information copied to clipboard. | 复制到剪贴板的版本信息。 | 8 月 |
| View Spark Log | 查看 Spark 日志 | 8 月、9 月 |
| "View table (up to 1,000 records)" | "查看表格（最多 1,000 条记录）" | 8 月、9 月 |
| View the browser UI for the Spark connection | 为 Spark 连接查看浏览器 UI | 8 月、9 月 |
| View the log for the Spark connection | 查看 Spark 连接的日志 | 8 月、9 月 |
| Vim keyboard shortcut help not screen reader accessible. Press any key to close. | Vim 键盘快捷键帮助不支持屏幕阅读器。按任意键关闭。 | 8 月、9 月 |
| Visual mode will re-write your markdown source code using Pandoc's default markdown writer. Click here to learn more about markdown output from visual mode. | 可视化模式将使用 Pandoc 的默认 Markdown 写入器重写 Markdown 源代码。单击此处了解可视化模式的 Markdown 输出。 | 8 月、9 月 |
| warning | 警告 | 8 月、9 月 |
| Warning: Focus console output command unavailable when {0} option is enabled. | 警告：启用“{0}”选项后，“聚焦控制台输出”命令不可用。 | 8 月、9 月 |
| What's New | RStudio 新功能 | 8 月、9 月 |
| Whether to automatically show the What's New window after updating to a new version of RStudio Desktop. | 更新到新版本 RStudio Desktop 后是否自动显示“新增功能”窗口。 | 8 月、9 月 |
| Whether to install R package dependencies one at a time. | 是否逐个安装 R 程序包依赖项。 | 8 月、9 月 |
| Whether to load Vim key mappings from ~/.rstudio-vimrc (or ~/.vimrc) when Vim editor keybindings are enabled. | 启用 Vim 编辑器键位绑定时，是否从 ~/.rstudio-vimrc（或 ~/.vimrc）加载 Vim 键位映射。 | 8 月、9 月 |
| Whether to show the splash screen when RStudio is starting. | RStudio 启动时是否显示启动画面。 | 8 月、9 月 |
| Whether to wrap around when going to the previous or next editor tab. | 是否在去往上一个或下个编辑标签时环绕。 | 8 月 |
| Workbench | 工作区 | 8 月 |
| Work on a Copy | 复制工作 | 8 月 |
| Wrap around when going to previous/next tab | 到上个/ 下个标签时环绕 | 8 月 |
| You are activating R Markdown visual editing mode. This mode enables you to compose markdown using a familiar word processor style interface. | 您正在启用 R Markdown 可视化编辑模式。此模式允许您使用熟悉的文字处理器式界面编写 Markdown。 | 8 月、9 月 |
| You can switch between visual and source mode at any time (editing location and undo/redo state will be preserved when you switch). | 您可以随时在可视化模式和源代码模式之间切换（切换时会保留编辑位置和撤销/重做状态）。 | 8 月、9 月 |
| You need to quit and re-open RStudio in order for this change to take effect. | 需要退出并重新打开 RStudio 才能使此更改生效。 | 8 月、9 月 |
| Your edits to the file {0} have not been saved | 您的编辑到文件 {0} 未保存 | 8 月 |
| Your edits to the files {0} have not been saved | 您对文件的编辑 {0} 未保存 | 8 月 |
| Zombie: | 僵死: | 8 月、9 月 |

[返回目录](#按功能查词) · [返回常用操作](translation-catalog.md#常用操作) · [反馈漏译或用词问题](https://github.com/SVC1996-code/rstudio-zh-cn/issues)
