# The release wizard and the console installer share all original and patch checks.
function Find-ReleaseOriginal {
    param($Manifest)
    foreach ($candidate in (Get-OfficialCandidates)) {
        if (Test-FriendlyOfficial -Path $candidate -Manifest $Manifest -Quiet) { return $candidate }
    }
}

function New-ReleaseShortcut {
    param(
        [Parameter(Mandatory)][string]$DestinationPath,
        [Parameter(Mandatory)][string]$Version,
        [string]$Desktop = [Environment]::GetFolderPath('DesktopDirectory')
    )
    if (-not $Desktop -or -not [IO.Directory]::Exists($Desktop)) { throw '没有找到桌面文件夹。' }
    if ($Version -notmatch '^(\d{4}\.\d{2})\.\d+\+\d+$') { throw '无法确定快捷方式名称。' }
    $name = 'RStudio 中文版 ' + $Matches[1]
    # WScript.Shell converts link paths to the current Windows code page.
    # Use the shell folder's Unicode interface for both paths. Create the
    # temporary item exclusively before entering the cleanup block.
    $shell = New-Object -ComObject Shell.Application
    $folder = $shell.NameSpace($Desktop)
    $filename = '.rstudio-' + [guid]::NewGuid().ToString('N') + '.lnk'
    $temporary = Join-Path $Desktop $filename
    $executable = Join-Path $DestinationPath 'rstudio.exe'
    [IO.File]::Open($temporary, 'CreateNew', 'Write', 'None').Dispose()
    try {
        $link = $folder.ParseName($filename).GetLink
        $link.Path = $executable
        $link.WorkingDirectory = $DestinationPath
        $link.SetIconLocation($executable, 0)
        $link.Save($temporary)
        for ($i = 1; $i -le 99; $i++) {
            $suffix = if ($i -eq 1) { '' } else { " ($i)" }
            $path = Join-Path $Desktop ($name + $suffix + '.lnk')
            if (-not (Test-Path -LiteralPath $path)) {
                # Never overwrite another shortcut, even if one appeared after the check.
                [IO.File]::Move($temporary, $path)
                return $path
            }
        }
        throw '桌面上有太多同名快捷方式。'
    } finally {
        if ([IO.File]::Exists($temporary)) { [IO.File]::Delete($temporary) }
    }
}

function Save-OfficialArchive {
    param([string]$Path, $Manifest, [hashtable]$State)
    # A download is initiated only by the wizard's explicit download action.
    $url = [string]$Manifest.desktopArchiveUrl
    if ($url -cne 'https://download1.rstudio.org/electron/windows/RStudio-2026.12.0-298.zip') {
        throw '官方版下载地址与此安装包不符，请重新下载中文补丁。'
    }
    Add-Type -AssemblyName System.Net.Http
    $client = New-Object Net.Http.HttpClient
    $client.Timeout = [TimeSpan]::FromMinutes(3)
    $response = $null
    $file = $null
    try {
        $State.Message = '正在连接 Posit，准备下载 RStudio…'
        $request = $client.GetAsync($url, [Net.Http.HttpCompletionOption]::ResponseHeadersRead)
        $response = $request.GetAwaiter().GetResult()
        $response.EnsureSuccessStatusCode() | Out-Null
        if ($response.RequestMessage.RequestUri.Scheme -cne 'https') { throw '下载连接不安全。' }
        $stream = $response.Content.ReadAsStreamAsync().GetAwaiter().GetResult()
        if ($stream.CanTimeout) { $stream.ReadTimeout = 90000 }
        $file = [IO.File]::Open($Path, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
        $buffer = New-Object byte[] (256KB)
        $bytes = 0L
        $length = 532552788L
        while (($n = $stream.Read($buffer, 0, $buffer.Length)) -gt 0) {
            $bytes += $n
            if ($bytes -gt $length) { throw '下载文件大小不符。' }
            $file.Write($buffer, 0, $n)
            $State.Percent = [int][math]::Floor(100 * $bytes / $length)
            $State.Message = '正在下载官方原版  ·  {0:N0} / 508 MB' -f ($bytes / 1MB)
            if ($State.Cancel) { throw '已取消下载。' }
        }
        if ($bytes -ne $length) { throw '下载不完整。' }
    } catch {
        if ($State.Cancel) { throw '已取消下载。' }
        throw '下载未完成。请检查网络后重试，也可以按安装说明下载官方 ZIP，再点“选择原版”。'
    } finally {
        if ($file) { $file.Dispose() }
        if ($response) { $response.Dispose() }
        $client.Dispose()
    }
}

function Expand-OfficialArchive {
    param([string]$Archive, [string]$Directory, $Manifest)
    # Hold a read lock from verification through extraction. Do not extract an arbitrary ZIP.
    $expected = '008413736D077ADF5FAFF24BBD740F6DF132E3F888A28BB9538EF12160AE296F'
    if ([string]$Manifest.desktopArchiveSha256 -cne $expected) { throw '缺少正确的官方 ZIP 校验值。' }
    if (Test-Path -LiteralPath $Directory) { throw '解压位置已存在。' }
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $guard = [IO.File]::OpenRead($Archive)
    try {
        if ((Get-FileHash -Algorithm SHA256 -InputStream $guard).Hash -cne $expected) {
            throw '官方 ZIP 校验失败。请选择从 Posit 下载的 RStudio-2026.12.0-298.zip，或改选原版的 rstudio.exe。'
        }
        [IO.Compression.ZipFile]::ExtractToDirectory($Archive, $Directory)
    } finally { $guard.Dispose() }
}

function Get-ReleaseErrorMessage {
    param([string]$Reason)
    switch -Regex ($Reason) {
        'Unsupported RStudio version|Release package version' { return '版本不匹配。请选择官方 RStudio Desktop 2026.12.0+298，或改用自动下载。' }
        'Original file|already patched|rstudio.exe not found|RStudio directory' { return '原版文件缺失、已修改或已汉化。请选择完整的官方原版，或改用自动下载。' }
        'reparse point' { return '路径中含有文件夹链接。请把补丁解压到本机普通文件夹，再选择本机的原版和安装位置。' }
        'must not contain|must be different' { return '请为中文版选择一个新的位置，放在原版文件夹之外。' }
        'Destination already exists' { return '这个位置已经存在。请选择其他安装位置，已有文件不会被覆盖。' }
        'Package metadata|Patch SHA|patch file|patch entry|compiled patch|JSON file|installed patch|[\\/]patch[\\/]' { return '中文补丁不完整或校验失败。请重新下载补丁，右键选择“全部解压”后再双击安装。' }
        'too long|path length|路径太长|过长' { return '文件路径太长。请把补丁解压到靠近盘符的位置，并选择较短的安装路径。' }
        'denied|拒绝访问|访问被拒绝' { return '无法写入这个位置。请改用默认位置，或选择你能写入的文件夹。' }
        'disk space|磁盘空间' { return '磁盘空间不足。请腾出空间，或改用空间充足的磁盘。' }
        default { return $Reason }
    }
}

function Invoke-ReleaseInstall {
    param(
        [Parameter(Mandatory)][string]$PackageRoot,
        [Parameter(Mandatory)][string]$DestinationPath,
        [Parameter(Mandatory)][ValidateSet('Folder','Archive','Download')][string]$Mode,
        [string]$SourcePath,
        [Parameter(Mandatory)][hashtable]$State
    )
    Assert-PortableIntegrity -PackageRoot $PackageRoot
    $manifest = Read-JsonFile (Join-Path $PackageRoot 'version.json')
    $null = Assert-SafeOperationRoot $DestinationPath
    if (Test-Path -LiteralPath $DestinationPath) { throw 'Destination already exists' }
    $scratch = $null
    try {
        if ($Mode -ne 'Folder') {
            $temp = [IO.Path]::GetFullPath([IO.Path]::GetTempPath())
            $candidate = Join-Path $temp ('rz-' + [guid]::NewGuid().ToString('N'))
            if (Test-Path -LiteralPath $candidate) { throw '临时目录不可用。请重新打开安装程序。' }
            New-Item -Path $candidate -ItemType Directory -ErrorAction Stop | Out-Null
            $scratch = $candidate
            if ($Mode -eq 'Download') {
                $SourcePath = Join-Path $scratch 'official.zip'
                Save-OfficialArchive -Path $SourcePath -Manifest $manifest -State $State
            }
            $State.Percent = -1
            $State.Message = '正在校验并解压官方原版…'
            $original = Join-Path $scratch 'RStudio'
            Expand-OfficialArchive -Archive $SourcePath -Directory $original -Manifest $manifest
            $SourcePath = $original
        }
        if ($State.Cancel) { throw '已取消安装。' }
        $State.Message = '正在核对版本和补丁，准备中文版…'
        $State.CanCancel = $false
        if ($State.Cancel) { throw '已取消安装。' }
        $result = Invoke-PortableInstall -PackageRoot $PackageRoot -Version $manifest.productVersion -SourcePath $SourcePath -DestinationPath $DestinationPath -ProgressState $State
        if (-not $result -or $result.Candidate -ne $DestinationPath) { throw '未能完成安装，请重试。' }
        $State.Installed = $true
    } finally {
        if ($scratch -and [IO.Directory]::Exists($scratch)) {
            try {
                $safe = Assert-DescendantPath -Path $scratch -Parent $temp
                if ((Split-Path -Leaf $safe) -notmatch '^rz-[0-9a-f]{32}$' -or
                    ((Get-Item -LiteralPath $safe -Force).Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw '临时目录异常。' }
                Remove-Item -LiteralPath $safe -Recurse -Force -ErrorAction Stop
            } catch { $State.Warning = "未能清理临时文件夹 $scratch" }
        }
    }
}
