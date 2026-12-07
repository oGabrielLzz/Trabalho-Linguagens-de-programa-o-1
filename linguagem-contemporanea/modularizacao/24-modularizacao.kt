// Topico 24 - Modularizacao:
// Exemplo curto ilustrando organizacao em pacotes/funcoes/classes
// para modularizar responsabilidades em Kotlin.

package tp.modularizacao.exemplo

class Calculadora(private val fator: Int) {
    fun aplicar(valor: Int): Int = valor * fator
}

fun formatarResumo(nome: String, total: Int): String =
    "Modulo [$nome] -> total: $total"

fun main() {
    val calc = Calculadora(3)
    val resultado = calc.aplicar(7)
    println(formatarResumo("tp.modularizacao.exemplo", resultado))
}