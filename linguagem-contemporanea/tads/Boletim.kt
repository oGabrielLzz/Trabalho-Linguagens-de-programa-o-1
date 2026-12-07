class Boletim {
    private val notas = mutableListOf<Int>()

    fun registrar(nota: Int) {
        require(nota in 0..10) { "rejeitada" }
        notas.add(nota)
    }

    fun quantidade(): Int = notas.size
}

fun main() {
    val boletim = Boletim()
    println("Quantidade inicial: ${boletim.quantidade()}")
    for (nota in listOf(6, -1, 0, 11, 10)) {
        val antes = boletim.quantidade()
        val resultado = try {
            boletim.registrar(nota)
            "aceita"
        } catch (erro: IllegalArgumentException) {
            erro.message
        }
        println("Nota $nota: $resultado | $antes -> ${boletim.quantidade()}")
    }
}
