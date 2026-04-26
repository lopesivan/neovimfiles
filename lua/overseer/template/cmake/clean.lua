return {
  name = "[overseer] clean",
  builder = function()
    return {
      cmd = { "rm" },
      args = { "-rf", "build" },
    }
  end,
  desc = "Clean CMake build directory",
  condition = {
    filetype = { "cmake" },
  },
}
