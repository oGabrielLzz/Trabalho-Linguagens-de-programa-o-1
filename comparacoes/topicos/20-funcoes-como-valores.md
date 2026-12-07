# 20. Funções como Valores

## Pergunta que o tópico responde

Como Smalltalk e Kotlin tratam trechos de código executável como dados de primeira classe (funções anônimas, *closures* e funções de ordem superior), e como suas escolhas diferem na captura de contexto e no comportamento de retorno não-local?

## Como Smalltalk (Pharo) trata

Em Smalltalk, o conceito de "função como valor" é um dos pilares fundamentais da própria linguagem e é materializado pelos blocos (instâncias de `BlockClosure`). Como não existem funções soltas, todo comportamento passível de ser armazenado em variável, passado como argumento ou retornado por um método é um objeto bloco.

* **Cidadãos de primeira classe e sintaxe:** Um bloco é delimitado por colchetes `[ ... ]`. Ele pode receber parâmetros (prefixados por dois-pontos `:x` e separados do corpo por barra vertical `|`) e é avaliado enviando-se mensagens como `value`, `value:`, `value:value:`.
* **Closures léxicas:** Todo bloco em Smalltalk é uma *closure* completa: ele captura e mantém referência às variáveis do escopo léxico em que foi criado (incluindo `self` e variáveis temporárias do método envolvente), podendo lê-las e modificá-las mesmo após o método criador já ter encerrado sua execução.
* **Função essencial na linguagem:** Diferente de linguagens onde lambdas são recursos auxiliares, em Smalltalk estruturas de controle e iteração (`ifTrue:`, `whileTrue:`, `collect:`, `select:`) são simplesmente métodos comuns que recebem blocos como argumentos.
* **Retorno não-local (`^`):** Dentro de um bloco, o operador de retorno `^` não retorna apenas do bloco (o bloco já retorna naturalmente o valor de sua última expressão); ele realiza um **retorno não-local**, encerrando imediatamente o método léxico que criou o bloco e devolvendo o valor ao chamador daquele método.

## Como Kotlin (JVM) trata

Kotlin oferece suporte nativo de primeira classe a funções dentro de seu sistema de tipos estáticos, combinando tipos de função, expressões lambda, funções anônimas e referências de função.

* **Tipos de função e cidadãos de primeira classe:** Funções possuem tipos explícitos na assinatura, como `(Int) -> Int` ou `() -> Unit`. Podem ser armazenadas em variáveis, passadas como parâmetros e retornadas por outras funções.
* **Lambdas, *trailing lambdas* e referências:**
  * Expressões lambda são escritas entre chaves `{ x -> x * 2 }` (ou usando o parâmetro implícito `it` quando há apenas um argumento: `{ it * 2 }`).
  * Quando o último parâmetro de uma função é uma função, Kotlin permite a sintaxe de trailing lambda (colocar as chaves fora dos parênteses), base para a criação de DSLs legíveis.
  * Funções já declaradas podem ser referenciadas como valores via operador `::` (ex.: `::dobrar`).
* **Closures léxicas:** Lambdas e funções anônimas em Kotlin são *closures* completas e podem capturar e modificar variáveis mutáveis (`var`) do escopo externo (diferente do Java, que exige variáveis *effectively final*). Na JVM, o compilador encapsula automaticamente a variável capturada em um objeto *wrapper* (`Ref.IntRef`, por exemplo) quando há mutação.
* **Retorno não-local restrito a `inline`:** Por padrão, um `return` simples dentro de uma lambda comum não é permitido (deve-se usar retorno rotulado `return@forEach`). O retorno não-local só é permitido se a função de ordem superior for marcada com o modificador `inline` (como `forEach` da biblioteca padrão), pois o compilador expande o corpo da lambda no local da chamada.


## Diferenças

| Aspecto | Smalltalk (Pharo) | Kotlin (JVM) |
| :--- | :--- | :--- |
| **Representação** | Objetos `BlockClosure` (`[ :x \| ... ]`). | Tipos de função (`(T) -> R`), lambdas (`{ ... }`), funções anônimas e referências (`::f`). |
| **Tipagem** | Dinâmica (número de argumentos verificado em execução via `value:`). | Estática (tipos dos parâmetros e retorno verificados em compilação). |
| **Captura de variáveis (`var`)** | Nativa e direta no contexto de ativação (*heap*). | Nativa; o compilador gera objetos *wrapper* na JVM para variáveis mutáveis capturadas. |
| **Sintaxe de invocação** | Envio de mensagem ao bloco (`bloco value: 3`). | Sintaxe de chamada direta (`fn(3)`) ou método `fn.invoke(3)`. |
| **Retorno não-local** | Sempre suportado (`^` retorna do método criador do bloco). | Permitido apenas em lambdas passadas para funções `inline`. |
| **Custo de abstração** | Alocação e envio de mensagem na VM (com otimizações pontuais para `ifTrue:`/`whileTrue:`). | Pode ser totalmente zerado em tempo de compilação com `inline` (sem alocar objeto lambda). |

## Decisões de projeto que explicam as diferenças

1. **Blocos como Núcleo da Linguagem vs. Integração Funcional na JVM:**
   * Em **Smalltalk**, os blocos não foram adicionados para "programação funcional", mas sim como o **mecanismo mínimo necessário para adiar a execução de código** sem criar palavras-chave reservadas de controle de fluxo. Por isso, o retorno não-local (`^`) é incondicional: se um bloco usado dentro de um `ifTrue:` ou `do:` não pudesse retornar do método envolvente, seria impossível escrever retornos antecipados dentro de laços e condicionais da linguagem.
   * Em **Kotlin**, condicionais (`if`, `when`) e laços (`for`, `while`) são construções nativas da sintaxe. As lambdas foram projetadas para programação funcional e DSLs sobre a JVM. Como uma lambda comum pode ser armazenada e executada muito depois de a função criadora já ter saído da pilha da JVM, permitir retorno não-local arbitrário causaria exceções em tempo de execução; restringi-lo a funções `inline` garante segurança estática.

2. **Uniformidade de Mensagens vs. Ergonomia de DSL e Zero-Overhead:**
   * Smalltalk trata um bloco exatamente como qualquer outro objeto, exigindo o envio explícito da mensagem `value:` para executá-lo.
   * Kotlin introduz *trailing lambdas*, `it` implícito e o modificador `inline` para que funções de ordem superior (`map`, `filter`, `forEach`) tenham a aparência e o desempenho de estruturas nativas da linguagem, sem o custo de alocar instâncias de `Function1` na JVM.

## Consequências e trade-offs

* **Uniformidade e Poder Expressivo vs. Segurança Estática e Custo de Execução:**
  * **Vantagem do Smalltalk:** Altíssima ortogonalidade e simplicidade conceitual — a mesma abstração (`BlockClosure`) serve para estruturas de controle, iteradores, callbacks, tratamento de exceções e *closures* com estado. O retorno não-local funciona de maneira uniforme em qualquer bloco enquanto o método criador estiver ativo na pilha.
  * **Desvantagem do Smalltalk:** Erros na quantidade ou tipo de argumentos passados a um bloco só são detectados em tempo de execução (`ArgumentsCountMismatch` ou `doesNotUnderstand:`), e se um bloco com `^` for invocado após o retorno do método criador, ocorre erro de retorno inválido (`BlockCannotReturn`).
* **Segurança de Tipos e Desempenho vs. Regras de Compilação:**
  * **Vantagem do Kotlin:** **Confiabilidade** em tempo de compilação (assinatura tipada da função verificada estaticamente) e alta eficiência graças a funções `inline`, que eliminam alocações de objetos e chamadas virtuais. A sintaxe de *trailing lambda* também oferece excelente legibilidade para bibliotecas e DSLs.
  * **Desvantagem do Kotlin:** Maior complexidade nas regras da linguagem — o desenvolvedor precisa distinguir quando usar `return` simples (só em `inline`) versus `return@rotulo`, além de lidar com restrições como não poder armazenar uma lambda `inline` em uma variável sem marcá-la como `noinline`.
* **Trade-off central:** Smalltalk oferece uma abstração única e irrestrita (`BlockClosure`) que unifica toda a linguagem à custa de verificações tardias em execução; Kotlin fornece funções de primeira classe estaticamente tipadas e otimizáveis via `inline`, ao preço de regras mais complexas para retornos e captura de lambdas.

## Experimento

* **Saída observada:**
  * Mapeamento (`collect:` / `map`) com função anônima `dobro`: `[2, 4, 6]` (em ambas).
  * Chamadas sucessivas ao contador (*closure*): `1`, depois `2` (em ambas).
  * `contemZero` com `[1, 0, 5]`: `true` via retorno não-local antecipado (em ambas).
  * Observação relevante: Enquanto em Smalltalk o bloco retorna diretamente via `value:` e suporta `^` por padrão, em Kotlin a invocação usa sintaxe de chamada direta e o retorno não-local depende de `forEach` ser uma função `inline`.

## Referências

* GOLDBERG, Adele; ROBSON, David. *Smalltalk-80: The Language and its Implementation*. Reading, MA: Addison-Wesley, 1983. (Capítulo 2: Blocks).
* JETBRAINS. *Kotlin Documentation* — Higher-order functions and lambdas & Inline functions. Disponível em: https://kotlinlang.org/docs/lambdas.html e https://kotlinlang.org/docs/inline-functions.html. Acesso em: dez. 2026.
* JETBRAINS. *Kotlin Language Specification* — Function literals and closures. Disponível em: https://kotlinlang.org/spec/expressions.html#function-literals. Acesso em: dez. 2026.
* PHARO PROJECT. *Pharo by Example* — Blocks. Disponível em: https://books.pharo.org/. Acesso em: dez. 2026.
* SEBESTA, Robert W. *Conceitos de Linguagens de Programação*. 11. ed. Porto Alegre: Bookman, 2018. (Capítulo 9 e Capítulo 15: Funções como Objetos de Primeira Classe e Closures).