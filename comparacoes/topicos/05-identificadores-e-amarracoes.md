# 05 — Identificadores e amarrações

## Pergunta que o tópico responde
Quais são as regras de identificadores, declarações, definições, inferência e amarrações (*bindings*) em Smalltalk e Kotlin, e como essas escolhas se comparam?

> Este tópico trata das **linguagens**. Quando o comportamento observado depende da implementação analisada

## 1. Como o Smalltalk trata identificadores e amarrações

**Identificadores e declarações.** No Smalltalk, não há declaração explícita de tipo para variáveis: o tipo
pertence ao objeto referenciado no momento, não ao nome da variável [Kay93, seção IV; GNU-Guia].
Variáveis temporárias de método ou bloco costumam aparecer delimitadas por barras verticais (`| ... |`),
e variáveis de instância ou de classe são declaradas no escopo da classe/esquema correspondente, com
convenções de escrita (como iniciais em maiúscula para classes/globais e minúscula para variáveis de
instância e temporárias) [GNU-Guia; GNU-Classes].

**Amarração de tipos e métodos.** Como o modelo é baseado em objetos e envio de mensagens [Kay93, seção IV],
a associação entre um nome de variável e o objeto atual ocorre em tempo de execução (com reatribuição
via `:=` em contextos permitidos), e a resolução do método correspondente a uma mensagem ocorre de forma
dinâmica em tempo de execução (*late binding*) sobre o objeto receptor [Kay93; GNU-Guia].

## 2. Como o Kotlin trata identificadores e amarrações

**Identificadores, declarações e inferência.** O Kotlin exige declaração explícita da natureza da variável
com `val` (somente leitura na referência) ou `var` (mutável), podendo omitir ou explicitar a anotação de
tipo quando há inferência estática a partir do contexto ou da expressão inicializadora [KSpec, introdução;
KDocs-Controle].

**Amarração estática e dinâmica.** Na linguagem, a amarração de tipo às expressões e variáveis é verificada
estaticamente pelo compilador antes da execução [KSpec, introdução]. Em chamadas de métodos/funções, a
resolução estática define as assinaturas válidas em tempo de compilação, enquanto métodos sobrescritos em
hierarquias de classes passam por despacho dinâmico em tempo de execução na implementação da JVM [KSpec].

## 3. Diferenças
| Aspecto                | Smalltalk                                                              | Kotlin                                                                   |
|---                     |---                                                                     |---                                                                       |
| Tipagem de variáveis   | Sem anotação de tipo; tipo pertence ao objeto em execução              | Tipagem estática; declaração com `val`/`var` e inferência de tipo [KSpec] |
| Reatribuição de nome   | Variável pode referenciar objetos de classes distintas ao longo do tempo | `var` permite reatribuir valores compatíveis com o tipo estático; `val` impede reatribuição |
| Resolução de operação  | Envio de mensagem resolvido dinamicamente no receptor [Kay93]          | Verificação estática de tipos/assinaturas; despacho dinâmico quando aplicável [KSpec] |
| Papel das convenções   | Convenções de nome/estilo são parte central da leitura do código       | Palavras-chave (`val`, `var`, `fun`, `class`) e regras do compilador estruturam as definições |

## 4. Decisões de projeto que explicam as diferenças
- **Smalltalk:** manter a identidade e o comportamento atrelados ao objeto e à troca de mensagens, sem impor
  declarações estáticas de tipo no código [Kay93, seção IV].
- **Kotlin:** apoiar-se em amarrações estáticas verificáveis em tempo de compilação, combinadas com inferência
  de tipo, para dar produtividade sem abrir mão da segurança na base de código [JB11; KSpec, introdução].

## 5. Consequências e trade-offs

### Comparação A: amarração dinâmica de tipo e mensagem vs. amarração estática com inferência

**Mecanismo**
- Smalltalk: variáveis sem tipo estático; o objeto em tempo de execução determina como responde à mensagem [Kay93; GNU-Guia].
- Kotlin: variáveis e expressões com tipo estático (explícito ou inferido) checado pelo compilador [KSpec].

**Decisão de projeto**
- Smalltalk: priorizar flexibilidade do modelo de objetos e simplicidade sintática sem declarações de tipo [Kay93].
- Kotlin: priorizar detecção precoce de incompatibilidades de tipo com inferência para reduzir verbosidade [JB11; KSpec].

**Vantagem**
- Smalltalk: permite que uma mesma variável receba instâncias de tipos diferentes em momentos distintos sem
  exigir superclasse comum pré-declarada [Kay93; GNU-Guia].
- Kotlin: identifica inconsistências de tipo antes da execução e mantém o código conciso quando o tipo é
  inferível [KSpec].

**Desvantagem**
- Smalltalk: incompatibilidades de tipo ou mensagens não suportadas só aparecem quando o fluxo é executado [Kay93; GNU-Guia].
- Kotlin: reatribuir um valor de tipo incompatível ou violar a imutabilidade de `val` gera erro de compilação [KSpec].

**Trade-off**
- Smalltalk: flexibilidade dinâmica e concisão sem anotações × detecção de erros apenas em execução.
- Kotlin: segurança estática e clareza de contratos × rigidez de tipos impostas em tempo de compilação.

### Comparação B: tempo de amarração (compilação/definição vs. execução)

**Mecanismo**
- Smalltalk: amarração tardia (*late binding*) da mensagem ao método no objeto receptor em execução [Kay93; GNU-Guia].
- Kotlin: amarração estática de tipos e assinaturas em tempo de compilação, com despacho dinâmico na execução
  quando há polimorfismo de subtipo [KSpec].

**Decisão de projeto**
- Smalltalk: tratar toda interação como envio de mensagem a objetos [Kay93].
- Kotlin: transferir parte da validação para o compilador antes de rodar o programa [JB11; KSpec].

**Vantagem**
- Smalltalk: alto desacoplamento entre emissor da mensagem e implementação concreta do método [Kay93; GNU-Guia].
- Kotlin: maior previsibilidade e garantia de que chamadas incompatíveis não cheguem à execução [KSpec].

**Desvantagem**
- Smalltalk: possível erro em tempo de execução se o receptor não entender a mensagem enviada (`doesNotUnderstand:`) [GNU-Guia].
- Kotlin: exige satisfazer as restrições de tipo e mutabilidade já durante a compilação [KSpec].

**Trade-off**
- Smalltalk: adaptabilidade dinâmica em tempo de execução × garantia estática prévia.
- Kotlin: verificação antecipada pelo compilador × menor liberdade para trocar tipos livremente na mesma variável.

## Experimento
- **Objetivo / conceito testado:** comparar a amarração dinâmica de tipos em tempo de execução no GNU Smalltalk 3.2.5
  (onde uma mesma variável temporária recebe objetos de classes distintas) com a tipagem estática e inferência
  em Kotlin 2.4.21 (`var` restrito ao tipo inferido `Int` e `val` impedindo nova atribuição na referência).
- **Arquivos:** `linguagem-historica/escopo/05-identificadores-e-amarracoes.st` e `linguagem-contemporanea/escopo/05-identificadores-e-amarracoes.kt`.
- **Entrada:**
  - GNU Smalltalk: atribuição sequencial do inteiro `42` e da cadeia `'quarenta e dois'` à mesma variável temporária `item`, consultando `item class` em cada etapa.
  - Kotlin: declaração de `var dado = 42` (inferido como `Int`), soma `dado = dado + 8` e declaração de `val fixo = "identificador estavel"` (com tentativas comentadas de reatribuição incompatível `dado = "quarenta e dois"` e mutação de `fixo`).
- **Saída observada (GNU Smalltalk 3.2.5 — `05-identificadores-e-amarracoes.st`):**
  ```text
  Primeiro valor: 42 (classe: SmallInteger)
  Segundo valor: quarenta e dois (classe: String)

  Saída observada (Kotlin 2.4.21 — 05-identificadores-e-amarracoes.kt):

Plaintext
Valor inicial (Int): 42
Apos soma (Int): 50
Fixo (val): identificador estavel
(Ao descomentar dado = "quarenta e dois" ou fixo = "outro valor", o compilador kotlinc rejeita o programa antes da execução por incompatibilidade de tipo ou tentativa de reatribuir um val.)

Análise comparativa do experimento: o experimento confirma que, em Smalltalk, o identificador não carrega tipo estático — o mesmo nome item passa de SmallInteger para String sem restrição em tempo de execução. Já em Kotlin, a inferência estática fixa dado como Int na declaração e val bloqueia reatribuições de referência, transferindo a validação para o compilador antes da execução.

Dependência de versão/implementação: resultados válidos para GNU Smalltalk 3.2.5 e Kotlin 2.4.21 na JVM.