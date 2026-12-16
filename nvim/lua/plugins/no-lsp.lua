return {
  -- 禁用 LSP 核心、Mason 自动安装器与 Linter，保留完整 LazyVim 界面与 Treesitter 高亮
  { "neovim/nvim-lspconfig", enabled = false },
  { "mason-org/mason.nvim", enabled = false },
  { "mason-org/mason-lspconfig.nvim", enabled = false },
  { "mfussenegger/nvim-lint", enabled = false },
}
