// Caso que falha 
const val VAGAS = 2

fun main() {
    val inscritos = mutableListOf<String>()
    inscritos = mutableListOf()        // erro: val não pode ser reatribuída
    VAGAS = 3                          // erro: constante não pode ser reatribuída
    val consulta: List<String> = inscritos
    consulta.add("Ana")                // erro: List (somente leitura) não tem add
    var x: Int
    println(x)                         // erro: variável usada antes de ser inicializada
}
