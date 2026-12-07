fun cumprimentar(nome: String, saudacao: String = "Olá"): String {
    return "$saudacao, $nome!"
}

fun main() {
    println(cumprimentar("Ana"))
    println(cumprimentar(saudacao = "Bom dia", nome = "Ana"))
}