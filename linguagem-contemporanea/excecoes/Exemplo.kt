fun main() {
    val res: Int = try {
        10 / 0
    } catch (e: ArithmeticException) {
        -1
    } finally {
        println("Limpeza garantida")
    }
    println("Resultado: $res") // -1

    // Alternativa funcional: erro como valor com Result
    val seguro: Result<Int> = runCatching { 10 / 0 }
    println("Com fallback: ${seguro.getOrDefault(0)}") // 0
}