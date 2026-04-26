local M = {}

-- Pega range de linhas da seleção visual (1-based: first_line, last_line)
local function get_visual_line_range()
  local first_line = vim.fn.getpos("'<")[2]
  local last_line = vim.fn.getpos("'>")[2]

  -- Se por algum motivo os marks não estiverem válidos, cai para a linha atual
  if first_line == 0 or last_line == 0 then
    local cur = vim.fn.line(".")
    first_line = cur
    last_line = cur
  end

  -- Garante ordem (caso selecione de baixo pra cima)
  if first_line > last_line then
    first_line, last_line = last_line, first_line
  end

  print(first_line)
  print(last_line)

  if first_line == last_line then
    return first_line, last_line -- ainda 1-based
  end

  return first_line - 1, last_line -- ainda 1-based
end

local function get_selected_lines()
  local first_line, last_line = get_visual_line_range()

  -- get_lines usa [start, end) com índices 0-based
  local start_idx = first_line - 1 -- inclusive
  local end_idx = last_line -- exclusive

  local lines = vim.api.nvim_buf_get_lines(0, start_idx, end_idx, false)

  return lines, first_line, last_line
end

-- Extrai variáveis no formato VAR=...
local function extract_variables(lines)
  local vars = {}

  for _, line in ipairs(lines) do
    local var = line:match("^%s*([%u_%d]+)%s*=")
    if var then
      table.insert(vars, var)
    end
  end

  return vars
end

function M.generate_shell_echoes()
  local lines, first_line, last_line = get_selected_lines()

  if not lines or #lines == 0 then
    print("Nenhuma linha na seleção.")
    return
  end

  local vars = extract_variables(lines)
  if #vars == 0 then
    print("Nenhuma variável encontrada.")
    return
  end

  local echo_lines = {
    "###############################################",
    "# DEBUG                                       #",
    "###############################################",
  }

  for _, v in ipairs(vars) do
    table.insert(echo_lines, string.format("echo %s = ${%s}", v, v))
  end

  -- Inserir logo APÓS a última linha selecionada.
  -- last_line é 1-based, então aqui usamos last_line como índice 0-based do "ponto de inserção".
  local insert_pos = last_line
  vim.api.nvim_buf_set_lines(0, insert_pos, insert_pos, false, echo_lines)
end

return M
