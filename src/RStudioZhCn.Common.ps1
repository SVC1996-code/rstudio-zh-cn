Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$script:ProjectRoot = Split-Path -Parent $PSScriptRoot
$script:Utf8NoBom = New-Object System.Text.UTF8Encoding($false)

function Invoke-ExactLocaleSourcePatch {
    param([string]$Text, $Patch, [string]$Context)
    $newline = if ($Text.Contains("`r`n")) { "`r`n" } else { "`n" }
    $find = ([string]$Patch.find) -replace "`r`n|`r|`n", $newline
    $replace = ([string]$Patch.replace) -replace "`r`n|`r|`n", $newline
    if (-not $find) { throw "Empty source patch: $Context" }
    if ([int]$Patch.expectedOccurrences -lt 1) { throw "Invalid source patch count: $Context" }
    $count = [regex]::Matches($Text, [regex]::Escape($find)).Count
    if ($count -ne [int]$Patch.expectedOccurrences) {
        throw "Source patch occurrence mismatch for ${Context}: expected $($Patch.expectedOccurrences), found $count"
    }
    return $Text.Replace($find, $replace)
}

function Assert-SourcePaneIdentity {
    param([string]$ManagerSource, [Collections.IDictionary]$Locale)
    # SourceColumnManager consumes ViewsSourceConstants.source as an internal ID.
    # EditorsTextConstants.source is a separate, translatable Run Script action.
    foreach ($pattern in @(
        'ViewsSourceConstants\s+constants_\s*=\s*GWT\.create\(ViewsSourceConstants\.class\)',
        'COLUMN_PREFIX\s*=\s*constants_\.source\(\)',
        'MAIN_SOURCE_NAME\s*=\s*COLUMN_PREFIX\s*;'
    )) {
        if ($ManagerSource -cnotmatch $pattern) { throw 'Source pane identity binding changed; review the actual internal ID path.' }
    }
    if (-not $Locale.Contains('source') -or [string]$Locale['source'] -cne 'Source') {
        throw 'ViewsSourceConstants.source must retain the exact internal ID Source.'
    }
}

function Read-JsonFile {
    param([Parameter(Mandatory = $true)][string]$Path)
    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
        throw "JSON file not found: $Path"
    }
    Get-Content -LiteralPath $Path -Raw -Encoding UTF8 | ConvertFrom-Json
}

function Write-Utf8File {
    param(
        [Parameter(Mandatory = $true)][string]$Path,
        [Parameter(Mandatory = $true)][AllowEmptyString()][string]$Text
    )
    $parent = Split-Path -Parent $Path
    if ($parent) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
    [IO.File]::WriteAllText($Path, $Text, $script:Utf8NoBom)
}

function Write-JsonFile {
    param(
        [Parameter(Mandatory = $true)][string]$Path,
        [Parameter(Mandatory = $true)]$Value,
        [int]$Depth = 20
    )
    Write-Utf8File -Path $Path -Text (($Value | ConvertTo-Json -Depth $Depth) + [Environment]::NewLine)
}

function Get-Sha256 {
    param([Parameter(Mandatory = $true)][string]$Path)
    (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash.ToUpperInvariant()
}

function Get-GitLsRemoteCommit {
    param([Parameter(Mandatory = $true)][AllowEmptyCollection()][object[]]$Lines)
    $normalizedLines = @($Lines)
    if ($normalizedLines.Count -eq 0) { throw 'git ls-remote returned no output.' }
    $fields = ([string]$normalizedLines[0]) -split "`t", 2
    if ($fields.Count -lt 2 -or [string]$fields[0] -notmatch '^[0-9a-fA-F]{40}$') {
        throw "Unexpected git ls-remote output: $($normalizedLines[0])"
    }
    ([string]$fields[0]).ToLowerInvariant()
}

function Assert-DescendantPath {
    param(
        [Parameter(Mandatory = $true)][string]$Path,
        [Parameter(Mandatory = $true)][string]$Parent,
        [switch]$AllowParent
    )
    $fullPath = [IO.Path]::GetFullPath($Path).TrimEnd('\')
    $fullParent = [IO.Path]::GetFullPath($Parent).TrimEnd('\')
    $prefix = $fullParent + '\'
    if (($AllowParent -and $fullPath.Equals($fullParent, [StringComparison]::OrdinalIgnoreCase)) -or
        $fullPath.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase)) {
        return $fullPath
    }
    throw "Path '$fullPath' is outside the allowed root '$fullParent'."
}

function Assert-SafeOperationRoot {
    param([Parameter(Mandatory = $true)][string]$Path)
    $fullPath = [IO.Path]::GetFullPath($Path).TrimEnd('\')
    $volumeRoot = [IO.Path]::GetPathRoot($fullPath).TrimEnd('\')
    if (-not $fullPath -or $fullPath.Equals($volumeRoot, [StringComparison]::OrdinalIgnoreCase)) {
        throw "Refusing to use a filesystem root as an operation boundary: $Path"
    }
    $fullPath
}

function Get-RStudioZhCnPathConfiguration {
    param(
        [Parameter(Mandatory = $true)][string]$Version,
        [string]$WorkspaceRoot,
        [string]$PathConfig
    )

    $defaultConfig = Join-Path $script:ProjectRoot 'config\paths.psd1'
    $localConfig = Join-Path $script:ProjectRoot 'config\paths.local.psd1'
    if (-not $PathConfig) { $PathConfig = $env:RSTUDIO_ZH_CN_PATH_CONFIG }
    if (-not $PathConfig -and (Test-Path -LiteralPath $localConfig -PathType Leaf)) {
        $PathConfig = $localConfig
    }
    if (-not $PathConfig) { $PathConfig = $defaultConfig }
    $PathConfig = [IO.Path]::GetFullPath($PathConfig)
    if (-not (Test-Path -LiteralPath $PathConfig -PathType Leaf)) {
        throw "Path configuration not found: $PathConfig"
    }

    $config = Import-PowerShellDataFile -LiteralPath $PathConfig
    if (-not $WorkspaceRoot) { $WorkspaceRoot = $env:RSTUDIO_ZH_CN_WORKSPACE }
    if (-not $WorkspaceRoot -and $config.ContainsKey('WorkspaceRoot')) {
        $WorkspaceRoot = [string]$config.WorkspaceRoot
    }
    if (-not $WorkspaceRoot -and $config.ContainsKey('DefaultWorkspaceRoot')) {
        $WorkspaceRoot = [string]$config.DefaultWorkspaceRoot
    }
    if (-not $WorkspaceRoot) {
        throw 'Workspace root is not configured. Use -WorkspaceRoot, RSTUDIO_ZH_CN_WORKSPACE, or a path config.'
    }
    $WorkspaceRoot = Assert-SafeOperationRoot -Path $WorkspaceRoot

    $layout = if ($config.ContainsKey('Layout')) { $config.Layout } else { @{} }
    $roots = if ($config.ContainsKey('Roots')) { $config.Roots } else { @{} }
    function Resolve-ConfiguredRoot {
        param([string]$Name, [string]$DefaultRelative)
        $value = if ($roots.ContainsKey($Name) -and $roots[$Name]) {
            [string]$roots[$Name]
        } elseif ($layout.ContainsKey($Name) -and $layout[$Name]) {
            [string]$layout[$Name]
        } else {
            $DefaultRelative
        }
        $path = if ([IO.Path]::IsPathRooted($value)) { $value } else { Join-Path $WorkspaceRoot $value }
        Assert-SafeOperationRoot -Path $path
    }

    $manifest = Get-VersionManifest -Version $Version
    $directoryVersion = [string]$manifest.directoryVersion
    $rstudioRoot = Resolve-ConfiguredRoot -Name 'RStudio' -DefaultRelative 'RStudio'
    $workRoot = Resolve-ConfiguredRoot -Name 'Work' -DefaultRelative 'work'
    $upstreamRoot = Resolve-ConfiguredRoot -Name 'Upstream' -DefaultRelative 'work\rstudio-upstream'
    $buildRoot = Resolve-ConfiguredRoot -Name 'Build' -DefaultRelative 'work\rstudio-zh-cn-build'
    $downloadsRoot = Resolve-ConfiguredRoot -Name 'Downloads' -DefaultRelative 'work\downloads'
    $toolsRoot = Resolve-ConfiguredRoot -Name 'Tools' -DefaultRelative 'tools'
    $installersRoot = Resolve-ConfiguredRoot -Name 'Installers' -DefaultRelative 'installers\rstudio-zh-cn'
    $backupsRoot = Resolve-ConfiguredRoot -Name 'Backups' -DefaultRelative 'backups\rstudio-zh-cn'
    $legacyRoot = Resolve-ConfiguredRoot -Name 'Legacy' -DefaultRelative 'work\legacy-prototypes'
    $rRoot = Resolve-ConfiguredRoot -Name 'R' -DefaultRelative 'R-4.6.1'
    $rLibraryRoot = Resolve-ConfiguredRoot -Name 'RLibrary' -DefaultRelative 'library\4.6'

    [pscustomobject]@{
        ConfigPath          = $PathConfig
        WorkspaceRoot       = $WorkspaceRoot
        RStudioRoot         = $rstudioRoot
        WorkRoot            = $workRoot
        UpstreamRoot        = $upstreamRoot
        UpstreamSourceRoot  = Join-Path $upstreamRoot ([string]$manifest.upstream.tag)
        BuildRoot           = $buildRoot
        DownloadsRoot       = $downloadsRoot
        ToolDownloadsRoot   = Join-Path $downloadsRoot 'tools'
        ToolsRoot           = $toolsRoot
        InstallersRoot      = $installersRoot
        InstallerVersionRoot = Join-Path $installersRoot $Version
        BackupsRoot         = $backupsRoot
        LegacyRoot          = $legacyRoot
        RRoot               = $rRoot
        RLibraryRoot        = $rLibraryRoot
        OriginalRStudioRoot = Join-Path $rstudioRoot ($directoryVersion + '-original')
        CandidateRStudioRoot = Join-Path $rstudioRoot ($directoryVersion + '-zh-next')
        ActiveRStudioRoot   = Join-Path $rstudioRoot ($directoryVersion + '-zh')
    }
}

function Invoke-Checked {
    param(
        [Parameter(Mandatory = $true)][string]$FilePath,
        [Parameter(Mandatory = $true)][string[]]$ArgumentList,
        [string]$WorkingDirectory,
        [hashtable]$Environment
    )
    $previous = @{}
    if ($Environment) {
        foreach ($name in $Environment.Keys) {
            $previous[$name] = [Environment]::GetEnvironmentVariable($name, 'Process')
            [Environment]::SetEnvironmentVariable($name, [string]$Environment[$name], 'Process')
        }
    }
    if ($WorkingDirectory) { Push-Location -LiteralPath $WorkingDirectory }
    try {
        & $FilePath @ArgumentList
        if ($LASTEXITCODE -ne 0) {
            throw "Command failed with exit code ${LASTEXITCODE}: $FilePath $($ArgumentList -join ' ')"
        }
    } finally {
        if ($WorkingDirectory) { Pop-Location }
        if ($Environment) {
            foreach ($name in $Environment.Keys) {
                [Environment]::SetEnvironmentVariable($name, $previous[$name], 'Process')
            }
        }
    }
}

function Get-VersionDirectory {
    param([Parameter(Mandatory = $true)][string]$Version)
    $path = Join-Path $script:ProjectRoot (Join-Path 'translations' $Version)
    if (-not (Test-Path -LiteralPath $path -PathType Container)) {
        throw "Unsupported RStudio version: $Version"
    }
    $path
}

function Get-VersionManifest {
    param([Parameter(Mandatory = $true)][string]$Version)
    $directory = Get-VersionDirectory -Version $Version
    Read-JsonFile -Path (Join-Path $directory 'version.json')
}

function Get-RStudioProductVersion {
    param([Parameter(Mandatory = $true)][string]$RStudioRoot)
    $exe = Join-Path $RStudioRoot 'rstudio.exe'
    if (-not (Test-Path -LiteralPath $exe -PathType Leaf)) {
        throw "rstudio.exe not found: $exe"
    }
    (Get-Item -LiteralPath $exe).VersionInfo.ProductVersion
}

function Assert-OfficialRStudio {
    param(
        [Parameter(Mandatory = $true)][string]$RStudioRoot,
        [Parameter(Mandatory = $true)]$Manifest
    )
    if (-not (Test-Path -LiteralPath $RStudioRoot -PathType Container)) {
        throw "RStudio directory not found: $RStudioRoot"
    }
    $actualVersion = Get-RStudioProductVersion -RStudioRoot $RStudioRoot
    if ($actualVersion -ne $Manifest.productVersion) {
        throw "Unsupported RStudio version. Expected $($Manifest.productVersion), found $actualVersion."
    }
    $fileMap = if ($Manifest.PSObject.Properties.Name -contains 'originalFiles') {
        $Manifest.originalFiles
    } elseif ($Manifest.PSObject.Properties.Name -contains 'criticalFiles') {
        $Manifest.criticalFiles
    } else {
        throw 'Version manifest has no originalFiles/criticalFiles hash map.'
    }
    foreach ($property in $fileMap.PSObject.Properties) {
        $relative = $property.Name.Replace('/', '\')
        $path = Join-Path $RStudioRoot $relative
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
            throw "Required original file is missing: $relative"
        }
        $actual = Get-Sha256 -Path $path
        $expected = ([string]$property.Value).ToUpperInvariant()
        if ($actual -ne $expected) {
            throw "Original file SHA-256 mismatch: $relative`nExpected: $expected`nActual:   $actual"
        }
    }
    [pscustomobject]@{ ProductVersion = $actualVersion; Root = [IO.Path]::GetFullPath($RStudioRoot) }
}

function Get-PlaceholderTokens {
    param([Parameter(Mandatory = $true)][AllowEmptyString()][string]$Value)
    @([regex]::Matches($Value, '\{\d+(?:,[^}]*)?\}|%\d*\$?[sdif]|\$\{[^}]+\}|\{\{[^}]+\}\}') |
        ForEach-Object Value | Sort-Object)
}

function Assert-PlaceholderParity {
    param(
        [Parameter(Mandatory = $true)][AllowEmptyString()][string]$English,
        [Parameter(Mandatory = $true)][AllowEmptyString()][string]$Chinese,
        [string]$Context = ''
    )
    $left = (Get-PlaceholderTokens -Value $English) -join '|'
    $right = (Get-PlaceholderTokens -Value $Chinese) -join '|'
    if ($left -ne $right) {
        throw "Placeholder mismatch in $Context : [$English] -> [$Chinese]"
    }
}

function Test-GwtMessageFormatQuotes {
    param([Parameter(Mandatory = $true)][AllowEmptyString()][string]$Value)
    $quoted = $false
    for ($i = 0; $i -lt $Value.Length; $i++) {
        if ($Value[$i] -ne "'") { continue }
        if ($i + 1 -lt $Value.Length -and $Value[$i + 1] -eq "'") {
            $i++
            continue
        }
        $quoted = -not $quoted
    }
    -not $quoted
}

function ConvertFrom-JavaPropertyEscape {
    param([Parameter(Mandatory = $true)][AllowEmptyString()][string]$Value)
    $result = New-Object Text.StringBuilder
    for ($i = 0; $i -lt $Value.Length; $i++) {
        $ch = $Value[$i]
        if ($ch -ne '\' -or $i + 1 -ge $Value.Length) {
            [void]$result.Append($ch)
            continue
        }
        $i++
        $escaped = $Value[$i]
        switch ($escaped) {
            't' { [void]$result.Append("`t") }
            'r' { [void]$result.Append("`r") }
            'n' { [void]$result.Append("`n") }
            'f' { [void]$result.Append("`f") }
            'u' {
                if ($i + 4 -ge $Value.Length) { throw "Invalid Java properties Unicode escape: $Value" }
                $hex = $Value.Substring($i + 1, 4)
                [void]$result.Append([char]([Convert]::ToInt32($hex, 16)))
                $i += 4
            }
            default { [void]$result.Append($escaped) }
        }
    }
    $result.ToString()
}

function ConvertFrom-JavaProperties {
    param([Parameter(Mandatory = $true)][string]$Path)
    $physical = [IO.File]::ReadAllLines($Path, [Text.Encoding]::UTF8)
    $logical = New-Object 'Collections.Generic.List[string]'
    $buffer = ''
    foreach ($line in $physical) {
        $current = if ($buffer.Length -gt 0) { $buffer + $line.TrimStart() } else { $line }
        $slashes = 0
        for ($i = $current.Length - 1; $i -ge 0 -and $current[$i] -eq '\'; $i--) { $slashes++ }
        if (($slashes % 2) -eq 1) {
            $buffer = $current.Substring(0, $current.Length - 1)
        } else {
            $logical.Add($current)
            $buffer = ''
        }
    }
    if ($buffer.Length -gt 0) { $logical.Add($buffer) }

    # Java resource keys are case-sensitive. Git and SVN have two distinct
    # ViewVcsConstants methods named noChangesToFileToDiff / noChangesToFileTODiff.
    $map = [Collections.Specialized.OrderedDictionary]::new([StringComparer]::Ordinal)
    foreach ($raw in $logical) {
        $trimmed = $raw.TrimStart()
        if ($trimmed.Length -eq 0 -or $trimmed[0] -in @('#', '!')) { continue }
        $separator = -1
        $escaped = $false
        for ($i = 0; $i -lt $raw.Length; $i++) {
            $ch = $raw[$i]
            if (-not $escaped -and ($ch -eq '=' -or $ch -eq ':' -or [char]::IsWhiteSpace($ch))) {
                $separator = $i
                break
            }
            if ($ch -eq '\' -and -not $escaped) { $escaped = $true } else { $escaped = $false }
        }
        if ($separator -lt 0) {
            $keyRaw = $raw
            $valueRaw = ''
        } else {
            $keyRaw = $raw.Substring(0, $separator)
            $valueStart = $separator
            while ($valueStart -lt $raw.Length -and [char]::IsWhiteSpace($raw[$valueStart])) { $valueStart++ }
            if ($valueStart -lt $raw.Length -and $raw[$valueStart] -in @('=', ':')) { $valueStart++ }
            while ($valueStart -lt $raw.Length -and [char]::IsWhiteSpace($raw[$valueStart])) { $valueStart++ }
            $valueRaw = if ($valueStart -lt $raw.Length) { $raw.Substring($valueStart) } else { '' }
        }
        $key = ConvertFrom-JavaPropertyEscape -Value $keyRaw
        if ($map.Contains($key)) { throw "Duplicate Java properties key in ${Path}: $key" }
        $map[$key] = ConvertFrom-JavaPropertyEscape -Value $valueRaw
    }
    $map
}

function Test-PropertiesPair {
    param(
        [Parameter(Mandatory = $true)][string]$EnglishPath,
        [Parameter(Mandatory = $true)][string]$ChinesePath,
        [switch]$AllowEnglishValues
    )
    $english = ConvertFrom-JavaProperties -Path $EnglishPath
    $chinese = ConvertFrom-JavaProperties -Path $ChinesePath
    $missing = @($english.Keys | Where-Object { -not $chinese.Contains($_) })
    $extra = @($chinese.Keys | Where-Object { -not $english.Contains($_) })
    if ($missing.Count -or $extra.Count) {
        throw "Properties key mismatch: $ChinesePath`nMissing: $($missing -join ', ')`nExtra: $($extra -join ', ')"
    }
    foreach ($key in $english.Keys) {
        Assert-PlaceholderParity -English ([string]$english[$key]) -Chinese ([string]$chinese[$key]) -Context "$ChinesePath::$key"
        if (-not (Test-GwtMessageFormatQuotes -Value ([string]$chinese[$key]))) {
            throw "Unterminated MessageFormat quote: $ChinesePath::$key = $($chinese[$key])"
        }
        if (-not $AllowEnglishValues -and ([string]$english[$key]) -ceq ([string]$chinese[$key]) -and
            ([string]$english[$key]) -match '[A-Za-z]{3}') {
            throw "Untranslated properties value: $ChinesePath::$key = $($english[$key])"
        }
    }
    [pscustomobject]@{ File = $ChinesePath; Keys = $english.Count }
}

function Get-JsonLeafMap {
    param(
        [Parameter(Mandatory = $true)]$Object,
        [string]$Prefix = ''
    )
    $result = @{}
    foreach ($property in $Object.PSObject.Properties) {
        $key = if ($Prefix) { "$Prefix.$($property.Name)" } else { $property.Name }
        if ($null -ne $property.Value -and $property.Value -is [pscustomobject]) {
            $nested = Get-JsonLeafMap -Object $property.Value -Prefix $key
            foreach ($nestedKey in $nested.Keys) { $result[$nestedKey] = $nested[$nestedKey] }
        } else {
            $result[$key] = $property.Value
        }
    }
    $result
}

function Test-JsonLocalePair {
    param(
        [Parameter(Mandatory = $true)][string]$EnglishPath,
        [Parameter(Mandatory = $true)][string]$ChinesePath,
        [switch]$AllowEnglishValues
    )
    $english = Get-JsonLeafMap -Object (Read-JsonFile -Path $EnglishPath)
    $chinese = Get-JsonLeafMap -Object (Read-JsonFile -Path $ChinesePath)
    $missing = @($english.Keys | Where-Object { -not $chinese.ContainsKey($_) })
    $extra = @($chinese.Keys | Where-Object { -not $english.ContainsKey($_) })
    if ($missing.Count -or $extra.Count) {
        throw "JSON locale key mismatch.`nMissing: $($missing -join ', ')`nExtra: $($extra -join ', ')"
    }
    foreach ($key in $english.Keys) {
        if ($english[$key] -isnot [string] -or $chinese[$key] -isnot [string]) { continue }
        Assert-PlaceholderParity -English ([string]$english[$key]) -Chinese ([string]$chinese[$key]) -Context "$ChinesePath::$key"
        if (-not $AllowEnglishValues -and ([string]$english[$key]) -ceq ([string]$chinese[$key]) -and
            ([string]$english[$key]) -match '[A-Za-z]{3}') {
            throw "Untranslated JSON value: $ChinesePath::$key = $($english[$key])"
        }
    }
    [pscustomobject]@{ File = $ChinesePath; Keys = $english.Count }
}

function Get-RelativeFileInventory {
    param([Parameter(Mandatory = $true)][string]$Root)
    $fullRoot = [IO.Path]::GetFullPath($Root).TrimEnd('\')
    @(Get-ChildItem -LiteralPath $fullRoot -Recurse -File -Force | Sort-Object FullName | ForEach-Object {
        [pscustomobject]@{
            Path = $_.FullName.Substring($fullRoot.Length + 1).Replace('\', '/')
            Length = $_.Length
            SHA256 = Get-Sha256 -Path $_.FullName
        }
    })
}

function Read-OriginalFileInventory {
    param([Parameter(Mandatory = $true)][string]$Path)
    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
        throw "Original inventory missing: $Path. Run New-OriginalFileInventory.ps1 on the independent official original BEFORE installation."
    }
    $rows = @(Import-Csv -LiteralPath $Path -Encoding UTF8)
    if (-not $rows.Count -or ($rows[0].PSObject.Properties.Name -join ',') -cne 'Path,Length,SHA256') {
        throw 'Invalid original inventory: expected nonempty Path,Length,SHA256 CSV.'
    }
    $seen = @{}
    foreach ($row in $rows) {
        $length = 0L
        if (-not $row.Path -or $row.Path -match '(^/|\\|:|(^|/)\.{1,2}(/|$)|//)' -or
            $seen.ContainsKey($row.Path) -or
            -not [long]::TryParse($row.Length, [ref]$length) -or $length -lt 0 -or
            $row.SHA256 -cnotmatch '^[A-F0-9]{64}$') {
            throw "Invalid original inventory row: $($row.Path)"
        }
        $seen[$row.Path] = $true
    }
    $rows
}

function Export-OfficialFileInventory {
    param(
        [Parameter(Mandatory = $true)][string]$OriginalPath,
        [Parameter(Mandatory = $true)][string]$OutputPath,
        [Parameter(Mandatory = $true)]$Manifest
    )
    $original = [IO.Path]::GetFullPath($OriginalPath).TrimEnd('\')
    $output = [IO.Path]::GetFullPath($OutputPath)
    if ($output.Equals($original, [StringComparison]::OrdinalIgnoreCase) -or
        $output.StartsWith($original + '\', [StringComparison]::OrdinalIgnoreCase)) {
        throw 'Inventory must be outside the official original.'
    }
    # Reject redirected input/output roots, including linked ancestors.
    foreach ($path in @($original, (Split-Path -Parent $output))) {
        for ($cursor = $path; $cursor; $cursor = Split-Path -Parent $cursor) {
            if ((Test-Path -LiteralPath $cursor) -and
                ((Get-Item -LiteralPath $cursor -Force).Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                throw "Inventory paths must not traverse reparse points: $cursor"
            }
        }
    }
    if (Test-Path -LiteralPath $output) { throw "Inventory already exists; refusing to replace baseline: $output" }
    if (Test-Path -LiteralPath (Join-Path $original 'resources/app/RSTUDIO-ZH-CN-MANIFEST.json')) {
        throw 'Candidate cannot be an official inventory source.'
    }
    Assert-OfficialRStudio -RStudioRoot $original -Manifest $Manifest | Out-Null
    if (@(Get-ChildItem -LiteralPath $original -Recurse -Force | Where-Object {
        $_.Attributes -band [IO.FileAttributes]::ReparsePoint
    }).Count) { throw 'Official inventory source contains reparse points.' }
    $inventory = @(Get-RelativeFileInventory -Root $original)
    if (-not $inventory.Count) { throw 'Official inventory must not be empty.' }
    $byPath = @{}
    foreach ($row in $inventory) { $byPath[$row.Path] = $row }
    [string[]]$names = @($byPath.Keys)
    [Array]::Sort($names, [StringComparer]::Ordinal)
    $ordered = @($names | ForEach-Object { $byPath[$_] })
    $csv = ($ordered | ConvertTo-Csv -NoTypeInformation) -join "`n"
    New-Item -ItemType Directory -Path (Split-Path -Parent $output) -Force | Out-Null
    # CreateNew also refuses a concurrently created baseline. Never rewrite evidence.
    $stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
    try {
        $bytes = [Text.UTF8Encoding]::new($false).GetBytes($csv + "`n")
        $stream.Write($bytes, 0, $bytes.Length)
    } finally { $stream.Dispose() }
    $readBack = @(Read-OriginalFileInventory -Path $output)
    if ($readBack.Count -ne $inventory.Count) { throw 'Original inventory read-back count mismatch.' }
    [pscustomobject]@{ Path=$output; Files=$readBack.Count; SHA256=(Get-Sha256 -Path $output) }
}
