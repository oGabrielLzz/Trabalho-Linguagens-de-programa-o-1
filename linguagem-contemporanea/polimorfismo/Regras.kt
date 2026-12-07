interface Regra {
    fun aceita(nota: Int): Boolean
}

class Regular : Regra {
    override fun aceita(nota: Int) = nota >= 7
}

class Recuperacao : Regra {
    override fun aceita(nota: Int) = nota >= 5
}

fun avaliar(regra: Regra, nota: Int) = regra.aceita(nota)

fun main() {
    println("Regular, nota 6: ${avaliar(Regular(), 6)}")
    println("Recuperação, nota 6: ${avaliar(Recuperacao(), 6)}")
}
