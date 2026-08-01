-- ~/.config/nvim/lua/plugins/md-pdf.lua
return {
  "arminveres/md-pdf.nvim",
  branch = "main",
  lazy = true,
  keys = {
    {
      "<leader>,",
      function()
        require("md-pdf").convert_md_to_pdf()
      end,
      desc = "PDF convert",
    },
  },
  opts = {},
}
