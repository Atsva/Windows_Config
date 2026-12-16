return {
  -- 1. 背景透明，消除与 Windows Terminal 之间的色块割裂感
  {
    "folke/tokyonight.nvim",
    opts = {
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
  },

  -- 2. 小屏精简底部状态栏：移除最右侧时钟，释放横向路径空间
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.sections.lualine_z = {}
    end,
  },
}
