return {
  name = "[overseer] clean",
  builder = function()
    local file = vim.fn.expand "%:p"
    return {
      cmd = { "make" },
      args = { "-f", file, "clean" },
      env = {
        PKG_CONFIG_PATH = "/usr/lib/x86_64-linux-gnu/pkgconfig",
      },
      cwd = vim.fn.getcwd(),
      components = {
        { "on_output_quickfix", set_diagnostics = true, open = false },
        "on_result_diagnostics",
        "default",
      },
    }
  end,
  desc = "Make Clean",
  condition = {
    filetype = { "make" },
  },
}
