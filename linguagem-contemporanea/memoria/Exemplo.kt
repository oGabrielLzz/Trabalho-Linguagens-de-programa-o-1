fun main() {
    val compras = mutableListOf("pão")
    val mesmaLista = compras
    mesmaLista.add("leite")
    println("Itens após alterar pela segunda referência: ${compras.size}")

    val copia = compras.toMutableList()
    copia.removeLast()
    println("Itens na cópia: ${copia.size}")
    println("Itens na original: ${compras.size}")
}
