return {
  name = "[overseer] build",
  builder = function()
    return {
      cmd = { "cmake" },
      args = { "--build", "build" },
      env = {
        PKG_CONFIG_PATH = "/usr/lib/x86_64-linux-gnu/pkgconfig",
      },
    }
  end,
  desc = "Build CMake project",
  condition = {
    filetype = { "cmake" },
  },
}
