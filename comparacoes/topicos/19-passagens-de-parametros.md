# 19. Passagem de Parâmetros

## Pergunta que o tópico responde

Qual mecanismo semântico Smalltalk e Kotlin utilizam para transmitir argumentos aos subprogramas (direção, momento de avaliação e cópia de referência), e por que ambas evitam a passagem por referência clássica com mutação direta de variáveis do chamador?

## Como Smalltalk trata

Em Smalltalk, a passagem de parâmetros segue de forma estrita e uniforme o modelo de passagem por compartilhamento (pass-by-sharing), também descrito na literatura como passagem por valor de referência de objeto.

* **Mecanismo e Direção:** Como toda variável em Smalltalk armazena uma referência a um objeto na *heap*, quando uma mensagem é enviada, o valor copiado para o parâmetro formal é o **ponteiro/referência para o objeto**, e não uma cópia profunda do objeto em si. A direção é estritamente de entrada (in): o subprograma recebe acesso ao mesmo objeto que o chamador.
* **Efeitos de mutação:**
  * Se o objeto passado for **mutável** (como uma coleção `OrderedCollection` ou um objeto com variáveis de instância modificáveis) e o método enviar mensagens que alteram seu estado interno (ex.: `add:`), o chamador enxergará essa alteração.
  * Por outro lado, o parâmetro formal não pode ser reatribuído dentro do método (erro de compilação) e, mesmo se fosse copiado para uma variável temporária reatribuída, a variável original do chamador continuaria apontando para o mesmo objeto.
* **Momento da avaliação:** Smalltalk utiliza avaliação estrita (ansiosa / eager evaluation) para os argumentos de uma mensagem: todas as expressões passadas como argumentos são avaliadas **antes** do envio da mensagem ao receptor. Quando se deseja adiar a avaliação (avaliação preguiçosa / lazy), passa-se explicitamente um bloco (`[ expressao ]`), que só será avaliado se e quando receber a mensagem `value`.
* **Modos `out`/`inout` e múltiplos retornos:** Não existem parâmetros `out` ou `inout`. Para devolver múltiplos valores, retorna-se um objeto composto (como um `Array`, `Association` ou uma instância de classe própria).

## Como Kotlin (JVM) trata

Assim como Smalltalk, Kotlin utiliza passagem por valor em toda chamada de função: para tipos de referência (objetos), copia-se o valor da referência (pass-by-sharing); para tipos primitivos da JVM (como `Int`, `Double`, `Boolean` quando não encaixotados), copia-se o valor primitivo diretamente.

* **Mecanismo e Direção:** A direção é exclusivamente de entrada (in). O parâmetro formal recebe uma cópia da referência (ou do valor primitivo) e é implicitamente `val` (imutável), impedindo que o corpo da função reatribua o parâmetro formal.
* **Efeitos de mutação:**
  * Se a referência apontar para um objeto mutável (ex.: `MutableList`), alterações feitas através de seus métodos (`lista.add(99)`) afetam o objeto compartilhado com o chamador.
  * Se uma variável local receber o parâmetro e for reatribuída (`var temp = lista; temp = mutableListOf()`), a referência original do chamador permanece intacta.
  * Para tipos numéricos como `Int` (que são imutáveis), qualquer operação dentro da função produz um novo valor sem alterar a variável passada pelo chamador.
* **Momento da avaliação:** O padrão é a avaliação estrita (*eager*): os argumentos são avaliados da esquerda para a direita antes de entrar na função. A avaliação preguiçosa (*lazy*) pode ser expressa explicitamente passando uma lambda (`() -> T`) ou utilizando propriedades delegadas (`by lazy`).
* **Modos `out`/`inout` e múltiplos retornos:** Kotlin não suporta parâmetros `ref`, `out` ou `inout` (como C# ou Swift). Para retornar múltiplos valores com clareza, utiliza-se `Pair`, `Triple` ou uma `data class` com desestruturação (`val (a, b) = funcao()`).


## Diferenças

| Aspecto | Smalltalk | Kotlin |
| :--- | :--- | :--- |
| **Modelo semântico** | *Pass-by-sharing* (cópia de referência para qualquer objeto). | Passagem por valor (valor primitivo na JVM ou cópia de referência para objetos / *pass-by-sharing*). |
| **Direção dos parâmetros** | Apenas entrada (in). | Apenas entrada (in). |
| **Modos `out` / `inout`** | Inexistentes. | Inexistentes. |
| **Momento de avaliação** | Estrita (eager); avaliação sob demanda via blocos (`[ ... ]`). | Estrita (eager); avaliação sob demanda via lambdas (`{ ... }`) ou `by lazy`. |
| **Retorno de múltiplos valores** | Via coleções (`Array`) ou objetos dedicados. | Via `Pair`, `Triple` ou `data class` com desestruturação. |
| **Distinção primitivo vs. objeto** | Nenhuma: inteiros são objetos imutáveis (`SmallInteger`), passados por referência como qualquer outro objeto. | Na JVM, tipos básicos não anuláveis (`Int`) são representados como primitivos de pilha, mas o comportamento semântico de imutabilidade coincide. |

## Decisões de projeto que explicam as diferenças

1. **Segurança de Memória e Raciocínio Local (Por que ambas rejeitam `inout`/ponteiros):**
   * Linguagens mais antigas ou de baixo nível (como Pascal com `var`, C++ com `&` ou C com ponteiros) permitem que um subprograma altere diretamente qual valor/endereço uma variável do chamador aponta. Isso cria efeitos colaterais ocultos (aliasing de variáveis), dificulta a leitura isolada do código e exige ponteiros ou endereços explícitos.
   * Tanto Smalltalk quanto Kotlin optaram por eliminar modos `out`/`inout`. Ao garantir que uma chamada nunca altera a ligação (*binding*) da variável do chamador, ambas simplificam o modelo mental do programador e mantêm a segurança de memória gerenciada.
2. **Uniformidade de Objetos vs. Otimização de Máquina Virtual:**
   * Em Smalltalk, não há distinção semântica entre "passar um inteiro" e "passar uma lista": ambos são objetos passados por referência compartilhada, e o inteiro simplesmente não possui métodos que mutem seu estado interno.
   * Em Kotlin, embora a semântica observável para o programador seja idêntica, o compilador mapeia tipos básicos não anuláveis (como `Int`) para tipos primitivos da JVM sempre que possível, evitando alocação desnecessária na *heap* sem quebrar a consistência da linguagem.
3. **Controle Explícito de Avaliação Preguiçosa:**
   * Em vez de adotar *call-by-name* ou avaliação preguiçosa implícita (como Haskell), que tornam o momento de execução de efeitos colaterais imprevisível, ambas escolhem a avaliação estrita por padrão e oferecem cidadãos de primeira classe (blocos em Smalltalk, lambdas em Kotlin) quando o adiamento é intencional.

## Consequências e trade-offs

* **Previsibilidade e Segurança vs. Restrição na Mutação de Variáveis:**
  * **Vantagem compartilhada (Smalltalk e Kotlin):** Alta confiabilidade e legibilidade. Ao ler `funcao(x)` ou `obj mensagem: x`, o programador tem certeza absoluta de que `x` continuará apontando para o mesmo objeto ou valor após a chamada. Além disso, tornar os parâmetros formais imutáveis evita bugs acidentais de reatribuição local.
  * **Desvantagem:** Quando um algoritmo realmente precisa produzir dois resultados ou atualizar um contador/estado simples passado como argumento, não é possível usar um parâmetro `inout` leve; é necessário alocar um objeto envoltório (*wrapper*), retornar uma tupla/coleção ou mutar um atributo de um objeto existente.
* **Uniformidade vs. Custo de Abstração:**
  * **Vantagem do Smalltalk:** **Ortogonalidade** total — uma única regra (*tudo é referência a objeto*) explica todos os casos, sem exceções entre tipos primitivos e tipos de referência.
  * **Vantagem do Kotlin:** Melhor **eficiência** de memória e CPU em operações numéricas intensivas na JVM, além de recursos sintáticos modernos (como desestruturação de `Pair` e `data class`) que tornam o retorno de múltiplos valores muito mais legível e seguro em tipo do que retornar arrays heterogêneos em Smalltalk.
* **Trade-off central:** Ambas abrem mão da flexibilidade de mutação direta de variáveis do chamador (`inout`) em favor da segurança, simplicidade semântica e ausência de efeitos colaterais ocultos na ligação de variáveis.

## Experimento

* **Saída observada:**
  * Lista antes da chamada: `[1, 2]` → Lista após `adicionarItem`: `[1, 2, 99]` (mutação visível no chamador em ambas).
  * Inteiro `n` antes da chamada: `10` → Inteiro `n` após `tentarDobrar`: `10` (inalterado em ambas).
  * Observação relevante: Comprova-se na prática o comportamento de *pass-by-sharing* — a referência é compartilhada (permitindo mutar o estado interno de coleções mutáveis), mas a ligação da variável original do chamador não pode ser alterada pelo subprograma.

## Referências

* GOLDBERG, Adele; ROBSON, David. *Smalltalk-80: The Language and its Implementation*. Reading, MA: Addison-Wesley, 1983. (Capítulo 2 e Capítulo 6: Execution).
* JETBRAINS. *Kotlin Documentation* — Functions & Destructuring Declarations. Disponível em: https://kotlinlang.org/docs/functions.html e https://kotlinlang.org/docs/destructuring-declarations.html. Acesso em: dez. 2026.
* JETBRAINS. *Kotlin Language Specification* — Function calls and parameter passing. Disponível em: https://kotlinlang.org/spec/expressions.html#call-and-property-access-expressions. Acesso em: dez. 2026.
* LISKOV, Barbara et al. *CLU Reference Manual*. Berlin: Springer-Verlag, 1981. (Definição formal da semântica de *call-by-sharing*).
* SEBESTA, Robert W. *Conceitos de Linguagens de Programação*. 11. ed. Porto Alegre: Bookman, 2018. (Capítulo 9: Subprogramas — Métodos de Passagem de Parâmetros).