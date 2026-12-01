fun main() {
    val compras = mutableListOf("pão")
    val mesmaLista = compras
    println("Original e segunda referência são o mesmo objeto? ${compras === mesmaLista}")
    mesmaLista.add("leite")
    println("Itens após alterar pela segunda referência: ${compras.size}")

    val copia = compras.toMutableList()
    
    println("Original e cópia são o mesmo objeto? ${compras === copia}")
    println("Original e cópia têm conteúdo igual? ${compras == copia}")

    copia.removeLast()

    println("Itens na cópia: ${copia.size}")
    println("Itens na original: ${compras.size}")
}
