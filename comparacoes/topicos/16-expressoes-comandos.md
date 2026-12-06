# 16 - Expressões x Comandos

Ambiente: GNU Smalltalk 3.2.5 (Debian) e Kotlin 2.4.21 em JDK 21, executados com Docker

## Pergunta que o tópico responde
Em ambas linguagens atribuições, condicionais e blocos produzem valores como expressões ou atuam como comandos, e quais são as consequências dessa escolha para a escrita e a segurança do código?

## Como Smalltalk trata
Em GNU Smalltalk, praticamente tudo é expressão e produz um valor. A atribuição (:=) avalia para o valor atribuído, permitindo encadeamentos ou uso direto dentro de outra expressão; as estruturas condicionais são mensagens (ifTrue:ifFalse:) enviadas a booleanos que retornam o resultado do bloco escolhido; e blocos ([...]) avaliados com value produzem o valor de sua última expressão.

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
Em Kotlin, algumas construções como if/else e blocos com run { ... } são expressões e produzem valores (com a última expressão do bloco definindo o valor retornado), enquanto a atribuição (=) não é expressão: ela é um comando/instrução que não produz valor utilizável em expressões maiores.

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


## Decisões de projeto que explicam as diferenças
Smalltalk foi projetada com base em uniformidade máxima e avaliação baseada em mensagens/expressões, o que faz atribuições, mensagens condicionais e blocos produzirem valores naturalmente. Já Kotlin foi projetada para aliar expressividade funcional/moderna com regras que ajudem a prevenir erros comuns em linguagens imperativas, como impedir atribuições dentro de condições ou expressões de forma acidental.

## Consequências e trade-offs
Atribuição como expressão vs. atribuição não produtora de valor: Permitir que atribuições produzam valor aumenta a ortogonalidade e a redigibilidade em construções encadeadas, mas pode tornar expressões compostas mais difíceis de ler e facilitar confusão entre atribuição e comparação em contextos mais complexos. Impedir que a atribuição produza valor no Kotlin aumenta a confiabilidade e a clareza de intenção, porém, exige linhas ou variáveis auxiliares quando se quer separar atualização e leitura.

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

## Referências
GNU Project. GNU Smalltalk User's Guide / Library Reference;
Kotlin Language Specification e documentação oficial