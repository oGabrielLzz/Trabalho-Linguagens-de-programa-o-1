fun rotulo(valor: Int) = "Nota: $valor"
fun rotulo(valor: Any) = "Valor: $valor"

open class Avaliacao {
    open fun modalidade() = "regular"
}

class Recuperacao : Avaliacao() {
    override fun modalidade() = "recuperação"
}

class Pontos(val total: Int) {
    operator fun plus(outros: Pontos) = Pontos(total + outros.total)
}

fun main() {
    val nota: Int = 7
    val valor: Any = nota
    println(rotulo(nota))
    println(rotulo(valor))

    for (avaliacao in listOf<Avaliacao>(Avaliacao(), Recuperacao())) {
        println("Modalidade: ${avaliacao.modalidade()}")
    }

    val soma = Pontos(3) + Pontos(4)
    println("Total de pontos: ${soma.total}")
}
