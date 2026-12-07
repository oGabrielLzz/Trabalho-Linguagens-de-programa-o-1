// 1. Lambda em variável e ordem superior (map)
val dobro: (Int) -> Int = { it * 2 }
val lista = listOf(1, 2, 3)
val dobrados = lista.map(dobro)

// 2. Closure capturando estado mutável
fun criarContador(): () -> Int {
    var count = 0
    return {
        count++
        count
    }
}

// 3. Retorno não-local em lambda inline (forEach)
fun contemZero(numeros: List<Int>): Boolean {
    numeros.forEach { n ->
        if (n == 0) return true
    }
    return false
}