fun main() {
    val media = (6 + 8) / 2
    val notaSuficiente = media >= 7
    val aprovado = notaSuficiente && (80 >= 75)
    
    println("Média: $media")
    println("Nota suficiente: $notaSuficiente")
    println("Aprovado considerando a frequência: $aprovado")
}
