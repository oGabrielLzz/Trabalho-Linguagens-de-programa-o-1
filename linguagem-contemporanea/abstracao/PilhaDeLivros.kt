class PilhaDeLivros {
    private val livros = mutableListOf<String>()

    fun empilhar(livro: String) {
        livros.add(livro)
    }

    fun topo(): String = livros.last()

    fun desempilhar(): String = livros.removeLast()
}

fun main() {
    val pilha = PilhaDeLivros()
    pilha.empilhar("Livro A")
    pilha.empilhar("Livro B")
    println("Livro retirado: ${pilha.desempilhar()}")
    println("Topo atual: ${pilha.topo()}")
}
