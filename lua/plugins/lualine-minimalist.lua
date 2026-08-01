-- Statusline palette ported from dikiaap/minimalist's
-- autoload/airline/themes/minimalist.vim (v1.6, MIT).
--
-- Source defines only 3 "sections" per mode (a/b/c) and reuses the same
-- palette for normal/insert/visual/replace, plus separate
-- inactive/warning/error/terminal maps. lualine's theme shape asks for
-- normal/insert/visual/replace/command/inactive; the source has no
-- distinct "command" mode, so it reuses the normal map for it (matching
-- how airline's own generate_color_map behaves when a mode isn't
-- explicitly defined).

local N1 = { fg = "#E4E4E4", bg = "#3A3A3A" } -- outer section
local N2 = { fg = "#E4E4E4", bg = "#4E4E4E" } -- middle section
local N3 = { fg = "#EEEEEE", bg = "#262626" } -- inner/fill section
local IA = { fg = "#666666", bg = N3.bg } -- inactive
local WARN = { fg = "#1C1C1C", bg = "#FFAF5F" }
local ERR = { fg = "#1C1C1C", bg = "#D75F5F" }

local minimalist_theme = {
  normal = { a = N1, b = N2, c = N3 },
  insert = { a = N1, b = N2, c = N3 },
  visual = { a = N1, b = N2, c = N3 },
  replace = { a = N1, b = N2, c = N3 },
  command = { a = N1, b = N2, c = N3 },
  inactive = { a = IA, b = IA, c = IA },
}

return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options = opts.options or {}
      opts.options.theme = minimalist_theme
      -- source's airline_warning / airline_error color the mode-error
      -- indicator; the closest lualine equivalent is the diagnostics
      -- component background, so expose them for use in a custom
      -- component if you add one later.
      opts.options.section_separators = ""
      opts.options.component_separators = ""
      return opts
    end,
  },
}
