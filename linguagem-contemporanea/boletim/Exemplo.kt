import escola.*

fun lerNota(): Int {
    println("Calculando argumento")
    return 6
}

fun main() {
    println(aprovada(6))
    println(aprovada(minimo = 5, nota = 6))

    val boletim = Boletim()
    boletim.registrar(lerNota())
    println("Registradas: ${boletim.quantidade()}")

    val bonus = 2
    val ajustar = { nota: Int -> nota + bonus }
    println("Ajustadas: " + listOf(5, 7).map(ajustar).joinToString(", "))

    for (regra in listOf<Regra>(Regular(), Recuperacao())) {
        println("Aceita 6: ${regra.aceita(6)}")
    }
    println(rotulo(primeiro(listOf(7, 9))))
    println(rotulo(primeiro(listOf("Ana", "Bia"))))

    try {
        boletim.registrar(11)
    } catch (erro: IllegalArgumentException) {
        println(erro.message)
    }
    println("Registradas após a falha: ${boletim.quantidade()}")
}
