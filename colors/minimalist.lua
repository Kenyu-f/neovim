-- Minimalist - A Material Color Scheme Darker (Neovim Lua port)
--
-- Ported from: dikiaap/minimalist, colors/minimalist.vim (v1.6, MIT)
-- Original author: Diki Ananta <diki1aap@gmail.com>
-- This port: 1:1 translation of every `hi` group in the source file's
--   gui* values, plus a clearly separated Treesitter/LSP section that
--   the original (a pre-Treesitter, classic-Vim colorscheme) does not
--   define. Those mappings are this port's extrapolation from the
--   closest legacy group, not something present in the source repo.

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.o.background = "dark"
vim.g.colors_name = "minimalist"

local hl = vim.api.nvim_set_hl

-- Palette (named for readability; values copied verbatim from the guifg/
-- guibg fields of colors/minimalist.vim)
local c = {
  bg = "#1C1C1C",
  bg_dark = "#121212",
  bg_float = "#262626",
  bg_select = "#3A3A3A",
  bg_status = "#4E4E4E",
  fg = "#EEEEEE",
  fg_dim = "#C6C6C6",
  gray = "#5F5F5F",
  gray_dark = "#606060",
  comment = "#585858",
  comment_light = "#666666",
  comment_lighter = "#9E9E9E",
  doc_tag = "#666666",
  red = "#D75F5F",
  orange = "#FFAF5F",
  peach = "#D7875F",
  yellow = "#D7D787",
  green = "#AFD787",
  teal = "#AFD7D7",
  cyan = "#87D7FF",
  cyan_light = "#5FAFFF",
  blue = "#5FAFD7",
  purple = "#AF87D7",
  cursor_fg = "#1C1C1C",
  cursor_bg = "#EEEEEE",
  select_bg = "#303030",
}

----------------------------------------------------------------------
-- General / editor UI  (source: "General" section, lines 21-59)
----------------------------------------------------------------------
hl(0, "ColorColumn", { bg = c.bg_dark })
hl(0, "Cursor", { fg = c.cursor_fg, bg = c.cursor_bg })
hl(0, "CursorColumn", { bg = c.bg_dark })
hl(0, "CursorLine", { bg = c.bg_dark })
hl(0, "CursorLineNr", { fg = c.gray, bg = c.bg_dark })
hl(0, "DiffAdd", { fg = c.fg, bg = "#5F8700", bold = true })
hl(0, "DiffChange", {})
hl(0, "DiffDelete", { fg = c.red })
hl(0, "DiffText", { fg = c.fg, bg = "#005F87", bold = true })
hl(0, "Directory", { fg = c.orange })
hl(0, "ErrorMsg", { fg = c.fg, bg = c.red })
hl(0, "FoldColumn", { fg = c.cyan, bg = "#4E4E4E" })
hl(0, "Folded", { fg = "#666666", bg = "#1C1C1C" })
hl(0, "IncSearch", { fg = c.cursor_fg, bg = c.cyan_light })
hl(0, "LineNr", { fg = c.gray, bg = c.bg })
hl(0, "MatchParen", { underline = true })
hl(0, "MoreMsg", { fg = c.green })
hl(0, "NonText", { fg = c.bg, bg = c.bg })
hl(0, "Normal", { fg = c.fg, bg = c.bg })
hl(0, "NormalFloat", { fg = c.fg, bg = c.bg_float })
hl(0, "FloatBorder", { fg = c.bg_status, bg = c.bg_float })
hl(0, "Pmenu", {})
hl(0, "PmenuSel", { bg = c.gray })
hl(0, "Question", { fg = c.green, bold = true })
hl(0, "Search", { underline = true })
hl(0, "SignColumn", { bg = c.bg_select })
hl(0, "StatusLine", { fg = c.fg, bg = c.bg_status, bold = true })
hl(0, "StatusLineNC", { fg = c.fg, bg = c.bg_status })
hl(0, "Title", { fg = c.fg })
hl(0, "Underlined", { underline = true })
hl(0, "VertSplit", { fg = c.bg_status, bg = c.bg_status })
hl(0, "WinSeparator", { fg = c.bg_status, bg = c.bg_status })
hl(0, "Visual", { bg = c.select_bg })
hl(0, "WarningMsg", { fg = c.fg, bg = c.red })
hl(0, "WildMenu", { fg = c.cursor_fg, bg = c.orange })

-- NERDTree groups from the source have no Neovim-file-tree equivalent by
-- default; mapped onto neo-tree/nvim-tree since your config's file
-- explorer comes from LazyVim (neo-tree), not NERDTree.
hl(0, "NeoTreeRootName", { fg = c.red, bold = true })
hl(0, "NeoTreeDirectoryName", { fg = c.fg_dim, bold = true })
hl(0, "NeoTreeDirectoryIcon", { fg = c.fg_dim })
hl(0, "NeoTreeFileName", { fg = c.gray_dark })

----------------------------------------------------------------------
-- Syntax Highlighting (source: lines 64-94)
----------------------------------------------------------------------
hl(0, "Boolean", { fg = c.peach })
hl(0, "Character", { fg = c.purple })
hl(0, "Comment", { fg = c.comment })
hl(0, "Conditional", { fg = c.purple })
hl(0, "Constant", { fg = c.purple })
hl(0, "Define", { fg = c.purple })
hl(0, "Error", { fg = c.fg, bg = c.red })
hl(0, "Float", { fg = c.purple })
hl(0, "Function", { fg = c.blue })
hl(0, "Identifier", { fg = c.fg, italic = true })
hl(0, "Keyword", { fg = c.purple })
hl(0, "Label", { fg = c.yellow })
hl(0, "Number", { fg = c.peach })
hl(0, "Operator", { fg = c.cyan })
hl(0, "PreCondit", { fg = c.purple })
hl(0, "PreProc", { fg = c.purple })
hl(0, "Repeat", { fg = c.purple })
hl(0, "Special", { fg = c.cyan })
hl(0, "SpecialComment", { fg = "#666666" })
hl(0, "SpecialKey", { fg = c.gray, bg = c.bg_select })
hl(0, "SpellBad", { fg = c.fg, bg = c.red, undercurl = true })
hl(0, "SpellCap", { fg = c.fg, bg = c.blue, undercurl = true })
hl(0, "SpellRare", { fg = c.fg, bg = c.purple, undercurl = true })
hl(0, "SpellLocal", { fg = c.fg, bg = "#5FB3B3", undercurl = true })
hl(0, "Statement", { fg = c.red })
hl(0, "StorageClass", { fg = c.orange, italic = true })
hl(0, "String", { fg = c.green })
hl(0, "Structure", { fg = c.orange })
hl(0, "Tag", { fg = c.purple })
hl(0, "Todo", { fg = c.blue, bg = c.bg, reverse = true, bold = true })
hl(0, "Type", { fg = c.purple })

----------------------------------------------------------------------
-- Filetype-specific legacy syntax groups (source: lines 99-227)
-- Kept 1:1 for filetypes that still ship classic Vim syntax files
-- (e.g. some vim plugins fall back to these), even though Treesitter
-- highlighting normally takes over in Neovim.
----------------------------------------------------------------------
hl(0, "cInclude", { fg = c.purple })
hl(0, "cOperator", { fg = c.blue })
hl(0, "cppStatement", { fg = c.blue })
hl(0, "cssAttr", { fg = c.peach })
hl(0, "cssAttrComma", { fg = c.fg })
hl(0, "cssBoxProp", { fg = c.teal })
hl(0, "cssBraces", { fg = c.cyan })
hl(0, "cssClassName", { fg = c.orange })
hl(0, "cssColor", { fg = c.cyan })
hl(0, "cssCommonAttr", { fg = c.blue })
hl(0, "cssFontAttr", { fg = c.green })
hl(0, "cssFunctionName", { fg = c.cyan_light })
hl(0, "cssNoise", { fg = c.cyan })
hl(0, "cssProp", { fg = c.teal })
hl(0, "cssPseudoClass", { fg = c.purple })
hl(0, "cssPseudoClassId", { fg = c.purple })
hl(0, "cssTagName", { fg = c.red })
hl(0, "cssUIAttr", { fg = c.peach })
hl(0, "cssUnitDecorators", { fg = c.peach })
hl(0, "cssURL", { fg = c.fg, italic = true })
hl(0, "cssValueLength", { fg = c.peach })
hl(0, "cssValueNumber", { fg = c.peach })
hl(0, "cssVendor", { fg = c.purple })
hl(0, "htmlArg", { fg = c.orange })
hl(0, "htmlEndTag", { fg = c.blue })
hl(0, "htmlScriptTag", { fg = c.blue })
hl(0, "htmlSpecialChar", { fg = c.orange })
hl(0, "htmlSpecialTagName", { fg = c.red })
hl(0, "htmlTag", { fg = c.blue })
hl(0, "htmlTagName", { fg = c.red })
hl(0, "javaScriptBoolean", { fg = c.peach })
hl(0, "javaScriptBraces", { fg = c.blue })
hl(0, "javaScriptConditional", { fg = c.purple })
hl(0, "javaScriptException", { fg = c.purple })
hl(0, "javaScriptFunction", { fg = c.purple, italic = true })
hl(0, "javaScriptGlobal", { fg = c.fg })
hl(0, "javaScriptIdentifier", { fg = c.purple })
hl(0, "javaScriptLabel", { fg = c.purple })
hl(0, "javaScriptMessage", { fg = c.fg })
hl(0, "javaScriptNull", { fg = c.peach })
hl(0, "javaScriptNumber", { fg = c.peach })
hl(0, "javaScriptOperator", { fg = c.cyan })
hl(0, "javaScriptParens", { fg = c.cyan })
hl(0, "javaScriptRegexpString", { fg = c.cyan })
hl(0, "javaScriptRepeat", { fg = c.purple })
hl(0, "javaScriptSpecial", { fg = c.cyan })
hl(0, "javaScriptStatement", { fg = c.purple })
hl(0, "markdownCode", { fg = c.purple })
hl(0, "markdownCodeBlock", { fg = c.purple })
hl(0, "markdownCodeDelimiter", { fg = c.comment_lighter })
hl(0, "markdownError", { fg = c.red })
hl(0, "markdownHeadingDelimiter", { fg = c.green })
hl(0, "markdownUrl", { fg = c.peach })
hl(0, "phpBoolean", { fg = c.peach })
hl(0, "phpClass", { fg = c.orange })
hl(0, "phpClassDelimiter", { fg = c.cyan })
hl(0, "phpClassExtends", { fg = c.green })
hl(0, "phpClassImplements", { fg = c.green })
hl(0, "phpCommentStar", { fg = c.comment })
hl(0, "phpCommentTitle", { fg = c.comment })
hl(0, "phpDocComment", { fg = c.comment })
hl(0, "phpDocIdentifier", { fg = c.comment })
hl(0, "phpDocParam", { fg = c.comment })
hl(0, "phpDocTags", { fg = c.doc_tag })
hl(0, "phpFunction", { fg = c.blue })
hl(0, "phpFunctions", { fg = c.blue })
hl(0, "phpIdentifier", { fg = c.fg })
hl(0, "phpInclude", { fg = c.purple })
hl(0, "phpKeyword", { fg = c.purple })
hl(0, "phpMethod", { fg = c.blue })
hl(0, "phpNumber", { fg = c.peach })
hl(0, "phpOperator", { fg = c.cyan })
hl(0, "phpParent", { fg = c.cyan })
hl(0, "phpMemberSelector", { fg = c.cyan })
hl(0, "phpMethodsVar", { fg = c.fg })
hl(0, "phpStaticClasses", { fg = c.orange })
hl(0, "phpStringDouble", { fg = c.green })
hl(0, "phpStringDelimiter", { fg = c.cyan })
hl(0, "phpStringSingle", { fg = c.green })
hl(0, "phpSuperglobals", { fg = c.fg })
hl(0, "phpType", { fg = c.purple })
hl(0, "phpUseClass", { fg = c.orange })
hl(0, "phpVarSelector", { fg = c.cyan })
hl(0, "pythonConditional", { fg = c.purple })
hl(0, "pythonDecorator", { fg = c.purple })
hl(0, "pythonException", { fg = c.purple })
hl(0, "pythonFunction", { fg = c.blue })
hl(0, "pythonInclude", { fg = c.purple })
hl(0, "pythonNumber", { fg = c.peach })
hl(0, "pythonOperator", { fg = c.purple })
hl(0, "pythonRepeat", { fg = c.purple })
hl(0, "pythonStatement", { fg = c.purple })
hl(0, "pythonTodo", { fg = c.blue })
hl(0, "rubyBlockParameter", { fg = c.peach })
hl(0, "rubyClass", { fg = c.purple })
hl(0, "rubyClassVariable", { fg = c.cyan })
hl(0, "rubyConstant", { fg = c.orange, italic = true })
hl(0, "rubyControl", { fg = c.cyan })
hl(0, "rubyException", { fg = c.blue })
hl(0, "rubyFunction", { fg = c.blue })
hl(0, "rubyInclude", { fg = c.blue })
hl(0, "rubyInstanceVariable", { fg = c.cyan })
hl(0, "rubyInterpolationDelimiter", { fg = c.cyan })
hl(0, "rubyOperator", { fg = c.purple })
hl(0, "rubyPseudoVariable", { fg = c.peach })
hl(0, "rubyRegexp", { fg = c.cyan })
hl(0, "rubyRegexpDelimiter", { fg = c.cyan })
hl(0, "rubyStringDelimiter", { fg = c.cyan })
hl(0, "rubySymbol", { fg = c.green })
hl(0, "sassClass", { fg = c.orange })
hl(0, "sassClassChar", { fg = c.orange })
hl(0, "sassFunction", { fg = c.fg })
hl(0, "sassInclude", { fg = c.blue })
hl(0, "sassVariable", { fg = c.peach })
hl(0, "shFunction", { fg = c.blue })
hl(0, "shOperator", { fg = c.cyan })
hl(0, "shStatement", { fg = c.blue })
hl(0, "shTestOpr", { fg = c.cyan })
hl(0, "shVariable", { fg = c.fg })
hl(0, "xmlAttrib", { fg = c.red })
hl(0, "xmlCdataStart", { fg = c.cyan })
hl(0, "xmlCdataCdata", { fg = c.cyan })
hl(0, "xmlEndTag", { fg = c.red })
hl(0, "xmlEntity", { fg = c.peach })
hl(0, "xmlEntityPunct", { fg = c.cyan })
hl(0, "xmlEqual", { fg = c.cyan })
hl(0, "xmlProcessingDelim", { fg = c.cyan })
hl(0, "xmlTag", { fg = c.cyan })
hl(0, "xmlTagName", { fg = c.red })

----------------------------------------------------------------------
-- Treesitter / LSP semantic tokens
-- NOT present in dikiaap/minimalist (it predates Treesitter). Mapped
-- here onto the closest legacy group above so that modern highlighting
-- (which your LazyVim setup uses instead of legacy syntax) doesn't fall
-- back to unstyled defaults. This is this port's extrapolation, not a
-- 1:1 source translation like the sections above.
----------------------------------------------------------------------
local link = function(from, to)
  hl(0, from, { link = to })
end

link("@variable", "Identifier")
link("@variable.builtin", "Identifier")
link("@variable.parameter", "Identifier")
link("@variable.member", "Identifier")
link("@constant", "Constant")
link("@constant.builtin", "Constant")
link("@module", "Directory")
link("@string", "String")
link("@string.escape", "Special")
link("@character", "Character")
link("@number", "Number")
link("@boolean", "Boolean")
link("@float", "Float")
link("@function", "Function")
link("@function.builtin", "Function")
link("@function.call", "Function")
link("@method", "Function")
link("@method.call", "Function")
link("@constructor", "Type")
link("@parameter", "Identifier")
link("@keyword", "Keyword")
link("@keyword.function", "Keyword")
link("@keyword.return", "Keyword")
link("@keyword.operator", "Operator")
link("@conditional", "Conditional")
link("@repeat", "Repeat")
link("@label", "Label")
link("@operator", "Operator")
link("@exception", "Statement")
link("@type", "Type")
link("@type.builtin", "Type")
link("@property", "Identifier")
link("@field", "Identifier")
link("@tag", "Tag")
link("@tag.attribute", "htmlArg")
link("@tag.delimiter", "cssBraces")
link("@comment", "Comment")
link("@punctuation.delimiter", "Operator")
link("@punctuation.bracket", "Operator")
link("@punctuation.special", "Special")

link("@lsp.type.class", "Type")
link("@lsp.type.interface", "Type")
link("@lsp.type.enum", "Type")
link("@lsp.type.function", "Function")
link("@lsp.type.method", "Function")
link("@lsp.type.parameter", "Identifier")
link("@lsp.type.variable", "Identifier")
link("@lsp.type.property", "Identifier")
link("@lsp.type.keyword", "Keyword")
link("@lsp.type.comment", "Comment")

hl(0, "DiagnosticError", { fg = c.red })
hl(0, "DiagnosticWarn", { fg = c.orange })
hl(0, "DiagnosticInfo", { fg = c.cyan })
hl(0, "DiagnosticHint", { fg = c.blue })
hl(0, "DiagnosticUnderlineError", { sp = c.red, undercurl = true })
hl(0, "DiagnosticUnderlineWarn", { sp = c.orange, undercurl = true })
