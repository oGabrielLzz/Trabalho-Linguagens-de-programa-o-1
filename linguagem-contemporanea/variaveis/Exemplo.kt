// Tópico 12 — Variáveis e constantes (Kotlin/JVM)
// Mesmo problema do Exemplo.st. A primeira parte mantém o experimento original do grupo (turma com 2 vagas, inscrições de Ana e Bia).

// Constante de compilação: nível superior, tipo primitivo/String, valor conhecido ao compilar.
const val VAGAS = 2

// Propriedade somente leitura de nível superior, calculada na execução.
val CRIADA_EM: Long = System.nanoTime()

fun main() {
    // 1. val × var × objeto mutável
    val inscritos = mutableListOf<String>()       // vínculo fixo, objeto mutável
    for (nome in listOf("Ana", "Bia")) {
        var livres = VAGAS - inscritos.size       // nova variável a cada iteração
        println("Antes de $nome: $livres")
        inscritos.add(nome)
        livres -= 1
        println("Depois de $nome: $livres")
    }
    println("Inscritos: ${inscritos.size}")
    // inscritos = mutableListOf()  -> não compila (ver falhas/Reatribuicao.kt)

    // 2. Vista somente leitura do mesmo objeto
    val consulta: List<String> = inscritos        // mesma lista, interface sem add
    inscritos.add("Caio")
    println("Vista somente leitura enxerga a alteração: $consulta")

    // 3. Valor fixo × objeto imutável: listOf devolve uma lista sem operações de alteração
    val fixa = listOf("Ana", "Bia")
    println("Lista de listOf: $fixa (tamanho ${fixa.size})")

    // 4. Constante de compilação × valor somente leitura calculado na execução
    println("VAGAS = $VAGAS; CRIADA_EM é positiva? ${CRIADA_EM > 0}")

    // 5. Inicialização adiada: lateinit (só var, tipo não primitivo e não anulável)
    lateinit var turma: String
    turma = "Computação"
    println("Turma: $turma")

    // 6. Tempo de vida: o objeto pode sobreviver à variável local que o criou
    val guardada = criarLista()
    println("Lista criada em outra função continua acessível: $guardada")
}

fun criarLista(): List<String> {
    val local = mutableListOf("Dani")             // 'local' deixa de existir no retorno
    return local                                  // o objeto continua alcançável
}
