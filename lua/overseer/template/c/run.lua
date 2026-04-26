return {
  name = "[overseer] run",
  builder = function()
    local Path = require("pathlib")

    -- Nome do binário esperado (ex: "main")
    local bin = vim.fn.expand("%:r") -- sem extensão
    local bin_path = Path.cwd():child(bin) -- ./main

    -- ./main
    local cmd = string.format("./%s", bin)

    -- Se o binário com o nome do arquivo existir → ./main
    if bin_path:exists() then
      return {
        cmd = { cmd },
      }
    end

    -- Exec padrão do gcc/g++ (a.out)
    local aout_path = Path.cwd():child("a.out")

    -- Se a.out existir → ./a.out
    if aout_path:exists() then
      return {
        cmd = { "./a.out" },
      }
    end

    -- fallback seguro (evita retornar nil)
    return {
      cmd = { cmd },
    }
  end,
  condition = {
    filetype = { "c" },
  },
}
