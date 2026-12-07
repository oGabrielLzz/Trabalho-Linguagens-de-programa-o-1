// Tópico 08 — Representação dos tipos (Kotlin/JVM)
// Pergunta: o que acontece quando um inteiro ultrapassa a faixa do seu tipo?
import java.math.BigInteger

fun main() {
    // Faixa de Int: 32 bits com sinal
    println("Int: ${Int.SIZE_BITS} bits, de ${Int.MIN_VALUE} a ${Int.MAX_VALUE}")
    println("Long: ${Long.SIZE_BITS} bits, de ${Long.MIN_VALUE} a ${Long.MAX_VALUE}")

    // Fronteira: somar 1 ao maior Int
    var contador = Int.MAX_VALUE
    contador += 1
    println("Int.MAX_VALUE + 1 = $contador")

    // A JVM oferece uma soma que sinaliza o transbordamento
    val verificado = try {
        Math.addExact(Int.MAX_VALUE, 1).toString()
    } catch (e: ArithmeticException) {
        "ArithmeticException: ${e.message}"
    }
    println("Math.addExact(Int.MAX_VALUE, 1) -> $verificado")

    // Conversão para um tipo menor também pode perder o valor
    println("130.toByte() = ${130.toByte()}")

    // Fatorial de 25 com três representações
    var fatInt = 1
    var fatLong = 1L
    var fatBig = BigInteger.ONE
    for (i in 1..25) {
        fatInt *= i
        fatLong *= i
        fatBig = fatBig.multiply(BigInteger.valueOf(i.toLong()))
    }
    println("25! com Int: $fatInt")
    println("25! com Long: $fatLong")
    println("25! com BigInteger: $fatBig")
}
