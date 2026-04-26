### função do `shortcuts`

O campo `shortcuts` é só um **mapa de apelidos → glob patterns**.
Ou seja: em vez de você ter que escrever o glob inteiro (`*.lua`, `*.vim`, etc) toda vez, você digita só uma letrinha (ou atalho) depois de **dois espaços** no prompt do Telescope, e o script traduz esse atalho pro glob.

---

### como funciona no fluxo:

1. Você digita no prompt do Telescope algo como:

   ```
   print  l
   ```

   (note que tem **dois espaços** entre `print` e `l`)

2. O código faz:

   ```lua
   local prompt_split = vim.split(prompt, "  ")
   ```

   → separa em duas partes:

   * `prompt_split[1] = "print"`
   * `prompt_split[2] = "l"`

3. Depois verifica se a segunda parte (`l`) existe em `opts.shortcuts`:

   ```lua
   local pattern
   if opts.shortcuts[prompt_split[2]] then
     pattern = opts.shortcuts[prompt_split[2]]
   else
     pattern = prompt_split[2]
   end
   ```

   * como `"l"` está em `shortcuts`, ele vira `*.lua`.
   * se não tivesse, usaria literal (`prompt_split[2]`).

4. O `rg` final gerado fica:

   ```bash
   rg -e print -g '*.lua' ...
   ```

---

### exemplos práticos

* Procurar por `set` em **arquivos Lua**:

  ```
  set  l
  ```
* Procurar por `map` em **arquivos Vimscript**:

  ```
  map  v
  ```
* Procurar por `main` em **Rust**:

  ```
  main  r
  ```
* Procurar por `TODO` em **arquivos markdown**:

  ```
  TODO  m
  ```
* Procurar por `foo` em **arquivos `.ts`** (não está no `shortcuts`, então usa direto):

  ```
  foo  *.ts
  ```

]]
