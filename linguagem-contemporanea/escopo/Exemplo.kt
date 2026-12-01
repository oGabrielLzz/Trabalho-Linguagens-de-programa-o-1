fun main() {
    val turma = "Computação"
    if (turma.isNotEmpty()) {
        val aluno = "Ana"
        println("$aluno estuda na turma de $turma")
    }
    // Aqui, apenas turma continua visível.
    println("Turma: $turma")
}
