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
    repetir(3) { 
        println("Repetição $it")
    }
}

inline fun repetir(vezes: Int, bloco: (Int) -> Unit) {
    for (i in 1..vezes) bloco(i)
}
