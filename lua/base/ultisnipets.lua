return {
  {
    "SirVer/ultisnips",
    lazy = false,
    config = function()
      vim.g.UltiSnipsRemoveSelectModeMappings = 0
      vim.g.UltiSnipsEditSplit = "vertical"

      vim.g.UltiSnipsExpandTrigger = "<C-a>"
      vim.g.UltiSnipsJumpForwardTrigger = "<C-k>"
      vim.g.UltiSnipsJumpBackwardTrigger = "<C-j>"

      vim.g.UltiSnipsSnippetDirectories = { string.format("%s/%s", vim.fn.stdpath("config"), "UltiSnips") }
    end,
    dependencies = {
      -- "honza/vim-snippets",
      -- CMP
      {
        "lopesivan/vim-pythonx",
        build = function()
          vim.cmd([[UpdateRemotePlugins]])
        end,
      },
    },
  },
}
