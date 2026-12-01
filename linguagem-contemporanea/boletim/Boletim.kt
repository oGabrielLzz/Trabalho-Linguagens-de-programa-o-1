package escola

class Boletim {
    private val notas = mutableListOf<Int>()

    fun registrar(nota: Int) {
        require(nota in 0..10) { "Nota fora de 0 a 10" }
        notas.add(nota)
    }

    fun quantidade() = notas.size
}

fun aprovada(nota: Int, minimo: Int = 7) = nota >= minimo

fun <T> primeiro(itens: List<T>): T = itens.first()

fun rotulo(nota: Int) = "Nota $nota"
fun rotulo(nome: String) = "Aluna $nome"

interface Regra {
    fun aceita(nota: Int): Boolean
}

class Regular : Regra {
    override fun aceita(nota: Int) = nota >= 7
}

class Recuperacao : Regra {
    override fun aceita(nota: Int) = nota >= 5
}
