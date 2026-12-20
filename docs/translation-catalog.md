# RStudio 界面中英对照

英文教程里写的 **Tools → Global Options**，在中文版就是 **工具 → 全局选项**。想查别的词，打开[完整对照表](translation-lookup.md)，按 **Ctrl + F** 搜英文或中文。

[常用操作](#常用操作) · [同一个词在不同地方](#同一个词在不同地方) · [12 月版新增和调整](#12-月版新增和调整) · [按功能查词](#按功能查词)

## 常用操作

| 想做什么 | 英文界面 | 中文界面 |
| --- | --- | --- |
| 新建脚本 | File → New File → R Script | 文件 → 新建文件 → R 脚本 |
| 新建项目 | File → New Project… | 文件 → 新建项目… |
| 导入数据 | File → Import Dataset | 文件 → 导入数据集 |
| 运行选中的代码 | Run | 运行 |
| 运行整个脚本 | Source | 运行脚本 |
| 设置工作目录 | Session → Set Working Directory → Choose Directory… | 会话 → 设置工作目录 → 选择目录… |
| 重启 R | Session → Restart R | 会话 → 重启 R |
| 安装程序包 | Tools → Install Packages… | 工具 → 安装程序包… |
| 调整设置 | Tools → Global Options… | 工具 → 全局选项… |
| 修改快捷键 | Tools → Modify Keyboard Shortcuts… | 工具 → 修改键盘快捷键… |

## 同一个词在不同地方

| 英文 | 在哪里看到 | 中文界面 |
| --- | --- | --- |
| Source | R 脚本上方的按钮 | 运行脚本 |
| Source | 编辑 Markdown 文档时，和 Visual（可视化）并排的选项 | 源代码 |
| Source | 程序包列表里的列名 | 来源 |
| Home | 选择文件时，回到自己的文件夹 | 主目录 |
| Home | 查看帮助时，回到帮助首页 | 主页 |

## 12 月版新增和调整

从 9 月版换到 12 月版后，你可能会注意到这几处变化。

| 位置 | 英文 | 9 月版 | 12 月版 |
| --- | --- | --- | --- |
| 选择文件 | Home | 主页 | 主目录 |
| 可视化编辑器 | Any… | 任意… | 快速插入… |
| 可视化编辑器 | Citation… | 引用… | 文献引用… |
| 可视化编辑器 | Figure / Image… | 图 / 图像… | 插图或图片… |
| 调试 | Rerun with Debug | 使用调试重新运行 | 在调试模式下重新运行 |

点开分类查看新增和改过的译文。表里的数字、文件名和版本号仅作示例，“…”表示省略的内容。

<details>
<summary><strong>环境和数据查看器</strong>　Hide column → 隐藏列</summary>

以鸢尾花数据集 iris 为例，“环境”里会显示 **150 条观测，5 个变量**，也就是 150 行、5 列。数据查看器里，点眼睛图标就能隐藏或重新显示一列。

**环境和导入数据**

| 英文 | 简体中文 |
| --- | --- |
| 150 obs. of 5 variables | 150 条观测，5 个变量 |
| Large list (8 MB) | 大型 list（8 MB） |
| Large list (100000 elements, 8 MB) | 大型 list（100000 个元素，8 MB） |
| Show Hidden Objects | 显示隐藏对象 |
| Show hidden objects in Environment pane | 在“环境”窗格中显示隐藏对象 |
| Show .Last.value | 显示 .Last.value |
| Whether to show objects whose names begin with a dot in the Environment pane. | 是否在“环境”窗格中显示名称以点开头的对象。 |

**数据查看器**

| 英文 | 简体中文 |
| --- | --- |
| (2 hidden) | （已隐藏 2 列） |
| Apply filter | 应用筛选 |
| Clear filter | 清除筛选 |
| column 5 | 第 5 列 |
| column 5: factor | 第 5 列：factor |
| Each entry names a column and its type. Click an entry to scroll the grid to that column; the pin and sort icons work just like their counterparts in the grid header, the eye icon hides or shows the column (see Visibility below), and the funnel icon filters it (see Filter below). For date and date-time columns, hover the type label to see the timezone. | 每项显示列名和类型。点击条目可滚动到该列。固定和排序图标的作用与表头中的相同。眼睛图标用于隐藏或显示列（见下方“列的可见性”），漏斗图标用于筛选（见下方“筛选”）。将鼠标悬停在日期或日期时间列的类型标签上可查看时区。 |
| Failed to load summary. | 无法加载摘要。 |
| Filter Species | 筛选 Species |
| Hide all columns | 隐藏所有列 |
| Hide column | 隐藏列 |
| Hide column Species | 隐藏列 Species |
| Open data viewer for this cell | 在数据查看器中打开此单元格 |
| Open object viewer for this cell | 在对象查看器中打开此单元格 |
| row names | 行名 |
| Show all columns | 显示所有列 |
| Show and scroll to column Species | 显示并滚动到列 Species |
| Show column | 显示列 |
| Show column Species | 显示列 Species |
| Summary unavailable | 无法显示摘要 |
| The eye icon hides the column from the grid, or shows it again; the eye in the panel header hides every column, or shows every hidden one. A hidden column keeps its pin, sort and filter, and is shown again when you click its entry or jump to it with Go to column. In the grid, H hides the column under the keyboard cursor. | 点击眼睛图标可隐藏或显示某一列。点击面板顶部的眼睛图标可隐藏所有列，或显示所有已隐藏的列。隐藏列会保留其固定、排序和筛选设置。点击该列的摘要条目或使用“跳转到列”跳转到该列，即可重新显示。在数据表中按 H 可隐藏键盘光标所在的列。 |
| The object could not be displayed. | 无法显示此对象。 |
| Visibility | 列的可见性 |

**数据库连接**

| 英文 | 简体中文 |
| --- | --- |
| Explore | 浏览 |
| Type | 类型 |
| View table (up to 1,000 records) | 查看表格（最多 1,000 条记录） |

</details>

<details>
<summary><strong>图形和导出</strong>　Fixed Plot Size → 固定图形大小</summary>

想让图形跟着窗格缩放，选 **Fit to Pane（适应窗格大小）**。要自己指定宽度和高度，选 **Fixed Size…（固定大小…）**。

| 英文 | 简体中文 |
| --- | --- |
| 6 x 4 in | 6 × 4 英寸 |
| 6 x 4 in, 1800 x 1200 pixels | 6 × 4 英寸，1800 × 1200 像素 |
| 50 x 40 in, 60000 x 48000 pixels (too large to save; reduce the size or resolution) | 50 × 40 英寸，60000 × 48000 像素（图形太大，无法保存，请减小尺寸或降低分辨率） |
| centimeters | 厘米 |
| Centimeters | 厘米 |
| Compression: | 压缩方式： |
| Draw plots at a fixed size, scaled down to fit the Plots pane | 按固定大小绘图，必要时缩小以适应“图形”窗格 |
| Draw plots at the size of the Plots pane | 按“图形”窗格的大小绘图 |
| Fit Plots to Pane | 使图形适应窗格大小 |
| Fit to Pane | 适应窗格大小 |
| Fixed Plot Size | 固定图形大小 |
| Fixed Size… | 固定大小… |
| Inches | 英寸 |
| Invalid Plot Size | 图形大小无效 |
| LZW with predictor | LZW（使用预测器） |
| New or selected plot | 新建或选中的图形 |
| None | 不压缩 |
| pixels | 像素 |
| Pixels | 像素 |
| Plot 2 of 3 | 第 2 张图，共 3 张 |
| Plot 2 of 3: iris | 第 2 张图，共 3 张：iris |
| Plots are drawn at this size and scaled down to fit the Plots pane. Exported plots default to this size. | 图形将按此尺寸绘制，必要时会缩小以适应“图形”窗格。导出图形时默认使用此尺寸。 |
| Plot size | 图形大小 |
| Quality: | 质量： |
| Resolution: | 分辨率： |
| Screen (96 DPI) | 屏幕分辨率（96 DPI） |
| The width and height must be numbers between … and … pixels. | 宽度和高度必须是介于 … 和 … 之间的数值（单位：像素）。 |
| Units | 单位 |
| Use Fixed Plot Size… | 使用固定图形大小… |
| Whether plots in the Plots pane are drawn at a fixed size rather than the size of the pane, and that size. | 是否在“图形”窗格中按固定大小绘图，以及固定的尺寸。关闭时按窗格大小绘图。 |
| ZIP with predictor | ZIP（使用预测器） |

</details>

<details>
<summary><strong>插件和程序包</strong>　Value to clipboard → 复制计算结果到剪贴板</summary>

装了 **clipr** 后，想复制计算结果，选 **Value to clipboard**。要复制控制台显示的文字，选 **Output to clipboard**。另一个插件 **renv** 提供了 **Embed a Lockfile（嵌入锁文件）**。

**插件**

| 英文 | 简体中文 |
| --- | --- |
| Copies the console output of a selected expression to the system clipboard | 将所选表达式的控制台输出复制到系统剪贴板。 |
| Copies the results of a selected expression to the system clipboard | 将所选表达式的计算结果复制到系统剪贴板。 |
| Embed a Lockfile | 嵌入锁文件 |
| Embeds a lockfile in the document, via renv::use(). | 使用 renv::use() 在文档中嵌入锁文件。 |
| Output to clipboard | 复制控制台输出到剪贴板 |
| Value to clipboard | 复制计算结果到剪贴板 |

**程序包**

| 英文 | 简体中文 |
| --- | --- |
| Browse | 浏览 |
| Browse ggplot2 | 浏览 ggplot2 |
| Help | 帮助 |
| Loaded | 已加载 |
| Open ggplot2 website | 打开 ggplot2 的网站 |
| Pane options | 窗格选项 |
| Remove | 移除 |
| Remove ggplot2 | 移除 ggplot2 |
| Whether to install R package dependencies one at a time. Not used in renv projects, where packages are always installed together so that renv can resolve dependencies and install in parallel. | 是否逐个安装 R 程序包的依赖项。此设置不适用于 renv 项目，其中的程序包始终一起安装，以便 renv 解析依赖关系并并行安装。 |

</details>

<details>
<summary><strong>性能分析</strong>　Flame Graph → 火焰图</summary>

这些译文出现在 RStudio 里的性能分析报告中。单独导出的网页仍可能显示英文。

| 英文 | 简体中文 |
| --- | --- |
| Agg. total time | 累计耗时 |
| Called from | 调用位置 |
| Call stack depth | 调用栈深度 |
| Code | 代码 |
| Data | 数据 |
| File | 文件 |
| Flame Graph | 火焰图 |
| Hide internal function calls | 隐藏内部函数调用 |
| Hide lines of code with zero time | 隐藏耗时为零的代码行 |
| Hide memory results | 隐藏内存统计 |
| Label | 标签 |
| Memory | 内存 |
| Memory allocation (MB) | 内存分配量（MB） |
| Memory deallocation (MB) | 内存释放量（MB） |
| Memory (MB) | 内存（MB） |
| Options | 选项 |
| Percentage of peak memory deallocation and allocation | 占内存释放量或分配量峰值的百分比 |
| Percentage of tracked execution time | 占已记录执行时间的百分比 |
| Sample Interval: | 采样间隔： |
| (Sources not available) | （无可用源代码） |
| (source unavailable) | （无可用源代码） |
| Split horizontally | 上下排列 |
| Time | 耗时 |
| Time (ms) | 耗时（ms） |
| Total time | 总耗时 |
| Total time (ms) | 总耗时（ms） |

</details>

<details>
<summary><strong>编辑脚本和查找代码</strong>　Select Current Statement → 选择当前语句</summary>

一条语句分了好几行时，用 **Select Current Statement（选择当前语句）** 可以一次选中整条语句。

**编辑脚本**

| 英文 | 简体中文 |
| --- | --- |
| C++ Header | C++ 头文件 |
| C/C++ Header | C/C++ 头文件 |
| Change Spelling Language | 更改拼写检查语言 |
| Change Spelling Language… | 更改拼写检查语言… |
| Select Current Statement | 选择当前语句 |
| Select the entire R statement which contains the cursor, even when it spans several lines. | 选中光标所在的整条 R 语句，包括跨越多行的语句。 |
| Switch the dictionary used for spell checking | 切换拼写检查使用的词典 |

**查找结果里的类型**

| 英文 | 简体中文 |
| --- | --- |
| Class | 类 |
| Conjecture | 猜想 |
| Corollary | 推论 |
| Definition | 定义 |
| Enum | 枚举 |
| Enum value | 枚举值 |
| Equation | 公式 |
| Example | 示例 |
| Exercise | 练习 |
| Figure | 图形 |
| Function | 函数 |
| Heading level 2 | 2 级标题 |
| Lemma | 引理 |
| Listing | 代码清单 |
| Macro | 宏 |
| Method | 方法 |
| Namespace | 命名空间 |
| Package documentation | 程序包文档 |
| Proposition | 命题 |
| Section | 节 |
| Table | 表格 |
| Test | 测试 |
| Theorem | 定理 |
| Variable | 变量 |

**运行代码和调试**

| 英文 | 简体中文 |
| --- | --- |
| Invisible character U+200B | 不可见字符 U+200B |
| Non-ASCII character ， looks like ',' | 非 ASCII 字符 ， 的外形与“,”相似 |
| Rerun with Debug | 在调试模式下重新运行 |

**键盘快捷键**

| 英文 | 简体中文 |
| --- | --- |
| Completion | 补全 |
| Editing | 编辑 |
| Forward Delete | 向前删除 |
| Shortcuts | 快捷键 |
| View | 视图 |

**Vim 快捷键**

| 英文 | 简体中文 |
| --- | --- |
| data is a folder, not a file. | data 是文件夹，无法作为文件打开。 |
| RStudio does not support % (current file) or # (alternate file) in Vim file names: plot#1.R. To use either character in a file name, put a backslash before it. | RStudio 不支持在 Vim 文件名中使用 %（当前文件）或 #（备用文件）：plot#1.R。如需在文件名中使用这些字符，请在字符前加上反斜杠。 |
| The file analysis.R could not be created. Check that its folder exists and that you have permission to write to it. | 无法创建文件 analysis.R。请检查所在文件夹是否存在，以及您是否有写入权限。 |

</details>

<details>
<summary><strong>控制台和终端</strong>　Data preview → 数据预览</summary>

**控制台和历史**

| 英文 | 简体中文 |
| --- | --- |
| … moves focus to the most recent Console error | 按 … 将焦点移至控制台中最近的错误 |
| active binding | 活动绑定 |
| argument | 参数 |
| array | 数组 |
| class | 类 |
| column | 列 |
| Completion messages | 补全消息 |
| Completions | 补全列表 |
| Console: Activate Julia | 控制台：激活 Julia |
| Console history | 控制台历史记录 |
| Console History | 控制台历史记录 |
| Console History Context | 控制台历史记录上下文 |
| Console History Search Results | 控制台历史记录搜索结果 |
| constructor | 构造函数 |
| Could not move focus to the Console error | 无法将焦点移至控制台错误 |
| Could not move focus to the Console output | 无法将焦点移至控制台输出 |
| data frame | 数据框 |
| Data preview | 数据预览 |
| dataset | 数据集 |
| data.table symbol | data.table 符号 |
| destructor | 析构函数 |
| enum | 枚举 |
| enum value | 枚举值 |
| environment | 环境 |
| Executing Julia code | 正在执行 Julia 代码 |
| file | 文件 |
| Focus Last Console Error | 聚焦控制台中最近的错误 |
| folder | 文件夹 |
| function | 函数 |
| help topic | 帮助主题 |
| Interrupt Julia | 中断 Julia |
| Julia Disabled | Julia 已禁用 |
| Julia integration has been disabled by the administrator. | 管理员已禁用 Julia 集成。 |
| keyword | 关键字 |
| list | 列表 |
| macro | 宏 |
| Maximum lines of output to keep in the console: | 控制台最多保留的输出行数： |
| namespace | 命名空间 |
| No Console error to focus | 控制台中没有可聚焦的错误 |
| No Console output to focus | 控制台中没有可聚焦的输出 |
| Not all items shown | 部分项目未显示 |
| object | 对象 |
| option | 选项 |
| package | 程序包 |
| snippet | 代码片段 |
| string | 字符串 |
| struct | 结构体 |
| The Julia console is turned off. Turn it on with "Enable the Julia console" in the Command Palette. | Julia 控制台已关闭。请在命令面板中选择“启用 Julia 控制台”将其开启。 |
| The maximum number of lines of output to keep in the console scrollback buffer. Very long lines are stored in chunks and may count as more than one line, so slightly fewer lines than this may be restored when a session resumes. | 控制台回滚缓冲区最多保留的输出行数。特别长的行会分段存储，可能计为多行，因此恢复会话时实际恢复的行数可能略少。 |
| The most recent Console error has no actions | 控制台中最近的错误没有可用操作 |
| variable | 变量 |
| vector | 向量 |
| YAML key | YAML 键 |
| YAML value | YAML 值 |

**终端**

| 英文 | 简体中文 |
| --- | --- |
| Cmd+Click to open analysis.R | 按住 Cmd 并点击以打开 analysis.R |
| Ctrl+Click to open analysis.R | 按住 Ctrl 并点击以打开 analysis.R |
| Current Terminal Session Information | 当前终端会话信息 |
| Make file paths in Terminal clickable | 允许点击终端中的文件路径 |
| Open file paths with Cmd+Click | 按住 Cmd 并点击以打开文件路径 |
| Open file paths with Ctrl+Click | 按住 Ctrl 并点击以打开文件路径 |
| Timed out waiting for user input to be written, no longer holding later input | 等待写入用户输入超时，后续输入将不再等待 |
| Track Env: | 跟踪环境: |
| WebSocket did not accept user input, switching to RPC | WebSocket 未接受用户输入，正在切换到 RPC |
| WebSocket stopped answering keep-alives, switching to RPC | WebSocket 未响应心跳检测，正在切换到 RPC |
| Whether file paths displayed in the Terminal tab can be opened with Ctrl+Click (Cmd+Click on macOS). | 是否允许按住 Ctrl 并点击“终端”选项卡中的文件路径来打开文件（macOS 上按住 Cmd 并点击）。 |
| Zombie: | 僵死进程: |

</details>

<details>
<summary><strong>写文档和插入引用</strong>　Lock ratio → 锁定宽高比</summary>

调整图片大小时，勾选 **Lock ratio（锁定宽高比）**，修改宽度后高度会按比例变化。

**可视化编辑器**

| 英文 | 简体中文 |
| --- | --- |
| An unexpected warning occurred. | 出现意外警告。 |
| Any… | 快速插入… |
| Choose preferred skin tone: | 选择偏好的肤色： |
| Copied to Clipboard | 已复制到剪贴板 |
| Div… | 区块（Div…） |
| Edit Attributes | 编辑属性 |
| Emoji… | 表情符号（Emoji…） |
| Enter Prefix | 输入前缀 |
| No Results | 未找到匹配项 |
| Please enter a custom prefix for this reference. | 请为此交叉引用输入自定义前缀。 |
| Raw | 原始内容 |
| Source | 源代码 |
| Term | 术语 |
| (Untitled) | （无标题） |
| Validation Error | 验证失败 |
| Visual mode will re-write your markdown source code using Pandoc's default markdown writer. Click here to learn more about markdown output from visual mode. | 可视化模式会用 Pandoc 的默认 Markdown 格式重新生成源代码。详细了解可视化模式的 Markdown 输出。 |
| Warning | 警告 |
| You are activating R Markdown visual editing mode. This mode enables you to compose markdown using a familiar word processor style interface. | 在可视化模式下，您可以像使用文字处理软件一样编辑 Markdown。 |
| You can switch between visual and source mode at any time (editing location and undo/redo state will be preserved when you switch). | 您可以随时在可视化和源代码模式之间切换。切换时会保留编辑位置和撤销、重做记录。 |

**插图和文献引用**

| 英文 | 简体中文 |
| --- | --- |
| Book | 图书 |
| Book Chapter | 图书章节 |
| Book Part | 图书分部 |
| Book Section | 图书小节 |
| Book Series | 丛书 |
| Citation… | 文献引用… |
| Content | 内容 |
| Copy Link to Clipboard | 复制链接到剪贴板 |
| Dataset | 数据集 |
| Dissertation | 学位论文 |
| Entry | 词条 |
| Figure / Image… | 插图或图片… |
| Image not found | 找不到图片 |
| Insert Citation Anyway | 仍要插入引用 |
| Invalid Citation | 引用无效 |
| Journal | 期刊 |
| Journal Issue | 期刊单期 |
| Journal Volume | 期刊卷 |
| &#91;Link&#93; | &#91;链接&#93; |
| Lock ratio | 锁定宽高比 |
| Monograph | 专著 |
| or DOI | 或 DOI |
| Other | 其他 |
| Please select a cross reference to insert. | 请选择要插入的交叉引用。 |
| Proceedings | 会议论文集 |
| Remove Link | 移除链接 |
| Report | 报告 |
| Series | 系列出版物 |
| This citation can't be added to the bibliography because it is missing required fields. | 此引用缺少必填字段，无法添加到参考文献列表。 |

**文档和代码块**

| 英文 | 简体中文 |
| --- | --- |
| Executing Julia | 正在执行 Julia 代码 |
| Executing Julia chunks | 正在执行 Julia 代码块 |
| Executing Python | 正在执行 Python 代码 |
| Running Julia chunks | 正在运行 Julia 代码块 |
| Running Python chunks | 正在运行 Python 代码块 |

</details>

<details>
<summary><strong>文件和项目</strong>　File Browser → 文件浏览器</summary>

**文件和文件夹**

| 英文 | 简体中文 |
| --- | --- |
| File Browser | 文件浏览器 |
| Home | 主目录 |
| Selected | 已选择 |
| Show Current Document's Directory in Files Pane | 在“文件”窗格中显示当前文档所在目录 |
| Show Document's Directory | 显示文档所在目录 |
| Show the directory containing the current document in the Files pane | 在“文件”窗格中显示当前文档所在的目录 |
| Type | 类型 |

**项目**

| 英文 | 简体中文 |
| --- | --- |
| Invalid package name 'my-package'. Package names must be at least two characters long, start with a letter, contain only letters, numbers, and periods, and not end with a period. | 程序包名称“my-package”无效。名称至少要有两个字符，必须以字母开头，只能包含字母、数字和句点，且不能以句点结尾。 |
| Packages to install in the environment | 要在环境中安装的程序包 |
| Tab character width: | 制表符宽度： |
| The number of columns a tab character occupies in R and C/C++ files, or 0 to use the tab width. When this differs from the tab width and spaces are not inserted for Tab, indentation in those files is written as tab characters followed by spaces. | 制表符在 R 和 C/C++ 文件中占用的列数。设为 0 时使用 Tab 键的缩进宽度。如果两种宽度不同，且按 Tab 键时不插入空格，这些文件将使用制表符加空格来缩进。 |

**项目用的 R 和程序包**

| 英文 | 简体中文 |
| --- | --- |
| Dismiss project notice | 关闭项目通知 |
| Packages recorded in renv.lock are not installed. | renv.lock 中记录的程序包尚未安装。 |
| Restore packages… | 恢复程序包… |
| This project is configured to use R 4.6.0, but R 4.6.1 is in use. | 此项目已配置为使用 R 4.6.0，当前使用的是 R 4.6.1。 |
| This project's renv lockfile was created with R 4.6.0, but R 4.6.1 is in use. | 此项目的 renv 锁文件由 R 4.6.0 创建，当前使用的是 R 4.6.1。 |

</details>

<details>
<summary><strong>选择和切换 R 版本</strong>　Switch R Version → 切换 R 版本</summary>

| 英文 | 简体中文 |
| --- | --- |
| R 4.6.1 - in use | R 4.6.1（使用中） |
| … is not the R executable of an R installation. | … 不是有效的 R 可执行文件。 |
| R 4.6.1 - runs emulated | R 4.6.1（模拟运行） |
| Browse… | 浏览… |
| Choose | 选择 |
| Choose R Executable | 选择 R 可执行文件 |
| Choose R Version | 选择 R 版本 |
| Chosen R Not Available | 所选 R 版本不可用 |
| Default: R 4.6.1 | 默认版本：R 4.6.1 |
| Default Version of R | 默认 R 版本 |
| Default version of R: | 默认 R 版本： |
| Finding installations of R… | 正在查找已安装的 R 版本… |
| Help on R versions | R 版本帮助 |
| Install and Switch to R 4.6.1 | 安装并切换到 R 4.6.1 |
| Installation of R 4.6.1 failed. | R 4.6.1 安装失败。 |
| Installation of R 4.6.1 failed: … | R 4.6.1 安装失败：… |
| Install in: | 安装位置： |
| Installing R 4.6.1; progress is shown in the Background Jobs pane. | 正在安装 R 4.6.1，可在“后台任务”窗格中查看进度。 |
| Install R 4.6.1 | 安装 R 4.6.1 |
| Keep Chosen R | 保留所选版本 |
| No R executable was found at … | 在 … 未找到 R 可执行文件。 |
| … could not be run: … | 无法运行 …：… |
| … does not exist | … 不存在 |
| … has no shared R library (…), which RStudio needs to run R | … 缺少 R 共享库（…），RStudio 需要此库才能运行 R |
| … is set up to run the default version of R rather than itself | 根据当前配置，运行 … 时会启动默认 R 版本 |
| Previous Version of R | 上次使用的 R 版本 |
| R (R.exe) | R（R.exe） |
| R 4.6.1 (x64) | R 4.6.1（x64） |
| R … is not supported by this version of RStudio. | 此版本的 RStudio 不支持 R …。 |
| R 4.6.1 was installed. | 已安装 R 4.6.1。 |
| R … was installed so that it runs this Mac's default version of R whenever it isn't the default itself. RStudio can update the installation so that R … runs as itself (as rig's 'make-orthogonal' command does). This changes the installation for all users of this Mac, and macOS may ask for an administrator password. Update R … and switch to it? | 根据当前安装配置，如果 R … 不是这台 Mac 的默认 R 版本，启动它时实际运行的是默认版本。 RStudio 可以更新此配置，让 R … 独立运行，效果与 rig 的“make-orthogonal”命令相同。这会影响这台 Mac 上的所有用户，macOS 可能会要求输入管理员密码。 是否更新 R … 的安装配置并切换到该版本？ |
| R 4.6.1 will be installed in its own subfolder at this location, for your user account. After installation, RStudio will restart with this version of R. | R 4.6.1 将安装在此位置下的独立子文件夹中，仅供当前用户使用。安装完成后，RStudio 将使用此版本的 R 重新启动。 |
| R at … has not been checked for this restart. | 尚未为本次重启检查 … 处的 R。 |
| … RStudio is now using … Keep the chosen version of R to try it again the next time RStudio starts, or use the default version of R from now on. | … RStudio 当前使用 …。您可以保留所选版本，在下次启动 RStudio 时重试，也可以从现在起使用默认 R 版本。 |
| Restart R Session | 重启 R 会话 |
| Restart the R session with another installed version of R | 使用已安装的其他 R 版本重启 R 会话 |
| Restart with Default R | 使用默认 R 版本重启 |
| Restart with Previous R | 使用之前的 R 版本重启 |
| R failed to start after RStudio switched to another version of R. You can go back to the version of R used before: | RStudio 切换到其他 R 版本后，R 启动失败。您可以切换回之前使用的 R 版本： |
| R failed to start with the version of R chosen in RStudio. You can restart with the default version of R, which RStudio then uses from now on. | 在 RStudio 中选择的 R 版本未能启动。您可以使用默认 R 版本重启，今后 RStudio 将一直使用默认版本。 |
| RStudio found no other version of R to restart with: the default version of R is the one that failed to start, or none could be found. | RStudio 找不到可用于重启的其他 R 版本。默认 R 版本就是启动失败的版本，或未找到默认版本。 |
| RStudio is already quitting or switching projects | RStudio 正在退出或切换项目 |
| RStudio wants to update R 4.6.1 so it can run alongside other versions of R. | RStudio 需要更新 R 4.6.1 的安装配置，以便它与其他 R 版本并存。 |
| RStudio will use R 4.6.1 from now on. Restart the R session now to use it? | RStudio 今后将使用 R 4.6.1。 是否立即重启 R 会话以使用该版本？ |
| R version | R 版本 |
| Starting installation… | 正在准备安装… |
| Switch | 切换 |
| Switching to R 4.6.1… | 正在切换到 R 4.6.1… |
| Switch R Version | 切换 R 版本 |
| Switch R Version… | 切换 R 版本… |
| Switch to R 4.6.1 | 切换到 R 4.6.1 |
| the update of R was cancelled | 已取消更新 R |
| The version of R chosen in RStudio could not be used, so RStudio started with the default version of R instead. | 无法使用在 RStudio 中选择的 R 版本，RStudio 已改用默认 R 版本启动。 |
| Unable to switch to R 4.6.1: … | 无法切换到 R 4.6.1：… |
| unable to update …: … | 无法更新 …：… |
| Update R Installation | 更新 R 安装配置 |
| Use Default R | 使用默认 R 版本 |
| Use searchable R version selector | 使用可搜索的 R 版本选择器 |
| Version of R for RStudio to use: | RStudio 要使用的 R 版本： |
| Warn when a project requests a different version of R | 项目要求使用其他 R 版本时发出警告 |
| Whether the R version selector groups R installations by version and offers a type-down search, instead of a single flat menu. Applies to RStudio Pro and RStudio Workbench sessions that show the R version selector; ignored elsewhere. | 是否在 R 版本选择器中按版本对已安装的 R 分组，并支持输入时搜索。关闭时使用单层菜单。此设置仅适用于显示 R 版本选择器的 RStudio Pro 和 RStudio Workbench 会话。 |
| Whether to warn, and offer to switch, when the version of R recorded in a project's renv lockfile or project file differs from the version of R in use. | 当项目的 renv 锁文件或项目文件中记录的 R 版本与当前版本不同时，是否发出警告并提供切换选项。 |

</details>

<details>
<summary><strong>启动和更新</strong>　Install and Restart → 安装并重启</summary>

**启动和更新**

| 英文 | 简体中文 |
| --- | --- |
| "…" Release (…, …) for … | “…” 正式版（…，…，提交 …） |
| Automatic update notifications were disabled for 2026.12.0. | 已关闭版本 2026.12.0 的自动更新通知。 |
| Build | 构建号： |
| Copy Version | 复制版本信息 |
| Details | 详细信息 |
| Details: | 详细信息： |
| Details for warning 2 | 警告 2 的详细信息 |
| Dismiss warning 2 | 关闭警告 2 |
| Downloading RStudio 2026.12.0… | 正在下载 RStudio 2026.12.0… |
| Exit status: 1 | 退出状态：1 |
| (…) for Windows | (…)，适用于 Windows |
| If you've customized R session creation by creating an R profile (e.g. located at .Rprofile), consider temporarily removing it. | 如果您通过 R 配置文件（例如 .Rprofile）自定义了 R 会话的启动方式，可以尝试暂时移走该文件。 |
| Install and Restart | 安装并重启 |
| Keep Current Application | 保留当前应用 |
| Later | 稍后 |
| Launch error: … | 启动错误：… |
| Other RStudio windows are still open. Close them, then choose Restart Now again to finish installing the update. | 其他 RStudio 窗口仍处于打开状态。请先关闭这些窗口，再次选择“立即重启”以完成更新安装。 |
| Other RStudio windows were still open when RStudio quit. Close them, then choose Help &gt; Check for Updates the next time RStudio starts to try again. | 退出 RStudio 时，其他 RStudio 窗口仍处于打开状态。请关闭这些窗口，下次启动 RStudio 后，选择“帮助”&gt;“检查 RStudio 更新”重试。 |
| PRE-RELEASE BUILD | 预发布版本 |
| Restart Now | 立即重启 |
| Restricted Mode: review project trust | 受限模式：检查项目的信任设置 |
| R failed to start | R 启动失败 |
| R files (.R) currently open in another application, such as Xcode. You can change this later in Tools &gt; Global Options &gt; General &gt; Advanced. | R 文件（.R）目前由其他应用（如 Xcode）打开。您可以稍后在“工具”&gt;“全局选项”&gt;“常规”&gt;“高级”中更改此设置。 |
| R produced no error output. | R 未输出错误信息。 |
| R reported: … | R 返回了以下信息： … |
| RStudio 2026.12.0 has been downloaded. RStudio will close while the update is installed and reopen when it is done. Restart RStudio now to finish installing it? | 已下载 RStudio 2026.12.0。安装更新时，RStudio 会关闭，安装完成后会重新打开。是否立即重启 RStudio 以完成安装？ |
| RStudio could not check whether other RStudio windows are open, so the update was not installed. Close any other RStudio windows, then choose Restart Now again. | RStudio 无法确认是否还有其他窗口打开，因此未安装更新。请关闭其他所有 RStudio 窗口，再次选择“立即重启”。 |
| RStudio could not check whether other RStudio windows were open. Choose Help &gt; Check for Updates the next time RStudio starts to try again. | RStudio 无法确认是否还有其他 RStudio 窗口打开。请在下次启动 RStudio 后，选择“帮助”&gt;“检查 RStudio 更新”重试。 |
| RStudio could not download the update: | RStudio 无法下载更新： |
| RStudio could not read its desktop options file: … (…) The file was moved to: … Desktop options such as the zoom level, window size and fonts have been reset to their defaults. | RStudio 无法读取桌面版选项文件： … （…） 该文件已移至： … 缩放比例、窗口大小和字体等桌面版选项已恢复为默认值。 |
| RStudio desktop options were reset | 已重置 RStudio 桌面版选项 |
| RStudio is already quitting or switching projects. Wait for that to finish, then try again. | RStudio 正在退出或切换项目。请等待操作完成后重试。 |
| RStudio Pro License Status | RStudio Pro 许可证状态 |
| RStudio 2026.12.0 is now available (you're using 2026.09.0) | RStudio 2026.12.0 现已可用（当前版本为 2026.09.0） |
| RStudio 2026.12.0 was not installed. | 未安装 RStudio 2026.12.0。 |
| R was found at … but failed to start. | 已在 … 找到 R，但启动失败。 |
| Terminated by signal: … | 进程因信号 … 终止 |
| The downloaded update is no longer available. Choose Help &gt; Check for Updates the next time RStudio starts to download it again. | 已下载的更新不再可用。请在下次启动 RStudio 后，选择“帮助”&gt;“检查 RStudio 更新”重新下载。 |
| The installer could not be started. Choose Help &gt; Check for Updates the next time RStudio starts to try again, or install the update from its installer. | 无法启动安装程序。请在下次启动 RStudio 后，选择“帮助”&gt;“检查 RStudio 更新”重试，或直接运行安装程序进行更新。 |
| Update Not Downloaded | 未能下载更新 |
| Update Ready to Install | 更新已就绪 |
| Use RStudio | 使用 RStudio |
| Use RStudio to open R files? | 要使用 RStudio 打开 R 文件吗？ |
| Warning 2 | 警告 2 |
| Warning details | 警告详情 |

**菜单和窗格**

| 英文 | 简体中文 |
| --- | --- |
| Focused Element: | 焦点所在的元素： |
| Main menu | 主菜单 |
| Workbench | 工作台 |

**常用按钮和提示**

| 英文 | 简体中文 |
| --- | --- |
| Default | 默认 |
| Information | 信息 |
| Warning | 警告 |

</details>

<details>
<summary><strong>设置、帮助和编程助手</strong>　Use smooth scrolling → 使用平滑滚动</summary>

**全局选项**

| 英文 | 简体中文 |
| --- | --- |
| Custom CA bundle path | 自定义 CA 证书包路径 |
| Default Application for R Files | R 文件的默认打开应用 |
| Files with these extensions still open in another application: .R | 以下扩展名的文件仍由其他应用打开：.R |
| Highlight active document tab | 突出显示当前文档标签页 |
| Insert + instead of a pipe within ggplot2 chains | 在 ggplot2 链中插入 + 而非管道符 |
| RStudio is the default application for R files. | RStudio 已设为 R 文件的默认打开应用。 |
| Show a notice in the Console when background file operations are reduced | 减少后台文件操作时在控制台显示提示 |
| Sidebar location | 侧边栏位置 |
| Smooth scrolling | 平滑滚动 |
| Tab character width: | 制表符宽度： |
| The number of columns a tab character occupies in R and C/C++ files, or 0 to use the tab width. When this differs from the tab width and spaces are not inserted for Tab, indentation in those files is written as tab characters followed by spaces. | 制表符在 R 和 C/C++ 文件中占用的列数。设为 0 时使用 Tab 键的缩进宽度。如果两种宽度不同，且按 Tab 键时不插入空格，这些文件将使用制表符加空格来缩进。 |
| The number of columns a tab character occupies in R and C/C++ files. When 0, a tab character is as wide as one level of indentation. When this differs from the number of spaces for Tab and spaces are not inserted for Tab, indentation in those files is written as tab characters followed by spaces. | 制表符在 R 和 C/C++ 文件中占用的列数。设为 0 时，制表符与一级缩进等宽。如果该值与 Tab 键对应的空格数不同，且按 Tab 键时不插入空格，这些文件将使用制表符加空格来缩进。 |
| The Windows graphics device antialiases text only. Choose the Cairo or AGG backend to antialias lines and shapes. | Windows 图形设备仅对文本进行抗锯齿处理。如需平滑线条和形状的边缘，请选择 Cairo 或 AGG 后端。 |
| Use a bold label and a blue overline to highlight the active document tab. | 使用粗体标签和顶部蓝线突出显示当前文档标签页。 |
| Use RStudio as the default application for R files | 将 RStudio 设为 R 文件的默认打开应用 |
| Use smooth scrolling | 使用平滑滚动 |
| Warn about characters that look like ASCII but are not | 发现形似 ASCII 的非 ASCII 字符时发出警告 |
| Warn if a character looks like ASCII but is not (e.g. Cyrillic 'c') | 发现形似 ASCII 的非 ASCII 字符（如西里尔字母“с”）时发出警告 |
| Whether the Insert Pipe Operator command should insert '+' instead of a pipe when the cursor is within a ggplot2 chain | 光标位于 ggplot2 链中时，“插入管道运算符”命令是否改为插入“+”。 |
| Whether the source editor animates scrolling, e.g. when moving the cursor or jumping to a line, instead of jumping instantly. | 在源代码编辑器中移动光标或跳转到指定行时，是否使用平滑滚动动画。 |
| Whether to print a notice in the Console at startup when RStudio has reduced background file operations for the current project. | 如果 RStudio 已减少当前项目的后台文件操作，是否在启动时在控制台显示提示。 |
| Whether to warn about characters in R code that look like ASCII but are not, such as the Cyrillic letter 'c' or typographic quotes | 是否在 R 代码中发现形似 ASCII 的非 ASCII 字符时发出警告，例如西里尔字母“с”或弯引号。 |
| Width of a tab character | 制表符宽度 |

**设置项说明**

| 英文 | 简体中文 |
| --- | --- |
| Enable the Julia console (experimental) | 启用 Julia 控制台（实验性） |
| Whether the Console can run Julia, through the JuliaConnectoR package. When set, Julia scripts and Julia chunks run in the Console's Julia. | 是否允许控制台通过 JuliaConnectoR 程序包运行 Julia。启用后，Julia 脚本和 Julia 代码块将使用控制台中的同一个 Julia 会话。 |
| Whether to load Vim key mappings from `~/.rstudio-vimrc`, `~/.vimrc`, or `$XDG_CONFIG_HOME/vim/vimrc` when Vim editor keybindings are enabled. | 启用 Vim 键位绑定时，是否从 `~/.rstudio-vimrc`、`~/.vimrc` 或 `$XDG_CONFIG_HOME/vim/vimrc` 加载 Vim 键位映射。 |

**帮助和教程**

| 英文 | 简体中文 |
| --- | --- |
| Filter tutorials | 筛选教程 |
| No tutorials match the filter. | 没有符合筛选条件的教程。 |

**编程助手**

| 英文 | 简体中文 |
| --- | --- |
| Interrupt R | 中断 R |
| It isn't available in the installed Posit Assistant. | 已安装的 Posit Assistant 不支持此功能。 |
| OK | 确定 |
| Posit Assistant is managed by your administrator. Installs and updates are not available. | Posit Assistant 由管理员管理，无法自行安装或更新。 |
| Posit Assistant is waiting for the R console, which is busy running your code. | R 控制台正在运行您的代码，Posit Assistant 正在等待。 |
| Posit Assistant is waiting for the R console, which is running a Shiny app. | R 控制台正在运行 Shiny 应用，Posit Assistant 正在等待。 |
| Posit Assistant needs a model provider to power its responses. You can use Posit AI Pass — a subscription service from Posit that gives you access to open weight and commercial models through a single account. | Posit Assistant 需要模型服务提供方来生成回复。您可以订阅 Posit 提供的 Posit AI Pass，通过一个账户使用开放权重模型和商业模型。 |
| Posit Assistant needs a model provider to power its responses. You can use Posit AI Pass — a subscription service from Posit that gives you access to open weight and commercial models through a single account — or connect directly to specific providers like Anthropic, OpenAI, Google Gemini, and Amazon Bedrock. | Posit Assistant 需要模型服务提供方来生成回复。您可以订阅 Posit 提供的 Posit AI Pass，通过一个账户使用开放权重模型和商业模型，也可以直接连接 Anthropic、OpenAI、Google Gemini 或 Amazon Bedrock 等服务。 |
| Reinstall | 重新安装 |
| Restarting R. Posit Assistant will reconnect when R has restarted. | 正在重启 R。重启完成后，Posit Assistant 将重新连接。 |
| Stop App | 停止应用 |
| The … agent did not respond. Please try again. | … 智能体未响应，请重试。 |
| The … agent is not running. | … 智能体未运行。 |
| The R session is suspended. Posit Assistant will reconnect when the session resumes. | R 会话已挂起。会话恢复后，Posit Assistant 将重新连接。 |
| You have the latest version of Posit Assistant (…). If Posit Assistant isn't working correctly, you can reinstall it. | 已安装最新版本的 Posit Assistant（…）。如果运行异常，可以重新安装。 |

</details>

<details>
<summary><strong>Git 更改记录和工作树</strong>　Show Changes Side by Side → 并排显示更改</summary>

| 英文 | 简体中文 |
| --- | --- |
| 3 changes | 3 处更改 |
| analysis (worktree) | analysis（工作树） |
| analysis (worktree, directory missing) | analysis（工作树，目录缺失） |
| 1 change | 1 处更改 |
| Added 3 lines | 已添加 3 行 |
| Added 1 line | 已添加 1 行 |
| After | 更改后 |
| A local branch named 'analysis' already exists. Would you like to check out that branch in the new worktree? | 名为“analysis”的本地分支已存在。是否在新工作树中检出此分支？ |
| Before | 更改前 |
| Change 2 of 3 | 第 2 处更改，共 3 处 |
| Changed 3 lines | 已修改 3 行 |
| Changed 3 lines; previously: | 已修改 3 行，原内容如下： |
| Changed 1 line | 已修改 1 行 |
| Changed 1 line; previously: | 已修改 1 行，原内容如下： |
| Changed files | 已更改的文件 |
| Check out a branch into a new git worktree | 将分支检出到新的 Git 工作树 |
| Close | 关闭 |
| Commit analysis.R | 提交 analysis.R |
| Create In: | 创建位置： |
| Create in a new worktree | 在新工作树中创建 |
| (directory missing) | （目录缺失） |
| Directory Name: | 目录名称： |
| Files to commit | 待提交的文件 |
| Git change navigation | Git 更改导航 |
| Git changes | Git 更改 |
| Go to change | 跳转到更改 |
| Go to Next Change | 跳转到下一处更改 |
| Go to Previous Change | 跳转到上一处更改 |
| Go to the next line changed since it was last staged or committed | 跳转到自上次暂存或提交以来有更改的下一行 |
| Go to the previous line changed since it was last staged or committed | 跳转到自上次暂存或提交以来有更改的上一行 |
| Index (last staged or committed) | 索引（上次暂存或提交的版本） |
| (locked) | （已锁定） |
| New Worktree | 新建工作树 |
| New Worktree… | 新建工作树… |
| Next Change | 下一处更改 |
| No changes | 没有更改 |
| Open analysis.R at its first change | 打开 analysis.R 并跳转到第一处更改 |
| Open at First Change | 跳转到第一处更改 |
| Open Selected File at First Change | 打开所选文件并跳转到第一处更改 |
| Open the file at its first change | 打开文件并跳转到第一处更改 |
| Open the selected file at its first change | 打开所选文件并跳转到第一处更改 |
| Open Worktree | 打开工作树 |
| Open worktree in a new session | 在新会话中打开工作树 |
| Previous Change | 上一处更改 |
| Remove a git worktree and delete its directory | 移除 Git 工作树并删除其目录 |
| Removed 3 lines | 已删除 3 行 |
| Removed 1 line | 已删除 1 行 |
| Remove even if the worktree has uncommitted changes or is locked (git worktree remove --force --force) | 即使工作树有未提交的更改或已锁定，也强制移除（git worktree remove --force --force） |
| Remove the worktree at 'projects/analysis'? Its directory will be deleted. Make sure it is not open in another RStudio window or session first. | 是否移除“projects/analysis”处的工作树？其目录也将被删除。请先确认其他 RStudio 窗口或会话均未打开该工作树。 |
| Remove Worktree | 移除工作树 |
| Remove Worktree… | 移除工作树… |
| Restore the lines at the cursor to the version last staged or committed | 将光标所在行恢复到上次暂存或提交时的版本 |
| Revert | 还原 |
| Revert Change at Cursor | 还原光标处的更改 |
| Show Change at Cursor | 显示光标处的更改 |
| Show changes in the editor gutter | 在编辑器边栏显示更改 |
| Show Changes Side by Side | 并排显示更改 |
| Show Git changes in editor gutter | 在编辑器边栏显示 Git 更改 |
| Show the version last staged or committed beside the document, with the changes between them highlighted | 并排显示当前文档和上次暂存或提交的版本，并突出显示两者的差异 |
| Show the version last staged or committed of the lines at the cursor | 显示光标所在行上次暂存或提交时的内容 |
| Stage analysis.R | 暂存 analysis.R |
| Staged or committed version, read-only | 已暂存或已提交的版本，只读 |
| The branch 'analysis' is checked out in the worktree at 'projects/analysis', but that directory no longer exists. Remove the worktree (More &gt; Remove Worktree) to make the branch available here. | 分支“analysis”已在“projects/analysis”处的工作树中检出，但该目录已不存在。请通过“更多”&gt;“移除工作树”移除该工作树，然后即可在此处使用该分支。 |
| The main RStudio window could not be reached to open the worktree. | 无法连接到 RStudio 主窗口，无法打开工作树。 |
| There are no changes to the file "analysis.R" to diff. | 文件“analysis.R”没有可供比较的更改。 |
| There are no other worktrees to remove. | 没有其他可移除的工作树。 |
| The worktree at 'projects/analysis' does not contain an RStudio project file. Create one and open the worktree as a project? | “projects/analysis”处的工作树中没有 RStudio 项目文件。是否创建项目文件并将该工作树作为项目打开？ |
| The worktree was created at 'projects/analysis'. Open it as a project now? | 已在“projects/analysis”创建工作树。是否立即将其作为项目打开？ |
| This file has no staged or committed version to compare with. | 此文件没有可供比较的暂存或提交版本。 |
| Whether to mark lines added, changed, or removed since they were last staged or committed in the editor gutter, for files in a Git repository. | 对于 Git 仓库中的文件，是否在编辑器边栏标记自上次暂存或提交以来新增、修改或删除的行。 |
| Working tree (your current edits) | 工作树（当前编辑的内容） |
| Worktree: | 工作树： |
| (worktrees) | （工作树） |

</details>

<details>
<summary><strong>构建和发布</strong>　Run Configure → 运行 configure</summary>

**构建和测试**

| 英文 | 简体中文 |
| --- | --- |
| Build directory: | 构建目录： |
| Configure | 配置 |
| Configure Again | 重新配置 |
| Configure arguments: | configure 参数： |
| Install | 安装 |
| Install options | 安装选项 |
| Install what the project builds (make install) | 安装项目的构建产物（make install） |
| Make | 构建 |
| Make Install | 执行 make install |
| Make Target | 构建指定目标 |
| Make Target… | 构建指定目标… |
| Roxygen block | Roxygen 文档块 |
| roxygen tag | Roxygen 标签 |
| Run Configure | 运行 configure |
| Run Configure… | 运行 configure… |
| Run make for a target of the project's makefile | 对项目 Makefile 中的指定目标运行 make |
| Run the project's configure script | 运行项目的 configure 脚本 |
| Run the project's tests (make test, or make check) | 运行项目测试（make test 或 make check） |
| Target: | 目标： |
| Test | 测试 |
| The directory "build" is already configured. Run configure there again, or build with the existing configuration? | 目录“build”已配置。 要在此目录中重新运行 configure，还是使用现有配置进行构建？ |
| This project has not been configured yet: the build directory "build" has no Makefile. Run the project's configure script now? | 此项目尚未配置，构建目录“build”中没有 Makefile。 是否立即运行项目的 configure 脚本？ |
| Use Existing | 使用现有配置 |

**发布和分享**

| 英文 | 简体中文 |
| --- | --- |
| The directory 'api' cannot be published as an API yet. Publishing needs a plumber.R or entrypoint.R file (for plumber), or a _server.yml file (for plumber2), in that directory. For plumber2, plumber2::create_server_yml() creates one. | 暂时无法将目录“api”发布为 API。使用 plumber 时，该目录中需要有 plumber.R 或 entrypoint.R 文件。使用 plumber2 时，需要有 _server.yml 文件，可通过 plumber2::create_server_yml() 创建。 |

</details>

## 按功能查词

点击分类就能跳到完整表里的对应位置。还在用 8 月版或 9 月版？可以查[旧版用词](translation-lookup.md#8-月和-9-月版的用词)。

| 按用途查找 | 直接跳到 |
| --- | --- |
| 刚打开 RStudio | [启动和更新](translation-lookup.md#启动和更新) · [选择和切换 R 版本](translation-lookup.md#选择和切换-r-版本) · [菜单和窗格](translation-lookup.md#菜单和窗格) · [常用按钮和提示](translation-lookup.md#常用按钮和提示) · [全局选项](translation-lookup.md#全局选项) · [设置项说明](translation-lookup.md#设置项说明) |
| 写代码 | [编辑脚本](translation-lookup.md#编辑脚本) · [查找和替换](translation-lookup.md#查找和替换) · [运行代码和调试](translation-lookup.md#运行代码和调试) · [控制台和历史](translation-lookup.md#控制台和历史) · [终端](translation-lookup.md#终端) · [后台任务](translation-lookup.md#后台任务) · [键盘快捷键](translation-lookup.md#键盘快捷键) · [Vim 快捷键](translation-lookup.md#vim-快捷键) |
| 处理数据 | [环境和导入数据](translation-lookup.md#环境和导入数据) · [数据查看器](translation-lookup.md#数据查看器) · [图形和导出](translation-lookup.md#图形和导出) · [数据库连接](translation-lookup.md#数据库连接) |
| 管理文件和项目 | [文件和文件夹](translation-lookup.md#文件和文件夹) · [项目](translation-lookup.md#项目) · [程序包](translation-lookup.md#程序包) · [项目用的 R 和程序包](translation-lookup.md#项目用的-r-和程序包) · [Git 和 SVN](translation-lookup.md#git-和-svn) · [构建和测试](translation-lookup.md#构建和测试) |
| 写文档 | [文档和代码块](translation-lookup.md#文档和代码块) · [可视化编辑器](translation-lookup.md#可视化编辑器) · [插图和文献引用](translation-lookup.md#插图和文献引用) · [预览和演示](translation-lookup.md#预览和演示) · [发布和分享](translation-lookup.md#发布和分享) |
| 更多工具 | [插件](translation-lookup.md#插件) · [性能分析](translation-lookup.md#性能分析) · [帮助和教程](translation-lookup.md#帮助和教程) · [编程助手](translation-lookup.md#编程助手) |

如果发现漏译或用词不合适，欢迎[告诉我们](https://github.com/SVC1996-code/rstudio-zh-cn/issues)。请写上 RStudio 版本和看到这句话的位置。附截图时记得遮住个人信息。

[返回首页](../README.md) · [安装指南](installation.md) · [更新日志](../CHANGELOG.md)
