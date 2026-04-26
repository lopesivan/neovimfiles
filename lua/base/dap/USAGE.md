Pra debugar um arquivo Python:

**1. Abre o arquivo Python no nvim**

**2. Coloca um breakpoint na linha que quer parar:**
```
<leader>db
```

**3. Inicia o debug:**
```
<leader>dc   →  Launch/Continue
```
A UI do dap-ui abre automaticamente mostrando variáveis, stack, etc.

---

**Navegando:**
```
<leader>d1   →  Step Into  (entra na função)
<leader>d2   →  Step Over  (pula a linha)
<leader>d3   →  Step Out   (sai da função)
<leader>d4   →  Step Back  (volta uma linha)
<leader>d5   →  Restart
```

**Repetir último comando:**
```
<F5>   →  repete o último step/continue que você usou
<F7>   →  toggle da UI
```

---

**Pré-requisito — instala o debugpy:**
```bash
uv tool install debugpy
```

Verifica se instalou:
```bash
debugpy-adapter --version
```

---

**Fluxo típico:**
```
1. <leader>db  →  breakpoint na linha suspeita
2. <leader>dc  →  roda até o breakpoint
3. <leader>d2  →  vai passando linha por linha
4. inspeciona variáveis na UI que abriu
5. <leader>dc  →  continua até o fim
```

Adiciona no mesmo arquivo, depois do bloco do Python:

```lua
-- C / C++ (gdb)
dap.adapters.gdb = {
  type = "executable",
  command = "gdb",
  args = { "-i", "dap" },
}

dap.configurations.c = {
  {
    type = "gdb",
    request = "launch",
    name = "Launch file",
    program = function()
      return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
    end,
    cwd = "${workspaceFolder}",
    stopAtBeginningOfMainSubprogram = false,
  },
  {
    type = "gdb",
    request = "launch",
    name = "Launch file (with args)",
    program = function()
      return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
    end,
    args = function()
      local args = vim.fn.input("Arguments: ")
      return vim.split(args, " ", { trimempty = true })
    end,
    cwd = "${workspaceFolder}",
    stopAtBeginningOfMainSubprogram = false,
  },
  {
    type = "gdb",
    request = "attach",
    name = "Attach to process",
    processId = function()
      return vim.fn.input("PID: ")
    end,
    cwd = "${workspaceFolder}",
  },
}

-- C++ usa as mesmas configs do C
dap.configurations.cpp = dap.configurations.c
```

---

**Pré-requisito — gdb com suporte a DAP (versão 14+):**
```bash
# Ubuntu/Debian
sudo apt install gdb

# verificar versão (precisa ser >= 14)
gdb --version
```

---

**Fluxo típico:**

```bash
# 1. compila com símbolos de debug
gcc -g -o meu_programa main.c
# ou
g++ -g -o meu_programa main.cpp
```

```
2. abre main.c no nvim
3. <leader>db   →  breakpoint
4. <leader>dc   →  escolhe o executável (./meu_programa)
5. <leader>d2   →  step over linha por linha
```

---

**Se quiser usar `lldb` em vez de `gdb`** (melhor no macOS):

```lua
dap.adapters.lldb = {
  type = "executable",
  command = "/usr/bin/lldb-dap", -- ou lldb-vscode dependendo da versão
  name = "lldb",
}

dap.configurations.c = {
  {
    type = "lldb",
    request = "launch",
    name = "Launch file",
    program = function()
      return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
    end,
    cwd = "${workspaceFolder}",
    stopOnEntry = false,
  },
}

dap.configurations.cpp = dap.configurations.c
```



Sim, todas têm suporte. Uma por uma:

---

**Lua** — já tens o plugin nas dependências (`one-small-step-for-vimkind`):
```lua
dap.adapters.nlua = function(callback, config)
  callback({ type = "server", host = config.host or "127.0.0.1", port = config.port or 8086 })
end

dap.configurations.lua = {
  {
    type = "nlua",
    request = "attach",
    name = "Attach to running Neovim instance",
    host = "127.0.0.1",
    port = 8086,
  },
}
```

---

**Go** — via `delve` (já tens no `ensure_installed`):
```lua
dap.adapters.delve = {
  type = "server",
  port = "${port}",
  executable = {
    command = "dlv",
    args = { "dap", "-l", "127.0.0.1:${port}" },
  },
}

dap.configurations.go = {
  {
    type = "delve",
    name = "Debug",
    request = "launch",
    program = "${file}",
  },
  {
    type = "delve",
    name = "Debug test",
    request = "launch",
    mode = "test",
    program = "${file}",
  },
  {
    type = "delve",
    name = "Debug Package",
    request = "launch",
    program = "${fileDirname}",
  },
}
```

---

**Rust** — via `codelldb` (já tens no mason `ensure_installed`):
```lua
dap.adapters.codelldb = {
  type = "server",
  port = "${port}",
  executable = {
    command = vim.fn.stdpath("data") .. "/mason/bin/codelldb",
    args = { "--port", "${port}" },
  },
}

dap.configurations.rust = {
  {
    type = "codelldb",
    request = "launch",
    name = "Launch file",
    program = function()
      return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/target/debug/", "file")
    end,
    cwd = "${workspaceFolder}",
    stopOnEntry = false,
  },
}
```

---

**Java** — via `java-debug` (precisa do nvim-java ou jdtls):
```lua
dap.adapters.java = function(callback)
  callback({
    type = "server",
    host = "127.0.0.1",
    port = 5005,
  })
end

dap.configurations.java = {
  {
    type = "java",
    request = "attach",
    name = "Debug (attach) - Remote",
    hostName = "127.0.0.1",
    port = 5005,
  },
}
```
Java é especial — o jdtls gerencia o debug automaticamente se usares `nvim-java` ou `nvim-jdtls`.

---

**TypeScript** — via `js-debug-adapter` (instala pelo mason):
```lua
dap.adapters["pwa-node"] = {
  type = "server",
  host = "127.0.0.1",
  port = "${port}",
  executable = {
    command = vim.fn.stdpath("data") .. "/mason/bin/js-debug-adapter",
    args = { "${port}" },
  },
}

dap.configurations.typescript = {
  {
    type = "pwa-node",
    request = "launch",
    name = "Launch file",
    program = "${file}",
    cwd = "${workspaceFolder}",
    sourceMaps = true,
    skipFiles = { "<node_internals>/**" },
    resolveSourceMapLocations = {
      "${workspaceFolder}/**",
      "!**/node_modules/**",
    },
  },
  {
    type = "pwa-node",
    request = "attach",
    name = "Attach to process",
    processId = require("dap.utils").pick_process,
    cwd = "${workspaceFolder}",
    sourceMaps = true,
  },
}

-- JavaScript usa as mesmas configs
dap.configurations.javascript = dap.configurations.typescript
```

---

**Adiciona no mason `ensure_installed`:**
```lua
ensure_installed = {
  "delve",        -- Go
  "codelldb",     -- Rust / C / C++
  "debugpy",      -- Python
  "js-debug-adapter", -- TypeScript / JavaScript
},
```

---

**Resumo de pré-requisitos:**

| Linguagem | Adapter | Instala via |
|---|---|---|
| Lua | nlua | já tens o plugin |
| Go | delve | `go install github.com/go-delve/delve/cmd/dlv@latest` |
| Rust | codelldb | mason |
| Java | java-debug | nvim-java cuida |
| TypeScript | js-debug-adapter | mason |





# Couldn't connect to 127.0.0.1:8086: ECONNREFUSED


Esse erro significa que nada está escutando na porta 8086
— você precisa **iniciar o servidor** antes de fazer attach.

**O fluxo correto pra debugar Lua/Neovim:**

**1. Na instância do nvim que você quer debugar**, inicia o servidor:
```lua
-- num buffer qualquer, executa:
:lua require("osv").launch({ port = 8086 })
```
Ou adiciona um keymap:
```lua
vim.keymap.set("n", "<leader>dl", function()
  require("osv").launch({ port = 8086 })
end, { desc = "Debug: Launch Lua server" })
```

**2. Na segunda instância do nvim** (seu debugger), faz attach:
```
<leader>dc  →  escolhe "Attach to running Neovim instance"
```

---

**Na prática você precisa de dois nvim abertos:**

```
nvim A  →  :lua require("osv").launch({port = 8086})
nvim B  →  <leader>dc (attach na porta 8086)
```

---

**Pra debugar plugins/scripts sem segunda instância**, usa `run_this` do osv:

```lua
vim.keymap.set("n", "<leader>dL", function()
  require("osv").run_this()
end, { desc = "Debug: Run current Lua file" })
```

Isso executa o arquivo Lua atual com o debugger embutido, sem precisar de segunda instância.



Usa o codepoint também pra ficar consistente:

```lua
{ key = "<leader>db", func = dap.toggle_breakpoint, icon = "\u{F111}", desc = "Toggle Breakpoint" },  -- nf-fa-circle
```

Ou se quiser um ícone mais semântico de breakpoint:

```lua
"\u{F0E77}"  -- nf-md-circle-medium
"\u{F111}"   -- nf-fa-circle
"\u{F04D2}"  -- nf-md-map-marker
"\u{F0A2E}"  -- nf-md-bullseye
```

Testa no nvim:
```lua
:lua print("\u{F0A2E}")  -- bullseye, mais semântico pra breakpoint
```


**Python:**

```python
# debug_test.py
def soma(a, b):
    resultado = a + b
    return resultado

def main():
    x = 10
    y = 20
    z = soma(x, y)
    print(f"Resultado: {z}")

    lista = [1, 2, 3, 4, 5]
    total = 0
    for item in lista:
        total += item

    print(f"Total: {total}")

if __name__ == "__main__":
    main()
```

**C:**

```c
/* debug_test.c */
#include <stdio.h>

int soma(int a, int b) {
    int resultado = a + b;
    return resultado;
}

int main() {
    int x = 10;
    int y = 20;
    int z = soma(x, y);
    printf("Resultado: %d\n", z);

    int lista[] = {1, 2, 3, 4, 5};
    int total = 0;
    for (int i = 0; i < 5; i++) {
        total += lista[i];
    }

    printf("Total: %d\n", total);

    return 0;
}
```

---

**Pra C, compila antes:**
```bash
gcc -g -o debug_test debug_test.c
```

---

**Fluxo:**
```
1. abre o arquivo no nvim
2. <leader>db   →  coloca breakpoint na linha do  z = soma(x, y)
3. <leader>dc   →  inicia o debug
4. <leader>d1   →  step into (entra na função soma)
5. <leader>d2   →  step over (vai linha por linha)
6. observa as variáveis mudando na UI do dap-ui
```


posso usar n como next, igual ao gdb.

