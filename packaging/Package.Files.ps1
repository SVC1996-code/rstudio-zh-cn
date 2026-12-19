# Both packages use the same version, provenance and frontend integrity checks.
function New-VerifiedPackageFiles {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][string]$Version,
        [Parameter(Mandatory)][string]$PatchRoot,
        [Parameter(Mandatory)][string]$Package
    )
    $repo = Split-Path -Parent $PSScriptRoot
    $manifest = Get-VersionManifest -Version $Version
    $translationRoot = Get-VersionDirectory -Version $Version
    $editor = Read-JsonFile (Join-Path $translationRoot 'panmirror-source.json')
    $PatchRoot = [IO.Path]::GetFullPath($PatchRoot)
    $package = [IO.Path]::GetFullPath($package)
    if (Test-Path -LiteralPath $package) { throw 'Select a new package directory.' }
    $manifestHash = Get-Sha256 (Join-Path $PatchRoot 'patch-manifest.json')
    if ($Version -cne $manifest.productVersion -or $Version -notmatch '^\d{4}\.\d{2}\.\d+\+\d+$' -or
        $manifest.PSObject.Properties.Name -notcontains 'electronRendererPages') {
        throw 'A pinned version with localized startup windows is required.'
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
            throw "Unsafe package file or duplicate: $rel"
        }
        $file = Join-Path $PatchRoot $rel
        Assert-DescendantPath -Path $file -Parent $PatchRoot | Out-Null
        if ((Get-Sha256 $file) -ne $entry.SHA256 -or (Get-Item -LiteralPath $file).Length -ne $entry.Length) {
            throw "Invalid package file: $rel"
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
        if (-not $seen.ContainsKey($rel)) { throw "Incomplete package: $rel" }
    }
    $zh = Get-Sha256 (Join-Path $translationRoot 'upstream/src/node/desktop/src/assets/locales/zh-CN.json')
    if ($seen['resources/app/.webpack/main/assets/locales/zh-CN.json'] -ne $zh -or
        $seen['resources/app/.webpack/renderer/assets/locales/zh-CN.json'] -ne $zh -or
        $seen['resources/app/www/js/panmirror/panmirror.js'] -ne $report.panmirror.bundleSHA256) {
        throw 'Mismatched editor or desktop translation.'
    }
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
    if ((Get-Sha256 (Join-Path $package 'patch/patch-manifest.json')) -ne $manifestHash) { throw 'Patch manifest changed during packaging.' }
    $bom = [Text.UTF8Encoding]::new($true)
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
}
