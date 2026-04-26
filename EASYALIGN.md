legal! vou usar exatamente o formato do seu comando `:'<,'>EasyAlign /:a*/` e te mostrar variações úteis para alinhar nos dois-pontos `:` (pensando em YAML/JSON, hashes etc.). Onde eu usar `[...]` são **opções** abreviadas do EasyAlign que vão depois da regex `/.../`.

## primeiro: o que significa `a*`?

No EasyAlign, a opção abreviada `a...` controla **como alinhar múltiplas ocorrências do delimitador** numa mesma linha.

* `a*` = “repetir o mesmo alinhamento” para todas as ocorrências (por padrão, alinhamento à esquerda).
* `a**` = “alternar” (ex.: esquerda-direita-esquerda…).
  Você também pode usar os parâmetros `*`, `**`, `2`, `-` **antes** do delimitador (em vez de `a*`) para dizer “alinhe em todos/alternando/2º/último”, mas manterei seu estilo com `/.../` + opções. ([UUGRN GIT Reposerver][1])

abaixo, várias receitas.

---

### básico (1º `:` à esquerda – `key: value`)

```vim
:'<,'>EasyAlign /:/
```

Equivalente ao preset `:EasyAlign :`. Bom para “`key: value`”. ([UUGRN GIT Reposerver][1])

### com espaço antes do `:` – `key : value`

```vim
:'<,'>EasyAlign /:/<l1
```

`<l1` = margem esquerda 1. (No manual aparece o preset `:<l1` para isso.) ([UUGRN GIT Reposerver][1])

### sem espaço antes do `:` (grudado à palavra)

```vim
:'<,'>EasyAlign /:/<l0
```

`<l0` = “stick\_to\_left” + margem esquerda 0 → o `:` encosta no token à esquerda. ([UUGRN GIT Reposerver][1])

### sem espaço depois do `:`

```vim
:'<,'>EasyAlign /:/r0
```

`r0` = margem direita 0. Útil para obter `key:value`. ([UUGRN GIT Reposerver][1])

### sem espaço nem antes nem depois – `key:value`

```vim
:'<,'>EasyAlign /:/<l0r0
```

Combina as duas margens. ([UUGRN GIT Reposerver][1])

### alinhar **todos** os `:` da linha (repetir)

```vim
:'<,'>EasyAlign /:a*/
```

Aqui o seu `a*` entra em ação: aplica o mesmo alinhamento a cada `:` encontrado na linha. (É similar a usar o parâmetro `*`, porém `a*` controla a estratégia de múltiplas ocorrências.) ([UUGRN GIT Reposerver][1])

### alinhar todos alternando esquerda/direita

```vim
:'<,'>EasyAlign /:a**/
```

`a**` = alternância (esq-dir-esq…). (Com o parâmetro também existe `**`, mas aqui usamos a opção.) ([UUGRN GIT Reposerver][1])

### começar na 2ª ocorrência de `:`

```vim
:'<,'>EasyAlign 2/:/
```

“2/” = alinhe em torno da 2ª ocorrência. (Funciona com regex e com delimitador preset.) ([UUGRN GIT Reposerver][1])

### alinhar no **último** `:`

```vim
:'<,'>EasyAlign -/:/
```

“-/” = última ocorrência. (Útil quando o primeiro `:` não é o interessante.) ([UUGRN GIT Reposerver][1])

### controlar o alinhamento do **próprio delimitador** quando os tokens têm tamanhos diferentes

```vim
:'<,'>EasyAlign /:/dl     " alinhamento do ':' à esquerda
:'<,'>EasyAlign /:/dc     " alinhamento do ':' centralizado
:'<,'>EasyAlign /:/dr     " alinhamento do ':' à direita (padrão)
```

Isso muda como o `:` “coluna” se comporta quando há delimitadores de tamanhos diferentes (vale para `=`, `:` etc.). ([UUGRN GIT Reposerver][1])

### controlar indentação do bloco

```vim
:'<,'>EasyAlign /:/ik     " keep (padrão)
:'<,'>EasyAlign /:/is     " usar a indentação mais rasa
:'<,'>EasyAlign /:/id     " usar a indentação mais profunda
:'<,'>EasyAlign /:/in     " sem indentação
```

`i[k|s|d|n]` ajusta a indentação final do bloco alinhado. ([UUGRN GIT Reposerver][1])

### filtrar quais linhas entram no alinhamento

```vim
:'<,'>EasyAlign /:/g/^\s*[^#]/   " só linhas que batem com o 'g/.../'
:'<,'>EasyAlign /:/v/^\s*#/      " exclui linhas que começam com '#'
```

`g/.../` e `v/.../` são filtros de linhas; isso vem da opção `filter`. ([UUGRN GIT Reposerver][1])

---

## dica rápida com o seu exemplo de Ruby

Com o trecho:

```ruby
my_hash = { :a => 1,
            :aa => 2,
            :aaa => 3 }
```

Se o alvo fosse `=>`, há um exemplo no manual mostrando como alinhar mesmo quando há um `=` “atrapalhando”: usar visual **block** ou o N-ésimo negativo. Para `:`, as receitas acima funcionam igual (ex.: `/<l0` para manter os símbolos `:a` sem espaço antes). ([UUGRN GIT Reposerver][1])

se quiser, eu pego um bloco de texto seu (YAML/JSON real ou Ruby) e mostro o resultado **antes/depois** de cada variação.

[1]: https://git.uugrn.org/sdk/dotfiles/src/commit/fde8159db6d62f10eb3aafdb6fc51c2eaa56589f/.vim/bundle/vim-easy-align/doc/easy_align.txt "dotfiles/easy_align.txt at fde8159db6d62f10eb3aafdb6fc51c2eaa56589f - dotfiles - UUGRN GIT Reposerver"



  my_hash = { :a => 1,
                :aa => 2,
    :aaa => 3 }

'<,'>EasyAlign /:/l2
'<,'>EasyAlign /:/r0
'<,'>EasyAlign /=>/

  my_hash = { :a   => 1,
              :aa  => 2,
              :aaa => 3 }

Boa! você montou uma **sequência de alinhamentos** — isso é exatamente o espírito do *EasyAlign*: aplicar em etapas para “lapidar” o resultado.
Vamos destrinchar o que acontece com o seu `my_hash`:

---

### ponto de partida

```ruby
my_hash = { :a => 1,
                :aa => 2,
    :aaa => 3 }
```

---

### 1. `:'<,'>EasyAlign /:/l2`

* alvo: `:`
* opção: `l2` → *left margin = 2*, ou seja, dois espaços à esquerda do `:`

resultado:

```ruby
my_hash = {   :a => 1,
              :aa => 2,
              :aaa => 3 }
```

agora todos os `:` estão **coluna fixa**, com 2 espaços antes.

---

### 2. `:'<,'>EasyAlign /:/r0`

* alvo: `:`
* opção: `r0` → *right margin = 0*, ou seja, nada de espaço após o `:`

resultado:

```ruby
my_hash = {   :a  => 1,
              :aa => 2,
              :aaa=> 3 }
```

percebe? o `:` ficou **colado** na palavra, sem espaço depois.

---

### 3. `:'<,'>EasyAlign /=>/`

* alvo: `=>`
* sem opções, default = alinhar delimitador e um espaço depois

resultado final:

```ruby
my_hash = {   :a   => 1,
              :aa  => 2,
              :aaa => 3 }
```

---

✅ Agora você tem exatamente aquela formatação “esticada” que queria:

* o `:` sempre na mesma coluna (por causa do passo 1 e 2),
* o `=>` alinhado em outra coluna (passo 3),
* valores bem organizados.

---

👉 detalhe: se você inverter a ordem dos passos, o resultado muda. A ideia é **trabalhar do delimitador menor (`:`) para o maior (`=>`)**.

Quer que eu monte uma **tabela comparando o resultado se você trocar a ordem** desses três comandos?


boa, você está certo — no **modo interativo** as margens se ajustam com **^L** (left\_margin) e **^R** (right\_margin). Segue a sequência exata para reproduzir aqueles três comandos usando **apenas teclas do modo interativo**:

### Alinhando seu bloco com `:` e depois com `=>` (interativo)

1. Selecione as linhas (visual linha, `V`):

```
:a => 1,
:aa => 2,
:aaa => 3
```

2. Inicie o EasyAlign:

```
ga
```

3. **Passo 1 — alinhar no `:` com l2 r0**
   No prompt `EasyAlign:`:

* Pressione **^L**, digite `2`, **Enter**  → define `left_margin = 2`
* Pressione **^R**, digite `0`, **Enter**  → define `right_margin = 0`
* Digite **`:`**  → executa o alinhamento pelo `:`

Isso fixa a coluna dos `:` com 2 espaços à esquerda e 0 à direita. (No interativo, ^L/^R ajustam margens; depois você finaliza com o delimitador.) ([GitHub][1])

4. **Passo 2 — alinhar no `=>`**
   Ainda no interativo (ele continua pedindo outro passo):

* (Opcional) volte as margens pro padrão se quiser: **^L** `1` **Enter**, **^R** `1` **Enter**
* Digite **`=`** para alinhar operadores que **contêm** `=` (isso inclui `=>`).

  > Dica: se a linha `my_hash = {` estiver na seleção, faça **`-=`** (N-ésimo “último”) para mirar o `=>` e não o `=` da atribuição; ou use regex com **^X** e digite `=>`. ([GitHub][1])

Pronto — o resultado fica:

```ruby
my_hash = {   :a   => 1,
              :aa  => 2,
              :aaa => 3 }
```

---

### Observações úteis

* **Teclas do interativo**:

  * **^L** = `left_margin` (insira número e Enter)
  * **^R** = `right_margin` (insira número e Enter)
  * **^D** = `delimiter_align` (l/c/r), **^I** = indentação, **^A** = padrão de alinhamento para múltiplos delimitadores, **←/→** ajustam “stick\_to\_left”, **↓** zera as margens. ([GitHub][1])
* **Regex no interativo**: pressione **^X** (ou ^/) e digite a expressão (ex.: `=>`) quando quiser um alvo que não tem “tecla pronta”. ([GitHub][1])
* Se você incluir a linha `my_hash = {` na seleção, dá para evitar o `=` “intruso” usando **modo visual em bloco** (`^V`) e selecionando só a coluna do `=>`, **ou** usando o N-ésimo negativo **`-=`** como acima. ([GitHub][1])

Se quiser, te mostro as mesmas etapas em **live interactive mode** (pré-visualização) — é só apertar **^P** depois do `ga` e repetir os passos; nesse modo você digita o delimitador **duas vezes** para finalizar. ([GitHub][1])

[1]: https://github.com/junegunn/vim-easy-align "GitHub - junegunn/vim-easy-align: :sunflower: A Vim alignment plugin"



Ótima! Esse é um caso clássico de **quebrar argumentos de função em múltiplas linhas**. O *vim-easy-align* ajuda, mas aqui o truque é usar **regex como delimitador**.

---

### Passo a passo com *EasyAlign*

1. Coloque o cursor dentro da linha do `foo(...)`.

2. Selecione a linha inteira (`V`).

3. Rode o EasyAlign com vírgula como delimitador:

   ```vim
   :'<,'>EasyAlign /,/
   ```

---

### O que acontece

* **Entrada**:

  ```c
  int foo(float a1, int a2, double a3, struct arg a4)
  ```

* **Saída**:

  ```c
  int foo(float a1, 
          int a2, 
          double a3, 
          struct arg a4)
  ```

---

### Por que funciona?

* O delimitador é a vírgula `,`.
* O *EasyAlign* quebra cada argumento em uma nova linha e **alinha o texto depois da vírgula**.
* O parêntese de abertura `(` fica preso na mesma linha do primeiro argumento.
* Os argumentos seguintes ficam alinhados na coluna onde estava a vírgula original.

---

### Variações úteis

* Se você quiser **sem espaço antes da vírgula**:

  ```vim
  :'<,'>EasyAlign /,/r0
  ```

  Resultado:

  ```c
  int foo(float a1,
          int a2,
          double a3,
          struct arg a4)
  ```

* Se preferir **colocar a vírgula no começo da linha seguinte** (estilo Lisp):

  ```vim
  :'<,'>EasyAlign /,/l0
  ```

  Resultado:

  ```c
  int foo(float a1
        , int a2
        , double a3
        , struct arg a4)
  ```

---

👉 Quer que eu monte uma **tabelinha comparativa** mostrando antes/depois para `/,/`, `/,/r0` e `/,/l0`?

