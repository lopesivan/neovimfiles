return {
  name = "[overseer] build nob",
  builder = function()
    local Path = require("pathlib")
    local cwd = Path.cwd()

    -- Arquivo desejado
    local src = cwd:child("nob.c")

    -- Se nob.c existir → compila
    if src:exists() then
      return {
        cmd = { "cc" },
        args = { "nob.c", "-o", "nob" },
      }
    end

    -- Se não existir, não quebra o Overseer
    return {
      cmd = { "echo" },
      args = { "Arquivo nob.c não encontrado" },
    }
  end,

  desc = "compila nob.c → nob",

  condition = {
    filetype = { "c" },
  },
}

