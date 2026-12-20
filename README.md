![RStudio 简体中文 · Windows 桌面版社区汉化补丁](assets/iris.svg)

<p align="center">
  <a href="https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.12.0%2B298-zh_CN/RStudio-2026.12.0%2B298-zh_CN.zip"><strong>下载 12 月版（ZIP，约 13 MB）</strong></a> · <a href="#下载补丁">选择版本</a> · <a href="docs/installation.md">安装指南</a> · <a href="#常见问题">常见问题</a>
</p>

给 Windows 版 RStudio 加上简体中文菜单、设置和提示。中文版单独安装，原版可以照常用。

<a id="安装和切换中文"></a>

## 第一次安装

推荐用 **12 月版**。如果电脑上还没有 R，请先[下载安装 R](https://cran.r-project.org/bin/windows/base/)。安装补丁时可以自动下载 RStudio。

1. 保存工作并退出 RStudio。右键点击下载的压缩包，选 **全部解压**。
2. 打开解压后的文件夹，找到 **双击安装.cmd** 并双击打开。
3. 点 **安装中文版**。如果找不到原版，点 **下载并安装**。完成后点 **打开中文版**。

下次双击桌面上的 **RStudio 中文版 2026.12**。如果打开后还是英文，可以[按图切换中文](docs/installation.md#切换中文)。

## 下载补丁

想继续用现有的 RStudio？打开 **Help → About RStudio**（帮助 → 关于 RStudio），按完整版本号选补丁。例如，`2026.09.0` 和 `Build 174` 对应 **9 月版**。

| 中文补丁 | 对应的 RStudio 版本 | 安装前需准备 | 安装指南 |
| --- | --- | --- | --- |
| **[下载 12 月版](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.12.0%2B298-zh_CN/RStudio-2026.12.0%2B298-zh_CN.zip)** | 2026.12.0+298 | 有 R 即可 | [12 月版步骤](docs/installation.md#安装-12-月版) |
| [下载 9 月版](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.09.0%2B174-zh_CN-r3/RStudio-2026.09.0%2B174-zh_CN-r3.zip) | 2026.09.0+174 | RStudio 原版 | [9 月版步骤](docs/installation.md#安装-9-月版) |
| [下载 8 月版](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.08.1%2B195-zh_CN/RStudio-2026.08.1%2B195-zh_CN.zip) | 2026.08.1+195 | RStudio 原版和 PowerShell 7 | [8 月版步骤](docs/installation.md#安装-8-月版) |

<a id="新版预览"></a>

## 界面预览

![12 月版中文界面。左侧是鸢尾花数据和统计摘要，右侧是三种鸢尾花的花瓣长度与宽度散点图](assets/rstudio-zh-cn-main.png)

跟着英文教程操作时，可以查[界面中英对照表](docs/translation-catalog.md)。

## 常见问题

**已经装了 RStudio，还要再下载吗？**<br>
12 月版会自动查找对应的原版。已有原版但没找到时，点 **选择原版**，选中原版文件夹里的 `rstudio.exe`。

**为什么还有些内容是英文？**<br>
补丁主要翻译 RStudio 的界面。代码、函数名和数据保持原样，R 的报错、程序包输出和帮助文档也可能是英文。

[安装遇到问题](docs/installation.md#遇到问题) · [切回英文或卸载](docs/installation.md#切回英文或卸载) · [反馈问题或漏译](https://github.com/SVC1996-code/rstudio-zh-cn/issues)

---

[所有版本](https://github.com/SVC1996-code/rstudio-zh-cn/releases) · [更新日志](CHANGELOG.md) · [维护说明](docs/maintenance.md) · [安全反馈](SECURITY.md) · [项目来源与许可](licenses/README.md)

本项目由社区维护，采用 [AGPL-3.0-only](LICENSE) 许可。与 Posit 无隶属关系，未获其官方授权或背书。RStudio、Posit 及相关商标归各自权利人所有。
