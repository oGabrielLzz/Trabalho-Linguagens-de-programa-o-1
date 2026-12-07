// Topico 03 - Implementacao:
// Exemplo curto em Kotlin (2.4.21 na JVM) para demonstrar compilacao estatica
// para bytecode da JVM (.class/.jar) e execucao no runtime.

data class Operacao(val nome: String, val entrada: Int)

fun avaliar(op: Operacao): Int = op.entrada * 2 + 1

fun main() {
    val op = Operacao("dobroMaisUm", 10)
    val resultado = avaliar(op)
    println("Implementacao: Kotlin na JVM | Operacao: ${op.nome} | Resultado: $resultado")
}