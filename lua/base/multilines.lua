return {
  {
    "mg979/vim-visual-multi",
    lazy = false,
    -- event = "VeryLazy",
    init = function()
      -- Configurações globais usando vim.g
      vim.g.VM_quit_after_leaving_insert_mode = 1
      vim.g.VM_skip_empty_lines = 1
      vim.g.VM_default_mappings = 0
      vim.g.VM_mouse_mappings = 1
      -- vim.g.VM_theme = 'sand'  -- Descomente para definir o tema como 'sand'

      -- Configuração dos mapeamentos do Vim Visual Multi
      vim.g.VM_maps = {
        ["Add Cursor Up"] = "¹", -- AltGr + 1 -> ¹
        ["Add Cursor Down"] = "²", -- AltGr + 2 -> ²
        ["Visual Cursors"] = "³", -- AltGr + 3 -> ³
        ["Add Cursor At Pos"] = "£", -- AltGr + 4 -> £
        -- ["Start Regex Search"] = "¢", -- AltGr + 5 -> ¢
        ["Start Regex Search"] = "°", -- AltGr + / -> °
      }
    end,
  },
}

------------------------------------------------------------------------------
--  NOTE: 📰    > Shift regions left and right (M-S-<>)
--[[
asd=region= asdas dasdasdas dasdasdasd asdasdas dasdasdas dasda
asdxxxx=region=xxxxxxa sdasdasdasdas dasdasdas dasdasda sdasdas
rt=region=eyyyyyyyyyyyyr tetw rwet wertertwrt wretwertw wrtwrtw
azzz=noiger=zzzzzzzzzzzzs dfsdfsdf sdfsdfsdfdf dfdf sd fsd fasd.
]]
------------------------------------------------------------------------------
