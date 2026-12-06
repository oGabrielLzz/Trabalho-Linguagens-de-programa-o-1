# 04 — Propriedades desejáveis

## Pergunta que o tópico responde
Como as escolhas de projeto de Smalltalk e Kotlin afetam propriedades desejáveis de uma linguagem de programação — em especial ortogonalidade, legibilidade, redigibilidade e confiabilidade?

> Este tópico trata das **linguagens**. Quando o comportamento observado depende da implementação analisada
> (**GNU Smalltalk 3.2.5** e **Kotlin 2.4.21 na JVM**), isso é indicado explicitamente.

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
| Propriedade       | Smalltalk                                                                                  |  Kotlin                                                                              |
|---                |---                                                                                         |---                                                                                  |
| Ortogonalidade    | Alta no núcleo: modelo único de objetos e mensagens sem sintaxe especial [Kay93; GNU-Guia] | Moderada/pragmática: combina múltiplos mecanismos e regras sintáticas [KSpec] |
| Legibilidade      | Mensagens com palavras-chave explícitas na chamada [Kay93, seção V]                        | Sintaxe familiar ao ecossistema JVM, com expressões e lambdas concisas [KSpec]      |
| Redigibilidade    | Núcleo pequeno e poucas regras sintáticas para memorizar [GNU-Guia]                        | Inferência de tipos e atalhos expressivos reduzem verbosidade [KSpec; KDocs-Lambdas]|
| Confiabilidade    | Encapsulamento do estado do objeto, mas checagem de mensagens em execução                  | Tipagem estática, nulidade explícita e checagem de exaustividade na compilação      |

## 4. Decisões de projeto que explicam as diferenças
- **Smalltalk:** priorizar simplicidade conceitual e uniformidade ("cristalização de estilo") para servir como meio
  de expressão e aprendizagem, evitando multiplicar regras especiais na linguagem [Kay93, Introdução e seção IV].
- **Kotlin:** priorizar produtividade prática e segurança em bases de código reais sobre a JVM, usando análise
  estática do compilador para prevenir erros comuns antes da execução [JB11; KSpec, introdução].

## 5. Consequências e trade-offs
Itens marcados como *leitura do grupo* ou *a verificar no experimento* devem ser confrontados com os testes do
repositório antes da entrega final.

### Comparação A: ortogonalidade vs. pragmatismo sintático

**Mecanismo**
- Smalltalk: envio uniforme de mensagens e blocos de código para expressar inclusive controle de fluxo [GNU-Guia].
- Kotlin: construções dedicadas da linguagem (`if`, `when`, laços, lambdas, sistema de tipos estático) [KSpec; KDocs-Controle].

**Decisão de projeto**
- Smalltalk: manter um único bloco de construção recursivo e um núcleo sintático mínimo [Kay93, Introdução].
- Kotlin: adotar recursos úteis ao dia a dia inspirados em linguagens consolidadas [KSpec, introdução].

**Vantagem**
- Smalltalk: poucas regras sintáticas e alta coerência interna; o mesmo mecanismo explica operações simples e estruturas de controle [Kay93; GNU-Guia].