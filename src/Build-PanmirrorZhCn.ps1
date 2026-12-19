[CmdletBinding()]
param(
    [string]$Version = '2026.08.1+195',
    [Parameter(Mandatory = $true)][string]$OutputRoot,
    [Parameter(Mandatory = $true)][string]$BuildRoot,
    [Parameter(Mandatory = $true)][string]$ToolsRoot,
    [Parameter(Mandatory = $true)][string]$OriginalRStudioRoot,
    [string]$ArchivePath
)

. (Join-Path $PSScriptRoot 'RStudioZhCn.Common.ps1')
$OutputRoot = [IO.Path]::GetFullPath($OutputRoot)
$BuildRoot = [IO.Path]::GetFullPath($BuildRoot)
Assert-DescendantPath -Path $OutputRoot -Parent $BuildRoot | Out-Null
if (Test-Path -LiteralPath $OutputRoot) { throw "Panmirror output already exists: $OutputRoot" }
$registryPath = Join-Path (Get-VersionDirectory -Version $Version) 'panmirror-source.json'
$registry = Read-JsonFile -Path $registryPath
$usesNpm = $registry.schemaVersion -eq 2
$sourceTest = Join-Path $PSScriptRoot '../tests/Test-PanmirrorSource.ps1'
$originalBundle = Join-Path $OriginalRStudioRoot 'resources/app/www/js/panmirror/panmirror.js'
$originalMap = "$originalBundle.map"
if ((Get-Sha256 $originalBundle) -ne $registry.originalBundleSha256) { throw 'Original Panmirror bundle mismatch.' }
& $sourceTest -Version $Version
if (-not $ArchivePath) {
    $archiveName = if ($usesNpm) { "quarto-$($registry.commit)-codeload.zip" } else { "quarto-$($registry.commit).zip" }
    $ArchivePath = Join-Path $BuildRoot "panmirror-downloads/$archiveName"
    if (-not (Test-Path -LiteralPath $ArchivePath)) {
        New-Item -ItemType Directory -Path (Split-Path -Parent $ArchivePath) -Force | Out-Null
        Invoke-WebRequest -Uri $registry.archiveUrl -OutFile $ArchivePath
    }
}
if ((Get-Sha256 $ArchivePath) -ne $registry.archiveSha256) { throw 'Panmirror source archive SHA-256 mismatch.' }
New-Item -ItemType Directory -Path $OutputRoot | Out-Null
$sourceContainer = Join-Path $OutputRoot 'source'
Expand-Archive -LiteralPath $ArchivePath -DestinationPath $sourceContainer
$source = Join-Path $sourceContainer $registry.archiveDirectory
if ($usesNpm) {
    & $sourceTest -Version $Version -SourceRoot $source
} else {
    & $sourceTest -Version $Version -SourceRoot $source -OriginalSourceMap $originalMap
}
$lock = Read-JsonFile -Path (Join-Path $ToolsRoot 'rstudio-zh-cn-toolchain.json')
if ($lock.version -ne $Version) { throw 'Panmirror build requires the matching RStudio toolchain.' }
$nodeRoot = [string]($lock.tools | Where-Object name -eq 'node').root
$node = Join-Path $nodeRoot 'node.exe'
$yarn = Join-Path $nodeRoot 'yarn.cmd'
$npm = Join-Path $nodeRoot 'npm.cmd'
$previousOutput = $env:PANMIRROR_OUTDIR
$previousNpmCache = $env:npm_config_cache
$previousNodeOptions = $env:NODE_OPTIONS
$previousPath = $env:PATH; $previousCorepack = $env:COREPACK_HOME; $previousCache = $env:YARN_CACHE_FOLDER
$start = Get-Date
$log = Join-Path $OutputRoot 'build.log'
try {
    $env:PATH = "$nodeRoot;$env:PATH"
    $env:PANMIRROR_OUTDIR = 'dist'
    Push-Location $source
    try {
        if ($usesNpm) {
            $env:npm_config_cache = Join-Path $ToolsRoot 'npm-cache'
            $env:NODE_OPTIONS = "--max-old-space-size=4096 $previousNodeOptions"
            $installCommand = 'npm ci --ignore-scripts --no-audit --no-fund'
            $buildCommand = 'npm run build --workspace panmirror -- --minify oxc --sourcemap true'
            & $npm ci --ignore-scripts --no-audit --no-fund 2>&1 | Tee-Object -FilePath $log | Out-Host
            if ($LASTEXITCODE -ne 0) { throw "Panmirror npm install failed: $LASTEXITCODE" }
            # This tag intentionally ships no map. Build pristine sources first, in a
            # separate directory, then prove identity against the official bundle.
            $env:PANMIRROR_OUTDIR = 'dist-reference'
            & $npm run build --workspace panmirror -- --minify oxc --sourcemap true 2>&1 | Tee-Object -FilePath $log -Append | Out-Host
            if ($LASTEXITCODE -ne 0) { throw "Panmirror reference build failed: $LASTEXITCODE" }
            $referenceBundle = Join-Path $source 'apps/panmirror/dist-reference/panmirror.js'
            & $sourceTest -Version $Version -SourceRoot $source -RebuiltBundle $referenceBundle
            $env:PANMIRROR_OUTDIR = 'dist'
        } else {
            $env:COREPACK_HOME = Join-Path $ToolsRoot 'corepack'
            $env:YARN_CACHE_FOLDER = Join-Path $BuildRoot 'panmirror-yarn-cache'
            $installCommand = 'yarn install --frozen-lockfile --ignore-scripts --non-interactive'
            $buildCommand = 'yarn workspace panmirror build --sourcemap'
            & $yarn install --frozen-lockfile --ignore-scripts --non-interactive 2>&1 | Tee-Object -FilePath $log | Out-Host
            if ($LASTEXITCODE -ne 0) { throw "Panmirror dependency install failed: $LASTEXITCODE" }
            if ((Get-Sha256 (Join-Path $source 'yarn.lock')) -ne $registry.yarnLockSha256) { throw 'Panmirror install changed yarn.lock.' }
        }
        $patched = [Collections.Generic.List[object]]::new()
        foreach ($definition in $registry.patches) {
            $path = Join-Path $source $definition.path
            Assert-DescendantPath -Path $path -Parent $source | Out-Null
            $text = [IO.File]::ReadAllText($path).Replace("`r`n", "`n")
            $find = $definition.find.Replace("`r`n", "`n")
            if ([regex]::Matches($text, [regex]::Escape($find)).Count -ne 1) { throw "Exact Panmirror source patch failed: $($definition.path)" }
            [IO.File]::WriteAllText($path, $text.Replace($find, $definition.replace.Replace("`r`n", "`n")), [Text.UTF8Encoding]::new($false))
        }
        foreach ($relative in @($registry.patches.path | Sort-Object -Unique)) {
            $patched.Add([pscustomobject]@{ Path = $relative; SHA256 = Get-Sha256 (Join-Path $source $relative) })
        }
        & $node (Join-Path $PSScriptRoot '../tests/panmirror-display-contract.cjs') $source 2>&1 | Tee-Object -FilePath $log -Append | Out-Host
        if ($LASTEXITCODE -ne 0) { throw 'Panmirror display/internal-value contract failed.' }
        if ($usesNpm) {
            & $npm run build --workspace panmirror -- --minify oxc --sourcemap true 2>&1 | Tee-Object -FilePath $log -Append | Out-Host
        } else {
            & $yarn workspace panmirror build --sourcemap 2>&1 | Tee-Object -FilePath $log -Append | Out-Host
        }
        if ($LASTEXITCODE -ne 0) { throw "Panmirror build failed: $LASTEXITCODE" }
    } finally { Pop-Location }
} finally {
    $env:PANMIRROR_OUTDIR = $previousOutput
    $env:npm_config_cache = $previousNpmCache
    $env:NODE_OPTIONS = $previousNodeOptions
    $env:PATH = $previousPath; $env:COREPACK_HOME = $previousCorepack; $env:YARN_CACHE_FOLDER = $previousCache
}
$bundle = Join-Path $source 'apps/panmirror/dist/panmirror.js'
$map = "$bundle.map"
foreach ($path in @($bundle,$map)) { if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Panmirror output missing: $path" } }
& $node --check $bundle
if ($LASTEXITCODE -ne 0) { throw 'Panmirror JavaScript syntax check failed.' }
$null = Read-JsonFile -Path $map
$report = [ordered]@{
    status = 'BUILD_PASS_RUNTIME_REVIEW_REQUIRED'
    commit = $registry.commit
    archiveSHA256 = $registry.archiveSha256
    registrySHA256 = Get-Sha256 $registryPath
    sourceEvidence = $registry.sourceEvidence
    sourcePatches = $patched
    command = "$installCommand; $buildCommand"
    elapsedSeconds = [math]::Round(((Get-Date) - $start).TotalSeconds, 2)
    nodeVersion = (& $node --version)
    bundleSHA256 = Get-Sha256 $bundle
    sourceMapSHA256 = Get-Sha256 $map
}
if ($usesNpm) {
    $report.packageLockSHA256 = Get-Sha256 (Join-Path $source 'package-lock.json')
    $report.unmodifiedBundleSHA256 = Get-Sha256 $referenceBundle
    if ($report.packageLockSHA256 -ne $registry.packageLockSha256 -or
        $report.unmodifiedBundleSHA256 -ne $registry.originalBundleSha256 -or
        $report.bundleSHA256 -eq $report.unmodifiedBundleSHA256) {
        throw 'Panmirror lockfile, original bundle or localized output verification failed.'
    }
} else {
    $report.yarnLockSHA256 = $registry.yarnLockSha256
}
Write-JsonFile -Path (Join-Path $OutputRoot 'panmirror-build-report.json') -Value $report -Depth 10
[pscustomobject]@{ Bundle = $bundle; SourceMap = $map; Report = $report }
