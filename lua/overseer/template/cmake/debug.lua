return {
  name = "[overseer] configure debug",
  builder = function()
    return {
      cmd = { "cmake" },
      args = { "-B", "build", "-DCMAKE_BUILD_TYPE=Debug" },
      env = {
        PKG_CONFIG_PATH = "/usr/lib/x86_64-linux-gnu/pkgconfig",
      },
    }
  end,
  desc = "Configure CMake project in debug mode",
  condition = {
    filetype = { "cmake" },
  },
}
