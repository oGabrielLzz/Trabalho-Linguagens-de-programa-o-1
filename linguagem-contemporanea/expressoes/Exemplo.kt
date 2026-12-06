fun main() {
    val media = (6 + 8) / 2
    val notaSuficiente = media >= 7
    val aprovado = notaSuficiente && (80 >= 75)
    
    println("Média: $media")
    println("Nota suficiente: $notaSuficiente")
    println("Aprovado considerando a frequência: $aprovado")

    var chamadas = 0

    fun efeito(): Boolean { chamadas += 1; return true }

    println("2 + 3 * 4 = ${2 + 3 * 4}")
    println("2 + (3 * 4) = ${2 + (3 * 4)}")
    println("7 / 2 = ${7 / 2}")
    println("7 / 2.0 = ${7 / 2.0}")
    
    false && efeito()
    println("Chamadas após false &&: $chamadas")
    true && efeito()
    println("Chamadas após true &&: $chamadas")
}
