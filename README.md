# Windows_Config

适用于 ThinkPad X240（Windows 11 LTSC 2024）的轻量化纯 CLI 与编辑器配置备份。

## 目录结构

- `powershell/profile.ps1` — PowerShell 7 主配置（UTF-8、别名映射、代理开关、Starship & Zoxide 初始化）
- `starship.toml` — 12.5 寸小屏紧凑单行提示符配置（Nerd Font 单色图标）
- `nvim/` — 纯界面版 LazyVim 配置（已禁用 LSP / Mason / 诊断红线，保留 Treesitter 与 `<Space>r` 运行快捷键）
- `scoopfile.json` — 24 个 Scoop 核心 CLI 工具与字体包清单
- `windows/` — 位于 `.config` 目录外的外部配置备份（`$PROFILE` 入口、`.gitconfig`、Windows Terminal 设置）

## 新环境一键还原步骤

```powershell
# 1. 安装 Scoop 并恢复全部 CLI 工具与 Nerd Font
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
irm get.scoop.sh | iex
scoop install git
git clone [https://github.com/Atsva/Windows_Config.git](https://github.com/Atsva/Windows_Config.git) "$HOME\.config"
scoop import "$HOME\.config\scoopfile.json"

# 2. 还原外部引导文件与 Git 全局配置
New-Item -ItemType Directory -Path (Split-Path $PROFILE) -Force | Out-Null
Copy-Item "$HOME\.config\windows\Microsoft.PowerShell_profile.ps1" $PROFILE -Force
Copy-Item "$HOME\.config\windows\.gitconfig" "$HOME\.gitconfig" -Force


# 3. 初始化 Rust GNU 工具链与 Python 解释器
rustup default stable-x86_64-pc-windows-gnu
rustup toolchain uninstall stable-x86_64-pc-windows-msvc
uv python install 3.15

# 4. 还原 Windows Terminal 字体与护眼配色（需先安装并打开过一次 Windows Terminal）
$wtDir = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState"
if (Test-Path $wtDir) {
    Copy-Item "$HOME\.config\windows\wt-settings.json" "$wtDir\settings.json" -Force
}

# 5. 首次启动 Neovim 自动安装插件与 Treesitter 语法高亮（如需加速可先执行 proxy_on）
nvim
```
