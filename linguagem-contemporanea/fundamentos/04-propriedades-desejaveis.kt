// Topico 04 - Propriedades desejaveis:
// Exemplo curto ilustrando verificacao estatica de tipos / nulidade e
// expressividade em Kotlin (2.4.21).
// Nota: a linha comentada abaixo e um exemplo de erro proposital que o
// compilador bloqueia antes da execucao (descomente para testar a falha).

fun formatarTamanho(texto: String?): String {
    // Tipagem estatica e nulidade explicita: obriga tratar String?
    val seguro: String = texto ?: "valor ausente"
    return "Tamanho de '$seguro': ${seguro.length}"
}

fun main() {
    println(formatarTamanho("Smalltalk e Kotlin"))
    println(formatarTamanho(null))

    // Erro proposital de tipo em tempo de compilacao:
    // val invalido: Int = "nao e um inteiro"
}