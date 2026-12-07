// Topico 06 - Escopo:
// Exemplo curto em Kotlin ilustrando escopo lexico, sombreamento interno
// e captura de variavel em lambda (closure).

fun criarContador(passoInicial: Int): () -> Int {
    var contador = 0
    val passo = passoInicial

    // Lambda captura `contador` e `passo` do escopo da funcao externa
    return {
        contador += passo
        contador
    }
}

fun main() {
    val valor = 10
    println("Escopo externo (valor): $valor")

    run {
        // Variavel local em bloco interno sombreando `valor`
        val valor = 99
        println("Escopo interno sombreado (valor): $valor")
    }

    println("Apos bloco interno (valor): $valor")

    val proximo = criarContador(5)
    println("Closure chamada 1: ${proximo()}")
    println("Closure chamada 2: ${proximo()}")
}