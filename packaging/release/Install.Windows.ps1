# Windows PowerShell 5.1 and PowerShell 7, launched through the top-level CMD.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[Windows.Forms.Application]::EnableVisualStyles()
try {
    foreach ($required in @('Install.Worker.ps1','Install.Release.ps1','Install.Core.ps1','Install.UI.ps1','RStudioZhCn.Common.ps1','version.json','package-integrity.json','patch/patch-manifest.json','patch/build-report.json')) {
        if (-not (Test-Path -LiteralPath (Join-Path $PSScriptRoot $required) -PathType Leaf)) { throw 'Missing files' }
    }
    . (Join-Path $PSScriptRoot 'RStudioZhCn.Common.ps1')
    . (Join-Path $PSScriptRoot 'Install.Core.ps1')
    Assert-PortableIntegrity -PackageRoot $PSScriptRoot
    $version = (Read-JsonFile (Join-Path $PSScriptRoot 'version.json')).productVersion
    if ($version -cne '2026.12.0+298') { throw 'Unexpected version' }
} catch {
    [void][Windows.Forms.MessageBox]::Show('补丁文件不完整或校验失败。请重新下载中文补丁，右键点击 ZIP，选择“全部解压”后再双击安装。','RStudio 中文版安装','OK','Warning')
    exit 1
}

$leaf = "RStudio-$version-zh_CN"
$ui = @{
    Source = ''; Mode = 'Download'; Success = $false
    Target = Join-Path (Join-Path $env:LOCALAPPDATA 'Programs') $leaf
    Task = ''; Shell = $null; Handle = $null; State = $null
}
$ink = [Drawing.ColorTranslator]::FromHtml('#142F47')
$gray = [Drawing.ColorTranslator]::FromHtml('#485E70')
$blue = [Drawing.ColorTranslator]::FromHtml('#13628B')
$teal = [Drawing.ColorTranslator]::FromHtml('#097263')
$red = [Drawing.ColorTranslator]::FromHtml('#AB361C')
$paper = [Drawing.ColorTranslator]::FromHtml('#F2F6FA')
$form = New-Object Windows.Forms.Form
$form.SuspendLayout()
$form.Text = "RStudio 中文版安装  ·  $version"
$form.StartPosition = 'CenterScreen'
$form.FormBorderStyle = 'FixedDialog'
$form.AutoScaleDimensions = [Drawing.SizeF]::new(96,96)
$form.AutoScaleMode = 'Dpi'
$form.MaximizeBox = $false
$form.ShowIcon = $false
$form.ClientSize = [Drawing.Size]::new(600,428)
$form.BackColor = [Drawing.Color]::White
$form.ForeColor = $ink
$form.Font = [Drawing.Font]::new('Microsoft YaHei UI',10)
$tooltips = New-Object Windows.Forms.ToolTip
$tooltips.AutoPopDelay = 18000

function Add-InstallerControl {
    param([string]$Kind, [string]$Text, [int]$X, [int]$Y, [int]$Width, [int]$Height)
    $control = New-Object "Windows.Forms.$Kind"
    $control.SetBounds($X, $Y, $Width, $Height)
    $control.Text = $Text
    $control.ForeColor = $ink
    if ($Kind -in @('Label','Button','CheckBox','LinkLabel')) { $control.UseMnemonic = $false }
    if ($Kind -in @('Label','LinkLabel')) { $control.TextAlign = 'MiddleLeft' }
    if ($Kind -eq 'Button') {
        $control.FlatStyle = 'Flat'
        $control.BackColor = [Drawing.Color]::White
        $control.FlatAppearance.BorderColor = [Drawing.ColorTranslator]::FromHtml('#BBCAD5')
        $control.Cursor = 'Hand'
    }
    $form.Controls.Add($control)
    return $control
}
function Set-DisplayPath {
    param($Control, [string]$Path)
    $Control.Text = $Path
    $Control.AccessibleName = $Path
    $tooltips.SetToolTip($Control, $Path)
}
$accent = Add-InstallerControl Label '' 0 0 600 5
$accent.BackColor = $blue
$title = Add-InstallerControl Label '安装 RStudio 简体中文版' 24 19 385 38
$title.Font = [Drawing.Font]::new($form.Font.FontFamily,16,[Drawing.FontStyle]::Bold)
$buildLabel = Add-InstallerControl Label "$version  ·  Windows" 390 23 184 32
$buildLabel.TextAlign = 'MiddleRight'
$buildLabel.ForeColor = $blue
$buildLabel.Font = [Drawing.Font]::new($form.Font.FontFamily,9)
$caption = Add-InstallerControl Label '请先保存工作并退出 RStudio。中文版会单独安装，原版和旧版都会保留。' 26 60 552 29
$caption.ForeColor = $gray
$rule = Add-InstallerControl Label '' 26 101 548 1
$rule.BackColor = [Drawing.ColorTranslator]::FromHtml('#DDE6EC')
$heading = [Drawing.Font]::new($form.Font,[Drawing.FontStyle]::Bold)
$sourceLabel = Add-InstallerControl Label 'RStudio 原版' 26 115 296 26
$sourceLabel.Font = $heading
$useDownload = Add-InstallerControl LinkLabel '改用官方下载' 340 115 112 26
$useDownload.TextAlign = 'MiddleRight'
$useDownload.LinkColor = $blue
$useDownload.LinkBehavior = 'HoverUnderline'
$sourceText = Add-InstallerControl Label '' 26 142 426 42
$sourceText.TextAlign = 'TopLeft'
$sourceText.AutoEllipsis = $true
$sourceText.ForeColor = $gray
$browseOriginal = Add-InstallerControl Button '选择原版…' 466 127 108 35
$destLabel = Add-InstallerControl Label '中文版安装位置' 26 185 424 25
$destLabel.Font = $heading
$destText = Add-InstallerControl Label '' 26 211 426 42
$destText.TextAlign = 'TopLeft'
$destText.AutoEllipsis = $true
$destText.ForeColor = $gray
$browseTarget = Add-InstallerControl Button '更改位置…' 466 197 108 35
$shortcut = Add-InstallerControl CheckBox '在桌面创建“RStudio 中文版 2026.12”快捷方式' 29 255 540 30
$shortcut.Checked = $true
$status = Add-InstallerControl Label '' 26 289 548 49
$status.ForeColor = $gray
$progress = Add-InstallerControl ProgressBar '' 29 339 542 6
$progress.MarqueeAnimationSpeed = 26
$progress.Visible = $false
$footer = Add-InstallerControl Label '' 0 355 600 73
$footer.BackColor = $paper
$footerCaption = Add-InstallerControl Label '社区汉化补丁  ·  请先安装 R' 26 372 290 37
$footerCaption.ForeColor = $gray
$footerCaption.BackColor = $paper
$cancel = Add-InstallerControl Button '取消' 334 372 94 38
$primary = Add-InstallerControl Button '安装中文版' 440 372 134 38
$primary.Font = $heading
$primary.BackColor = $blue
$primary.FlatAppearance.BorderSize = 0
$primary.ForeColor = [Drawing.Color]::White
$footer.SendToBack()
$form.AcceptButton = $primary
$form.CancelButton = $cancel
$primary.TabIndex = 0
$browseOriginal.TabIndex = 1
$browseTarget.TabIndex = 2
$shortcut.TabIndex = 3
$useDownload.TabIndex = 4
$cancel.TabIndex = 5
$form.ResumeLayout($true)

function Show-ReleaseChoice {
    $online = $ui.Mode -eq 'Download'
    $useDownload.Visible = -not $online
    $sourceLabel.Text = if ($online) { '从 Posit 下载官方原版' } elseif ($ui.Mode -eq 'Archive') { '已选择官方 ZIP' } else { '使用本机的 RStudio' }
    if ($online) {
        Set-DisplayPath $sourceText '约 508 MB，校验后使用，安装完成会清理临时文件。'
        $primary.Text = '下载并安装'
    } else {
        Set-DisplayPath $sourceText $ui.Source
        $primary.Text = '安装中文版'
    }
    Set-DisplayPath $destText $ui.Target
    $status.ForeColor = $gray
    $tooltips.SetToolTip($status,'')
    $status.Text = if ($online) { '已有对应版本？点“选择原版”，选中 rstudio.exe 或官方 ZIP 即可跳过下载。' } else { '安装时会检查 RStudio 版本和补丁文件，无需另外下载。' }
    $primary.Enabled = $true
    if (Test-Path -LiteralPath $ui.Target) {
        $status.ForeColor = $red
        $status.Text = '这个安装位置已存在。请点“更改位置”选择另一个文件夹，已有文件会保留。'
        $primary.Enabled = $false
    }
}

$timer = New-Object Windows.Forms.Timer
$timer.Interval = 150
function Start-ReleaseTask {
    param([string]$Action)
    $ui.Task = $Action
    $ui.State = [hashtable]::Synchronized(@{
        Percent = -1; Message = '正在准备…'; Original = ''; Link = ''; Warning = ''
        Failure = ''; Installed = $false; Cancel = $false; CanCancel = $true
    })
    foreach ($item in @($browseOriginal,$browseTarget,$primary,$shortcut,$useDownload)) { $item.Enabled = $false }
    $status.ForeColor = $blue
    $status.Text = $ui.State.Message
    $progress.Style = 'Marquee'
    $progress.Visible = $true
    $ui.Shell = [PowerShell]::Create()
    $null = $ui.Shell.AddCommand((Join-Path $PSScriptRoot 'Install.Worker.ps1')).AddParameters(@{
        State = $ui.State; Action = $Action; Mode = $ui.Mode; SourcePath = $ui.Source
        DestinationPath = $ui.Target; Shortcut = $shortcut.Checked
    })
    $ui.Handle = $ui.Shell.BeginInvoke()
    $timer.Start()
}

function Complete-ReleaseTask {
    $timer.Stop()
    $task = $ui.Task
    $state = $ui.State
    try {
        $null = $ui.Shell.EndInvoke($ui.Handle)
        if ($ui.Shell.HadErrors -and -not $state.Failure -and -not $state.Installed) {
            $state.Failure = '无法完成检查。请确认文件已全部解压，或按安装说明选择原版。'
        }
    } catch {
        $state.Failure = '安装程序无法继续。请重新解压整个 ZIP，并确认电脑允许运行安装脚本。'
    } finally {
        $ui.Shell.Dispose()
        $ui.Shell = $null
        $ui.Task = ''
    }
    $cancel.Enabled = $true
    $progress.Visible = $false
    if ($state.Cancel -and -not $state.Installed) { $form.Close(); return }
    if ($state.Installed) {
        $ui.Success = $true
        $title.Text = '中文版已安装'
        $title.ForeColor = $teal
        $accent.BackColor = $teal
        $caption.Text = '点“打开中文版”即可开始使用。原来的快捷方式仍会打开原来的版本。'
        foreach ($item in @($browseOriginal,$useDownload,$shortcut)) { $item.Visible = $false }
        $browseTarget.Text = '打开文件夹'
        $browseTarget.Enabled = $true
        $sourceLabel.Text = '以后怎么打开'
        if ($state.Link) {
            Set-DisplayPath $sourceText ('双击桌面上的“' + [IO.Path]::GetFileNameWithoutExtension($state.Link) + '”')
        } else {
            Set-DisplayPath $sourceText '在下面的文件夹中双击 rstudio.exe。'
        }
        $destLabel.Text = '中文版所在文件夹'
        $status.ForeColor = $gray
        $status.Text = '若仍显示英文，请在 Tools → Global Options → General → Advanced 的 User Interface Language 中选择简体中文。'
        if ($state.Warning) { $status.Text = $state.Warning }
        $footerCaption.Text = '安装完成后可以删除补丁压缩包。'
        $primary.Text = '打开中文版'
        $primary.Enabled = $true
        $cancel.Text = '完成'
        $primary.Focus() | Out-Null
        return
    }
    if ($task -eq 'Detect' -and $state.Original) { $ui.Source = $state.Original; $ui.Mode = 'Folder' }
    foreach ($item in @($browseOriginal,$browseTarget,$shortcut,$useDownload)) { $item.Enabled = $true }
    Show-ReleaseChoice
    if ($state.Failure) {
        $status.ForeColor = $red
        $status.Text = $state.Failure
        $tooltips.SetToolTip($status,$state.Failure)
        if ($task -eq 'Detect') { $primary.Enabled = $false }
    }
    if ($primary.Enabled) { $primary.Focus() | Out-Null }
}

$timer.Add_Tick({
    if ($ui.Handle.IsCompleted) { Complete-ReleaseTask; return }
    $state = $ui.State
    $cancel.Enabled = $state.CanCancel -and -not $state.Cancel
    $status.Text = if ($state.Cancel) { '正在取消，请稍候…' } else { $state.Message }
    $value = $state.Percent
    if ($value -ge 0) { $progress.Style = 'Continuous'; $progress.Value = $value }
    else { $progress.Style = 'Marquee' }
})
$browseOriginal.Add_Click({
    $picker = New-Object Windows.Forms.OpenFileDialog
    try {
        $picker.Title = '请选择原版目录中的 rstudio.exe 或从 Posit 下载的官方 ZIP'
        $picker.Filter = 'RStudio 原版 (rstudio.exe 或 ZIP)|rstudio.exe;*.zip|RStudio 程序|rstudio.exe|官方压缩包|*.zip'
        $picker.CheckFileExists = $true
        $picker.RestoreDirectory = $true
        if ($picker.ShowDialog($form) -ne 'OK') { return }
        if ([IO.Path]::GetFileName($picker.FileName) -ieq 'rstudio.exe') {
            $ui.Mode = 'Folder'
            $ui.Source = [IO.Path]::GetDirectoryName($picker.FileName)
        } elseif ([IO.Path]::GetExtension($picker.FileName) -ieq '.zip') {
            $ui.Mode = 'Archive'
            $ui.Source = $picker.FileName
        } else {
            $status.Text = '请选择官方原版的 rstudio.exe，或 RStudio-2026.12.0-298.zip。'
            $status.ForeColor = $red
            return
        }
        Show-ReleaseChoice
    } finally { $picker.Dispose() }
})
$useDownload.Add_LinkClicked({
    $ui.Mode = 'Download'
    $ui.Source = ''
    Show-ReleaseChoice
})
$browseTarget.Add_Click({
    if ($ui.Success) {
        try { Invoke-Item -LiteralPath $ui.Target }
        catch { $status.Text = '请在文件资源管理器中打开上方的中文版文件夹。' }
        return
    }
    $picker = New-Object Windows.Forms.FolderBrowserDialog
    try {
        $picker.Description = "请选择安装位置。将在其中新建 $leaf 文件夹。"
        $picker.ShowNewFolderButton = $true
        if ($picker.ShowDialog($form) -ne 'OK') { return }
        $ui.Target = Join-Path $picker.SelectedPath $leaf
        Show-ReleaseChoice
    } finally { $picker.Dispose() }
})
$primary.Add_Click({
    if ($ui.Success) {
        try {
            Start-Process -FilePath (Join-Path $ui.Target 'rstudio.exe') -WorkingDirectory $ui.Target | Out-Null
            $form.Close()
        } catch {
            $status.ForeColor = $red
            $status.Text = '安装已完成。请在中文版文件夹中双击 rstudio.exe 打开。'
        }
    } elseif (-not $ui.Task) { Start-ReleaseTask 'Install' }
})
$cancel.DialogResult = 'None'
$cancel.Add_Click({ $form.Close() })
$form.Add_FormClosing({
    param($sender, $eventArgs)
    if ($ui.Task) {
        $eventArgs.Cancel = $true
        if ($ui.State.CanCancel) { $ui.State.Cancel = $true }
    }
})
$form.Add_Shown({
    Set-DisplayPath $destText $ui.Target
    $useDownload.Visible = $false
    Start-ReleaseTask 'Detect'
    $form.Activate()
})
# Allow layout tests to construct the form without displaying it.
if ($MyInvocation.InvocationName -eq '.') { return }
try { [void]$form.ShowDialog() }
finally {
    $timer.Dispose()
    $tooltips.Dispose()
    $form.Dispose()
    $heading.Dispose()
    if ($ui.Shell) { $ui.Shell.Dispose() }
}
