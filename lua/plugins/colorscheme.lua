local hour = tonumber(os.date("%H"))

local background
if hour >= 6 and hour < 18 then
  background = "light"
else
  background = "dark"
end

return {
  {
    "zenbones-theme/zenbones.nvim",
    dependencies = "rktjmp/lush.nvim",
    lazy = false,
    priority = 1000,

    config = function()
      vim.o.background = background
      vim.cmd.colorscheme("zenbones")
    end,
  },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "zenbones",
    },
  },
}
