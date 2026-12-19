# 安装 RStudio 简体中文补丁

适用于 Windows 版 RStudio Desktop。中文版会装在单独的文件夹里，原版和旧版可以继续使用。

[12 月版](#安装-12-月版) · [9 月版](#安装-9-月版) · [8 月版](#安装-8-月版) · [切换中文](#切换中文) · [遇到问题](#遇到问题)

## 安装前

如果你已经能在 RStudio 里运行 R 代码，可以直接选版本。第一次用 R，请先[下载并安装 R](https://cran.r-project.org/bin/windows/base/)。

| 中文补丁 | 对应的 RStudio 版本 | 需要提前准备什么 |
| --- | --- | --- |
| **[下载 12 月版](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.12.0%2B298-zh_CN/RStudio-2026.12.0%2B298-zh_CN.zip)** | 2026.12.0+298 | 有 R 即可，安装时可自动下载原版 |
| [下载 9 月版](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.09.0%2B174-zh_CN-r3/RStudio-2026.09.0%2B174-zh_CN-r3.zip) | 2026.09.0+174 | [9 月版 RStudio 原版](https://dailies.rstudio.com/rstudio/autumn-hawkbit/electron/windows/2026-09-0-174/) |
| [下载 8 月版](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.08.1%2B195-zh_CN/RStudio-2026.08.1%2B195-zh_CN.zip) | 2026.08.1+195 | [8 月版 RStudio 原版](https://dailies.rstudio.com/rstudio/yellow-yarrow/electron/windows/2026-08-1-195/) 和 [PowerShell 7](https://learn.microsoft.com/zh-cn/powershell/scripting/install/installing-powershell-on-windows) |

如果想继续用已有版本，在 **Help → About RStudio**（帮助 → 关于 RStudio）里核对版本号和构建号。控制台里的 `R 4.x` 是 R 的版本。不同版本的中文补丁不能混用。

上表中的链接可以直接下载。也可以从[所有版本](https://github.com/SVC1996-code/rstudio-zh-cn/releases)进入相应的发布页，点正文开头的下载链接。页面下方的 `Source code` 是项目源码，安装用不到。

<details>
<summary>如何核对下载文件是否完整？</summary>

在下载目录打开 PowerShell，运行下面的命令。以 12 月版为例，其他版本请把引号里的文件名换成实际下载的文件名。

```powershell
Get-FileHash -Algorithm SHA256 -LiteralPath '.\RStudio-2026.12.0+298-zh_CN.zip'
```

和对应的校验文件比对，若结果不一致，请重新下载。

[12 月版校验文件](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.12.0%2B298-zh_CN/SHA256SUMS.txt) · [9 月版校验文件](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.09.0%2B174-zh_CN-r3/SHA256SUMS.txt) · [8 月版校验文件](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.08.1%2B195-zh_CN/SHA256SUMS.txt)

</details>

## 安装 12 月版

1. 保存工作并退出 RStudio。右键点击中文补丁 ZIP，选 **全部解压**。
2. 在解压后的文件夹里找到 **`双击安装.cmd`**，双击打开。电脑隐藏扩展名时，文件名会显示为 **双击安装**。请保留旁边的 `files` 文件夹。
3. 按窗口提示选择安装方式。通常保留默认安装位置和桌面快捷方式就可以。
4. 安装完成，点 **打开中文版**。以后可以直接双击桌面上的 **RStudio 中文版 2026.12**。

| 安装窗口里看到的内容 | 怎么选 |
| --- | --- |
| 使用本机的 RStudio | 点 **安装中文版**，无需再下载原版。安装盘建议预留 2 GB 空间。 |
| 从 Posit 下载官方原版 | 点 **下载并安装**。原版约 508 MB，建议预留 4 GB 空间。下载完成会自动校验，装好后清理临时文件。 |
| 已有对应原版，但没有自动找到 | 点 **选择原版**，选中原版文件夹里的 `rstudio.exe` 或[官方 ZIP](https://download1.rstudio.org/electron/windows/RStudio-2026.12.0-298.zip)。不要选中文补丁 ZIP。 |

默认位置是 `%LOCALAPPDATA%\Programs\RStudio-2026.12.0+298-zh_CN`。想安装到其他盘，请点 **更改位置**，选择一个文件夹。安装程序会在里面新建中文版文件夹。

第一次打开默认显示简体中文。以前手动选择过其他语言的用户可以[切换中文](#切换中文)。

## 安装 9 月版

1. 保存工作并退出 RStudio。右键点击中文补丁 ZIP，选 **全部解压**。
2. 双击 **`Install-RStudioZhCn.cmd`**。如果检测到正确的原版，按回车。要手动选择目录，输入 `N` 并回车。
3. 确认中文版的安装位置，按回车开始。更改位置可以输入 `C` 并回车。
4. 提示是否创建桌面快捷方式时，输入 `Y` 并回车。启动中文版后，按下文[切换中文](#切换中文)。

[9 月版发布说明](https://github.com/SVC1996-code/rstudio-zh-cn/releases/tag/v2026.09.0%2B174-zh_CN-r3)

## 安装 8 月版

1. 保存工作并退出 RStudio。完整解压中文补丁 ZIP。
2. 打开解压后含有 `README.txt` 的文件夹，按里面的说明用 PowerShell 7 运行安装命令。把原版位置改成电脑上的实际路径，中文版请选择一个新文件夹。
3. 双击新文件夹里的 `rstudio.exe`，按下文切换中文。

[8 月版发布说明](https://github.com/SVC1996-code/rstudio-zh-cn/releases/tag/v2026.08.1%2B195-zh_CN)

## 切换中文

1. 打开新装的中文版，点 **Tools → Global Options**。
2. 左侧选 **General**，再点右上方的 **Advanced**。
3. 滚动到底部，在 **User Interface Language** 里选择 **Simplified Chinese (简体中文)**。
4. 点 **OK**，按提示重新加载或重启 RStudio。

<details>
<summary>查看语言选项的位置</summary>

![英文设置页，在 General 的 Advanced 选项卡底部打开 User Interface Language 列表](../assets/screenshots/language.jpg)

</details>

## 遇到问题

- **双击后没有打开安装窗口**　请确认已经全部解压。直接在压缩包里运行，或者只取出一个安装文件，安装程序会找不到其他文件。
- **下载原版中断**　可以先用浏览器下载 [12 月版官方 ZIP](https://download1.rstudio.org/electron/windows/RStudio-2026.12.0-298.zip)，然后在安装窗口点 **选择原版**，选中刚下载的 ZIP，无需自己解压这个原版包。
- **提示版本不匹配或文件校验失败**　请核对完整版本号，选择没有修改过的官方原版。请勿选择旧中文版或补丁文件夹。
- **安装位置已存在**　已有文件会保留。12 月版请点 **更改位置**，9 月版请按提示输入 `R`。换一个位置即可。
- **找不到中文选项**　双击中文版文件夹里的 `rstudio.exe`，确认打开了新安装的版本。原来的快捷方式仍会打开旧版。
- **部分窗格看不到了**　使用 9 月版的多列编辑器时，连续放大、还原窗格后，官方原版也可能出现这个现象。保存工作后重启 RStudio 即可恢复。

仍有问题，欢迎[反馈安装时遇到的情况](https://github.com/SVC1996-code/rstudio-zh-cn/issues)。请提供 RStudio 版本和出错步骤，截图里记得遮住个人信息。

## 切回英文或卸载

只想切回英文，可以打开 **工具 → 全局选项 → 常规 → 高级**，将“用户界面语言”设为“英语”，点“确定”。

如果要卸载，请保存工作并退出中文版。如果在安装目录下存过自己的项目或数据，先把它们移到别处。只删除安装程序新建的中文版子文件夹和对应的桌面快捷方式。原版、R 和已装的程序包都可以保留。

## 其他安装方式

<details>
<summary>命令行安装、脚本权限和源码构建</summary>

12 月版和 9 月版可以用 Windows 自带的 Windows PowerShell 5.1，也可以用 PowerShell 7。双击安装时，启动器只对本次安装进程使用 `-ExecutionPolicy Bypass` 运行未签名的脚本，不会更改个人或系统的执行策略。单位管理的电脑请遵循所在单位的规定。请只运行来自本项目发布页且已核对过的文件。

需要命令行安装时，在包含 `Install-RStudioZhCn.ps1` 的目录里运行命令。12 月版的脚本在解压后的 `files` 文件夹内。请按实际位置填写原版目录 `SourcePath` 和尚不存在的目标目录 `DestinationPath`。以下示例适用于 12 月版。

```powershell
powershell.exe -NoProfile -File .\Install-RStudioZhCn.ps1 `
  -SourcePath "C:\Program Files\RStudio" `
  -DestinationPath "$env:LOCALAPPDATA\Programs\RStudio-2026.12.0+298-zh_CN"
```

从源码构建需要 PowerShell 7。具体步骤见[维护说明](maintenance.md)。

</details>

[返回首页](../README.md)
