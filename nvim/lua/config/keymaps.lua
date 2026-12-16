-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- 按 <Space>r 保存并在底部小窗快速运行当前脚本
vim.keymap.set("n", "<leader>r", function()
  vim.cmd("write")
  local ft = vim.bo.filetype
  local file = vim.fn.shellescape(vim.fn.expand("%"))
  local cmds = {
    python = "uv run " .. file,
    rust = "cargo run",
    javascript = "node " .. file,
    typescript = "node " .. file,
    ps1 = "pwsh -NoProfile -File " .. file,
  }
  local cmd = cmds[ft]
  if cmd then
    vim.cmd("botright 10split | terminal " .. cmd)
  else
    vim.notify("未配置该文件类型的快捷运行命令: " .. ft, vim.log.levels.WARN)
  end
end, { desc = "Run current file (运行当前文件)" })
