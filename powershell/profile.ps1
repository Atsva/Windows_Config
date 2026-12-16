# ==============================================================================
# PowerShell 7 配置文件 (~/.config/powershell/profile.ps1)
# ==============================================================================

# 1. 统一 UTF-8 编码与 XDG 配置根目录（集中管理 nvim / starship / yazi 等配置）
[Console]::InputEncoding  = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding           = [System.Text.Encoding]::UTF8
$env:XDG_CONFIG_HOME      = "$HOME\.config"

# 2. 核心环境变量
$env:EDITOR = "nvim"
$env:VISUAL = "nvim"
$env:PAGER  = "less"
$env:LESS   = "-R -F -X"

# fzf 默认调用 fd 检索（跳过 .git，小屏采用紧凑半屏布局）
$env:FZF_DEFAULT_COMMAND = "fd --type f --strip-cwd-prefix --hidden --follow --exclude .git"
$env:FZF_DEFAULT_OPTS    = "--height 50% --layout=reverse --border"

# 3. PSReadLine 交互与类 macOS / Emacs 快捷键
if (Get-Module -ListAvailable -Name PSReadLine) {
    Set-PSReadLineOption -PredictionSource History
    Set-PSReadLineOption -PredictionViewStyle InlineView
    Set-PSReadLineOption -BellStyle None
    Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete

    # 适配拇指改键后的高频行编辑快捷键
    Set-PSReadLineKeyHandler -Key Ctrl+a -Function BeginningOfLine
    Set-PSReadLineKeyHandler -Key Ctrl+e -Function EndOfLine
    Set-PSReadLineKeyHandler -Key Ctrl+w -Function BackwardKillWord
    Set-PSReadLineKeyHandler -Key Ctrl+u -Function BackwardDeleteLine
    Set-PSReadLineKeyHandler -Key Ctrl+k -Function ForwardDeleteLine
    Set-PSReadLineKeyHandler -Key Ctrl+d -Function DeleteCharOrExit
}

# 4. 清理与 GNU coreutils / 现代工具冲突的 PowerShell 内置别名
@("ls", "cat", "rm", "cp", "mv", "sort") | ForEach-Object {
    Remove-Alias -Name $_ -Force -ErrorAction SilentlyContinue
}

# 5. 现代 CLI 函数映射（优先级高于 coreutils 垫片）
function ls  { eza --icons=auto --group-directories-first @args }
function ll  { eza -lh --icons=auto --group-directories-first --git @args }
function la  { eza -lah --icons=auto --group-directories-first --git @args }
function lt  { eza --tree --level=2 --icons=auto --group-directories-first @args }
function cat { bat --paging=auto @args }
function md  { glow -p @args }
Set-Alias -Name vim -Value nvim

# 6. 终端会话代理快捷开关（默认端口 7897）
function proxy_on {
    param([int]$Port = 7890)
    $addr = "http://127.0.0.1:$Port"
    $env:HTTP_PROXY  = $addr
    $env:HTTPS_PROXY = $addr
    $env:ALL_PROXY   = "socks5://127.0.0.1:$Port"
    Write-Host "代理已开启 -> $addr" -ForegroundColor Green
}

function proxy_off {
    Remove-Item Env:\HTTP_PROXY, Env:\HTTPS_PROXY, Env:\ALL_PROXY -ErrorAction SilentlyContinue
    Write-Host "代理已关闭" -ForegroundColor Yellow
}

# 7. 初始化 Starship 提示符与 Zoxide 目录跳转（保持在文件末尾）
Invoke-Expression (&starship init powershell)


# zoxide 接管 cd 与 cdi（自动回退到原生 Set-Location）
if (Get-Command zoxide -ErrorAction SilentlyContinue) {
    Remove-Item Alias:cd -Force -ErrorAction SilentlyContinue
    Remove-Item Function:cd -Force -ErrorAction SilentlyContinue
    Invoke-Expression (& { (zoxide init powershell --cmd cd | Out-String) })
}

# Yazi 联动函数：按 q 退出时同步切换外层终端路径（按 Q 退出则保持原路径）
function y {
    $tmp = [System.IO.Path]::GetTempFileName()
    yazi $args --cwd-file="$tmp"
    $cwd = Get-Content -Path $tmp -Encoding UTF8
    if (-not [String]::IsNullOrEmpty($cwd) -and $cwd -ne $PWD.Path) {
        Set-Location -LiteralPath (Resolve-Path -LiteralPath $cwd).Path
    }
    Remove-Item -Path $tmp
}