// Tópico 09 — Tipos compostos (Kotlin/JVM)
// Mesmo problema do Exemplo.st: cadastro de alunas (produto cartesiano),
// índice por matrícula (mapeamento) e figuras de uma atividade (união).

// Produto cartesiano String × Int.
data class Aluna(val nome: String, val idade: Int)

// uma Forma é um Retangulo OU um Triangulo -> união discriminada
sealed interface Forma
data class Retangulo(val base: Int, val altura: Int) : Forma
data class Triangulo(val base: Int, val altura: Int) : Forma

// O compilador verifica que o when cobre todos os subtipos de Forma
fun area(f: Forma): Int = when (f) {
    is Retangulo -> f.base * f.altura
    is Triangulo -> f.base * f.altura / 2
}

fun main() {
    // Produto cartesiano
    val ana = Aluna("Ana", 20)
    println("Registro: $ana")
    println("Campos: nome=${ana.nome}, idade=${ana.idade}")
    println("Igualdade estrutural: ${ana == Aluna("Ana", 20)}")
    val (nome, idade) = ana                    // desestruturação
    println("Desestruturado: $nome, $idade")

    // Mapeamento finito: matrícula -> cadastro
    val cadastros: Map<String, Aluna> = mapOf("A01" to ana, "A02" to Aluna("Bia", 19))
    println("A02 -> ${cadastros.getValue("A02").nome}")
    println("A03 -> ${cadastros["A03"]}")      // chave ausente: null

    // União
    val formas: List<Forma> = listOf(Retangulo(3, 4), Triangulo(6, 4))
    for (f in formas) {
        println("${f::class.simpleName}: área ${area(f)}")
    }
}
