return {
  name = "[overseer] configure ninja release",
  builder = function()
    local Path = require("pathlib")
    local cwd = Path.cwd()

    return {
      cmd = { "cmake" },
      args = {
        "--no-warn-unused-cli",
        "-DCMAKE_EXPORT_COMPILE_COMMANDS:BOOL=TRUE",
        "-DCMAKE_BUILD_TYPE:STRING=Release",
        "-DCMAKE_C_COMPILER:FILEPATH=/home/ivan/.pyenv/shims/clang",
        "-DCMAKE_CXX_COMPILER:FILEPATH=/home/ivan/.pyenv/shims/clang++",
        "-S" .. tostring(cwd),
        "-B" .. tostring(cwd:child("build")),
        "-G",
        "Ninja",
      },
      env = {
        PKG_CONFIG_PATH = "/usr/lib/x86_64-linux-gnu/pkgconfig",
      },
    }
  end,
  desc = "Configure CMake project with Ninja and Clang in release mode",
  condition = {
    filetype = { "cmake" },
  },
}
