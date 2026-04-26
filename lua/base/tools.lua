-- programa em lua
return {
  {
    "jedrzejboczar/possession.nvim",
    config = function()
      require("config.possession").setup()
    end,
    cmd = {
      "PossessionSave",
      "PosessionLoad",
      "PosessionShow",
      "PossessionList",
    },
  },

  {
    "antoinemadec/FixCursorHold.nvim",
    event = "BufReadPre",
    config = function()
      vim.g.cursorhold_updatetime = 100
    end,
  },
  -- Added this plugin
  -- Jumps
  {
    "phaazon/hop.nvim",
    cmd = { "HopWord", "HopChar1" },
    config = function()
      require("hop").setup({})
    end,
    keys = {
      {
        "<space>/",
        "<CMD>HopWord<CR>",
        desc = "HopWord",
      },
    },
  },

  {
    "chentoast/marks.nvim",
    event = "BufReadPre",
    config = function()
      require("marks").setup({})
    end,
  },
  --  Plugins:  Navegando usando `marks'
  --[[
        use "kshenoy/vim-signature"
mx         Toggle mark 'x' and display it in the leftmost column
dmx        Remove mark 'x' where x is a-zA-Z

m,         Place the next available mark
m.         If no mark on line, place the next available mark. Otherwise, remove (first) existing mark.
m-         Delete all marks from the current line
m<Space>   Delete all marks from the current buffer
]`         Jump to next mark
[`         Jump to prev mark
]'         Jump to start of next line containing a mark
['         Jump to start of prev line containing a mark
`]         Jump by alphabetical order to next mark
`[         Jump by alphabetical order to prev mark
']         Jump by alphabetical order to start of next line having a mark
'[         Jump by alphabetical order to start of prev line having a mark
m/         Open location list and display marks from current buffer

m[0-9]     Toggle the corresponding marker !@#$%^&*()
m<S-[0-9]> Remove all markers of the same type
]-         Jump to next line having a marker of the same type
[-         Jump to prev line having a marker of the same type
]=         Jump to next line having a marker of any type
[=         Jump to prev line having a marker of any type
m?         Open location list and display markers from current buffer
m<BS>      Remove all markers
--]]

  { "Junegunn/vim-easy-align", event = "BufReadPre" },

  -- "RishabhRD/nvim-cheat.sh",
  "RishabhRD/popfix",

  -- Debugging
  -- Debug adapter protocol
  -- use "mfussenegger/nvim-dap"
  -- use "rcarriga/nvim-dap-ui"
  -- use "theHamsta/nvim-dap-virtual-text"
  -- use "mfussenegger/nvim-dap-python"

  --
  -- Auto pairs
  --[[
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = function()
      require("config.autopairs").setup()
    end,
  },
]]

  -- Optional: Used to make nice menus
  { "skywind3000/quickmenu.vim", event = "BufEnter" },
  -- For narrowing regions of text to look at them alone

  { "chrisbra/NrrwRgn", event = "VeryLazy" },

  {
    "godlygeek/tabular",
    event = "BufEnter",
    -- event = "VeryLazy",
  }, -- Quickly align text by pattern

  -- Buffer
  {
    "kazhala/close-buffers.nvim",
    cmd = { "BDelete", "BWipeout" },

    -- name = "Buffer",
    -- b = { c("BufferLinePick"), "Pick a Buffer" },
    -- d = { c("BDelete this"), "Close Buffer" },
    -- D = { c("BWipeout other"), "Delete All Buffers" },
    -- f = { c("BDelete! this"), "Force Close Buffer" },
    -- p = { c("BufferLinePickClose"), "Pick & Close a Buffer" },
    -- q = {
    -- 	c("call setqflist(map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), '{\"bufnr\": v:val}'))<BAR>copen"),
    -- 	"Buffer to quickfix",
    -- },
    keys = {
      -- ---------------------------------------------------------------------
      {
        "<leader>bh",
        function()
          require("close_buffers").delete({ type = "hidden", force = true })
        end,
        desc = "Delete all non-visible buffers",
      },
      {
        "<leader>bn",
        function()
          require("close_buffers").delete({ type = "nameless" })
        end,
        desc = "Delete all buffers without name",
      },
      {
        "<leader>bd",
        function()
          require("close_buffers").delete({ type = "this" })
        end,
        desc = "Delete the current buffer",
      },
      {
        "<leader>bs",
        function()
          require("close_buffers").delete({ type = 1 })
        end,
        desc = "Delete the specified buffer number",
      },
      {
        "<leader>br",
        function()
          require("close_buffers").delete({ regex = ".*[.]md" })
        end,
        desc = "Delete all buffers matching the regex",
      },
      {
        "<leader>bwa",
        function()
          require("close_buffers").wipe({ type = "all", force = true })
        end,
        desc = "Wipe all buffers",
      },
      {
        "<leader>bwo",
        function()
          require("close_buffers").wipe({ type = "other" })
        end,
        desc = "Wipe all buffers except the current focused",
      },
      {
        "<leader>bwh",
        function()
          require("close_buffers").wipe({ type = "hidden", glob = "*.lua" })
        end,
        desc = "Wipe all buffers matching the glob (*.lua)",
      },
      -- ---------------------------------------------------------------------------
      {
        "<leader>bb",
        "<cmd>BufferLinePick<cr>",
        desc = "Pick a Buffer",
      },
      -- { "<leader>bd", "<cmd>BDelete this<cr>", desc = "Delete this Buffer" },
      {
        "<leader>bD",
        "<cmd>BWipeout other<cr>",
        desc = "Delete All Buffers",
      },
      {
        "<leader>bf",
        "<cmd>BDelete! this<cr>",
        desc = "Delete this Buffer [FORCE]",
      },
      {
        "<leader>bp",
        "<cmd>BufferLinePickClose<cr>",
        desc = "Pick & Close outter buffers",
      },
      {
        "<leader>bq",
        "<cmd>call setqflist(map(filter(range(1, bufnr('$')), 'buflisted(v:val)'), '{\"bufnr\": v:val}'))<BAR>copen<cr>",
        desc = "send Buffer to quickfix",
      },
    },
  },
  {
    "tommcdo/vim-exchange",
    event = "BufEnter",
    -- event = "VeryLazy",
    keys = {
      { "ç", '<cmd>exe "normal cxiw"<CR>', desc = "Swap" },
    },
  },

  -- Buffer line
  {
    "akinsho/nvim-bufferline.lua",
    event = "BufReadPre",
    config = function()
      require("config.bufferline").setup()
    end,
  },
  {
    "m-demare/hlargs.nvim",
    config = function()
      require("config.ui.hlargs").setup()
    end,
  },

  {
    "ellisonleao/carbon-now.nvim",
    opts = {
      options = {
        theme = "nord",
        font_family = "JetBrains Mono",
        open_cmd = "chrome",
      },
    },
    keys = {
      { "<leader>cn", [[<Cmd>CarbonNow<CR>]], mode = "v" },
    },
    cmd = "CarbonNow",
  },
}
