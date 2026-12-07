// Caso que falha (não é compilado pelo executar.sh).
fun main() {
    val soma = 7 + 8
    val media: Double = soma      // erro: Int não é convertido implicitamente para Double
    val texto = 3 + "a"           // erro: Int não tem operação plus(String)
    println("$media $texto")
}
