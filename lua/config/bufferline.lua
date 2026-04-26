local M = {}

-- local bufferline = require('bufferline')

-- Define options outside the setup function
local options = {
  -- style_preset = bufferline.style_preset.no_italic,

  -- style_preset = {
  --   bufferline.style_preset.no_italic,
  --   bufferline.style_preset.no_bold
  -- },
  mode = "buffers",
  numbers = "buffer_id",
  diagnostics = "nvim_lsp",
  separator_style = "slant" or "padded_slant",
  show_tab_indicators = true,
  show_buffer_close_icons = true,
  show_close_icon = false,
  color_icons = true,
  -- indicator = {
  --     icon = ">", -- Ícone de seta ao lado do buffer corrente
  --     style = "icon",
  -- },
  custom_filter = function(buf_number)
    local tab_num = 0
    for _ in pairs(vim.api.nvim_list_tabpages()) do
      tab_num = tab_num + 1
    end

    if tab_num > 1 then
      if
        not not vim.api
          .nvim_buf_get_name(buf_number)
          :find(vim.fn.getcwd(), 0, true)
      then
        return true
      end
    else
      return true
    end
  end,
}

function M.setup()
  -- Pass the options variable to the setup function of bufferline
  require("bufferline").setup {
    options = options,
    highlights = {
      -- Destaque do buffer selecionado
      buffer_selected = {
        fg = "#FFFFFF", -- Cor do texto do buffer selecionado
        bg = "#5F87FF", -- Cor de fundo do buffer selecionado
        bold = true,    -- Texto em negrito
      },
      -- indicator_selected = {
      --   fg = "#FF8800", -- Cor do ícone da seta
      --   bg = "#FFFFFF", -- Cor de fundo do buffer ativo
      -- },

      -- Pode personalizar outros destaques também, como:
      -- separator_selected = {
      --   fg = "#5F87FF",
      --   bg = "#1E1E2E",
      -- },
    },

  }
end

return M

--[[
A expressão `not not` em Lua é uma técnica usada para
converter qualquer valor em um valor booleano. Em Lua,
apenas `nil` e `false` são considerados falsos. Qualquer
outro valor, incluindo 0, strings vazias e tabelas vazias,
é considerado verdadeiro.

Aqui está o que acontece com `not not`:

- **Primeiro `not`**: Converte o valor para o seu booleano
oposto. Se o valor era verdadeiro (como uma string não vazia,
número diferente de zero, etc.), ele se torna `false`. Se era
`nil` ou `false`, se torna `true`.
- **Segundo `not`**: Converte novamente, revertendo
a operação anterior e tornando o valor um booleano
correspondente ao seu estado original, mas garantidamente como
`true` ou `false`.

Por exemplo:
- `not not nil` resulta em `false` (pois `not nil` é `true`, então `not true` é `false`).
- `not not 0` resulta em `true` (pois `not 0` é `false`, então `not false` é `true`).

No seu código:

```lua
not not vim.api.nvim_buf_get_name(buf_number):find(vim.fn.getcwd(), 0, true)
```

- `vim.api.nvim_buf_get_name(buf_number):find(vim.fn.getcwd(),
0, true)` tenta encontrar o caminho atual de trabalho
(`vim.fn.getcwd()`) no nome do buffer. O método `find`
retorna o índice da primeira ocorrência da substring se
encontrada, ou `nil` se não for encontrada.

- O uso de `not not` aqui garante que o resultado desta
operação seja um booleano: `true` se a substring for
encontrada (indicando que a operação `find` foi bem-sucedida)
ou `false` se não for encontrada (`nil`).

Essa abordagem é útil em Lua para garantir que você esteja
trabalhando com valores booleanos puros, especialmente em
situações onde a coerção de tipo pode afetar a lógica
do programa.
]]




