// Caso que falha 
fun main() {
    val nome = "Ana"
    nome[0] = 'E'       // erro: String não oferece o operador set (é imutável)
    println(nome)
}
