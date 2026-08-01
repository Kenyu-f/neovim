return {
  -- minimalist is not a plugin: it ships as colors/minimalist.lua in
  -- this repo (Neovim auto-adds the config root to 'runtimepath', so
  -- :colorscheme minimalist resolves it with no plugin/install step,
  -- the same way dikiaap/minimalist's colors/minimalist.vim worked for
  -- classic Vim). tokyonight is removed below since the reference
  -- config doesn't reference it.
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "minimalist",
    },
  },
}
