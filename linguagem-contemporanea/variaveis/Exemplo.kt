const val VAGAS = 2

fun main() {
    val inscritos = mutableListOf<String>()
    for (nome in listOf("Ana", "Bia")) {
        var livres = VAGAS - inscritos.size
        println("Antes de $nome: $livres")
        inscritos.add(nome)
        livres -= 1
        println("Depois de $nome: $livres")
    }
    println("Inscritos: ${inscritos.size}")
}
