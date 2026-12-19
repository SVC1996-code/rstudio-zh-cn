# ![RStudio 简体中文 · Windows 桌面版社区汉化补丁](assets/iris.svg)

<p align="center">
  <a href="#下载补丁"><strong>下载补丁</strong></a> · <a href="#安装和切换中文">安装指南</a> · <a href="#新版预览">新版预览</a> · <a href="#常见问题">常见问题</a>
</p>

给 Windows 版 RStudio Desktop 加上简体中文菜单、设置和提示。中文版会装在单独的文件夹里，原版可以照常使用。

## 新版预览

**2026.12.0+298 的中文补丁尚未发布。** 下图展示了 R 自带的鸢尾花数据、萼片长度的统计摘要和三种鸢尾花的散点图。

![简体中文版 RStudio。左侧是 150 条鸢尾花记录和萼片长度的统计摘要，右侧是三种鸢尾花的花瓣长度与宽度散点图](assets/rstudio-zh-cn-main.png)

## 下载补丁

打开 **Help → About RStudio**（帮助 → 关于 RStudio），查看版本号和构建号。比如，`2026.09.0` 和 `Build 174` 对应表中的 `2026.09.0+174`。

| RStudio 版本 | 中文补丁 |
| --- | --- |
| **2026.12.0+298** | 尚未发布 · [界面预览](#新版预览) |
| **2026.09.0+174** | **[下载 r3（ZIP）](https://github.com/SVC1996-code/rstudio-zh-cn/releases/download/v2026.09.0%2B174-zh_CN-r3/RStudio-2026.09.0%2B174-zh_CN-r3.zip)** · [说明与校验文件](https://github.com/SVC1996-code/rstudio-zh-cn/releases/tag/v2026.09.0%2B174-zh_CN-r3) |
| **2026.08.1+195** | [8 月版下载与安装](https://github.com/SVC1996-code/rstudio-zh-cn/releases/tag/v2026.08.1%2B195-zh_CN)（需 PowerShell 7） |

**请按完整版本号选择，补丁不能混用。** 补丁不含 R 或 RStudio。[查找官方原版](docs/installation.md#安装前)

## 安装和切换中文

**2026.09.0+174 的 r3 补丁**可以双击安装。

1. 保存工作，关闭 RStudio，然后**完整解压**下载的 ZIP。
2. 双击 `Install-RStudioZhCn.cmd`。确认原版和中文版的位置后，按提示回车。安装完成后可以创建桌面快捷方式。
3. 打开刚安装的中文版，依次点 **Tools → Global Options → General → Advanced**。在页面底部的 **User Interface Language** 里选 **Simplified Chinese (简体中文)**，点 **OK**，按提示重启。

[查看语言选项的位置](assets/screenshots/language.jpg) · [详细安装说明](docs/installation.md)

## 常见问题

**装好后找不到“简体中文”？**<br>
试试直接打开新目录里的 `rstudio.exe`。如果用的是原来的快捷方式，打开的仍然是原版。

**为什么还有英文？**<br>
函数名、代码和数据会保留原样。R 的报错、程序包输出和帮助文档也可能是英文。可视化编辑器里按 `/` 插入内容时，建议用英文关键词搜索。

**想换回英文，或者卸载？**<br>
在 **工具 → 全局选项 → 常规 → 高级** 中把“用户界面语言”改为“英语”。卸载时，保存工作并退出，确认自己的项目已另存到别处，只删除安装时新建的中文版文件夹和对应快捷方式。

发现漏译或看不懂的说法，欢迎[告诉我们](https://github.com/SVC1996-code/rstudio-zh-cn/issues)。请附上 RStudio 版本、操作步骤和截图，记得遮住用户名、路径和数据。

---

[所有版本](https://github.com/SVC1996-code/rstudio-zh-cn/releases) · [更新日志](CHANGELOG.md) · [维护与构建](docs/maintenance.md) · [安全反馈](SECURITY.md)

本项目由社区维护，采用 [AGPL-3.0-only](LICENSE) 许可。与 Posit 无隶属关系，未获其官方授权或背书。RStudio、Posit 及相关商标归各自权利人所有。

[项目声明](NOTICE) · [源码说明](SOURCE) · [上游项目](UPSTREAM.md) · [第三方许可](licenses/README.md)
