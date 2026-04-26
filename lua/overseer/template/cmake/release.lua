return {
  name = "[overseer] configure release",
  builder = function()
    return {
      cmd = { "cmake" },
      args = { "-B", "build" },
      env = {
        PKG_CONFIG_PATH = "/usr/lib/x86_64-linux-gnu/pkgconfig",
      },
    }
  end,
  desc = "Configure CMake project in release mode",
  condition = {
    filetype = { "cmake" },
  },
}
