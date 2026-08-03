-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
--
--
local function complete_statement()
  local line = vim.api.nvim_get_current_line()
  local trimmed = line:gsub("%s+$", "")

  if trimmed ~= "" and not trimmed:match("[;{}]$") then
    vim.api.nvim_set_current_line(trimmed .. ";")
  end

  vim.cmd("normal! $")
  vim.cmd("startinsert!")
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<CR>", true, false, true), "n", true)
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "cpp" },
  callback = function(args)
    vim.keymap.set({ "i", "n" }, "<A-CR>", complete_statement, {
      buffer = args.buf,
      desc = "Complete statement with ; (C/C++ only)",
    })
  end,
})
