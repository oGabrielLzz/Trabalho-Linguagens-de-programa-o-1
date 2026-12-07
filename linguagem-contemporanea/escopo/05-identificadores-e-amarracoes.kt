// Topico 05 - Identificadores e amarracoes:
// Exemplo curto ilustrando `val` (imutabilidade de referencia) vs `var`
// (mutavel dentro do tipo estatico) e amarração estatica de tipo.

fun main() {
    var dado = 42 // tipo inferido estaticamente como Int
    println("Valor inicial (Int): $dado")

    dado = dado + 8 // permitido: continua sendo Int
    println("Apos soma (Int): $dado")

    // Reatribuir uma String a `dado` gera erro de compilacao em Kotlin:
    // dado = "quarenta e dois"

    val fixo = "identificador estavel"
    println("Fixo (val): $fixo")
    // Reatribuir `fixo` tambem gera erro de compilacao:
    // fixo = "outro valor"
}