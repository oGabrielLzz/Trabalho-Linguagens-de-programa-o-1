# 14 - Expressões

Ambiente: GNU Smalltalk 3.2.5 (Debian) e Kotlin 2.4.21 em JDK 21, executados com Docker

## Pergunta que o tópico responde
Como ambas linguagens avaliam expressões aritméticas, relacionais e booleanas, e quais são as consequências dessas escolhas para a leitura, a escrita e a confiabilidade do código?

## Como Smalltalk trata
Em GNU Smalltalk, operações aritméticas e relacionais são expressas como envio de mensagens a objetos. Operadores binários (+, //, >=) têm a mesma precedência entre si e são avaliados da esquerda para a direita, exigindo parênteses para forçar ordem diferente, enquanto mensagens de palavra-chave como and: recebem blocos [...] para controlar a avaliação lógica.

Trecho de código:
media := (6 + 8) // 2.
notaSuficiente := media >= 7.
aprovado := notaSuficiente and: [80 >= 75].

('Média: ', media printString) displayNl.
('Nota suficiente: ', notaSuficiente printString) displayNl.
('Aprovado considerando a frequência: ', aprovado printString) displayNl.

## Como Kotlin trata
Em Kotlin, expressões aritméticas, relacionais e booleanas seguem uma hierarquia de precedência de operadores e associatividade definida pela linguagem, produzindo valores tipados estaticamente como int para a divisão inteira entre ints e boolean para comparações e operações lógicas. O operador lógico && opera sobre valores booleanos.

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
| Precedência de binários | Sem precedência entre binários (esquerda para a direita) | Precedência definida pela especificação da linguagem |


## Decisões de projeto que explicam as diferenças
Smalltalk foi projetada com base na ideia de que toda computação ocorre pelo envio de mensagens aos objetos, mantendo gramática mínima e uniforme sem criação de precedência complexa entre operadores. Já Kotlin foi projetada para oferecer sintaxe previsível e familiar em linguagens modernas sobre a JVM, com regras explícitas de precedência e tipagem estática.

## Consequências e trade-offs
Uniformidade de mensagens vs. precedência e sintaxe de operadores: A abordagem do Smalltalk favorece a ortogonalidade e a facilidade de aprendizado da sintaxe básica, pois possui poucas regras, mas exige uso frequente de parênteses e blocos para evitar surpresas na ordem de avaliação, o que prejudica a redigibilidade em expressões mais complexas. A abordagem do Kotlin favorece a legibilidade e a previsibilidade imediata para quem vem de linguagens imperativas/OO tradicionais, ao custo de mais regras de precedência e operadores na linguagem.

## Experimento
Arquivos: linguagem-contemporanea\expressoes\Exemplo.kt e linguagem-historica\expressoes\Exemplo.st
Comando para rodar: docker compose run --rm -T kotlin expressoes e docker compose run --rm -T smalltalk expressoes

Saídas:
KOTLIN
Média: 7
Nota suficiente: true
Aprovado considerando a frequência: true

SMALLTALK
Média: 7
Nota suficiente: true
Aprovado considerando a frequência: true

## Referências
GNU Project. GNU Smalltalk User's Guide / Library Reference;
Kotlin Language Specification e documentação oficial