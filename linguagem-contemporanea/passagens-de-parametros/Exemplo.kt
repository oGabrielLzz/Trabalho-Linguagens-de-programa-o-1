fun adicionarItem(lista: MutableList<Int>) {
    lista.add(99)
}

fun tentarDobrar(x: Int): Int {
    val temp = x * 2
    return temp
}

fun main() {
    val nums = mutableListOf(1, 2)
    adicionarItem(nums)

    val n = 10
    tentarDobrar(n)
}