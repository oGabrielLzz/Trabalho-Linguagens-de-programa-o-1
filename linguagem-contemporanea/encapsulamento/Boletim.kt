class Boletim {
    private val notas = mutableListOf<Int>()

    fun registrar(nota: Int) {
        require(nota in 0..10)
        adicionar(nota)
    }

    private fun adicionar(nota: Int) {
        notas.add(nota)
    }

    fun quantidade() = notas.size
}

fun main() {
    val boletim = Boletim()
    boletim.registrar(7)
    println("Registros pela interface pública: ${boletim.quantidade()}")
}
