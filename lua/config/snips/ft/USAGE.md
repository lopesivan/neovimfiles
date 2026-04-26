Ótima pergunta! Vou explicar a diferença entre os dois:

---

## 📌 **`insert_node` (i)** — Nó de inserção estático

- **O que é**: Um campo onde você **digita manualmente**
- **Comportamento**: O valor é fixo ou tem um placeholder padrão
- **Uso**: Para entrada direta do usuário

### Exemplo:
```lua
i(1, "var")  -- Posição 1, placeholder "var"
```

Quando expande, você vê `var` selecionado e pode digitar o que quiser.

---

## 📌 **`dynamic_node` (d)** — Nó dinâmico (calculado)

- **O que é**: Um campo cujo conteúdo é **gerado por uma função**
- **Comportamento**: O valor muda automaticamente baseado em **outros campos** ou lógica
- **Uso**: Para valores calculados, transformações, conteúdo condicional

### Exemplo:
```lua
d(1, function(args)
    return sn(nil, { i(1, args[1][1]:upper()) })  -- Converte para maiúscula
end, {1})  -- Depende do insert_node na posição 1
```

Se você digitar `foo` no `i(1)`, o `d(1)` automaticamente mostra `FOO`.

---

## 🔥 Resumo prático:

| Tipo | O que faz | Quando usar |
|------|-----------|-------------|
| **`i`** | Você **digita** | Entrada manual |
| **`d`** | **Calcula** automaticamente | Transformações, lógica condicional |

---

### Exemplo combinado:

```lua
{
    i(1, "nome"),           -- você digita "ivan"
    d(2, function(args)
        return sn(nil, { t(args[1][1]:upper()) })  -- vira "IVAN" automaticamente
    end, {1})
}
```

💡 **`i` = input, `d` = dinâmico/automático**



Com LuaSnip, pra navegar entre as opções do choice_node:
Mudar a opção:
<C-l>  →  próxima opção
<C-h>  →  opção anterior
<C-u>  →  opção lista no quadro as opçoes

Mas esses mappings não vêm por padrão — você precisa configurar:
luavim.keymap.set("i", "<C-l>", function()
  if require("luasnip").choice_active() then
    require("luasnip").change_choice(1)
  end
end)

vim.keymap.set("i", "<C-h>", function()
  if require("luasnip").choice_active() then
    require("luasnip").change_choice(-1)
  end
end)

Fluxo no teu snippet task:
- [ ] task   ← expande aqui, cursor em i(1)

Digita o texto da task em i(1)
<Tab> pula pro c(2) (o choice node)
<C-l> cicla entre: " " → "-" → "x"

