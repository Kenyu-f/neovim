  NeoVim設定変更記録


  変更内容:
  カラースキームを Nightfox から Tokyo Night に変更。

  対象ファイル:
   - ~/.config/nvim/lua/plugins/colorscheme.lua


  詳細:
   1. プラグインの差し替え:
       - 旧: EdenEast/nightfox.nvim（削除）
       - 新: folke/tokyonight.nvim（追加）
   2. LazyVimオプションの更新:
       - LazyVim の opts.colorscheme 設定を "tokyonight" に変更。
   3. 整合性の確認:
       - lua/plugins/example.lua 内の gruvbox 設定が無効化されていることを確認。
       - lua/config/lazy.lua の install.colorscheme に tokyonight が含まれていることを確認。


  適用後の動作:
  次回NeoVim起動時に tokyonight.nvim が自動的にインストール（未インストールの場合）され、テーマが適用される。
