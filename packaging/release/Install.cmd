@echo off
setlocal DisableDelayedExpansion
set "installer_host=%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe"
if exist "%ProgramFiles%\PowerShell\7\pwsh.exe" set "installer_host=%ProgramFiles%\PowerShell\7\pwsh.exe"
set "PSModulePath="
if not exist "%~dp0files\Install.Windows.ps1" goto incomplete
"%installer_host%" -NoLogo -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0files\Install.Windows.ps1"
if not errorlevel 1 exit /b 0
chcp 65001 >nul
echo 无法启动安装程序。请先完整解压中文补丁，再双击安装。
echo 如果电脑由单位管理，请联系管理员确认是否允许运行此脚本。
pause
exit /b 1
:incomplete
chcp 65001 >nul
echo 请先右键点击下载的 ZIP，选择“全部解压”，再打开解压后的文件夹，双击安装。
pause
exit /b 1
