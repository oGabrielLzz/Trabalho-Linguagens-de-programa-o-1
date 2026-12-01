fun situacao(nota: Int): String {
    return if (nota >= 7) "aprovada" else "em recuperação"
}

fun main() {
    for (nota in listOf(6, 7)) {
        val resultado = situacao(nota)
        println("Nota $nota: $resultado")
    }
}
