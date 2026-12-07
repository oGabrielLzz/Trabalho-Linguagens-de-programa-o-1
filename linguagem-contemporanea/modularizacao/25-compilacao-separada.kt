// Topico 25 - Compilacao separada:
// Exemplo curto demonstrando unidade de definicao (funcao/classe auxiliar)
// e unidade consumidora compiladas separadamente com `kotlinc` para `.class`/`.jar`.
//
// Como testar compilacao separada no terminal:
//   1) Compilar unidade auxiliar:
//      kotlinc 25-compilacao-separada.kt -include-runtime -d 25-compilacao-separada.jar
//   (Ou, separando em dois arquivos, compilar o modulo primeiro gerando .class/.jar
//    e depois compilar o arquivo principal usando `-cp` apontando para ele.)

object ModuloAuxiliar {
    fun calcularBonus(base: Int, bonus: Int): Int = base + bonus
}

fun main() {
    val total = ModuloAuxiliar.calcularBonus(50, 25)
    println("Compilacao separada (Kotlin/JVM) -> total: $total")
}