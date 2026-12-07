# 02 — Paradigmas

## Pergunta que o tópico responde
Quais paradigmas cada linguagem suporta, qual predomina e até que ponto cada uma é multiparadigma?

> Este tópico trata das **linguagens**. As diferenças que dependem da implementação (GNU Smalltalk 3.2.5;
> Kotlin 2.4.21 na JVM) aparecem no tópico 03.

## 1. Como o Smalltalk trata os paradigmas

**Paradigma predominante: orientação a objetos pura, por troca de mensagens.** Segundo Kay, a existência
da linguagem se deve à ideia de que tudo que se pode descrever pode ser representado pela composição recursiva de
um único tipo de bloco de construção, que esconde estado e processo dentro de si e só é acessado pela troca de
mensagens [Kay93, Introdução]. Kay resume o modelo em ideias como: tudo é objeto; objetos se comunicam por
mensagens; cada objeto tem memória própria; todo objeto é instância de uma classe, que também é um objeto
[Kay93, seção IV]. Ele afirma que as três primeiras (a visão "de fora") não precisaram de modificação ao longo das
versões, enquanto as outras três (a visão "de dentro") foram ajustadas em toda versão [Kay93, seção IV]. Kay também
classifica o Smalltalk como uma "cristalização de estilo", em oposição às linguagens que são uma "aglutinação de
características" [Kay93, Introdução].

**Elementos imperativos.** Dentro de um método, o código é uma sequência de comandos com atribuição; o tutorial do
GNU Smalltalk mostra métodos que atualizam variáveis de instância com `:=` [GNU-Guia, tutorial, "Code blocks (I)"].
Kay, porém, defende que os objetos devem ser vistos como lugares de comportamentos de mais alto nível, e não de
manipulação de estado por atribuição [Kay93, seção IV, "Object-oriented Style"].

**Elementos funcionais.** Blocos de código são objetos (a biblioteca de classes tem a classe `BlockClosure`)
[GNU-Classes], podem ser passados como argumento e podem receber argumentos [GNU-Guia, tutorial, "Code blocks"].
Kay descreve as instâncias do Smalltalk-72 como "uma espécie de closure" [Kay93, seção IV].

**Controle de fluxo como mensagem.** As construções condicionais não fazem parte da linguagem; são
um comportamento definido na classe `Boolean`, que executa ou não o bloco recebido conforme seu valor de verdade
[GNU-Guia, tutorial, "Conditions and decision making"].

**É multiparadigma?** O projeto é de um paradigma só. Estilos que lembram o imperativo e o funcional aparecem
**dentro** do modelo de objetos (métodos com atribuição, blocos que são objetos), e não como paradigmas
adicionais da linguagem.

## 2. Como o Kotlin trata os paradigmas

**Multiparadigma declarado.** A especificação descreve o Kotlin como uma linguagem orientada a objetos que também
tem muitos elementos de programação funcional; do lado OO, ela cita subtipagem nominal e polimorfismo paramétrico
com limites e variância em local misto [KSpec, introdução]. A mesma introdução diz que a linguagem foi inspirada
em Java, Scala, C# e Groovy [KSpec, introdução].

**Funcional.** Funções são de primeira classe: podem ser guardadas em variáveis e estruturas de dados, passadas
como argumento e devolvidas por outras funções. A linguagem tem tipos de função, como `(Int) -> String`,
expressões lambda e funções de ordem superior, como `fold` [KDocs-Lambdas].

**Imperativo.** Há laços `for`, `while` e `do-while` e variáveis mutáveis (`var`) alteradas dentro deles
[KDocs-Controle, "Conditions and loops"; tour de controle de fluxo].

**Estilo orientado a expressões.** `if` e `when` podem ser usados como expressões e produzir um valor; como
expressão, `if` exige `else` e `when` precisa cobrir todos os casos, com erro de compilação caso contrário
[KDocs-Controle].

## 3. Diferenças
| Aspecto                | Smalltalk                                           | Kotlin                                                                                        |
|---                     |---                                                  |---                                                                                            |
| Paradigma predominante | Orientação a objetos pura; tudo é objeto [Kay93]    | OO com muitos elementos funcionais [KSpec]                                                    |
| Natureza               | Um único modelo                                     | Multiparadigma declarado                                                                      |
| Estilo imperativo      | Comandos e atribuição dentro dos métodos            | Laços e variáveis mutáveis da linguagem                                                       |
| Estilo funcional       | Blocos (objetos) passados em mensagens              | Funções de primeira classe, tipos de função, lambdas                                          |
| Controle de fluxo      | Mensagens enviadas a objetos, com blocos [GNU-Guia] | Construções `if`, `when`, `for`, `while`; `if` e `when` podem ser expressões [KDocs-Controle] |

## 4. Decisões de projeto que explicam as diferenças
- **Smalltalk:** buscar um único bloco de construção, recursivo, em vez de acumular recursos separados
  [Kay93, Introdução]. É a lógica da "cristalização de estilo".
- **Kotlin:** ser pragmático. A especificação diz que muitas decisões de projeto foram e são guiadas pelo quanto
  são úteis ao dia a dia de quem programa [KSpec, introdução]. O objetivo de convivência com Java
  [JB11, tópico 1] reforça combinar estilos já conhecidos.

## 5. Consequências e trade-offs
Aqui analisamos como a escolha de paradigma em cada linguagem repercute em legibilidade, facilidade de
aprendizado, confiabilidade e flexibilidade.

### Comparação A: o paradigma central de cada linguagem

**Mecanismo**
- Smalltalk: modelo único de objetos e envio de mensagens, no qual classes e blocos também são objetos [Kay93; GNU-Classes].
- Kotlin: combinação declarada de orientação a objetos, programação funcional e construções imperativas na mesma linguagem [KSpec; KDocs-Lambdas; KDocs-Controle].

**Decisão de projeto**
- Smalltalk: partir de um único bloco de construção recursivo ("cristalização de estilo") em vez de somar mecanismos isolados [Kay93, Introdução].
- Kotlin: priorizar pragmatismo e utilidade no dia a dia, apoiando-se na convivência com Java e estilos já difundidos [KSpec; JB11].

**Vantagem**
- Smalltalk: o núcleo da linguagem é pequeno e uniforme; até os condicionais são apenas comportamento de uma classe [GNU-Guia].
- Kotlin: permite combinar abstrações orientadas a objetos e funcionais (como funções de ordem superior e lambdas) conforme o problema [KSpec; KDocs-Lambdas].

**Desvantagem**
- Smalltalk: Kay relata que iniciantes têm dificuldade com projeto orientado a objetos e com herança [Kay93, seção IV].
- Kotlin: a coexistência de múltiplos estilos aumenta o repertório de construções da linguagem e exige mais critérios da equipe para manter consistência de estilo no código.

**Trade-off**
- Smalltalk: uniformidade e ortogonalidade × curva de aprendizado do modelo puramente orientado a objetos [Kay93; GNU-Guia].
- Kotlin: flexibilidade e pragmatismo no dia a dia × maior variedade de formas de expressar uma mesma solução.

### Comparação B: controle de fluxo, como exemplo concreto do paradigma
(Detalhado nos tópicos 15 e 16.)

**Mecanismo**
- Smalltalk: mensagens como `ifTrue:`/`ifFalse:` enviadas a valores booleanos, recebendo blocos como argumento [GNU-Guia].
- Kotlin: construções `if`, `when`, `for`, `while` e `do-while`, com `if` e `when` podendo atuar como expressões [KDocs-Controle].

**Decisão de projeto**
- Smalltalk: não criar sintaxe própria de condicional; reaproveitar o envio de mensagens e blocos de código [Kay93; GNU-Guia].
- Kotlin: oferecer construções explícitas de controle de fluxo e permitir que `if` e `when` produzam valor quando usados como expressão [KDocs-Controle].

**Vantagem**
- Smalltalk: menos construções sintáticas especiais no núcleo da linguagem [GNU-Guia].
- Kotlin: quando usados como expressão, `if` exige `else` e `when` exige cobertura exaustiva dos casos, o que o compilador verifica estaticamente [KDocs-Controle].

**Desvantagem**
- Smalltalk: o uso de mensagens e blocos para controle de fluxo pode parecer menos familiar a quem vem de linguagens com palavras reservadas dedicadas, e o custo efetivo de execução depende da implementação/otimizações.
- Kotlin: exige mais regras e palavras-chave específicas na linguagem para controle de fluxo e iteração.

**Trade-off**
- Smalltalk: simplicidade do núcleo e ortogonalidade × familiaridade imediata e eventuais custos de execução conforme a implementação.
- Kotlin: sintaxe familiar e checagem de exaustividade em expressões × maior quantidade de construções na linguagem.

## Experimento
- **Objetivo / conceito testado:** comparar o uso de paradigmas na resolução do mesmo cálculo sobre os números de `1` a `6` (soma dos quadrados dos pares e soma simples dos pares), contrastando o modelo centrado em objetos/mensagens/blocos do GNU Smalltalk com a combinação explícita de estilos funcional, imperativo e orientado a objetos do Kotlin.
- **Arquivos:** `linguagem-historica/fundamentos/02-paradigmas.st` e `linguagem-contemporanea/fundamentos/02-paradigmas.kt`.
- **Entrada:** sequência/coleção fixa de inteiros `1` a `6` (`#(1 2 3 4 5 6)` no GNU Smalltalk e `listOf(1, 2, 3, 4, 5, 6)` no Kotlin).
- **Saída observada (Kotlin — `02-paradigmas.kt`):**
  ```text
  Soma dos quadrados dos pares: 56
  Soma dos pares via objeto: 12