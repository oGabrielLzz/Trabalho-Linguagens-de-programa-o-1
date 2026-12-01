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
