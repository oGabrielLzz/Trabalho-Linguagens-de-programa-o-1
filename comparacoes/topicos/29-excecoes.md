# 29. Tratamento de Exceções

## Pergunta que o tópico responde

Como Smalltalk e Kotlin sinalizam, propagam e recuperam falhas em tempo de execução, e quais são as implicações do contraste entre exceções retomáveis orientadas a mensagens (Smalltalk) e exceções baseadas em desempilhamento/valores (Kotlin)?

## Como Smalltalk (Pharo) trata

Em Smalltalk (especificação ANSI e Pharo), o tratamento de exceções não utiliza palavras-chave especiais na sintaxe da linguagem: tudo é implementado como objetos e envio de mensagens envolvendo classes da hierarquia `Exception` e blocos (`BlockClosure`).

* **Sinalização e captura:** Uma exceção é disparada enviando a mensagem `signal` (ou `signal: 'mensagem'`) a uma classe ou instância de exceção (ex.: `ZeroDivide signal`). A captura é feita enviando a mensagem `on: ClasseExcecao do: [ :ex | ... ]` a um bloco protegido.
* **Exceções retomáveis (*Resumable Exceptions*):** Diferente da maioria das linguagens modernas, o bloco tratador (`do:`) em Smalltalk é executado antes de a pilha de chamadas ser desfeita (*stack unwinding*). Se a exceção for retomável (`isResumable`), o tratador pode enviar `ex resume: valorSubstituto` para continuar a execução exatamente do ponto onde o erro ocorreu, substituindo o resultado da expressão que falhou.
* **Outras ações do tratador:** Além de abortar normalmente ou usar `resume:`, o tratador pode usar `ex retry` (reexecutar o bloco protegido), `ex pass` (repassar a exceção a tratadores mais externos) ou `ex return: valor` (retornar um valor como resultado de todo o bloco `on:do:`).
* **Garantia de limpeza (`ensure:` e `ifCurtailed:`):** A mensagem `ensure: [ ... ]` equivale ao `finally`, garantindo que o bloco de limpeza execute tanto em término normal quanto em exceção ou retorno não-local. Já `ifCurtailed: [ ... ]` executa o bloco apenas se a execução for interrompida anormalmente.


## Como Kotlin (JVM) trata

Kotlin adota o modelo clássico de desempilhamento imediato (*termination model*) da JVM, enriquecido com recursos funcionais e verificação de nulidade para reduzir a necessidade de exceções em fluxos previsíveis.

* **Sinalização e captura como expressão:** Exceções herdam de `Throwable` e são lançadas com `throw`. O bloco `try { ... } catch (e: TipoExcecao) { ... } finally { ... }` é uma **expressão** (produz o valor da última linha do bloco `try` ou do bloco `catch` executado).
* **Ausência de *Checked Exceptions*:** Diferente do Java, Kotlin não possui exceções checadas (*checked exceptions*). O compilador nunca obriga o programador a declarar `throws` na assinatura ou envolver chamadas em blocos `try/catch` obrigatórios.
* **Sem retomada (*Non-resumable*):** Quando `throw` é executado, a pilha de chamadas é imediatamente desfeita até o `catch` compatível mais próximo. Não há mecanismo nativo para retomar a execução no ponto exato onde a exceção foi lançada.
* **Alternativas idiomáticas e tipo `Nothing`:**
  * A expressão `throw` possui o tipo especial `Nothing` (subtipo de todos os tipos), permitindo construções como `val nome = input ?: throw IllegalArgumentException("Vazio")`.
  * Funções utilitárias da biblioteca padrão (`require`, `check`, `error`) padronizam validações de pré-condições e estado.
  * Para tratar falhas como valores explícitos sem fluxo de exceção, Kotlin oferece a classe `Result<T>` combinada com `runCatching { ... }`.


## Diferenças

| Aspecto | Smalltalk (Pharo) | Kotlin (JVM) |
| :--- | :--- | :--- |
| **Sintaxe** | Mensagens enviadas a blocos (`on:do:`, `ensure:`) e exceções (`signal`). | Palavras-chave reservadas (`try`, `catch`, `finally`, `throw`) como expressão. |
| **Modelo de recuperação** | Suporta retomada (`ex resume: valor`) antes de desfazer a pilha, além de `retry` e `return:`. | Apenas terminação (desempilhamento imediato da pilha; sem retomada). |
| **Exceções checadas** | Não existem (linguagem dinamicamente tipada). | Não existem (decisão deliberada de projeto, diferente do Java). |
| **Garantia de limpeza** | `ensure:` (sempre executa) e `ifCurtailed:` (apenas em falha/aborto). | Bloco `finally` (sempre executa). |
| **Alternativa funcional** | Exceções já são objetos leves e flexíveis; também usa `nil` ou objetos de resposta. | Tipo `Result<T>` (`runCatching`), tipos anuláveis (`T?`) e `sealed class` para erros de domínio. |

## Decisões de projeto que explicam as diferenças

1. **Ambiente Interativo/Depuração Viva vs. Execução Compilada na JVM:**
   * **Smalltalk** foi concebido como um sistema vivo onde o programador inspeciona e corrige erros diretamente no depurador sem perder o estado da aplicação. Executar o tratador *antes* de destruir a pilha de ativação permite que o depurador abra exatamente no quadro onde o erro ocorreu, permitindo corrigir um método e clicar em *"Proceed"* (`resume:`).
   * **Kotlin** compila para bytecode JVM, cuja máquina virtual implementa exceções estritamente pelo modelo de desempilhamento de pilha (*stack unwinding*). Manter compatibilidade binária e de desempenho com a JVM exige seguir o modelo de terminação de `Throwable`.
2. **Eliminação de *Checked Exceptions* e Separação entre Erro de Domínio e Falha Excepcional:**
   * A equipe da JetBrains observou que as *checked exceptions* do Java frequentemente levavam programadores a escrever blocos `catch (Exception e) {}` vazios apenas para satisfazer o compilador, reduzindo a confiabilidade real. Por isso, Kotlin aboliu *checked exceptions* e incentivou o uso de `T?` (null safety) e `Result<T>` para erros esperados, reservando `throw` para falhas excepcionais.
3. **Minimalismo Sintático vs. Ergonomia de Expressões:**
   * Smalltalk evita adicionar novas palavras reservadas utilizando mensagens com blocos (`on:do:`), mantendo a sintaxe minúscula. Kotlin transforma `try/catch` em uma expressão que retorna valor, evitando variáveis mutáveis declaradas antes do bloco `try`.

## Consequências e trade-offs

* **Poder de Recuperação vs. Complexidade de Fluxo e Otimização:**
  * **Vantagem do Smalltalk:** Altíssima **flexibilidade** e capacidade de recuperação em tempo de execução. Recursos como `resume:` e `retry` permitem que o código de alto nível forneça valores substitutos ou repita operações falhas sem perder o contexto profundo da computação, além de manter a **ortogonalidade** total da sintaxe.
  * **Desvantagem do Smalltalk:** O fluxo de controle se torna mais difícil de raciocinar estaticamente, pois uma chamada profunda pode ser retomada com um valor injetado externamente, além de exigir que a VM preserve os contextos de ativação (*stack frames*) acessíveis como objetos até o tratamento.
* **Previsibilidade, Desempenho e Clareza de Contrato vs. Impossibilidade de Retomada:**
  * **Vantagem do Kotlin:** **Eficiência** (a JVM otimiza o caminho sem exceções e descarta os quadros de pilha imediatamente na falha), legibilidade (especialmente usando `try` como expressão ou `Result` com `getOrElse`) e **redigibilidade** superior ao Java pela ausência de *checked exceptions*.
  * **Desvantagem do Kotlin:** Sem *checked exceptions*, o compilador não alerta se o chamador esquecer de tratar uma exceção documentada apenas em comentário; além disso, uma vez lançada uma exceção, o contexto intermediário da pilha é perdido definitivamente (sem `resume:`).
* **Trade-off central:** Smalltalk prioriza recuperabilidade dinâmica, depuração ao vivo e uniformidade sintática (com exceções retomáveis baseadas em mensagens); Kotlin prioriza previsibilidade do desempilhamento, integração nativa com a JVM e tipagem explícita de erros esperados (via `T?` e `Result<T>`).

## Experimento
* **Saída observada:**
  * Captura de divisão por zero (`on: ZeroDivide do:` / `try-catch`): `-1` e mensagem `"Limpeza garantida"` executada em ambos (`ensure:` / `finally`).
  * Retomada em Smalltalk (`[ (10 / 0) + 5 ] on: ZeroDivide do: [ :ex | ex resume: 0 ]`): retorna `5`, demonstrando que a execução prosseguiu no ponto exato da divisão sem reiniciar ou abortar a expressão inteira.
  * Fallback com `Result` em Kotlin (`runCatching { 10 / 0 }.getOrDefault(0)`): retorna `0` sem propagar exceção.

## Referências

* ANSI INCITS 319-1998. *American National Standard for Information Technology — Programming Languages — Smalltalk*. (Seção 3.4: Exception Handling).
* JETBRAINS. *Kotlin Documentation* — Exceptions & Result. Disponível em: https://kotlinlang.org/docs/exceptions.html. Acesso em: dez. 2026.
* JETBRAINS. *Kotlin Language Specification* — Exceptions. Disponível em: https://kotlinlang.org/spec/expressions.html#try-expressions. Acesso em: dez. 2026.
* PHARO PROJECT. *Deep into Pharo* — Exceptions. Disponível em: https://books.pharo.org/. Acesso em: dez. 2026.
* SEBESTA, Robert W. *Conceitos de Linguagens de Programação*. 11. ed. Porto Alegre: Bookman, 2018. (Capítulo 14: Tratamento de Exceções e Eventos).