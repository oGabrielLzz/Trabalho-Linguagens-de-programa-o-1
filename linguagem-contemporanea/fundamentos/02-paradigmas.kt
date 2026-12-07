// Topico 02 - Paradigmas:
// Exemplo curto ilustrando estilo funcional (lambdas / operacoes de colecao)
// e estilo imperativo / orientado a objetos na mesma linguagem.

class Contador(private var valor: Int = 0) {
    fun incrementar(passo: Int = 1) {
        valor += passo
    }

    fun atual(): Int = valor
}

fun main() {
    val numeros = listOf(1, 2, 3, 4, 5, 6)

    // Estilo funcional: filtrar pares e somar quadrados com lambdas
    val somaQuadradosPares = numeros
        .filter { it % 2 == 0 }
        .sumOf { it * it }

    // Estilo imperativo / OO: mutacao controlada via metodo de objeto
    val contador = Contador()
    for (n in numeros) {
        if (n % 2 == 0) {
            contador.incrementar(n)
        }
    }

    println("Soma dos quadrados dos pares: $somaQuadradosPares")
    println("Soma dos pares via objeto: ${contador.atual()}")
}