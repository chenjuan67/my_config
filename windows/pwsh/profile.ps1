$env:POWERSHELL_UPDATECHECK = 'Off'

Set-PSReadLineOption -EditMode Vi
# Set-PSReadLineKeyHandler -Key Tab -Function AcceptSuggestion
# 将 Tab 键在 Vi 插入模式下绑定到接受建议
Set-PSReadLineKeyHandler -ViMode Insert -Key Tab -Function AcceptSuggestion

# 1. 文件图标：按需导入
#    默认不导入 Terminal-Icons，省掉每次启动约 0.4-0.7s；想要图标时在新终端里敲 ti
function ti {
    Import-Module Terminal-Icons
}

# 2. starship 提示符
#    starship init 默认只输出 113 字节的引导脚本，真正的脚本要靠 --print-full-init 再拉一次；
#    这里把完整 init 内容缓存到 %LOCALAPPDATA%\starship\init.powershell.full.ps1，
#    启动时一次 exe 都不用起。starship.exe 更新后会自动重新生成。
$StarshipExe = (Get-Command starship -ErrorAction SilentlyContinue).Source
if (-not $StarshipExe) {
    Write-Host "提示: starship 未安装，跳过提示符初始化" -ForegroundColor DarkYellow
}
else {
    $StarshipInitCache = Join-Path $env:LOCALAPPDATA 'starship\init.powershell.full.ps1'
    try {
        $needRebuild = -not (Test-Path -LiteralPath $StarshipInitCache)
        if (-not $needRebuild) {
            $needRebuild = (Get-Item -LiteralPath $StarshipInitCache).LastWriteTime -lt (Get-Item -LiteralPath $StarshipExe).LastWriteTime
        }
        if ($needRebuild) {
            New-Item -ItemType Directory -Path (Split-Path -Parent $StarshipInitCache) -Force | Out-Null
            & $StarshipExe init powershell --print-full-init | Set-Content -LiteralPath $StarshipInitCache -Encoding UTF8
        }
        . $StarshipInitCache
    } catch {
        Write-Host "提示: starship 初始化失败（$($_.Exception.Message)），改用直接初始化" -ForegroundColor DarkYellow
        Invoke-Expression (& $StarshipExe init powershell)
    }
}

# 3. PSReadLine Vi 模式
Set-PSReadLineOption -ViModeIndicator Script -ViModeChangeHandler {
    param($mode)
    if ($mode -eq 'Command') {
        # 命令模式：稳定方块 (不闪烁)
        [Console]::Write("`e[2 q")
    } else {
        # 插入模式：稳定竖线 (不闪烁)
        [Console]::Write("`e[6 q")
    }
}
# Set-PSReadLineOption -ViModeIndicator Script -ViModeChangeHandler {
#     param($mode)
#     if ($mode -eq 'Command') {
#         Write-Host -NoNewline "`e[2 q"
#     } else {
#         Write-Host -NoNewline "`e[6 q"
#     }
# }

Set-PSReadLineOption -PredictionSource History
# InlineView：↑ 只在当前行补灰字，不在终端里铺一整块历史列表
Set-PSReadLineOption -PredictionViewStyle InlineView
# 显式设上限（默认值随版本而异，历史文件已涨到 1.1 万行 / 1.2 MB）
Set-PSReadLineOption -MaximumHistoryCount 10000

Set-PSReadLineOption -Colors @{
    Command            = "`e[93m"
    Parameter          = "`e[92m"
    Operator           = "`e[96m"
    Variable           = "`e[95m"
    String             = "`e[36m"
    Number             = "`e[97m"
    Type               = "`e[38;5;208m"
    Comment            = "`e[38;5;244m"
    Keyword            = "`e[91m"
    Error              = "`e[91m"
    InlinePrediction   = "`e[38;5;244m"
    Selection          = "`e[48;5;237m"
}

Set-PSReadLineOption -ShowToolTips
Set-PSReadLineOption -HistorySearchCursorMovesToEnd
Set-PSReadLineOption -HistoryNoDuplicates

# 3.5 ls 目录配色
# PS7 默认 Directory 是 ESC[44;1m —— 44 是**背景色**蓝，不设前景色，
# 结果目录名是一整条蓝色色块。改成蓝色前景 + 粗体，贴合 Unix ls 习惯。
$PSStyle.FileInfo.Directory = "`e[34;1m"

# 4. 别名 / 快捷命令
# ls 交给 lsd（带图标和颜色）；原生 Get-ChildItem 仍可用 ls 以外的名字
if (Get-Command lsd -ErrorAction SilentlyContinue) {
    Set-Alias -Name ls -Value lsd -Force -Scope Global
}
Set-Alias -Name ll -Value Get-ChildItem
Set-Alias -Name g -Value git
function vg { gvim "$env:USERPROFILE\_vimrc" }
function ep { gvim "$PROFILE" }
if (Get-Command vim -ErrorAction SilentlyContinue) {
    Set-Alias -Name vi -Value vim
}

# 5. yazi 包装：退出后自动切到 yazi 里所在的目录
#
# 终端复位（下面的 YaziConsole.Restore）说明：
#   Windows Terminal 走 ConPTY，conhost 会**吞掉**客户端写到 stdout 的
#   ESC[?1000h / ?1002h / ?1003h / ?1006h —— 所以往 stdout 打印鼠标关闭序列
#   根本到不了终端，对残留无效。鼠标上报在本地会话里唯一的开关是输入句柄上的
#   Win32 控制台标志 ENABLE_MOUSE_INPUT：清掉这个标志，conhost 才会向终端发
#   ESC[?1003;1006l。残留画面则靠备用屏幕（?1049）退出时恢复。
if (-not ('YaziConsole' -as [type])) {
    Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class YaziConsole {
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern IntPtr GetStdHandle(int nStdHandle);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool GetConsoleMode(IntPtr hConsoleHandle, out uint lpMode);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool SetConsoleMode(IntPtr hConsoleHandle, uint dwMode);

    const int STD_INPUT_HANDLE  = -10;
    const int STD_OUTPUT_HANDLE = -11;
    // 输入
    const uint ENABLE_MOUSE_INPUT = 0x0010;
    const uint ENABLE_WINDOW_INPUT = 0x0008;
    const uint ENABLE_EXTENDED_FLAGS = 0x0080;
    const uint ENABLE_VIRTUAL_TERMINAL_INPUT = 0x0200;
    // 输出
    const uint ENABLE_PROCESSED_OUTPUT = 0x0001;
    const uint ENABLE_VIRTUAL_TERMINAL_PROCESSING = 0x0004;

    /// 关闭鼠标上报并退出备用屏幕。返回 true 表示成功拿到控制台句柄。
    public static bool Restore() {
        bool okIn = false, okOut = false;

        IntPtr hIn = GetStdHandle(STD_INPUT_HANDLE);
        uint modeIn;
        if (hIn != IntPtr.Zero && hIn != new IntPtr(-1) && GetConsoleMode(hIn, out modeIn)) {
            uint newIn = modeIn & ~(ENABLE_MOUSE_INPUT | ENABLE_WINDOW_INPUT | ENABLE_VIRTUAL_TERMINAL_INPUT);
            newIn |= ENABLE_EXTENDED_FLAGS;
            okIn = SetConsoleMode(hIn, newIn);
        }

        IntPtr hOut = GetStdHandle(STD_OUTPUT_HANDLE);
        uint modeOut;
        if (hOut != IntPtr.Zero && hOut != new IntPtr(-1) && GetConsoleMode(hOut, out modeOut)) {
            // 必须开 VT 处理，后面的 ESC 序列才会被解释
            okOut = SetConsoleMode(hOut, modeOut | ENABLE_PROCESSED_OUTPUT | ENABLE_VIRTUAL_TERMINAL_PROCESSING);
            if (okOut) {
                string seq = "\u001b[?1049l" + "\u001b[?25h" + "\u001b[0m";
                Console.Write(seq);
                Console.Out.Flush();
            }
        }
        return okIn || okOut;
    }
}
'@ -ErrorAction Stop
}

function y {
    $tmp = [System.IO.Path]::GetTempFileName()
    try {
        yazi $args --cwd-file="$tmp"
        # yazi 被中断等情况下不会写出 cwd，Get-Content 返回 $null；
        # -join "" 兜底，避免 .Trim() 抛 "cannot call a method on a null-valued expression"
        $cwd = ((Get-Content -Path $tmp -Encoding UTF8 -ErrorAction SilentlyContinue) -join "").Trim()
        if (-not [String]::IsNullOrEmpty($cwd) -and $cwd -ne $PWD.Path -and (Test-Path $cwd)) {
            Set-Location -LiteralPath $cwd
        }
    } finally {
        [void][YaziConsole]::Restore()
        Remove-Item -Path $tmp -ErrorAction SilentlyContinue
    }
}
