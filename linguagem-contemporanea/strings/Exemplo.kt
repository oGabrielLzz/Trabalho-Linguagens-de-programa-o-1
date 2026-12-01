fun main() {
    val nome = "Ana"
    val texto = "A😊"
    for (palavra in listOf(nome, texto)) {
        println("$palavra: tamanho=${palavra.length}, primeiro=${palavra[0]}")
    }
    println("Bytes em UTF-8: ${texto.encodeToByteArray().size}")
    val novoNome = nome.replaceRange(0, 2, "Ev")
    println("Nome inicial: $nome")
    println("Nome completo: " + novoNome + " Silva")
}
