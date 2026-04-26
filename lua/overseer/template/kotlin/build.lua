return {
  name = "[overseer] ./gradlew",
  builder = function()
    local script = string.format("./%s", "gradlew")
    return {
      cmd = { script },
      args = { "build" },
    }
  end,
  condition = {
    filetype = { "kotlin" },
  },
}
