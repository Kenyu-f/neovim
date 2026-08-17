-- ~/.config/nvim/lua/plugins/dashboard.lua
return {
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          -- ここに自分のお気に入りのASCIIアートを貼り付けます
          header = [[



                                                                                          
                                                                                          
                                                                                          
  m#####m  ##m####m   m####m   ##m####m  "##  ###  ####m##m   m####m   ##    ##  mm#####m 
  " mmm##  ##"   ##  ##"  "##  ##"   ##   ##m ##   ## ## ##  ##"  "##  ##    ##  ##mmmm " 
 m##"""##  ##    ##  ##    ##  ##    ##    ####"   ## ## ##  ##    ##  ##    ##   """"##m 
 ##mmm###  ##    ##  "##mm##"  ##    ##     ###    ## ## ##  "##mm##"  ##mmm###  #mmmmm## 
  """" ""  ""    ""    """"    ""    ""     ##     "" "" ""    """"     """" ""   """"""  
                                           ##                                             
]],
        },
        -- セクションの順序を変えたり、特定の項目を非表示にすることも可能
        sections = {
          { section = "header" },
          { section = "keys", gap = 1, padding = 1 },
        },
      },
    },
  },
}
