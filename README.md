# ![RStudio 简体中文 · Windows 桌面版社区汉化补丁](assets/iris.svg)

<p align="center">
  <a href="https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.12.0%2B298-zh_CN/RStudio-2026.12.0%2B298-zh_CN.zip"><strong>下载 12 月版（ZIP）</strong></a> · <a href="#下载补丁">选择版本</a> · <a href="#安装和切换中文">安装指南</a> · <a href="#常见问题">常见问题</a>
</p>

给 Windows 版 RStudio Desktop 加上简体中文菜单、设置和提示。中文版会装在单独的文件夹里，原版可以照常使用。

<a id="新版预览"></a>

## 界面预览

这是 12 月版的中文界面。图中用 R 自带的鸢尾花数据展示了统计摘要和散点图。

![简体中文版 RStudio。左侧是 150 条鸢尾花记录和萼片长度的统计摘要，右侧是三种鸢尾花的花瓣长度与宽度散点图](assets/rstudio-zh-cn-main.png)

## 下载补丁

**第一次安装，推荐选 12 月版。** 电脑上有 [R](https://cran.r-project.org/bin/windows/base/) 就可以开始。安装程序会查找匹配的 RStudio，找不到时可以直接下载官方原版。

| 中文补丁 | 对应的 RStudio 版本 | 安装方式 |
| --- | --- | --- |
| **[下载 12 月版](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.12.0%2B298-zh_CN/RStudio-2026.12.0%2B298-zh_CN.zip)** | 2026.12.0+298 | [双击安装，默认中文](https://github.com/SVC1996-code/rstudio-zh-cn/releases/tag/v2026.12.0%2B298-zh_CN) |
| [下载 9 月版](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.09.0%2B174-zh_CN-r3/RStudio-2026.09.0%2B174-zh_CN-r3.zip) | 2026.09.0+174 | [先装对应原版，再双击安装](https://github.com/SVC1996-code/rstudio-zh-cn/releases/tag/v2026.09.0%2B174-zh_CN-r3) |
| [下载 8 月版](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.08.1%2B195-zh_CN/RStudio-2026.08.1%2B195-zh_CN.zip) | 2026.08.1+195 | [需要对应原版和 PowerShell 7](https://github.com/SVC1996-code/rstudio-zh-cn/releases/tag/v2026.08.1%2B195-zh_CN) |

想继续用现在的 RStudio 版本？打开 **Help → About RStudio**（帮助 → 关于 RStudio），核对版本号和构建号。比如 `2026.09.0` 和 `Build 174` 对应表中的 `2026.09.0+174`。不同版本的补丁不能混用。

## 安装和切换中文

**12 月版只需三步。**

1. 保存工作并退出 RStudio。右键点击下载的 ZIP，选 **全部解压**。
2. 在解压后的文件夹里找到 **`双击安装.cmd`**，双击打开。
3. 点 **安装中文版**。如果没找到对应的原版，点 **下载并安装**。完成后点 **打开中文版**。

下次直接双击桌面上的 **RStudio 中文版 2026.12**。旧快捷方式仍然打开旧版。

如果之前手动选过英文，中文版会保留你的选择。打开 **Tools → Global Options → General → Advanced**，在页面底部的 **User Interface Language** 里选 **Simplified Chinese (简体中文)**，点 **OK** 并按提示重启。

[查看语言选项的位置](assets/screenshots/language.jpg) · [各版本安装说明](docs/installation.md)

## 常见问题

**已经装了 RStudio，还要再下载吗？**<br>
如果已有对应版本的原版，12 月版安装时可以直接使用。没找到时，点 **选择原版**，选中原版文件夹里的 `rstudio.exe` 或从 Posit 下载的[官方 ZIP](https://download1.rstudio.org/electron/windows/RStudio-2026.12.0-298.zip)。

**装好后找不到“简体中文”？**<br>
试试直接打开新装的中文版文件夹里的 `rstudio.exe`。原来的快捷方式仍会打开原版。

**为什么还有英文？**<br>
函数名、代码和数据会保留原样。R 的报错、程序包输出和帮助文档也可能是英文。可视化编辑器里按 `/` 插入内容时，建议用英文关键词搜索。

**想换回英文，或者卸载？**<br>
在 **工具 → 全局选项 → 常规 → 高级** 中把“用户界面语言”改为“英语”。卸载时，保存工作并退出，确认自己的项目已另存到别处，只删除安装时新建的中文版文件夹和对应快捷方式。

发现漏译或看不懂的说法，欢迎[告诉我们](https://github.com/SVC1996-code/rstudio-zh-cn/issues)。请附上 RStudio 版本、操作步骤和截图，记得遮住用户名、路径和数据。

---

[所有版本](https://github.com/SVC1996-code/rstudio-zh-cn/releases) · [更新日志](CHANGELOG.md) · [维护与构建](docs/maintenance.md) · [安全反馈](SECURITY.md)

本项目由社区维护，采用 [AGPL-3.0-only](LICENSE) 许可。与 Posit 无隶属关系，未获其官方授权或背书。RStudio、Posit 及相关商标归各自权利人所有。

[项目声明](NOTICE) · [源码说明](SOURCE) · [上游项目](UPSTREAM.md) · [第三方许可](licenses/README.md)
