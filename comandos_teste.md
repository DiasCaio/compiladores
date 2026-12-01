# Comandos de teste do compilador COOL → Bril

Todos os comandos rodam a partir da **raiz do repositório** (a pasta que contém `cool_compiler/`).

## Como os exemplos estão organizados

Os exemplos de `cool_compiler/examples/` ficam em pastas por assunto, na ordem da apresentação. A numeração é **corrida** entre as pastas e é a mesma dos menus: o arquivo `03_contas.cl` é o item 3 do menu.

| Pasta | Números | O que tem |
|---|---|---|
| `1_basicos/` | 01 a 09 | para começar: prints, contas, texto, variáveis, `if`, `while` e métodos |
| `2_lexico/` | 10 a 12 | tokens, maiúsculas/minúsculas, comentários e erros léxicos |
| `3_sintatico/` | 13 a 15 | precedência, construções e erros de sintaxe |
| `4_semantico/` | 16 a 21 | tipos, herança, join, tipo coringa e erros semânticos |
| `5_geracao/` | 22 a 29 | programas completos rodando no brili |
| `6_erros_execucao/` | 30 a 36 | programas que compilam sem erro, mas falham ao rodar |

## Como indicar o arquivo

Em qualquer comando, o arquivo pode ser dado de quatro jeitos, **sem precisar do caminho nem da pasta**:

| Forma | Exemplo |
|---|---|
| Nome do arquivo | `32_case_em_void.cl` |
| Nome sem o `.cl` | `32_case_em_void` |
| Só o número do menu | `32` |
| Caminho completo | `cool_compiler/examples/6_erros_execucao/32_case_em_void.cl` |

## Sumário

1. [Menus e demonstração guiada](#1-menus-e-demonstração-guiada)
2. [Uma fase completa de um arquivo](#2-uma-fase-completa-de-um-arquivo)
3. [Exemplos básicos](#3-exemplos-básicos)
4. [Análise léxica e sintática](#4-análise-léxica-e-sintática)
5. [Análise semântica](#5-análise-semântica)
6. [Geração de código](#6-geração-de-código)
7. [Erros de execução](#7-erros-de-execução)
8. [Testes automáticos](#8-testes-automáticos)
9. [Lista dos exemplos](#9-lista-dos-exemplos)

---

## 1. Menus e demonstração guiada

Menu com os exemplos, separados por pasta (digite o número e tecle Enter). Mostra a árvore com os tipos:

```powershell
python -m cool_compiler.main
```

O mesmo menu, mas compila e roda o arquivo escolhido (o menu aparece com qualquer `--fase`):

```powershell
python -m cool_compiler.main --fase executar
```

**Demonstração guiada:** menu com a descrição de cada exemplo e as **6 fases**, uma por vez, explicadas, terminando com a execução no brili. Enter avança; `d` + Enter mostra o resto sem pausas.

```powershell
python -m cool_compiler.demo
```

A demonstração de um arquivo só, sem pausas:

```powershell
python -m cool_compiler.demo --direto 28_geracao_case.cl
```

> **A demo grava o programa Bril gerado.** Cada exemplo que chega à geração deixa dois arquivos em `bril_gerado/`, com o nome do exemplo:
> - `nome.json`: o programa Bril completo (`@main`, os métodos do programa e o runtime), o que o brili lê;
> - `nome.bril`: o mesmo programa em texto, para ler no editor.
>
> Por exemplo, a demo do item 25 grava `bril_gerado/25_geracao_passo_a_passo.json`. Para gravar em outra pasta, use `--pasta X`; para não gravar nada, `--nao-salvar`. A pasta `bril_gerado/` está no `.gitignore`.

Rodar à mão o JSON que a demo gravou (sai um código de caractere por linha):

```powershell
Get-Content bril_gerado\25_geracao_passo_a_passo.json | brili     # PowerShell
brili < bril_gerado/25_geracao_passo_a_passo.json                 # bash
```

---

## 2. Uma fase completa de um arquivo

A demonstração mostra só um **resumo** de cada fase. Para ver uma fase **inteira**, use um destes comandos e troque `25_geracao_passo_a_passo.cl` pelo arquivo que quiser (ou só pelo número).

| Fase | `--fase` | O que mostra |
|---|---|---|
| Léxico | `lexico` | todos os tokens, um por linha (`#linha TIPO 'texto'`) |
| Sintático | `sintatico` | a AST completa, sem os tipos |
| Léxico + sintático | `ambas` | os tokens e depois a AST |
| Semântico | `semantico` | a AST completa com o `[tipo: ...]` de cada expressão, e os erros |
| Geração (texto) | `bril-texto` | o programa Bril completo, inclusive o runtime |
| Geração (JSON) | `bril` | o mesmo programa no formato que o brili lê |
| Execução | `executar` | a saída do programa, já traduzida em texto |
| Execução crua | `executar --bruto` | um código de caractere por linha; `-1` marca o início de um erro |

```powershell
python -m cool_compiler.main --fase lexico      25_geracao_passo_a_passo.cl
python -m cool_compiler.main --fase sintatico   25_geracao_passo_a_passo.cl
python -m cool_compiler.main --fase ambas       25_geracao_passo_a_passo.cl
python -m cool_compiler.main --fase semantico   25_geracao_passo_a_passo.cl
python -m cool_compiler.main --fase bril-texto  25_geracao_passo_a_passo.cl
python -m cool_compiler.main --fase bril        25_geracao_passo_a_passo.cl
python -m cool_compiler.main --fase executar    25_geracao_passo_a_passo.cl
python -m cool_compiler.main --fase executar --bruto 25_geracao_passo_a_passo.cl
```

> **Saída longa?** Mande para um arquivo e abra no editor (vale para qualquer fase):
>
> ```powershell
> python -m cool_compiler.main --fase bril-texto 25_geracao_passo_a_passo.cl > saida.txt
> ```

Salvar o JSON de um exemplo direto pelo `main.py`, com o nome que quiser:

```powershell
python -m cool_compiler.main --fase bril -o hello.json 01_hello_world.cl
```

Uma expressão solta, sem classe em volta (mostra a árvore só daquela expressão):

```powershell
python -m cool_compiler.main --expr "1 + 2 * 3"
```

---

## 3. Exemplos básicos

Programas pequenos para começar. Todos compilam e rodam; a saída esperada está no comentário do começo de cada arquivo e no `.esperado` ao lado.

| Arquivo | O que mostra | Saída esperada |
|---|---|---|
| `01_hello_world.cl` | o menor programa | `Hello, World.` |
| `02_soma.cl` | uma soma | `5` |
| `03_contas.cl` | as quatro operações e a precedência | `7`, `4`, `12`, `3`, `7`, `9` |
| `04_texto.cl` | `out_string`, `concat` e `length` | `Oi, turma!`, `Compiladores`, `4` |
| `05_variaveis.cl` | `let` e atribuição com `<-` | `a + b = 14`, `agora a vale 20`, `Oi, COOL` |
| `06_if_simples.cl` | `if` / `then` / `else` | `maior de idade` |
| `07_while_contando.cl` | `while` contando de 1 a 5 | `1` a `5` |
| `08_metodo_simples.cl` | uma classe com métodos | `42`, `5` |
| `09_contador.cl` | uma classe com atributo | `Valor atual: 3` |

```powershell
python -m cool_compiler.main --fase executar 01_hello_world.cl
python -m cool_compiler.main --fase executar 02_soma.cl
python -m cool_compiler.main --fase executar 03_contas.cl
python -m cool_compiler.main --fase executar 04_texto.cl
python -m cool_compiler.main --fase executar 05_variaveis.cl
python -m cool_compiler.main --fase executar 06_if_simples.cl
python -m cool_compiler.main --fase executar 07_while_contando.cl
python -m cool_compiler.main --fase executar 08_metodo_simples.cl
python -m cool_compiler.main --fase executar 09_contador.cl
```

Os básicos também servem para ver as fases com um programa pequeno, por exemplo os tokens e a árvore da soma:

```powershell
python -m cool_compiler.main --fase ambas 02_soma.cl
```

---

## 4. Análise léxica e sintática

| Arquivo | O que mostra | Esperado |
|---|---|---|
| `10_casos_de_caixa.cl` | maiúsculas e minúsculas no léxico | `False` e `TRUE` viram TYPEID; 3 erros sintáticos de propósito |
| `11_comentarios_aninhados.cl` | comentários de bloco, inclusive aninhados | nenhum erro |
| `12_erros_lexicos.cl` | erros léxicos de propósito | 3 erros léxicos; o parser roda mesmo assim |
| `13_precedencia.cl` | a tabela de precedência e a associatividade | nenhum erro |
| `14_controle_de_fluxo.cl` | `if`, `while` e blocos | nenhum erro |
| `15_erros_sintaticos.cl` | erros sintáticos de propósito e o modo pânico | 5 erros, todos de uma vez |

```powershell
python -m cool_compiler.main --fase lexico 10_casos_de_caixa.cl
python -m cool_compiler.main --fase lexico 11_comentarios_aninhados.cl
python -m cool_compiler.main 12_erros_lexicos.cl
python -m cool_compiler.main --fase sintatico 13_precedencia.cl
python -m cool_compiler.main --fase sintatico 14_controle_de_fluxo.cl
python -m cool_compiler.main 15_erros_sintaticos.cl
```

---

## 5. Análise semântica

Sem `--fase`, o padrão é a fase semântica: a árvore com `[tipo: ...]` e os erros semânticos.

| Arquivo | O que exercita | Esperado |
|---|---|---|
| `16_verificacao_de_tipos.cl` | as regras de tipo | nenhum erro |
| `17_heranca_e_dispatch.cl` | herança, sobrescrita, `SELF_TYPE` e os três tipos de dispatch | nenhum erro; repare em `Dispatch .batizar [tipo: Filhote]`, o `SELF_TYPE` em ação |
| `18_let_e_case.cl` | `let` e `case` (escopos e join) | nenhum erro |
| `19_semantica_join.cl` | o tipo de um `if` é o join dos ramos | `If [tipo: Animal]`, nenhum erro |
| `20_erros_semanticos.cl` | erros semânticos de propósito | 14 erros, todos de uma vez |
| `21_erros_tipo_coringa.cl` | o tipo coringa `<erro>` | 1 erro por variável não declarada (linhas 9 e 10) e 2 erros na linha 11, o contraexemplo |

```powershell
python -m cool_compiler.main 16_verificacao_de_tipos.cl
python -m cool_compiler.main 17_heranca_e_dispatch.cl
python -m cool_compiler.main 18_let_e_case.cl
python -m cool_compiler.main 19_semantica_join.cl
python -m cool_compiler.main 20_erros_semanticos.cl
python -m cool_compiler.main 21_erros_tipo_coringa.cl
```

---

## 6. Geração de código

COOL → Bril, executada pelo brili.

**Pré-requisitos**, ambos no `PATH`:
- `brili`: `deno install -g brili.ts`
- `bril2json` (só para validar o texto gerado): `uv tool install .` dentro de `bril-txt/`

O programa Bril em texto (formato do `bril2txt`). Comece lendo `@main` e `@Main.main`:

```powershell
python -m cool_compiler.main --fase bril-texto 01_hello_world.cl
```

Programas que rodam até o fim. Cada um tem um `.esperado` com a saída correta, ao lado do `.cl`.

| Arquivo | O que exercita | Saída esperada |
|---|---|---|
| `22_geracao_aritmetica.cl` | aritmética, comparações, `if`, `while`, `let` e `isvoid` | `22_geracao_aritmetica.esperado` |
| `23_geracao_strings.cl` | `length`, `concat`, `substr` e `=` entre Strings | `23_geracao_strings.esperado` |
| `24_geracao_objetos.cl` | objetos, atributos, herança e os três dispatches | `24_geracao_objetos.esperado` |
| `25_geracao_passo_a_passo.cl` | o programa acompanhado nos slides de geração | `au` |
| `26_geracao_poodle_herda.cl` | despacho: Poodle usa o `som()` de Cachorro | `...`, `au`, `au`, `miau` |
| `27_geracao_poodle_sobrescreve.cl` | despacho: o despachante testa Poodle primeiro | `...`, `au`, `au au fino`, `miau` |
| `28_geracao_case.cl` | `case`, boxing de Int/Bool e o ramo mais próximo | `28_geracao_case.esperado` |
| `29_geracao_self_type.cl` | `SELF_TYPE`, `new SELF_TYPE`, `copy` e `type_name` | `29_geracao_self_type.esperado` |

```powershell
python -m cool_compiler.main --fase executar 22_geracao_aritmetica.cl
python -m cool_compiler.main --fase executar 23_geracao_strings.cl
python -m cool_compiler.main --fase executar 24_geracao_objetos.cl
python -m cool_compiler.main --fase executar 25_geracao_passo_a_passo.cl
python -m cool_compiler.main --fase executar 26_geracao_poodle_herda.cl
python -m cool_compiler.main --fase executar 27_geracao_poodle_sobrescreve.cl
python -m cool_compiler.main --fase executar 28_geracao_case.cl
python -m cool_compiler.main --fase executar 29_geracao_self_type.cl
```

Programa com erro de compilação: a geração não roda. Esperado: os 14 erros semânticos e o aviso de que a geração não foi executada.

```powershell
python -m cool_compiler.main --fase executar 20_erros_semanticos.cl
```

---

## 7. Erros de execução

Todos estes programas **compilam sem erro**: o problema só aparece rodando, porque o compilador não tem como saber, por exemplo, que uma variável estará void naquele momento. O programa imprime o que deu tempo de imprimir e para com a mensagem e a linha (código de saída 2).

| Arquivo | Erro | Mensagem esperada |
|---|---|---|
| `30_dispatch_em_void.cl` | chamada de método sobre void, numa lista ligada | `1`, `2`, `3` e `dispatch em void (linha 37)` |
| `31_abort.cl` | `abort()` chamado de propósito | `abort() chamado em um objeto da classe Main` |
| `32_case_em_void.cl` | `case` sobre um valor void | `case em void (linha 8)` |
| `33_case_sem_ramo.cl` | nenhum ramo aceita a classe do valor | `case sem ramo para a classe Int (linha 6)` |
| `34_divisao_por_zero.cl` | divisão por zero | `5` e `divisao por zero (linha 6)` |
| `35_heap_esgotado.cl` | a memória acaba | `heap esgotado` |
| `36_substr_fora_dos_limites.cl` | `substr` além do fim da String | `substr fora dos limites` |

```powershell
python -m cool_compiler.main --fase executar 30_dispatch_em_void.cl
python -m cool_compiler.main --fase executar 31_abort.cl
python -m cool_compiler.main --fase executar 32_case_em_void.cl
python -m cool_compiler.main --fase executar 33_case_sem_ramo.cl
python -m cool_compiler.main --fase executar 34_divisao_por_zero.cl
python -m cool_compiler.main --fase executar 35_heap_esgotado.cl
python -m cool_compiler.main --fase executar 36_substr_fora_dos_limites.cl
```

---

## 8. Testes automáticos

Compila e roda todos os exemplos e compara com os `.esperado`. Os que têm erro de compilação de propósito aparecem como `PULADO`. Resultado atual: `31 ok, 0 falha(s)`, com 5 pulados.

```powershell
python -m cool_compiler.testar_geracao
```

---

## 9. Lista dos exemplos

| Nº | Arquivo | O que mostra | Compila? |
|---|---|---|---|
| 01 | `1_basicos/01_hello_world.cl` | o menor programa | sim |
| 02 | `1_basicos/02_soma.cl` | uma soma | sim |
| 03 | `1_basicos/03_contas.cl` | as quatro operações e a precedência | sim |
| 04 | `1_basicos/04_texto.cl` | `out_string`, `concat` e `length` | sim |
| 05 | `1_basicos/05_variaveis.cl` | `let` e atribuição | sim |
| 06 | `1_basicos/06_if_simples.cl` | `if` / `then` / `else` | sim |
| 07 | `1_basicos/07_while_contando.cl` | `while` contando de 1 a 5 | sim |
| 08 | `1_basicos/08_metodo_simples.cl` | uma classe com métodos | sim |
| 09 | `1_basicos/09_contador.cl` | uma classe com atributo | sim |
| 10 | `2_lexico/10_casos_de_caixa.cl` | maiúsculas e minúsculas no léxico | não, de propósito |
| 11 | `2_lexico/11_comentarios_aninhados.cl` | comentários de bloco, inclusive aninhados | sim |
| 12 | `2_lexico/12_erros_lexicos.cl` | erros léxicos | não, de propósito |
| 13 | `3_sintatico/13_precedencia.cl` | precedência e associatividade | sim |
| 14 | `3_sintatico/14_controle_de_fluxo.cl` | `if`, `while` e blocos | sim |
| 15 | `3_sintatico/15_erros_sintaticos.cl` | erros sintáticos e o modo pânico | não, de propósito |
| 16 | `4_semantico/16_verificacao_de_tipos.cl` | as regras de tipo | sim |
| 17 | `4_semantico/17_heranca_e_dispatch.cl` | herança e as três formas de chamar um método | sim |
| 18 | `4_semantico/18_let_e_case.cl` | `let` e `case` | sim |
| 19 | `4_semantico/19_semantica_join.cl` | o tipo de um `if` pelo join | sim |
| 20 | `4_semantico/20_erros_semanticos.cl` | 14 erros semânticos | não, de propósito |
| 21 | `4_semantico/21_erros_tipo_coringa.cl` | o tipo coringa | não, de propósito |
| 22 | `5_geracao/22_geracao_aritmetica.cl` | aritmética e controle de fluxo | sim |
| 23 | `5_geracao/23_geracao_strings.cl` | Strings | sim |
| 24 | `5_geracao/24_geracao_objetos.cl` | objetos, herança e dispatches | sim |
| 25 | `5_geracao/25_geracao_passo_a_passo.cl` | o programa acompanhado nos slides | sim |
| 26 | `5_geracao/26_geracao_poodle_herda.cl` | despacho: subclasse que herda o método | sim |
| 27 | `5_geracao/27_geracao_poodle_sobrescreve.cl` | despacho: subclasse que reescreve o método | sim |
| 28 | `5_geracao/28_geracao_case.cl` | `case` e boxing | sim |
| 29 | `5_geracao/29_geracao_self_type.cl` | `SELF_TYPE`, `copy` e `type_name` | sim |
| 30 | `6_erros_execucao/30_dispatch_em_void.cl` | erro de execução: dispatch em void | sim |
| 31 | `6_erros_execucao/31_abort.cl` | erro de execução: `abort()` | sim |
| 32 | `6_erros_execucao/32_case_em_void.cl` | erro de execução: `case` em void | sim |
| 33 | `6_erros_execucao/33_case_sem_ramo.cl` | erro de execução: `case` sem ramo | sim |
| 34 | `6_erros_execucao/34_divisao_por_zero.cl` | erro de execução: divisão por zero | sim |
| 35 | `6_erros_execucao/35_heap_esgotado.cl` | erro de execução: heap esgotado | sim |
| 36 | `6_erros_execucao/36_substr_fora_dos_limites.cl` | erro de execução: `substr` fora dos limites | sim |
