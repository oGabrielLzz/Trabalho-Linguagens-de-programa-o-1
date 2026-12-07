fun fatorial(n: Int): Long {
    if (n <= 1) return 1L
    return n * fatorial(n - 1)
}

fun maximo(a: Int, b: Int): Int = if (a > b) a else b

fun main() {
    val resFat = fatorial(5)
    val resMax = maximo(10, 25)
    println("Fatorial: $resFat | Máximo: $resMax")
}