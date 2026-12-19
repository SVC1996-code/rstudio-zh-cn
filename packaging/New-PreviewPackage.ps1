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
$manifest = Get-VersionManifest -Version $Version
$translationRoot = Get-VersionDirectory -Version $Version
$editor = Read-JsonFile (Join-Path $translationRoot 'panmirror-source.json')
$PatchRoot = [IO.Path]::GetFullPath($PatchRoot)
$OutputDirectory = [IO.Path]::GetFullPath($OutputDirectory)
if (Test-Path -LiteralPath $OutputDirectory) { throw 'Select a new preview output directory.' }
if ($Version -cne $manifest.productVersion -or $Version -notmatch '^\d{4}\.\d{2}\.\d+\+\d+$' -or
    $manifest.PSObject.Properties.Name -notcontains 'electronRendererPages') {
    throw 'A pinned preview version with localized startup windows is required.'
}
$report = Read-JsonFile (Join-Path $PatchRoot 'build-report.json')
$entries = @(Read-JsonFile (Join-Path $PatchRoot 'patch-manifest.json'))
if ($report.version -cne $Version -or $report.status -ne 'BUILD_PASS_REVIEW_REQUIRED' -or
    $report.upstreamCommit -cne $manifest.upstream.commit -or $report.unknownEntries -ne 0 -or
    $report.missingEntries -ne 0 -or $report.machineDraftEntries -ne 0 -or
    $report.panmirror.commit -cne $editor.commit -or
    $report.panmirror.registrySHA256 -ne (Get-Sha256 (Join-Path $translationRoot 'panmirror-source.json')) -or
    $report.panmirror.unmodifiedBundleSHA256 -ne $editor.originalBundleSha256 -or
    $entries.Count -ne (1 + [int]$report.patchFiles)) {
    throw 'Build evidence does not match the selected version.'
}
$seen = @{}
foreach ($entry in $entries) {
    $rel = [string]$entry.Path
    if ($rel -cnotmatch '^(build-report\.json|resources/app/[\w./+-]+)$' -or
        $rel -match '(^|/)\.\.?(/|$)|//|\.(exe|dll|node|map)$' -or $seen.ContainsKey($rel)) {
        throw "Unsafe preview file or duplicate: $rel"
    }
    $file = Join-Path $PatchRoot $rel
    Assert-DescendantPath -Path $file -Parent $PatchRoot | Out-Null
    if ((Get-Sha256 $file) -ne $entry.SHA256 -or (Get-Item -LiteralPath $file).Length -ne $entry.Length) {
        throw "Invalid preview file: $rel"
    }
    $seen[$rel] = $entry.SHA256
}
$required = @(
    'build-report.json', 'resources/app/www/rstudio/rstudio.nocache.js',
    'resources/app/resources/schema/user-prefs-schema.json', 'resources/app/resources/grid/DataViewer.js',
    'resources/app/www/js/panmirror/panmirror.js', 'resources/app/.webpack/main/index.js',
    'resources/app/.webpack/main/assets/locales/zh-CN.json', 'resources/app/.webpack/renderer/assets/locales/zh-CN.json'
)
$required += @($manifest.electronRendererPages | ForEach-Object { "resources/app/.webpack/renderer/$_/index.js" })
foreach ($rel in $required) {
    if (-not $seen.ContainsKey($rel)) { throw "Incomplete preview: $rel" }
}
$zh = Get-Sha256 (Join-Path $translationRoot 'upstream/src/node/desktop/src/assets/locales/zh-CN.json')
if ($seen['resources/app/.webpack/main/assets/locales/zh-CN.json'] -ne $zh -or
    $seen['resources/app/.webpack/renderer/assets/locales/zh-CN.json'] -ne $zh -or
    $seen['resources/app/www/js/panmirror/panmirror.js'] -ne $report.panmirror.bundleSHA256) {
    throw 'Mismatched editor or desktop translation.'
}
$name = "RStudio-$Version-zh_CN-preview"
$package = Join-Path $OutputDirectory $name
New-Item -ItemType Directory -Path $package -Force | Out-Null
foreach ($file in @('LICENSE','NOTICE','licenses/README.md','licenses/RStudio-COPYING','licenses/RStudio-NOTICE',"licenses/$Version")) {
    $dest = Join-Path $package $file
    New-Item -ItemType Directory -Path (Split-Path -Parent $dest) -Force | Out-Null
    Copy-Item -LiteralPath (Join-Path $repo $file) -Destination $dest -Recurse
}
Copy-Item -LiteralPath (Join-Path $translationRoot 'version.json') -Destination $package
foreach ($rel in @($seen.Keys) + @('patch-manifest.json')) {
    $dest = Join-Path $package "patch/$rel"
    New-Item -ItemType Directory -Path (Split-Path -Parent $dest) -Force | Out-Null
    Copy-Item -LiteralPath (Join-Path $PatchRoot $rel) -Destination $dest
    if ($seen.ContainsKey($rel) -and (Get-Sha256 $dest) -ne $seen[$rel]) { throw "Content changed: $rel" }
}
$bom = [Text.UTF8Encoding]::new($true)
$utf8 = [Text.UTF8Encoding]::new($false)
foreach ($file in @('portable/Install-RStudioZhCn.cmd','portable/Install-RStudioZhCn.ps1','portable/Install.Core.ps1','portable/Install.UI.ps1','../src/RStudioZhCn.Common.ps1')) {
    $source = Join-Path $PSScriptRoot $file
    $encoding = if ($file.EndsWith('.cmd')) { [Text.Encoding]::ASCII } else { $bom }
    $text = [IO.File]::ReadAllText($source) -replace '\r?\n', "`r`n"
    [IO.File]::WriteAllText((Join-Path $package (Split-Path -Leaf $file)), $text, $encoding)
}
$integrity = [ordered]@{}
foreach ($file in @('version.json','patch/patch-manifest.json','patch/build-report.json')) {
    $integrity[$file] = Get-Sha256 (Join-Path $package $file)
}
Write-JsonFile -Path (Join-Path $package 'package-integrity.json') -Value $integrity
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
