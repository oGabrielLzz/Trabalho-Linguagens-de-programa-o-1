# 04 — Propriedades desejáveis

## Pergunta que o tópico responde
Como as escolhas de projeto de Smalltalk e Kotlin afetam propriedades desejáveis de uma linguagem de programação — em especial ortogonalidade, legibilidade, redigibilidade e confiabilidade?

> Este tópico trata das **linguagens**. Quando o comportamento observado depende da implementação analisada

## 1. Como o Smalltalk trata as propriedades desejáveis

**Ortogonalidade.** O núcleo do Smalltalk apoia-se em um conjunto reduzido de regras uniformes: tudo é objeto,
toda computação ocorre por envio de mensagens e até estruturas condicionais são definidas como métodos na
classe `Boolean` em vez de construções sintáticas isoladas [Kay93, seção IV; GNU-Guia, tutorial, "Conditions and decision making"].
Essa uniformidade evita exceções especiais na gramática da linguagem.

**Legibilidade e redigibilidade.** Os seletores com palavras-chave intercaladas aos argumentos (como `ifTrue:ifFalse:`)
funcionam como rótulos explícitos para o papel de cada parâmetro na própria chamada [Kay93, seção V; GNU-Guia].
Por outro lado, Kay observa que, embora o núcleo seja enxuto, iniciantes encontram dificuldade em dominar o
estilo de projeto orientado a objetos e o uso adequado de herança [Kay93, seção IV].

**Confiabilidade.** Variáveis não possuem declaração estática de tipo e o vínculo entre mensagem e método ocorre
em tempo de execução (*late binding*), de modo que incompatibilidades de mensagem ou valores ausentes (`nil`)
se manifestam durante a execução [Kay93, seção IV; GNU-Guia]. O isolamento do estado interno de cada objeto —
acessível apenas por mensagens — protege a representação contra acesso direto externo [Kay93, Introdução].

## 2. Como o Kotlin trata as propriedades desejáveis

**Confiabilidade.** A especificação define o Kotlin como uma linguagem de tipagem estática que busca auxiliar o
desenvolvimento cotidiano [KSpec, introdução]. Recursos como verificação estática de tipos, controle de nulidade
no sistema de tipos e exigência de exaustividade em expressões `when` e `if` com valor detectam diversas falhas
ainda em tempo de compilação [KSpec; KDocs-Controle].

**Legibilidade e redigibilidade.** A linguagem oferece inferência de tipos, expressões orientadas a valor (`if`,
`when`), lambdas e funções de ordem superior para reduzir código repetitivo, mantendo construções familiares a
quem já programa em linguagens como Java, C# ou Scala [KSpec, introdução; KDocs-Lambdas; KDocs-Controle].

**Ortogonalidade.** Por combinar orientação a objetos, elementos funcionais e construções imperativas de forma
pragmática [KSpec, introdução], o Kotlin inclui regras e formas sintáticas específicas para cada recurso (por
exemplo, distinção entre `if`/`when` como comando e como expressão, e regras próprias para tipos anuláveis e
não anuláveis) [KDocs-Controle].

## 3. Diferenças
| Propriedade       | Smalltalk                                                                                  | Kotlin                                                                               |
|---                |---                                                                                         |---                                                                                   |
| Ortogonalidade    | Alta no núcleo: modelo único de objetos e mensagens sem sintaxe especial [Kay93; GNU-Guia] | Moderada/pragmática: combina múltiplos mecanismos e regras sintáticas [KSpec]          |
| Legibilidade      | Mensagens com palavras-chave explícitas na chamada [Kay93, seção V]                        | Sintaxe familiar ao ecossistema JVM, com expressões e lambdas concisas [KSpec]        |
| Redigibilidade    | Núcleo pequeno e poucas regras sintáticas para memorizar [GNU-Guia]                        | Inferência de tipos e atalhos expressivos reduzem verbosidade [KSpec; KDocs-Lambdas] |
| Confiabilidade    | Encapsulamento do estado do objeto, mas checagem de mensagens em execução                  | Tipagem estática, nulidade explícita e checagem de exaustividade na compilação        |

## 4. Decisões de projeto que explicam as diferenças
- **Smalltalk:** priorizar simplicidade conceitual e uniformidade ("cristalização de estilo") para servir como meio
  de expressão e aprendizagem, evitando multiplicar regras especiais na linguagem [Kay93, Introdução e seção IV].
- **Kotlin:** priorizar produtividade prática e segurança em bases de código reais sobre a JVM, usando análise
  estática do compilador para prevenir erros comuns antes da execução [JB11; KSpec, introdução].

## 5. Consequências e trade-offs

### Comparação A: ortogonalidade vs. pragmatismo sintático

**Mecanismo**
- Smalltalk: envio uniforme de mensagens e blocos de código para expressar inclusive controle de fluxo [GNU-Guia].
- Kotlin: construções dedicadas da linguagem (`if`, `when`, laços, lambdas, sistema de tipos estático) [KSpec; KDocs-Controle].

**Decisão de projeto**
- Smalltalk: manter um único bloco de construção recursivo e um núcleo sintático mínimo [Kay93, Introdução].
- Kotlin: adotar recursos úteis ao dia a dia inspirados em linguagens consolidadas [KSpec, introdução].

**Vantagem**
- Smalltalk: poucas regras sintáticas e alta coerência interna; o mesmo mecanismo explica operações simples e estruturas de controle [Kay93; GNU-Guia].
- Kotlin: maior expressividade direta e sintaxe familiar para tarefas comuns, com apoio do compilador na validação estática [KSpec; JB11].

**Desvantagem**
- Smalltalk: a curva de aprendizado do estilo puramente orientado a objetos e o uso de mensagens para controle de fluxo podem exigir adaptação [Kay93, seção IV].
- Kotlin: mais regras e construções específicas na linguagem do que em um núcleo minimalista baseado apenas em envio de mensagens [KSpec; KDocs-Controle].

**Trade-off**
- Smalltalk: uniformidade e simplicidade do núcleo × curva de aprendizado do estilo puro em objetos e mensagens.
- Kotlin: pragmatismo e clareza em bases maiores × maior variedade de regras e construções sintáticas.

### Comparação B: verificação estática antecipada vs. flexibilidade em tempo de execução

**Mecanismo**
- Smalltalk: ausência de anotação estática de tipo e resolução dinâmica de mensagens no receptor (*late binding*) [Kay93; GNU-Guia].
- Kotlin: verificação estática de tipos, nulidade (`String?` vs. `String`) e exaustividade antes da execução [KSpec; KDocs-Controle].

**Decisão de projeto**
- Smalltalk: vincular o comportamento dinamicamente aos objetos em execução [Kay93, seção IV].
- Kotlin: capturar erros de tipo e nulidade ainda na compilação para aumentar a confiabilidade em tempo de execução [KSpec; JB11].

**Vantagem**
- Smalltalk: flexibilidade dinâmica no envio de mensagens e código enxuto sem declarações de tipo.
- Kotlin: detecção precoce de incompatibilidades de tipo e tratamento explícito de valores nulos antes de rodar [KSpec].

**Desvantagem**
- Smalltalk: incompatibilidades de tipo ou mensagens inexistentes só aparecem em tempo de execução (ex.: `doesNotUnderstand:`).
- Kotlin: exige satisfazer as regras estáticas do compilador antes de compilar com sucesso.

**Trade-off**
- Smalltalk: flexibilidade dinâmica em execução × detecção antecipada de erros pelo compilador.
- Kotlin: segurança estática prévia × maior rigidez de tipos na escrita do código.

## Experimento
- **Objetivo / conceito testado:** observar propriedades desejáveis como legibilidade, clareza na passagem de blocos/argumentos e confiabilidade (verificação estática de tipos/nulidade em Kotlin 2.4.21 vs. mensagem com palavra-chave e detecção dinâmica de mensagem não entendida em GNU Smalltalk 3.2.5).
- **Arquivos:** `linguagem-historica/fundamentos/04-propriedades-desejaveis.st` e `linguagem-contemporanea/fundamentos/04-propriedades-desejaveis.kt`.
- **Entrada:**
  - Kotlin: chamadas `formatarTamanho("Smalltalk e Kotlin")` e `formatarTamanho(null)` (e, como teste de falha estática ao descomentar, `val invalido: Int = "nao e um inteiro"`).
  - GNU Smalltalk: `valor := 10` avaliado com `(valor > 5) ifTrue: [ ... ] ifFalse: [ ... ]` (e, como teste de falha dinâmica ao descomentar, `valor metodoInexistente.`).
- **Saída observada (Kotlin 2.4.21 — `04-propriedades-desejaveis.kt`):**
  ```text
  Tamanho de 'Smalltalk e Kotlin': 18
  Tamanho de 'valor ausente': 13

Analise: 
(Ao descomentar val invalido: Int = "nao e um inteiro", o kotlinc bloqueia a compilação com erro de incompatibilidade de tipos String / Int.)

Saída observada (GNU Smalltalk 3.2.5 — 04-propriedades-desejaveis.st):

Plaintext
Valor: 10 | Classificacao: maior que cinco
(Ao descomentar valor metodoInexistente., a execução falha em tempo de execução com MessageNotUnderstood / doesNotUnderstand: #metodoInexistente.)

Análise comparativa do experimento: o exemplo em Kotlin evidencia a confiabilidade obtida pela tipagem estática e pelo tratamento explícito de nulidade (String? com operador ?:), impedindo incompatibilidades de tipo já na compilação. O exemplo em GNU Smalltalk mostra a legibilidade posicional dos seletores com palavras-chave (ifTrue: ... ifFalse: ...) e a natureza dinâmica da linguagem, em que uma mensagem inexistente só é sinalizada quando o fluxo é executado.

Dependência de versão/implementação: resultados válidos para GNU Smalltalk 3.2.5 e Kotlin 2.4.21 na JVM.