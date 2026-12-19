# 安装 RStudio 简体中文补丁

这份说明适用于 Windows 版 **RStudio Desktop 2026.09.0+174，补丁 r3**。安装后会多出一份中文版，原版会保留。

## 安装前

**2026.12.0+298 的中文补丁尚未发布。** 可先[看看新版界面](../README.md#新版预览)，请勿混用旧版补丁。

1. 确认电脑上已有 R 和 Windows 版 RStudio Desktop。如果你已经能在 RStudio 里运行 R 代码，就不必重新安装 R。
2. 在 RStudio 里打开 **Help → About RStudio**，核对版本号和构建号。这里要看的是 RStudio 的版本，控制台里显示的 `R 4.x` 是 R 的版本。
3. 根据下表选择补丁。已经有对应的官方原版，就只需下载中文补丁。

| RStudio 版本 | Windows 下载入口 |
| --- | --- |
| 2026.09.0+174 | [官方原版](https://dailies.rstudio.com/rstudio/autumn-hawkbit/electron/windows/2026-09-0-174/) · [中文补丁 r3](https://github.com/SVC1996-code/rstudio-zh-cn/releases/tag/v2026.09.0%2B174-zh_CN-r3) |
| 2026.08.1+195 | [官方原版](https://dailies.rstudio.com/rstudio/yellow-yarrow/electron/windows/2026-08-1-195/) · [中文补丁](https://github.com/SVC1996-code/rstudio-zh-cn/releases/tag/v2026.08.1%2B195-zh_CN) |

**8 月版需要 PowerShell 7**，请按补丁包里的 `README.txt` 操作。其他版本请到[所有发布版本](https://github.com/SVC1996-code/rstudio-zh-cn/releases)查找对应的补丁。

## 安装 9 月版 r3

### 1. 下载并解压

在 [r3 下载页](https://github.com/SVC1996-code/rstudio-zh-cn/releases/tag/v2026.09.0%2B174-zh_CN-r3)底部的 **Assets** 中，选择 `RStudio-2026.09.0+174-zh_CN-r3.zip`。请跳过 GitHub 自动生成的 `Source code` 压缩包，里面是项目源码。

<details>
<summary>如何核对下载的文件是否完整？</summary>

在 ZIP 所在的文件夹打开 PowerShell，运行下面的命令。将结果与同一下载页的 `SHA256SUMS.txt` 对照。若不一致，请不要运行安装程序，重新下载后再核对。

```powershell
Get-FileHash -Algorithm SHA256 -LiteralPath '.\RStudio-2026.09.0+174-zh_CN-r3.zip'
```

</details>

保存工作并关闭 RStudio。将 ZIP 完整解压，打开解压后的文件夹，再双击 **`Install-RStudioZhCn.cmd`**。如果 Windows 隐藏了扩展名，请选类型为“Windows 命令脚本”的文件。

### 2. 确认两个位置

| 安装程序询问 | 怎么选 |
| --- | --- |
| 是否使用这个 RStudio？ | 如果找到了对应的官方原版，按回车。要换位置，输入 `N` 并回车，选中包含 `rstudio.exe` 的原版文件夹。 |
| 继续安装？ | 确认中文版的新位置后按回车。想换地方，输入 `C` 并回车，选一个父文件夹，安装程序会在里面新建目录。 |
| 是否创建桌面快捷方式？ | 输入 `Y` 并回车，桌面上就会多出“RStudio 简体中文版”。直接回车会跳过这一步。 |
| 是否立即启动中文版？ | 按回车打开刚安装的中文版。也可以稍后从新目录运行 `rstudio.exe`。 |

默认安装在当前用户的 `%LOCALAPPDATA%\Programs` 下，不需要管理员权限。安装程序会检查版本和文件完整性，不会覆盖已有目录。

### 3. 切换界面语言

1. 在刚打开的中文版里，点 **Tools → Global Options**。
2. 在左侧选 **General**，再点右上方的 **Advanced**。
3. 滚动到底部，在 **User Interface Language** 下拉框中选 **Simplified Chinese (简体中文)**。
4. 点 **OK**，按提示重新加载或重启 RStudio。

<details>
<summary>展开查看语言下拉框的位置</summary>

下图来自 12 月版预览。9 月版 r3 的语言设置也在同一位置。

![英文设置页，在 General 的 Advanced 选项卡底部打开 User Interface Language 列表](../assets/screenshots/language.jpg)

</details>

## 遇到问题

- **检测不到原版**　选择包含 `rstudio.exe` 的官方安装目录，例如 `C:\Program Files\RStudio`。不要选补丁解压目录或以前装过的中文版。
- **版本一致，文件校验仍失败**　请确认官方原版完整且未经修改，重新核对 ZIP 的校验值。不要跳过校验。
- **目标目录已存在**　输入 `R` 并回车，换一个父文件夹。先保留已有目录里的文件。
- **找不到中文选项**　检查打开的是否为中文版。若桌面已有同名快捷方式，安装程序会保留旧快捷方式。可以直接打开新目录里的 `rstudio.exe`。
- **部分窗格看不到了**　9 月版使用多列编辑器、连续放大和还原窗格时，官方原版也可能出现这个现象。保存工作后重启 RStudio 即可恢复。

还有问题，可以[反馈安装时遇到的情况](https://github.com/SVC1996-code/rstudio-zh-cn/issues)。请提供 RStudio 版本、补丁文件名和出错步骤，截图里记得遮住个人信息。

## 切回英文或卸载

只想切回英文，可以打开 **工具 → 全局选项 → 常规 → 高级**，将“用户界面语言”设为“英语”，点“确定”。

如果要卸载，请保存工作并退出中文版。如果在安装目录下存过自己的项目或数据，先把它们移到别处。只删除安装程序新建的中文版子文件夹和对应的桌面快捷方式，保留上级文件夹和官方原版。

## 其他安装方式

<details>
<summary>命令行安装、脚本权限和源码构建</summary>

r3 可以用 Windows 自带的 Windows PowerShell 5.1，也可以用 PowerShell 7。双击安装时，启动器优先使用已有的 PowerShell 7。它只对本次子进程传入 `-ExecutionPolicy Bypass` 来运行未签名的安装脚本，不会更改个人或系统的执行策略，也不能覆盖组织策略。请只运行来自本项目发布页且已核对过的文件。

需要命令行安装时，在解压后能看到 `Install-RStudioZhCn.ps1` 的目录里运行以下命令。请按实际位置填写原版目录 `SourcePath` 和尚不存在的目标目录 `DestinationPath`。同时指定两项即可跳过交互式询问。

```powershell
powershell.exe -NoProfile -File .\Install-RStudioZhCn.ps1 `
  -SourcePath "C:\Program Files\RStudio" `
  -DestinationPath "$env:LOCALAPPDATA\Programs\RStudio-2026.09.0+174-zh_CN"
```

从源码构建需要 PowerShell 7，使用仓库里的构建和验证脚本。具体步骤见[维护说明](maintenance.md)。

</details>

[返回首页](../README.md)
