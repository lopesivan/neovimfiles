return {
  name = "[overseer] run",
  builder = function()
    return {
      cmd = { "cmake" },
      args = { "--build", "build", "--target", "run" },
      env = {
        PKG_CONFIG_PATH = "/usr/lib/x86_64-linux-gnu/pkgconfig",
      },
    }
  end,
  desc = "Build and run CMake project",
  condition = {
    filetype = { "cmake" },
  },
}
