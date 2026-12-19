#requires -Version 7.0
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$PatchRoot,
    [Parameter(Mandatory)][string]$OutputDirectory
)

# This file describes the Windows 2026.12.0+298 package. It never publishes a release.
$ErrorActionPreference = 'Stop'
$version = '2026.12.0+298'
$expectedManifest = '763F2413B91B09CB0E02CA898416177C22572070F825F62FC7ECD29628E64985'
$baseCommit = '27c046fbdeb0263d728daf45780008c1890819d7'
$repo = Split-Path -Parent $PSScriptRoot
. (Join-Path $repo 'src/RStudioZhCn.Common.ps1')
. (Join-Path $PSScriptRoot 'Package.Files.ps1')
$translationRoot = Get-VersionDirectory -Version $version
$manifest = Get-VersionManifest -Version $version
$editor = Read-JsonFile (Join-Path $translationRoot 'panmirror-source.json')
$PatchRoot = [IO.Path]::GetFullPath($PatchRoot)
$OutputDirectory = [IO.Path]::GetFullPath($OutputDirectory)
if (Test-Path -LiteralPath $OutputDirectory) { throw 'Use a new release output directory.' }
if ((Get-Sha256 (Join-Path $PatchRoot 'patch-manifest.json')) -cne $expectedManifest -or
    (Get-Sha256 (Join-Path $translationRoot 'version.json')) -cne '061D52D560569A06BE5E86BE6AB9AF430FBB73FD768FBD696C14E4B19FACAB59' -or
    (Get-Sha256 (Join-Path $translationRoot 'source-patches.json')) -cne '81A395F2426C1E50917C035A7297D1F6AB2F09A0B94A56D04ED8D641473F8808') {
    throw 'The frontend, version lock or source rules differ from the selected release.'
}
$report = Read-JsonFile (Join-Path $PatchRoot 'build-report.json')
$schema = Read-JsonFile (Join-Path $PatchRoot 'resources/app/resources/schema/user-prefs-schema.json')
if (-not $report.provenanceReleaseReady -or $report.needsReviewEntries -ne 0 -or
    $report.patchFiles -ne 93 -or $schema.properties.ui_language.default -cne 'zh_CN') {
    throw 'Unresolved translations, unexpected file count or incorrect default language.'
}

$name = "RStudio-$version-zh_CN"
$package = Join-Path $OutputDirectory $name
$files = Join-Path $package 'files'
New-VerifiedPackageFiles -Version $version -PatchRoot $PatchRoot -Package $files
if ((Get-Sha256 (Join-Path $files 'patch/patch-manifest.json')) -cne $expectedManifest) {
    throw 'The release manifest changed during packaging.'
}
$utf8 = [Text.UTF8Encoding]::new($false)
$bom = [Text.UTF8Encoding]::new($true)
$crlf = [string][char]13 + [char]10
function Write-WindowsText {
    param([string]$Path, [string]$Content, [Text.Encoding]$Encoding = $bom)
    [IO.File]::WriteAllText($Path, ($Content -replace '\r?\n', $crlf), $Encoding)
}
$ui = Join-Path $PSScriptRoot 'release'
foreach ($item in @('Install.Windows.ps1','Install.Worker.ps1','Install.Release.ps1')) {
    Write-WindowsText (Join-Path $files $item) ([IO.File]::ReadAllText((Join-Path $ui $item)))
}
Write-WindowsText (Join-Path $package '双击安装.cmd') ([IO.File]::ReadAllText((Join-Path $ui 'Install.cmd'))) $utf8
Write-WindowsText (Join-Path $package '安装说明.txt') ([IO.File]::ReadAllText((Join-Path $ui '安装说明.txt')))
Copy-Item -LiteralPath (Join-Path $translationRoot 'source-patches.json') -Destination $files

# Retain the original upstream notices byte for byte. Use a package-specific
# project notice and index rather than carrying working-tree preview wording.
$notice = @"
RStudio Simplified Chinese for Windows, $version. Unofficial community localization.
This project is not affiliated with, sponsored by, or endorsed by Posit Software, PBC.
RStudio, Posit, and related names and marks belong to their respective owners.

The included frontend files were modified by the rstudio-zh-cn project on
$(([DateTimeOffset]$report.generatedAt).UtcDateTime.ToString('yyyy-MM-dd')). They include desktop, workbench, data viewer, editor and language
preference changes. The localized installation defaults to Simplified Chinese.
An existing explicit language choice takes precedence. No native RStudio
executables, R runtime or complete RStudio distribution are bundled.

Project and derived RStudio localization work: AGPL-3.0-only.
See LICENSE, SOURCE, licenses/RStudio-COPYING and licenses/$version/.
The respective upstream and third-party rights and notices remain in effect.
"@
Write-WindowsText (Join-Path $files 'NOTICE') $notice $utf8
$index = @"
# Upstream licenses

RStudio-COPYING matches COPYING in RStudio v$version.
$version/RStudio-NOTICE contains the notices for that version.
$version/Panmirror/ contains the editor LICENSE and ThirdPartyNotices.txt
from apps/panmirror/dist at $($editor.commit).
RStudio-NOTICE in this directory is retained from v2026.08.1+195.
See ../NOTICE and ../SOURCE for modification and source retrieval information.
"@
Write-WindowsText (Join-Path $files 'licenses/README.md') $index $utf8
$source = @"
RStudio Simplified Chinese for Windows $version
Package: $name.zip
Project base: https://github.com/SVC1996-code/rstudio-zh-cn/tree/$baseCommit
Frontend manifest SHA-256: $expectedManifest

Corresponding source:
1. Obtain that fixed project tree. Replace translations/$version/source-patches.json
   with source-patches.json supplied beside this file. The only frontend change
   from that commit is the default value of ui_language in the localized schema.
   The exact installation scripts are provided as source in this ZIP (the CMD
   at the top level and the PowerShell scripts in this directory).
2. Retrieve the pinned upstream trees below. Toolchain and dependencies are
   recorded in version.json and translations/$version/panmirror-source.json.
3. Follow docs/maintenance.md in the project tree, using the build and sync
   scripts in src/. The patch inventory and actual build evidence are in patch/.
   Status fields in build and installation logs describe their individual steps.

RStudio $($manifest.upstream.tag) at $($manifest.upstream.commit)
$($manifest.upstream.sourceArchiveUrl)
SHA-256 $($manifest.upstream.sourceArchiveSHA256)
Panmirror at $($editor.commit)
$($editor.archiveUrl)
SHA-256 $($editor.archiveSha256)
Preserve LICENSE, NOTICE and licenses/ with this work.
"@
Write-WindowsText (Join-Path $files 'SOURCE') $source $utf8

# No extra wrapper folder: Explorer's Extract All opens directly on the launcher.
# Fix ordering, UTF-8 names and timestamps so two exports of this build agree.
$zip = Join-Path $OutputDirectory "$name.zip"
$time = [DateTimeOffset]::new(2026,12,19,0,0,0,[TimeSpan]::Zero)
$archive = [IO.Compression.ZipFile]::Open($zip, [IO.Compression.ZipArchiveMode]::Create, $utf8)
try {
    [string[]]$paths = @(Get-ChildItem -LiteralPath $package -File -Recurse -Force | ForEach-Object {
        [IO.Path]::GetRelativePath($package, $_.FullName).Replace('\','/')
    })
    [Array]::Sort($paths, [StringComparer]::Ordinal)
    foreach ($path in $paths) {
        if ($path -match '(?i)(^|/)(?:\.git|node_modules|\.env)(?:/|$)|\.(exe|dll|node|map|log|tmp|dmp|pem|key)$') {
            throw "Unexpected file in release: $path"
        }
        $item = $archive.CreateEntry($path, [IO.Compression.CompressionLevel]::Optimal)
        $item.LastWriteTime = $time
        $inputFile = [IO.File]::OpenRead((Join-Path $package $path))
        try {
            $outputFile = $item.Open()
            try { $inputFile.CopyTo($outputFile) } finally { $outputFile.Dispose() }
        } finally { $inputFile.Dispose() }
    }
} finally { $archive.Dispose() }
$sha = Get-Sha256 $zip
[IO.File]::WriteAllText((Join-Path $OutputDirectory 'SHA256SUMS.txt'), ("$sha  $name.zip" + [char]10), $utf8)
[pscustomobject]@{ Zip = $zip; SHA256 = $sha; Package = $package; Files = $paths.Count; Bytes = (Get-Item -LiteralPath $zip).Length }
