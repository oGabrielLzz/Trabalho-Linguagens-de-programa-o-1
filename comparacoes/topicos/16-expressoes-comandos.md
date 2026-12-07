# 16 - Expressões x Comandos

Ambiente: GNU Smalltalk 3.2.5 (Debian) e Kotlin 2.4.21 em JDK 21, executados com Docker

## Pergunta que o tópico responde
Em ambas linguagens atribuições, condicionais e blocos produzem valores como expressões ou atuam como comandos, e quais são as consequências dessa escolha para a escrita e a segurança do código?

## Como Smalltalk trata
Em GNU Smalltalk, praticamente tudo é expressão e produz um valor. A atribuição (:=) avalia para o valor atribuído, permitindo encadeamentos ou uso direto dentro de outra expressão; as estruturas condicionais são mensagens (ifTrue:ifFalse:) enviadas a booleanos que retornam o resultado do bloco escolhido; e blocos ([...]) avaliados com value produzem o valor de sua última expressão. False ifTrue: ['x'] devolve nil, pois não há ramo ifFalse:. O programa continua, e o erro, se existir, só aparece depois, quando alguém usar esse nil.

Trecho de código:
nota := 6.
registrada := (nota := nota + 1).
situacao := (registrada >= 7) ifTrue: ['aprovada'] ifFalse: ['em recuperação'].

pontos := [
    | bonus |
    bonus := 2.
    registrada + bonus
] value.

## Como Kotlin trata
Em Kotlin, algumas construções como if/else e blocos com run { ... } são expressões e produzem valores (com a última expressão do bloco definindo o valor retornado), enquanto a atribuição (=) não é expressão: ela é um comando/instrução que não produz valor utilizável em expressões maiores. A tentativa de usar a atribuição como valor (val registrada = (nota = nota + 1)) não compila: only expressions are allowed in this context (falha/Atribuicao.kt). A especificação diz que atribuições não são expressões. If usado como valor também exige else (falha/IfSemElse.kt).

Trecho de código:
var nota = 6
nota = nota + 1
val registrada = nota
val situacao = if (registrada >= 7) "aprovada" else "em recuperação"

val pontos = run {
    val bonus = 2
    registrada + bonus
}

## Diferenças

| Aspecto | GNU Smalltalk | Kotlin (JVM) |
| :--- | :--- | :--- |
| Atribuição | Expressão; produz o valor atribuído | Não produz valor (comando/instrução) |
| Condicional | Mensagem ifTrue:ifFalse: retornando valor do bloco | Expressão if (...) ... else ... que produz valor |
| Bloco com retorno de valor | Bloco [...] avaliado com value | Bloco (ex.: run { ... }) cuja última expressão é o valor |
| if sem else usado como valor | devolve nil | erro de compilação |
| a := b := 3 / a = b = 3 | permitido (atribuição é expressão) | não compila |


## Decisões de projeto que explicam as diferenças
Smalltalk foi projetada com base em uniformidade máxima e avaliação baseada em mensagens/expressões, o que faz atribuições, mensagens condicionais e blocos produzirem valores naturalmente. Já Kotlin foi projetada para aliar expressividade funcional/moderna com regras que ajudem a prevenir erros comuns em linguagens imperativas. Como a atribuição não é expressão, erros como if (x = 3) são rejeitados na compilação.

## Consequências e trade-offs
Atribuição como expressão vs. atribuição não produtora de valor: Permitir que atribuições produzam valor aumenta a ortogonalidade e a redigibilidade em construções encadeadas, mas pode tornar expressões compostas mais difíceis de ler e facilitar confusão entre atribuição e comparação em contextos mais complexos. Impedir que a atribuição produza valor no Kotlin aumenta a confiabilidade e a clareza de intenção, porém, exige linhas ou variáveis auxiliares quando se quer separar atualização e leitura.

No Smalltalk, a uniformidade (tudo devolve valor) permite compor livremente, mas deixa passar casos como ifTrue: sem else, que devolvem nil sem aviso. Em Kotlin, o compilador recusa esses casos, ao custo de exigir else e variáveis auxiliares.

Condicionais e blocos como expressões em ambas: Tratar condicionais e blocos como produtores de valor favorece a legibilidade e evita variáveis mutáveis intermediárias desnecessárias, exigindo apenas atenção ao tipo/valor produzido em cada ramo.

## Experimento
Arquivos: linguagem-contemporanea\expressoes-comandos\Exemplo.kt e linguagem-historica\expressoes-comandos\Exemplo.st
Comando para rodar: docker compose run --rm -T kotlin expressoes-comandos e docker compose run --rm -T smalltalk expressoes-comandos

Saídas:
KOTLIN
Nota registrada: 7
Situação: aprovada
Pontos com bônus: 9

SMALLTALK
Nota registrada: 7
Situação: aprovada
Pontos com bônus: 9

Casos de falha:
Arquivos: linguagem-contemporanea\expressoes-comandos\falha\Atribuicao.kt e linguagem-historica\expressoes-comandos\falha\IfSemElse.st
Comando para rodar:
docker compose run --rm -T --entrypoint sh kotlin -c "cd /codigo/expressoes-comandos/falha && kotlinc Atribuicao.kt -d /tmp/a.jar" e
docker compose run --rm -T --entrypoint sh kotlin -c "cd /codigo/expressoes-comandos/falha && kotlinc IfSemElse.kt -d /tmp/b.jar"

ATRIBUIÇÃO
Atribuicao.kt:3:23: error: only expressions are allowed in this context.

IF SEM ELSE
IfSemElse.kt:3:21: error: 'if' must have both main and 'else' branches when used as an expression.

## Referências
Kotlin, Language Specification, "Statements", seção Assignments: https://kotlinlang.org/spec/statements.html;
Kotlin, Conditions and loops: https://kotlinlang.org/docs/control-flow.html;
GNU Smalltalk, User's Guide, "The syntax": https://gnu.org/software/smalltalk/manual/html_node/The-syntax.html;
Kotlin, Scope functions (run): https://kotlinlang.org/docs/scope-functions.html;