// Tópico 07 — Tipos primitivos (Kotlin/JVM)
// Mesmo problema do Exemplo.st: média das notas 7 e 8 de uma aluna.
fun main() {
    // Inteiros, pois o compilador infere Int a partir do literal 7 (inferência de tipos).
    val nota1 = 7
    val nota2 = 8
    val soma = nota1 + nota2
    println("Soma: $soma (${soma::class.simpleName})")

    // Divisão entre inteiros descarta a parte fracionária, o resultado é int.
    println("Soma / 2: ${soma / 2} (${(soma / 2)::class.simpleName})")

    // Para obter 7.5 é preciso um operando de ponto flutuante.
    val media = soma / 2.0
    println("Soma / 2.0: $media (${media::class.simpleName})")

    // Como não há conversão implícita na atribuição, a linha abaixo não compila
    // (ver falhas/ErroConversao.kt). A conversão precisa ser explícita.
    // val mediaErrada: Double = soma -> não compilaria
    val somaReal: Double = soma.toDouble()
    println("soma.toDouble(): $somaReal")

    // Com ponto flutuante binário, 0.1 + 0.2 não é exatamente 0.3 
    val x = 0.1 + 0.2
    println("0.1 + 0.2 = 0.3? ${x == 0.3}")

    // Compara double com int e devolve boolean
    val aprovada = media >= 7
    println("Aprovada: $aprovada (${aprovada::class.simpleName})")

    // Caractere tem código numérico, mas não é um tipo numérico.
    val conceito = 'A'
    println("Conceito: $conceito, código ${conceito.code} (${conceito::class.simpleName})")
}
