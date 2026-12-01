fun main() {
    var compras = mutableListOf("pão")
    val listaAnterior = compras
    compras = mutableListOf("arroz")

    listaAnterior.add("leite")
    println("Lista anterior: ${listaAnterior.joinToString(", ")}")
    println("Lista atual: ${compras.joinToString(", ")}")
}
