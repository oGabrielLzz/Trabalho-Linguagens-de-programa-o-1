# 13 - Gerenciamento de memória

Ambiente: GNU Smalltalk 3.2.5 (Debian) e Kotlin 2.4.21 em JDK 21, executados com Docker

## Pergunta que o tópico responde
Como ambas linguagens gerenciam a alocação e liberação de memória entre pilha e heap, e quais as consequências da coleta automática de lixo em comparação a estratégias manuais?

## Como Smalltalk trata
Em GNU Smalltalk os objetos criados dinamicamente residem na heap e têm seu ciclo de vida gerenciado automaticamente pelo coletor de lixo da máquina virtual, sem necessidade de alocação ou liberação manual explícita por parte do programador, nem regras estáticas de ownership em tempo de compilação. A execução dos métodos e blocos organiza contextos de execução, enquanto as variáveis armazenam referências para os objetos na heap.

No experimento, o objeto OrderedCollection atribuído a alvo é mantido vivo enquanto existe uma referência forte para ele, fazendo com que a consulta ao WeakArray retorne false. Após remover a referência forte e acionar o coletor de lixo, o coletor libera o objeto e a referência fraca passa a ser true, demonstrando que referências fracas não impedem a coleta de lixo.

Trecho de código:
alvo := OrderedCollection with: 'Dado temporario'.
fraca := WeakArray with: alvo.
('Antes de soltar referencia forte, fraca isNil? ', (fraca at: 1) isNil printString) displayNl.

alvo := nil.
ObjectMemory globalGarbageCollect.
('Apos soltar referencia e rodar GC, fraca isNil? ', (fraca at: 1) isNil printString) displayNl.

## Como Kotlin trata
Kotlin organiza a memória entre a pilha de execução e a heap. Assim como em Smalltalk, não existe gerenciamento manual de memória nem ownership. Toda a liberação de objetos sem referências fortes é delegada ao Garbage Collector da JVM.

No experimento, alvo aponta para uma lista mutável na heap e WeakReference(alvo) cria uma referência fraca para esse mesmo objeto. Enquanto alvo mantém a referência forte, fraca.get() == null resulta em false. Após atribuir alvo = null e solicitar a coleta à JVM com System.gc(), o coletor reclama o objeto e fraca.get() == null passa a retornar true.

Trecho de código:
var alvo: MutableList<String>? = mutableListOf("Dado temporario")
val fraca = WeakReference(alvo)

println("Antes de soltar referencia forte, fraca e null? ${fraca.get() == null}")

alvo = null
System.gc()
Thread.sleep(100)

println("Apos soltar referencia , fraca eh null? ${fraca.get() == null}")

## Diferenças

| Aspecto | GNU Smalltalk | Kotlin (JVM) |
| :--- | :--- | :--- |
| Estratégia de liberação | Coleta de lixo automática pela VM | Coleta de lixo automática pela JVM |
| Referência fraca | WeakArray | java.lang.ref.WeakReference |
| GC | ObjectMemory globalGarbageCollect | System.gc() |


## Decisões de projeto que explicam as diferenças
Smalltalk foi projetada com foco em abstração, escondendo detalhes de baixo nível de hardware e memória. Já Kotlin foi projetada para rodar sobre a JVM e interoperar diretamente com o ecossistema Java, herdando o modelo de pilha e heap da JVM e seus coletores de lixo, priorizando segurança de memória e produtividade em aplicações sem a complexidade do gerenciamento manual ou de sistemas de ownership em tempo de compilação.

## Consequências e trade-offs
Delegação da coleta de lixo ao runtime (GC) vs. gerenciamento manual / ownership:Transferir a responsabilidade de liberar memória para a VM/JVM elimina erros graves como ponteiros pendentes e vazamentos por esquecimento de desalocação manual, aumentando a confiabilidade e favorecendo a redigibilidade e a facilidade de aprendizado. Em contrapartida, o programador perde previsibilidade sobre quando a coleta ocorre e fica sujeito a pausas e sobrecarga do coletor, impactando a eficiência e a previsibilidade de latência em comparação a linguagens com gerenciamento manual ou ownership estático.

Uso de referências fracas: Permite observar ou armazenar objetos na heap sem impedir que o GC os recupere quando as referências fortes desaparecem, mas exige que o código sempre verifique se o objeto ainda existe, pois ele pode ser coletado a qualquer momento pelo runtime.

## Experimento
Arquivos: linguagem-contemporanea\memoria\Exemplo.kt e linguagem-historica\memoria\Exemplo.st
Comando para rodar: docker compose run --rm -T kotlin memoria e docker compose run --rm -T smalltalk memoria

Saídas:
KOTLIN
Antes de soltar referencia forte, fraca e null? false
Apos soltar referencia , fraca eh null? true

SMALLTALK
Antes de soltar referencia forte, fraca isNil? false
Apos soltar referencia e rodar GC, fraca isNil? true

Esse tópico foi executado juntamente com o tópico 11 na pasta referente a memoria de ambas linguagens.

## Referências
GNU Project. GNU Smalltalk User's Guide / Library Reference;
Kotlin Language Specification e documentação oficial