import java.lang.ref.WeakReference

fun main() {
    // TOPICO 11
    val filaA = mutableListOf("Resumo")
    val filaB = filaA // mesma referencia ao mesmo objeto na heap

    println("Mesmo objeto? ${filaA === filaB}")

    println("Tamanho de filaA antes de alterar filaB: ${filaA.size}")
    filaB.add("Slides")
    println("Tamanho de filaA apos alterar filaB: ${filaA.size}")

    val copiaFila = filaA.toMutableList() // Nova lista independente
    println("Copia e o mesmo objeto? ${filaA === copiaFila}")
    println("Copia tem mesmo conteudo? ${filaA == copiaFila}")

    copiaFila.removeLast()
    println("Tamanho copiaFila: ${copiaFila.size} | filaA: ${filaA.size}")

    val itemAusente: String? = null
    println("Tratamento seguro com ?: -> tamanho: ${itemAusente?.length ?: 0}")

    println("itemAusente?.length: ${itemAusente?.length}")
    try {
        println(itemAusente!!.length)
    } catch (e: NullPointerException) {
        println("!! lançou ${e::class.simpleName}")
    }

    println()
    println()

    // TOPICO 13
    var alvo: MutableList<String>? = mutableListOf("Dado temporario")
    val fraca = WeakReference(alvo)

    println("Antes de soltar referencia forte, fraca e null? ${fraca.get() == null}")

    alvo = null
    System.gc()
    Thread.sleep(100)

    println("Apos soltar referencia , fraca eh null? ${fraca.get() == null}")
}