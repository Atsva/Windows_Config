local wezterm = require("wezterm")
local config = wezterm.config_builder()
local act = wezterm.action

-- 1. 默认启动 PowerShell 7（跳过版权横幅）
config.default_prog = { "pwsh.exe", "-NoLogo" }

-- 2. 字体与配色（与 LazyVim 保持视觉统一）
config.font = wezterm.font("CaskaydiaMono Nerd Font")
config.font_size = 11.0
config.color_scheme = "Tokyo Night Storm"

-- 3. 无顶栏 + 半透明 + 单标签自动隐藏标签栏（适配 12.5 寸小屏）
config.window_decorations = "RESIZE"
config.hide_tab_bar_if_only_one_tab = true
config.use_fancy_tab_bar = false
config.window_background_opacity = 0.88
config.window_padding = {
  left = 8,
  right = 8,
  top = 8,
  bottom = 8,
}

-- 4. 解决无顶栏窗口拖动：按住 Alt + 鼠标左键按住窗口任意位置即可拖动
config.mouse_bindings = {
  {
    event = { Drag = { streak = 1, button = "Left" } },
    mods = "ALT",
    action = act.StartWindowDrag,
  },
}

-- 5. 避开中文输入法 Ctrl+Shift 拦截的纯 Alt 快捷键
config.keys = {
  { key = "t", mods = "ALT", action = act.SpawnTab("CurrentPaneDomain") },
  { key = "w", mods = "ALT", action = act.CloseCurrentPane({ confirm = false }) },
  { key = "LeftArrow", mods = "ALT", action = act.ActivateTabRelative(-1) },
  { key = "RightArrow", mods = "ALT", action = act.ActivateTabRelative(1) },
  { key = "\\", mods = "ALT", action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
  { key = "-", mods = "ALT", action = act.SplitVertical({ domain = "CurrentPaneDomain" }) },
}

return config
