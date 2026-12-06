fun main() {
    var nota = 6
    nota = nota + 1
    val registrada = nota
    val situacao = if (registrada >= 7) "aprovada" else "em recuperação"

    val pontos = run {
        val bonus = 2
        registrada + bonus
    }
    
    println("Nota registrada: $registrada")
    println("Situação: $situacao")
    println("Pontos com bônus: $pontos")
}
