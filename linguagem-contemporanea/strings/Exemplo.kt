// Tópico 10 — Strings (Kotlin/JVM)
// Mesmo problema do Exemplo.st. As quatro primeiras partes mantêm o experimento
// original do grupo (Ana / A + emoji / Eva Silva).
import kotlin.system.measureTimeMillis

fun main() {
    // 1. Tamanho e acesso por índice
    val nome = "Ana"
    val texto = "A😊"                       // A + U+1F60A (fora do BMP)
    for (palavra in listOf(nome, texto)) {
        println("$palavra: tamanho=${palavra.length}, primeiro=${palavra[0]}")
    }

    // 2. Codificação: unidades UTF-16 × pontos de código × bytes UTF-8
    println("Pontos de código em A😊: ${texto.codePointCount(0, texto.length)}")
    println("Bytes em UTF-8: ${texto.encodeToByteArray().size}")
    println("Segundo ponto de código: U+${texto.codePointAt(1).toString(16).uppercase()}")
    println("ação: length=${"ação".length}, bytes UTF-8=${"ação".encodeToByteArray().size}")

    // 3. Mutabilidade: String é imutável -> "alterar" produz outra String
    //    nome[0] = 'E' não compila (ver falhas/MutarString.kt).
    val novoNome = nome.replaceRange(0, 2, "Ev")
    println("Nome inicial: $nome")
    println("Nome completo: " + novoNome + " Silva")

    // Para alterar no lugar, usa-se um tipo mutável à parte
    val buffer = StringBuilder(nome)
    buffer.setCharAt(0, 'E')
    buffer.setCharAt(1, 'v')
    println("StringBuilder alterado: $buffer; nome continua: $nome")

    // 4. Concatenação repetida: + cria nova String a cada passo -> StringBuilder acumula
    val n = 30_000
    var r1 = ""
    val t1 = measureTimeMillis { for (i in 1..n) r1 += "x" }
    lateinit var r2: String
    val t2 = measureTimeMillis { r2 = buildString { repeat(n) { append("x") } } }
    println("Concatenação com +: tamanho ${r1.length}")
    println("Concatenação com StringBuilder: tamanho ${r2.length}")
    println("Mesmo conteúdo? ${r1 == r2}")
    System.err.println("[tempo indicativo] + : $t1 ms | StringBuilder: $t2 ms")

    // 5. Igualdade de conteúdo × identidade
    val a = "Ana"
    val b = StringBuilder("An").append('a').toString()
    println("a == b (conteúdo): ${a == b}; a === b (identidade): ${a === b}")
}
