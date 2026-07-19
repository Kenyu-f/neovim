-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--
-- ~/.config/nvim/lua/config/options.lua に追記
-- スペースのハイライトグループを完全にリセットする
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    local hl = vim.api.nvim_set_hl
    -- 背景をNONE（透明）にすることで、変な色味を消します
    hl(0, "Whitespace", { fg = "#3b4252", bg = "NONE" })
    hl(0, "NonText", { bg = "NONE" })
  end,
})
