[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
. (Join-Path $repo 'src/RStudioZhCn.Common.ps1')
. (Join-Path $repo 'packaging/portable/Install.Core.ps1')
. (Join-Path $repo 'packaging/portable/Install.UI.ps1')
. (Join-Path $repo 'packaging/release/Install.Release.ps1')

$testRoot = Join-Path ([IO.Path]::GetTempPath()) ('rstudio-release-test-' + [guid]::NewGuid().ToString('N'))
$script:assertions = 0
function Assert-ReleaseTest($Condition, [string]$Message) {
    if (-not $Condition) { throw "Release fixture failed: $Message" }
    $script:assertions++
    Write-Host "PASS: $Message"
}
function Assert-ReleaseError([scriptblock]$Action, [string]$Pattern) {
    $reason = ''
    try { & $Action | Out-Null } catch { $reason = $_.Exception.Message }
    Assert-ReleaseTest ($reason -match $Pattern) "Expected $Pattern, received $reason"
}
try {
    $manifest = Read-JsonFile (Join-Path $repo 'translations/2026.12.0+298/version.json')
    $stage = Join-Path $testRoot '桌面 (测试)+'
    $app = Join-Path $testRoot '程序 空格'
    [IO.Directory]::CreateDirectory($stage) | Out-Null
    [IO.Directory]::CreateDirectory($app) | Out-Null
    # Never execute this file. Shortcuts are written only to the temporary folder.
    Copy-Item -LiteralPath (Join-Path $env:windir 'System32/where.exe') -Destination (Join-Path $app 'rstudio.exe')
    $legacy = Join-Path $stage 'RStudio 简体中文版.lnk'
    Write-Utf8File $legacy 'existing shortcut'
    $savedHash = Get-Sha256 $legacy
    $linkPath = New-ReleaseShortcut -DestinationPath $app -Version $manifest.productVersion -Desktop $stage
    # Read through the Windows shell rather than the ANSI-only scripting host.
    # The runner's temp path may be a short alias, so compare the relative
    # path and the resolved executable rather than the raw parent spelling.
    $shell = New-Object -ComObject Shell.Application
    function Assert-TrialLink([string]$Path, [string]$TargetFolder, [string]$Case) {
        $folder = $shell.NameSpace([IO.Path]::GetDirectoryName($Path))
        $target = $folder.ParseName([IO.Path]::GetFileName($Path)).GetLink
        $tail = Join-Path (Split-Path -Leaf $testRoot) (Split-Path -Leaf $TargetFolder)
        $expected = Join-Path $TargetFolder 'rstudio.exe'
        Assert-ReleaseTest ($target.Path.EndsWith((Join-Path $tail 'rstudio.exe')) -and
            $target.WorkingDirectory.EndsWith($tail) -and
            (Get-Sha256 $target.Path) -eq (Get-Sha256 $expected)) $Case
    }
    Assert-TrialLink $linkPath $app 'Shortcut opens the new copy'
    Assert-ReleaseTest ((Split-Path -Leaf $linkPath) -ceq 'RStudio 中文版 2026.12.lnk') 'Versioned desktop name'
    $before = Get-Sha256 $linkPath
    $next = New-ReleaseShortcut -DestinationPath $app -Version $manifest.productVersion -Desktop $stage
    Assert-ReleaseTest ($linkPath -ne $next -and $before -eq (Get-Sha256 $linkPath)) 'Keep any existing December shortcut'
    Assert-ReleaseTest ($savedHash -eq (Get-Sha256 $legacy)) 'Keep September shortcut'
    # These names also exercise Unicode paths on Chinese-language Windows.
    $otherApp = Join-Path $testRoot '程序 हिन्दी'
    $otherDesktop = Join-Path $testRoot '桌面 ภาษาไทย'
    [IO.Directory]::CreateDirectory($otherApp) | Out-Null
    [IO.Directory]::CreateDirectory($otherDesktop) | Out-Null
    Copy-Item -LiteralPath (Join-Path $app 'rstudio.exe') -Destination $otherApp
    $otherLink = New-ReleaseShortcut -DestinationPath $otherApp -Version $manifest.productVersion -Desktop $otherDesktop
    Assert-TrialLink $otherLink $otherApp 'Unicode target and desktop survive a different system code page'
    Assert-ReleaseTest (@(Get-ChildItem -LiteralPath $otherDesktop -Force).Count -eq 1) 'No temporary link left on desktop'
    $zip = Join-Path $testRoot 'wrong.zip'
    Write-Utf8File $zip 'wrong file'
    $out = Join-Path $testRoot 'extracted'
    Assert-ReleaseError { Expand-OfficialArchive -Archive $zip -Directory $out -Manifest $manifest } '校验'
    Assert-ReleaseTest (-not (Test-Path -LiteralPath $out)) 'Mismatch rejected before extraction'
    $manifest.desktopArchiveUrl = 'https://example.invalid/other.zip'
    Assert-ReleaseError { Save-OfficialArchive -Path $zip -Manifest $manifest -State @{} } '下载地址'
    Assert-ReleaseTest (([IO.File]::ReadAllText($zip)) -ceq 'wrong file') 'No network access and no file replacement for an invalid URL'
    & {
        function Get-OfficialCandidates { @($app) }
        Assert-ReleaseTest (-not (Find-ReleaseOriginal -Manifest $manifest)) 'Wrong version never selected'
        function Test-FriendlyOfficial { param($Path, $Manifest, [switch]$Quiet) $Path -eq $app }
        Assert-ReleaseTest ((Find-ReleaseOriginal -Manifest $manifest) -eq $app) 'Detected source needs no keyboard input'
    }
    foreach ($case in @(
        @('Unsupported RStudio version', '版本'),
        @('Original file SHA-256 mismatch: filename', '原版'),
        @('Patch SHA/length mismatch: filename', '解压'),
        @('Destination already exists', '已有|存在'),
        @('Source/patch tree contains a reparse point', '链接'),
        @('Source and destination must not contain each other.', '原版')
    )) {
        Assert-ReleaseTest ((Get-ReleaseErrorMessage $case[0]) -match $case[1]) "Chinese recovery advice for $($case[0])"
    }
    $launcher = [IO.File]::ReadAllText((Join-Path $repo 'packaging/release/Install.cmd'))
    Assert-ReleaseTest ($launcher.Contains('"%~dp0files\Install.Windows.ps1"') -and $launcher.Contains('DisableDelayedExpansion') -and
        $launcher.Contains('-NoProfile') -and $launcher.Contains('-STA') -and $launcher.Contains('WindowsPowerShell\v1.0\powershell.exe')) 'Double-click launcher uses a quoted local script with Windows PowerShell support'
    foreach ($f in Get-ChildItem -LiteralPath (Join-Path $repo 'packaging/release') -File -Filter '*.ps1') {
        $tokens = $null; $errors = $null
        [Management.Automation.Language.Parser]::ParseFile($f.FullName, [ref]$tokens, [ref]$errors) | Out-Null
        Assert-ReleaseTest ($errors.Count -eq 0) "Release syntax on PS $($PSVersionTable.PSVersion): $($f.Name)"
    }
    & {
        # Exercise the actual layout without opening a desktop window or starting an installation.
        $mock = Join-Path $testRoot 'layout'
        [IO.Directory]::CreateDirectory((Join-Path $mock 'patch')) | Out-Null
        Copy-Item -LiteralPath (Join-Path $repo 'src/RStudioZhCn.Common.ps1') -Destination $mock
        foreach ($name in @('Install.Core.ps1','Install.UI.ps1')) { Copy-Item -LiteralPath (Join-Path $repo "packaging/portable/$name") -Destination $mock }
        foreach ($item in Get-ChildItem -LiteralPath (Join-Path $repo 'packaging/release') -File -Filter '*.ps1') { Copy-Item -LiteralPath $item.FullName -Destination $mock }
        Copy-Item -LiteralPath (Join-Path $repo 'translations/2026.12.0+298/version.json') -Destination $mock
        Write-Utf8File (Join-Path $mock 'patch/patch-manifest.json') '[]'
        Write-Utf8File (Join-Path $mock 'patch/build-report.json') '{}'
        $hashes = [ordered]@{}
        foreach ($name in @('version.json','patch/patch-manifest.json','patch/build-report.json')) { $hashes[$name] = Get-Sha256 (Join-Path $mock $name) }
        Write-JsonFile (Join-Path $mock 'package-integrity.json') $hashes
        . (Join-Path $mock 'Install.Windows.ps1')
        try {
            foreach ($action in @($primary,$cancel,$browseOriginal,$browseTarget,$shortcut)) {
                $occluders = @($form.Controls | Where-Object {
                    $form.Controls.GetChildIndex($_) -lt $form.Controls.GetChildIndex($action) -and $_.Bounds.IntersectsWith($action.Bounds)
                })
                Assert-ReleaseTest ($occluders.Count -eq 0 -and $form.ClientRectangle.Contains($action.Bounds)) "Unobstructed control: $($action.Text)"
            }
            $ui.Target = Join-Path $testRoot 'new location'
            $ui.Mode = 'Download'
            Show-ReleaseChoice
            Assert-ReleaseTest ($primary.Text -ceq '下载并安装' -and $primary.Enabled -and -not $ui.Shell) 'Download requires a separate decision'
            $ui.Source = $app
            $ui.Mode = 'Folder'
            Show-ReleaseChoice
            Assert-ReleaseTest ($primary.Text -ceq '安装中文版' -and $primary.Enabled -and $shortcut.Checked) 'Local installation defaults'
            $ui.Target = $app
            Show-ReleaseChoice
            Assert-ReleaseTest (-not $primary.Enabled) 'Existing folder blocks installation'
        } finally {
            $timer.Dispose()
            $tooltips.Dispose()
            $form.Dispose()
            $heading.Dispose()
        }
    }
    Write-Host "Release installer regression passed: $script:assertions checks; PowerShell $($PSVersionTable.PSVersion)."
} finally {
    $safe = Assert-DescendantPath -Path $testRoot -Parent ([IO.Path]::GetTempPath())
    if ((Split-Path -Leaf $safe) -notmatch '^rstudio-release-test-[0-9a-f]{32}$') { throw 'Invalid fixture path' }
    if (Test-Path -LiteralPath $safe) { Remove-Item -LiteralPath $safe -Force -Recurse }
}
