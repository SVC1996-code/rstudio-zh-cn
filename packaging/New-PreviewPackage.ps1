[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$Version,
    [Parameter(Mandatory)][string]$PatchRoot,
    [Parameter(Mandatory)][string]$OutputDirectory
)

# Local review only. No release tag, network, existing release ZIP or full IDE is needed.
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
. (Join-Path $repo 'src/RStudioZhCn.Common.ps1')
. (Join-Path $PSScriptRoot 'Package.Files.ps1')
$manifest = Get-VersionManifest -Version $Version
$editor = Read-JsonFile (Join-Path (Get-VersionDirectory -Version $Version) 'panmirror-source.json')
$OutputDirectory = [IO.Path]::GetFullPath($OutputDirectory)
if (Test-Path -LiteralPath $OutputDirectory) { throw 'Select a new preview output directory.' }
$name = "RStudio-$Version-zh_CN-preview"
$package = Join-Path $OutputDirectory $name
New-VerifiedPackageFiles -Version $Version -PatchRoot $PatchRoot -Package $package
$bom = [Text.UTF8Encoding]::new($true)
$utf8 = [Text.UTF8Encoding]::new($false)
$source = @"
Local working tree preview for RStudio Desktop $Version. Unpublished.
RStudio upstream $($manifest.upstream.tag) at $($manifest.upstream.commit)
$($manifest.upstream.sourceArchiveUrl)
SHA-256 $($manifest.upstream.sourceArchiveSHA256)
Panmirror upstream at $($editor.commit)
$($editor.archiveUrl)
SHA-256 $($editor.archiveSha256)
The source is the local rstudio-zh-cn working tree, including translations/$Version,
src, tests, packaging/portable and packaging/New-PreviewPackage.ps1. See docs/maintenance.md.
No project release or release URL has been assigned. Keep LICENSE, NOTICE and licenses/.
"@
[IO.File]::WriteAllText((Join-Path $package 'SOURCE'),$source,$utf8)
$readme = @"
RStudio Desktop $Version 简体中文本地预览（Windows，非官方，未发布）

本包只含前端汉化补丁及安装脚本。请保留在本地供审阅，不要对外分发。
已有独立预览副本时，直接用预览启动器打开即可，无需重复安装。

如需另外安装，请先核对同目录 SHA256SUMS.txt，完整解压后双击 Install-RStudioZhCn.cmd。
选择未经修改的官方 RStudio Desktop $Version 和一个尚不存在的目标目录。
安装器会校验原版与补丁，创建独立副本。请勿选择旧中文版作为原版。
安装器支持 Windows PowerShell 5.1 和 PowerShell 7。CMD 仅为安装进程设置执行策略。
在新副本中打开 Tools → Global Options → General → Advanced。
在底部 Experimental Features 的 User Interface Language 中选择 Simplified Chinese (简体中文)，点击 OK，等待界面重新加载。
直接运行 rstudio.exe 会使用日常 RStudio 配置。隔离试用请用配套的本地预览启动器。
技术名称、命令、用户内容、R 的输出和部分第三方界面会保留原文。
本项目与 Posit 无隶属或官方认可关系。许可与源码信息见 LICENSE、NOTICE、SOURCE。
"@
[IO.File]::WriteAllText((Join-Path $package 'README.txt'), ($readme -replace '\r?\n', "`r`n"), $bom)
$zip = Join-Path $OutputDirectory "$name.zip"
[IO.Compression.ZipFile]::CreateFromDirectory($package, $zip, [IO.Compression.CompressionLevel]::Optimal, $true)
$sha = Get-Sha256 $zip
[IO.File]::WriteAllText((Join-Path $OutputDirectory 'SHA256SUMS.txt'), "$sha  $name.zip`n", $utf8)
[pscustomobject]@{ Zip = $zip; SHA256 = $sha; Package = $package; Bytes = (Get-Item $zip).Length }
