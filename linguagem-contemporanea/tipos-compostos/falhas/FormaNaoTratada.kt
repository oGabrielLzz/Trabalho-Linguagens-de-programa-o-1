// Caso que falha 
// Equivale à classe Circulo do Exemplo.st: um novo caso da união sem tratamento.
sealed interface Forma
data class Retangulo(val base: Int, val altura: Int) : Forma
data class Triangulo(val base: Int, val altura: Int) : Forma
data class Circulo(val raio: Int) : Forma   // caso novo

fun area(f: Forma): Int = when (f) {        // erro: 'when' não é exaustivo
    is Retangulo -> f.base * f.altura
    is Triangulo -> f.base * f.altura / 2
}

fun main() {
    println(area(Circulo(2)))
}
