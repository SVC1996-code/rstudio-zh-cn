param(
    [hashtable]$State,
    [ValidateSet('Detect','Install')][string]$Action,
    [string]$Mode,
    [string]$SourcePath,
    [string]$DestinationPath,
    [bool]$Shortcut
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'RStudioZhCn.Common.ps1')
. (Join-Path $PSScriptRoot 'Install.Core.ps1')
. (Join-Path $PSScriptRoot 'Install.UI.ps1')
. (Join-Path $PSScriptRoot 'Install.Release.ps1')
try {
    if ($Action -eq 'Detect') {
        $State.Message = '正在查找匹配的 RStudio…'
        Assert-PortableIntegrity -PackageRoot $PSScriptRoot
        $manifest = Read-JsonFile (Join-Path $PSScriptRoot 'version.json')
        $State.Original = Find-ReleaseOriginal -Manifest $manifest
        return
    }
    Invoke-ReleaseInstall -PackageRoot $PSScriptRoot -DestinationPath $DestinationPath -Mode $Mode -SourcePath $SourcePath -State $State
    if ($Shortcut) {
        try {
            $version = (Read-JsonFile (Join-Path $PSScriptRoot 'version.json')).productVersion
            $State.Link = New-ReleaseShortcut -DestinationPath $DestinationPath -Version $version
        } catch { $State.Warning = '桌面快捷方式未创建。可以在安装目录中双击 rstudio.exe 打开中文版。' }
    }
} catch {
    $State.Failure = Get-ReleaseErrorMessage $_.Exception.Message
}
