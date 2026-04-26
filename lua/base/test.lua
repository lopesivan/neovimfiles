return {
  {
    "vim-test/vim-test",
    cmd = { "TestFile", "TestNearest", "TestClass" },
    config = function()
      vim.g["test#python#runner"] = "pytest"

      -- vim.g["test#strategy"] = "dispatch"
      vim.g["test#strategy"] = "neovim"
      -- vim.g["test#strategy"] = "asyncrun"

      vim.g["test#neovim#term_position"] = "topleft"
      -- vim.g["test#neovim#term_position"] = "vert"
      -- vim.g["test#neovim#term_position"] = "vert botright 90"
      -- vim.g["g:test#neovim#start_normal"] = true

      local cmd = "pytest -v -x --disable-pytest-warnings"
      if not vim.tbl_isempty(vim.fs.find("run.sh", {})) then
        cmd = "./bin/run.sh " .. cmd
      end
      vim.g["test#python#pytest#executable"] = cmd
    end,
    keys = {
      {
        "<leader>t0",
        "<cmd>TestNearest<cr>",
        desc = "call test for function in cursor",
      },
      {
        "<leader>t1",
        "<cmd>TestFile<cr>",
        desc = "call test for current file",
      },
      {
        "<leader>t2",
        "<cmd>TestClass<cr>",
        desc = "call test for a specific class",
      },
    },
  },
}
