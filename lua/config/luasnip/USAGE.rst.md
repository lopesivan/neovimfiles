Nesse arquivo, os **mapeamentos não ficam dentro dele**.
Esse arquivo só **registra snippets para `rst`**.

Os mapeamentos que você usa para interagir com esses snippets são os do arquivo `keymaps.lua`, que eu te separei antes.

Então o uso fica assim:

---

# O que esse arquivo cria

Ele registra snippets para o filetype `rst`:

* `jsa`
* `link`
* `head`
* `sub`
* `subsub`
* `ref`

Esses triggers só funcionam em arquivo com `filetype=rst`.

---

# Quais teclas você usa nesses snippets

Você usa estas:

* `Ctrl+k` → expandir snippet / avançar
* `Ctrl+j` → voltar
* `Ctrl+l` → próxima opção de choice
* `Ctrl+h` → opção anterior
* `Ctrl+u` → abrir seletor de choice
* `<leader><leader>L` → recarregar snippets

---

# Como usar cada snippet desse arquivo

## 1. `link`

Você digita no buffer `.rst`:

```text
link
```

Depois aperta:

```text
Ctrl+k
```

Vai expandir para:

```text
.. _cursor:
```

O cursor fica no lugar do `i(1)`.

---

## 2. `ref`

Você digita:

```text
ref
```

Depois:

```text
Ctrl+k
```

Expande para algo como:

```text
:ref:`texto <texto>`
```

Aqui entra a função `same(1)`, então o que você digitar no primeiro campo é repetido no outro.

### Exemplo

Você digita `ref`, depois `Ctrl+k`.

Vai aparecer algo do tipo:

```text
:ref:`cursor <cursor>`
```

Se você escrever:

```text
secao_principal
```

fica:

```text
:ref:`secao_principal <secao_principal>`
```

Se houver mais de um campo, `Ctrl+k` avança e `Ctrl+j` volta.

---

## 3. `head`, `sub`, `subsub`

Esses usam `function_node`, não `insert_node`.

Você digita, por exemplo:

```text
head
```

e pressiona:

```text
Ctrl+k
```

Ele expande para uma linha de `=` com o mesmo tamanho da linha anterior, porque `fill_line("=")` olha o conteúdo do buffer e repete o caractere.

Mesma ideia para:

* `sub` → usa `-`
* `subsub` → usa `^`

### Importante

Esses snippets fazem sentido quando já existe texto acima para servir de referência.

Exemplo: se a linha acima for:

```text
Título
```

e você expandir `head` na linha seguinte, ele deve gerar algo como:

```text
======
```

---

## 4. `jsa`

Esse é o mais interessante, porque usa `dynamic_node`.

Você digita:

```text
jsa
```

e aperta:

```text
Ctrl+k
```

Expande para:

```text
:js:attr:`<alguma coisa> <alguma escolha>`
```

Mais precisamente, ele monta:

```lua
":js:attr:`",
d(2, js_attr_split, { 1 }),
" <",
i(1),
">",
"`",
```

Ou seja:

* o campo `i(1)` é onde você digita um caminho, por exemplo:
  `foo.bar.baz`
* o `dynamic_node` pega esse texto e cria escolhas derivadas dele

A função:

```lua
js_attr_split(args)
```

quebra `foo.bar.baz` em opções como:

* `baz`
* `bar.baz`
* `foo.bar.baz`

---

# Como usar os mapeamentos com `jsa`

## Passo a passo

Num arquivo `.rst`, digite:

```text
jsa
```

Agora aperte:

```text
Ctrl+k
```

O snippet expande.

No campo principal, digite por exemplo:

```text
foo.bar.baz
```

Agora o `dynamic_node` gera as opções.

Para navegar nessas opções, use:

### próxima escolha

```text
Ctrl+l
```

### escolha anterior

```text
Ctrl+h
```

### seleção direta

```text
Ctrl+u
```

Então o fluxo típico é:

1. digita `jsa`
2. aperta `Ctrl+k`
3. digita `foo.bar.baz`
4. usa `Ctrl+l` / `Ctrl+h` para trocar a parte escolhida
5. usa `Ctrl+k` para continuar para o próximo campo
6. usa `Ctrl+j` se quiser voltar

---

# Resumo dos mapeamentos nesse contexto

## `Ctrl+k`

Use quando:

* digitou `link`, `ref`, `head`, `sub`, `subsub`, `jsa`
* quer expandir o snippet
* quer ir para o próximo campo

## `Ctrl+j`

Use quando:

* quer voltar para o campo anterior do snippet

## `Ctrl+l`

Use quando:

* estiver em um campo de escolha, como no `jsa`
* quiser a próxima opção

## `Ctrl+h`

Use quando:

* quiser voltar para a escolha anterior

## `Ctrl+u`

Use quando:

* estiver num `choice_node`
* quiser abrir a seleção diretamente

---

# Exemplo real com `jsa`

Suponha que você digite:

```text
jsa
```

Depois `Ctrl+k`.

No campo editável você coloca:

```text
window.document.title
```

Agora a função `js_attr_split()` cria escolhas derivadas desse valor.

Você usa:

* `Ctrl+l` para avançar nas escolhas
* `Ctrl+h` para voltar
* `Ctrl+u` para escolher diretamente
* `Ctrl+k` para seguir para o próximo nó

---

# Exemplo real com `ref`

Digite:

```text
ref
```

Depois:

```text
Ctrl+k
```

Escreva:

```text
topico1
```

O `same(1)` replica esse valor na outra posição.

Se precisar mudar de campo:

* `Ctrl+k` avança
* `Ctrl+j` volta

---

# Em uma frase

Esse arquivo define **o que os snippets fazem**;
os mapeamentos definem **como você expande, navega e escolhe dentro deles**.

Se você quiser, eu posso fazer agora uma simulação exata, tecla por tecla, de `jsa` e `ref` como ficaria na tela.

