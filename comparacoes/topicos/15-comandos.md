# 15 - Comandos

Ambiente: GNU Smalltalk 3.2.5 (Debian) e Kotlin 2.4.21 em JDK 21, executados com Docker

## Pergunta que o tópico responde
Como ambas linguagens estruturam comandos de iteração, seleção condicional e retorno/desvio de fluxo, e quais são as consequências de usar mensagens com blocos em vez de palavras-chave reservadas?

## Como Smalltalk trata
Em GNU Smalltalk, não existem palavras-chave reservadas para estruturas de controle como laços ou condicionais. O controle de fluxo é realizado por meio do envio de mensagens a objetos passando blocos de código ([...]) como argumentos.

No experimento, a iteração sobre a lista acontece enviando a mensagem do: para o objeto com um bloco que recebe cada elemento (:nota), a seleção condicional ocorre enviando ifTrue: ao objeto booleano resultante de nota >= 7, e o retorno antecipado é feito pelo operador ^, que realiza um retorno não-local e encerra imediatamente a execução do método verificarNotas: (interrompendo o laço na primeira nota >= 7).

Para provar que ifTrue: e do: são mensagens comuns, o experimento define vezes: em Integer (Integer extend), sem alterar a linguagem; a nova estrutura funciona como as nativas

Trecho de código:
Object subclass: Avaliacao [
    Avaliacao class >> verificarNotas: notas [
        notas do: [:nota |
            ('Verificando: ', nota printString) displayNl.
            (nota >= 7) ifTrue: [
                ^'Primeira nota aprovada: ', nota printString
            ].
        ].
        ^'Nenhuma nota aprovada'
    ]
]

(Avaliacao verificarNotas: #(5 7 9)) displayNl.
(Avaliacao verificarNotas: #(4 6)) displayNl.

## Como Kotlin trata
Em Kotlin, o controle de fluxo utiliza construções sintáticas e palavras-chave nativas da linguagem (for, if e return), com blocos delimitados por chaves ({...}).

No experimento, o laço for (nota in notas) percorre sequencialmente os elementos da lista, a estrutura condicional if (nota >= 7) verifica a condição booleana e a instrução return encerra imediatamente a função verificarNotas, devolvendo o resultado ao chamador sem avaliar os elementos restantes (como o 9 na primeira chamada).

For com return retorna da função envolvente. Retorno não-local de dentro de uma lambda só é permitido quando a lambda é passada a uma função inline. O experimento também define repetir como função inline, o que mostra que Kotlin permite estruturas definidas pelo usuário, mas como extensão sobre as palavras-chave.

Trecho de código:
fun verificarNotas(notas: List<Int>): String {
    for (nota in notas) {
        println("Verificando: $nota")
        if (nota >= 7) {
            return "Primeira nota aprovada: $nota"
        }
    }
    return "Nenhuma nota aprovada"
}

fun main() {
    println(verificarNotas(listOf(5, 7, 9)))
    println(verificarNotas(listOf(4, 6)))
}

## Diferenças

| Aspecto | GNU Smalltalk | Kotlin (JVM) |
| :--- | :--- | :--- |
| Mecanismo de controle de fluxo | Envio de mensagens (do:, ifTrue:) com blocos | Estruturas sintáticas e palavras-chave (for, if, return) |
| Retorno antecipado | Operador ^ dentro de bloco (retorno não-local do método) | Instrução return da função envolvente |
| Estrutura definida pelo usuário | Integer extend [ vezes: ... ] | inline fun repetir(...) |
| return dentro de lambda | ^ em bloco retorna do método | só em lambda passada a função inline |

## Decisões de projeto que explicam as diferenças
Smalltalk foi projetada com base na ideia de minimalismo sintático e uniformidade, em vez de criar uma sintaxe especial para cada estrutura de controle, a linguagem delega seleção e repetição a métodos das próprias classes. Já Kotlin foi projetada para fornecer familiaridade a desenvolvedores de linguagens imperativas e orientadas a objetos da JVM, mantendo if, for, while e return como construções da linguagem, reconhecidas pelo compilador.

## Consequências e trade-offs
Mensagens com blocos vs. palavras-chave reservadas: A abordagem do Smalltalk garante ortogonalidade e extensibilidade, onde o programador pode criar suas próprias estruturas de controle apenas definindo métodos que recebem blocos, mas reduz a legibilidade inicial para quem está acostumado a sintaxes imperativas tradicionais e exige atenção ao retorno não-local (^) dentro de blocos. A abordagem do Kotlin favorece a legibilidade, a facilidade de aprendizado e a verificação estática de fluxo pelo compilador, ao custo de uma gramática mais extensa e menor uniformidade sintática em relação ao modelo puro de mensagens.

## Experimento
Arquivos: linguagem-contemporanea\comandos\Exemplo.kt e linguagem-historica\comandos\Exemplo.st
Comando para rodar: docker compose run --rm -T kotlin comandos e docker compose run --rm -T smalltalk comandos

Saídas:
KOTLIN
Verificando: 5
Verificando: 7
Primeira nota aprovada: 7
Verificando: 4
Verificando: 6
Nenhuma nota aprovada
Repetição 1
Repetição 2
Repetição 3

SMALLTALK
Verificando: 5
Verificando: 7
Primeira nota aprovada: 7
Verificando: 4
Verificando: 6
Nenhuma nota aprovada
Repetição 1
Repetição 2
Repetição 3

## Referências
GNU Smalltalk, User's Guide, tutorial, seções "Code blocks (I)" e "(II)": https://www.gnu.org/software/smalltalk/manual/html_node/Tutorial.html;
GNU Smalltalk, Library Reference, Boolean, BlockClosure e Integer;
Kotlin, Returns and jumps: https://kotlinlang.org/docs/returns.html;
Kotlin, Conditions and loops: https://kotlinlang.org/docs/control-flow.html;