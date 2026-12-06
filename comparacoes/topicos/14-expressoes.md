# 14 - Expressões

Ambiente: GNU Smalltalk 3.2.5 (Debian) e Kotlin 2.4.21 em JDK 21, executados com Docker

## Pergunta que o tópico responde
Como ambas linguagens avaliam expressões aritméticas, relacionais e booleanas, e quais são as consequências dessas escolhas para a leitura, a escrita e a confiabilidade do código?

## Como Smalltalk trata
Em GNU Smalltalk, operações aritméticas e relacionais são expressas como envio de mensagens a objetos. Operadores binários (+, //, >=) têm a mesma precedência entre si e são avaliados da esquerda para a direita, exigindo parênteses para forçar ordem diferente, enquanto mensagens de palavra-chave como and: recebem blocos [...] para controlar a avaliação lógica.

Mensagens unárias têm precedência sobre as binárias, e estas sobre as de palavra-chave; mensagens de mesma precedência avaliam da esquerda para a direita. Por isso 2 + 3 * 4 vale 20, e não 14. 7 / 2 produz a fração 7/2, e // é a divisão inteira. Em and:, o argumento é um bloco, e o segundo operando só é avaliado quando necessário (observado: 0 chamadas após false and:).

Trecho de código:
media := (6 + 8) // 2.
notaSuficiente := media >= 7.
aprovado := notaSuficiente and: [80 >= 75].

('Média: ', media printString) displayNl.
('Nota suficiente: ', notaSuficiente printString) displayNl.
('Aprovado considerando a frequência: ', aprovado printString) displayNl.

## Como Kotlin trata
Em Kotlin, expressões aritméticas, relacionais e booleanas seguem uma hierarquia de precedência de operadores e associatividade definida pela linguagem, produzindo valores tipados estaticamente como Int para a divisão inteira entre ints e Boolean para comparações e operações lógicas. O operador lógico && opera sobre valores booleanos.

A multiplicação tem precedência sobre a soma, então 2 + 3 * 4 vale 14. && e || são avaliados de forma preguiçosa, como observado (0 chamadas após false &&). 7 / 2 com inteiros é a divisão inteira (3), e 7 / 2.0 dá 3.5.

Trecho de código:
val media = (6 + 8) / 2
val notaSuficiente = media >= 7
val aprovado = notaSuficiente && (80 >= 75)

println("Média: $media")
println("Nota suficiente: $notaSuficiente")
println("Aprovado considerando a frequência: $aprovado")

## Diferenças

| Aspecto | GNU Smalltalk | Kotlin (JVM) |
| :--- | :--- | :--- |
| Natureza das operações | Mensagens enviadas a objetos | Operadores e expressões com precedência fixa |
| Precedência | Só por tipo de mensagem; binárias da esquerda para a direita | Precedência definida pela especificação da linguagem |
| 2 + 3 * 4 | 20 | 14 |
| 7 / 2 | 7/2 (fração) | 3 |
| "E" lógico | and: com bloco | && operador preguiçoso |


## Decisões de projeto que explicam as diferenças
Smalltalk foi projetada com base na ideia de que toda computação ocorre pelo envio de mensagens aos objetos, mantendo gramática mínima e uniforme sem criação de precedência complexa entre operadores. Já Kotlin foi projetada para oferecer sintaxe previsível e familiar em linguagens modernas sobre a JVM, com regras explícitas de precedência e tipagem estática.

## Consequências e trade-offs
Uniformidade de mensagens vs. precedência e sintaxe de operadores: A abordagem do Smalltalk favorece a ortogonalidade e a facilidade de aprendizado da sintaxe básica, pois possui poucas regras, mas exige uso frequente de parênteses e blocos para evitar surpresas na ordem de avaliação, o que prejudica a redigibilidade em expressões mais complexas. A abordagem do Kotlin favorece a legibilidade e a previsibilidade imediata para quem vem de linguagens imperativas/OO tradicionais, ao custo de mais regras de precedência e operadores na linguagem. Em Smalltalk o resultado 20 contraria a convenção matemática, o que prejudica a legibilidade para quem vem de outras linguagens, mas a regra é uma só. Em Kotlin, a convenção reduz parênteses, ao custo de uma tabela maior para memorizar.

## Experimento
Arquivos: linguagem-contemporanea\expressoes\Exemplo.kt e linguagem-historica\expressoes\Exemplo.st
Comando para rodar: docker compose run --rm -T kotlin expressoes e docker compose run --rm -T smalltalk expressoes

Saídas:
KOTLIN
Média: 7
Nota suficiente: true
Aprovado considerando a frequência: true
2 + 3 * 4 = 14
2 + (3 * 4) = 14
7 / 2 = 3
7 / 2.0 = 3.5
Chamadas após false &&: 0
Chamadas após true &&: 1

SMALLTALK
Média: 7
Nota suficiente: true
Aprovado considerando a frequência: true
2 + 3 * 4 = 20
2 + (3 * 4) = 14
7 / 2 = 7/2
7 // 2 = 3
Chamadas após false and: 0
Chamadas após true and: 1

## Referências
GNU Smalltalk, Library Reference, Number, Integer e Fraction: https://www.gnu.org/software/smalltalk/manual-base/gst-base.html;
GNU Smalltalk, User's Guide, "The syntax": https://gnu.org/software/smalltalk/manual/html_node/The-syntax.html;
Kotlin, Language Specification, "Expressions": https://kotlinlang.org/spec/expressions.html;
Kotlin, Booleans: https://kotlinlang.org/docs/booleans.html;