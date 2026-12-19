# 安装 RStudio 简体中文补丁

[12 月版](#安装-12-月版) · [9 月版](#安装-9-月版) · [8 月版](#安装-8-月版) · [切换中文](#切换中文) · [遇到问题](#遇到问题) · [卸载](#切回英文或卸载)

## 安装前

适用于 Windows 版 RStudio。中文版装在单独的文件夹里，原版可以照常用。

- **第一次用 RStudio**，先[下载安装 R](https://cran.r-project.org/bin/windows/base/)，再按下面的步骤安装 12 月版。
- **想保留现在的版本**，在 **Help → About RStudio** 里查看版本号和 Build 后的数字，选择对应的补丁。控制台里的 `R 4.x` 是 R 的版本。

## 安装 12 月版

**[下载 12 月版中文补丁（ZIP，约 13 MB）](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.12.0%2B298-zh_CN/RStudio-2026.12.0%2B298-zh_CN.zip)** · 适用于 RStudio **2026.12.0+298**

1. 确认已经[安装 R](https://cran.r-project.org/bin/windows/base/)。保存工作并退出 RStudio，右键点击中文补丁压缩包，选 **全部解压**。
2. 在解压后的文件夹里找到 **双击安装.cmd**，双击打开。有些电脑上显示为 **双击安装**。请保留旁边的 `files` 文件夹。
3. 找到原版时点 **安装中文版**。没找到时点 **下载并安装**，安装程序会从 Posit 下载原版（约 508 MB）。
4. 安装完成后点 **打开中文版**。以后可以直接双击桌面上的 **RStudio 中文版 2026.12**。

第一次打开默认显示简体中文。如果以前手动选过英文，请[按图切换中文](#切换中文)。

<details>
<summary>已有原版却没找到，或想装到其他盘？</summary>

- 点 **选择原版**，选中原版文件夹里的 `rstudio.exe` 或 [Posit 官方原版 ZIP](https://download1.rstudio.org/electron/windows/RStudio-2026.12.0-298.zip)。原版 ZIP 无需解压，和上面的中文补丁是两个文件。
- 点 **更改位置**，选一个文件夹。安装程序会在里面新建中文版文件夹。使用本机原版时建议预留 2 GB 空间，需要下载原版时建议预留 4 GB。
- 默认安装位置为 `%LOCALAPPDATA%\Programs\RStudio-2026.12.0+298-zh_CN`。

</details>

## 安装 9 月版

**[下载 9 月版中文补丁（ZIP，约 12 MB）](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.09.0%2B174-zh_CN-r3/RStudio-2026.09.0%2B174-zh_CN-r3.zip)** · 适用于 RStudio **2026.09.0+174**

1. 先装好 [R](https://cran.r-project.org/bin/windows/base/) 和 [9 月版 RStudio 原版](https://dailies.rstudio.com/rstudio/autumn-hawkbit/electron/windows/2026-09-0-174/)。保存工作并退出 RStudio。
2. 右键点击中文补丁压缩包，选 **全部解压**。在解压后的文件夹里双击 **Install-RStudioZhCn.cmd**。
3. 确认找到的原版和安装位置，按提示回车。要手动选择原版，输入 `N`。要更改安装位置，输入 `C`。
4. 需要桌面快捷方式时，输入 `Y` 并回车。打开新装的中文版，按下图[切换中文](#切换中文)。

## 安装 8 月版

**[下载 8 月版中文补丁（ZIP，约 12 MB）](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.08.1%2B195-zh_CN/RStudio-2026.08.1%2B195-zh_CN.zip)** · 适用于 RStudio **2026.08.1+195**

1. 先装好 [R](https://cran.r-project.org/bin/windows/base/) 和 [8 月版 RStudio 原版](https://dailies.rstudio.com/rstudio/yellow-yarrow/electron/windows/2026-08-1-195/)。在 Microsoft Store 搜索 **PowerShell**，安装微软发布的 **PowerShell 7**。
2. 保存工作并退出 RStudio。右键点击中文补丁压缩包，选 **全部解压**。
3. 打开解压后的 **README.txt**，按里面的说明用 PowerShell 7 运行安装命令。把原版位置改成电脑上的实际路径，给中文版指定一个新文件夹。
4. 双击新文件夹里的 **rstudio.exe**，按下图[切换中文](#切换中文)。

用不了 Microsoft Store？可以打开 [PowerShell 官方下载页](https://github.com/PowerShell/PowerShell/releases/latest)，在 **Assets** 下找到以 `.msixbundle` 结尾的安装包。

## 切换中文

1. 打开新装的中文版，点 **Tools → Global Options**。
2. 左侧选 **General**，再点右上方的 **Advanced**。
3. 滚动到底部，在 **User Interface Language** 里选 **Simplified Chinese (简体中文)**。
4. 点 **OK**，按提示重新加载或重启 RStudio。

![在 General 的 Advanced 选项卡底部，打开 User Interface Language 列表选择简体中文](../assets/screenshots/language.jpg)

## 遇到问题

| 遇到的情况 | 可以这样做 |
| --- | --- |
| 双击后没有安装窗口 | 右键点击补丁压缩包，选 **全部解压**。只取出一个文件会缺少安装所需的其他文件。 |
| 12 月版下载原版时中断 | 用浏览器下载 [12 月版官方原版 ZIP](https://download1.rstudio.org/electron/windows/RStudio-2026.12.0-298.zip)，点 **选择原版**，直接选中这个 ZIP。 |
| 版本不匹配或校验失败 | 核对完整版本号，选未经修改的官方原版。旧中文版和补丁文件夹都不能用作原版。 |
| 安装位置已存在 | 已有文件会保留。12 月版点 **更改位置**，9 月版按提示输入 `R`，换个位置安装。 |
| 没有“简体中文”选项 | 双击中文版文件夹里的 `rstudio.exe`。原来的快捷方式仍会打开原版。 |
| 9 月版的部分窗格消失 | 保存工作并重启 RStudio。在多列编辑器里连续放大、还原窗格时，官方原版也可能出现这个问题。 |

在可视化编辑器里按 `/` 插入内容时，可以用英文关键词搜索。

仍有问题？欢迎[反馈问题](https://github.com/SVC1996-code/rstudio-zh-cn/issues)，请写明 RStudio 版本和出错步骤。截图里记得遮住用户名、路径和数据。

## 切回英文或卸载

- **切回英文**　在 **工具 → 全局选项 → 常规 → 高级** 中，将“用户界面语言”改为“英语”，点“确定”。
- **卸载中文版**　保存工作并退出，把存放在安装目录里的项目和数据移到别处。只删除新建的中文版文件夹和对应的桌面快捷方式。原版、R 和已装的程序包都可以保留。

## 其他安装方式

<details>
<summary>命令行安装、脚本权限和源码构建</summary>

12 月版和 9 月版均可用 Windows 自带的 PowerShell 5.1 或另装的 PowerShell 7。双击安装时，启动器只对本次安装进程使用 `-ExecutionPolicy Bypass` 运行未签名的脚本，不会更改个人或系统的执行策略。单位管理的电脑请遵循所在单位的规定。请只运行来自本项目发布页且已核对过的文件。

需要命令行安装时，在包含 `Install-RStudioZhCn.ps1` 的目录里运行命令。12 月版的脚本在解压后的 `files` 文件夹内。请按实际位置填写原版目录 `SourcePath` 和尚不存在的目标目录 `DestinationPath`。以下示例适用于 12 月版。

```powershell
powershell.exe -NoProfile -File .\Install-RStudioZhCn.ps1 `
  -SourcePath "C:\Program Files\RStudio" `
  -DestinationPath "$env:LOCALAPPDATA\Programs\RStudio-2026.12.0+298-zh_CN"
```

从源码构建需要 PowerShell 7。具体步骤见[维护说明](maintenance.md)。

</details>

<details>
<summary>如何检查下载的补丁是否完整？</summary>

在下载目录打开 PowerShell，运行下面的命令。以 12 月版为例，其他版本请把引号里的文件名换成实际下载的文件名。

```powershell
Get-FileHash -Algorithm SHA256 -LiteralPath '.\RStudio-2026.12.0+298-zh_CN.zip'
```

把结果与下方对应的校验文件逐字对照。如果不一致，请重新下载补丁。

[12 月版校验文件](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.12.0%2B298-zh_CN/SHA256SUMS.txt) · [9 月版校验文件](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.09.0%2B174-zh_CN-r3/SHA256SUMS.txt) · [8 月版校验文件](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.08.1%2B195-zh_CN/SHA256SUMS.txt)

</details>

[返回首页](https://github.com/SVC1996-code/rstudio-zh-cn) · [所有版本](https://github.com/SVC1996-code/rstudio-zh-cn/releases) · [更新日志](../CHANGELOG.md)
