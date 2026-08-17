return {
  -- スニペットエンジン
  {
    "L3MON4D3/LuaSnip",
    dependencies = { "rafamadriz/friendly-snippets" }, -- VSCode風のスニペット集
    config = function()
      require("luasnip.loaders.from_vscode").lazy_load()
    end,
  },

  -- 補完エンジン本体と各種ソース
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp", -- LSPからの補完
      "hrsh7th/cmp-buffer", -- バッファ内の単語からの補完
      "hrsh7th/cmp-path", -- ファイルパスの補完
      "saadparwaiz1/cmp_luasnip", -- LuaSnipをnvim-cmpと連携
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")

      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body) -- LuaSnipを使用
          end,
        },
        mapping = cmp.mapping.preset.insert({
          -- VSCode風のTabキー挙動（補完選択 / スニペットのプレースホルダー移動）
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),

          -- Shift + Tab で逆送り / 前のプレースホルダーに戻る
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),

          -- Enterで確定
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
          -- Ctrl + Spaceで強制補完表示
          ["<C-Space>"] = cmp.mapping.complete(),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
        }, {
          { name = "buffer" },
          { name = "path" },
        }),
      })
    end,
  },
}
