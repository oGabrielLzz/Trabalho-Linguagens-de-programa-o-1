fun <T> primeiro(itens: List<T>): T = itens.first()

fun main() {
    val numero = primeiro(listOf(7, 9))
    val nome = primeiro(listOf("Ana", "Bia"))
    println("Dobro do primeiro número: ${numero * 2}")
    println("Tamanho do primeiro nome: ${nome.length}")
}
