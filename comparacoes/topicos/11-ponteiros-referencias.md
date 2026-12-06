# 11 - Ponteiros e referências

Ambiente: GNU Smalltalk 3.2.5 (Debian) e Kotlin 2.4.21 em JDK 21, executados com Docker

## Pergunta que o tópico responde
Como ambas linguagens lidam com referências a objetos e valores nulos? Quais consequências para a segurança e confiabilidade?

## Como Smalltalk trata
Em GNU Smalltalk, não existem ponteiros explícitos nem aritmética de ponteiros. Logo, toda variável guarda uma referência a um objeto. O trecho "filaB := filaA" gera aliasing, o que é confirmado nos resultados, onde a inserção de elemento em B aumenta o tamanho de A. Com a cópia é criado um objeto independente, embora o conteúdo seja equivalente.

Em Smalltalk, a ausência de valor é nil, único objeto da classe UndefinedObject. Como qualquer objeto, ele responde às mensagens que herda de Object: nil size resulta em 0, pois size é herdada de Object. Já nil asUppercase falha com did not understand #asUppercase; o ambiente imprime o erro e o script segue para o comando seguinte. O erro só aparece quando a mensagem é enviada.

Trecho de código:
('Mesmo objeto? ', (filaA == filaB) printString) displayNl.

('Tamanho de filaA antes de alterar filaB: ', filaA size printString) displayNl.
filaB add: 'Slides'.
('Tamanho de filaA apos alterar filaB: ', filaA size printString) displayNl.

copiaFila := filaA copy. "Novo objeto"
('Copia e o mesmo objeto? ', (filaA == copiaFila) printString) displayNl.
('Copia tem mesmo conteudo? ', (filaA = copiaFila) printString) displayNl.

## Como Kotlin trata
Kotlin também não expõe ponteiros ou aritmética de ponteiros ao programador, e trabalha com referências gerenciadas a objetos na heap. O trecho "val filaB = filaA" utiliza aliasing assim como Smalltalk, toMutableList() cria outra lista com o mesmo conteúdo: a identidade difere (=== é falso) e a igualdade se mantém (== é verdadeiro).

Em Kotlin, String não aceita null só String? aceita. Para usar um String?, o código precisa de ?., ?: ou !!. Sem nenhum deles, o compilador recusa o código. O operador !! contorna a verificação, e o experimento mostrou que ele lança NullPointerException em execução.

Trecho de código:
println("Mesmo objeto? ${filaA === filaB}")

println("Tamanho de filaA antes de alterar filaB: ${filaA.size}")
filaB.add("Slides")
println("Tamanho de filaA apos alterar filaB: ${filaA.size}")

val copiaFila = filaA.toMutableList() // Nova lista independente
println("Copia e o mesmo objeto? ${filaA === copiaFila}")
println("Copia tem mesmo conteudo? ${filaA == copiaFila}")

copiaFila.removeLast()
println("Tamanho copiaFila: ${copiaFila.size} | filaA: ${filaA.size}")

## Diferenças

| Aspecto | GNU Smalltalk | Kotlin (JVM) |
| :--- | :--- | :--- |
| Ponteiros explícitos | Inexistentes na linguagem | Inexistentes na JVM |
| Identidade × igualdade | == × = | === × == |
| Cópia | copy | toMutableList() |
| Ausência de valor | nil, objeto da classe UndefinedObject | null, só em tipos T? |
| Quando o erro aparece | em execução (doesNotUnderstand) | na compilação, exceto com !! |


## Decisões de projeto que explicam as diferenças
Smalltalk foi projetada sob o princípio onde "tudo é objeto" e tipagem dinâmica para maximizar simplicidade conceitual e flexibilidade interativa, por isso nil é objeto como qualquer outro. Já Kotlin foi projetada para modernizar o desenvolvimento na JVM, priorizando eliminar erros de referência nula em tempo de compilação sem abrir mão da interoperabilidade com código Java.

## Consequências e trade-offs
Referências implícitas sem aritmética de ponteiros: Ao substituir ponteiros explícitos por referências gerenciadas, as linguagens eliminam acessos inválidos diretos à memória, o que aumenta o ganho em confiabilidade e segurança, mas exigem atenção ao aliasing em objetos mutáveis, onde alterações por uma referência afetam outras variáveis que apontam para o mesmo objeto.

Null safety estático vs. nil dinâmico: O sistema de tipos anuláveis do Kotlin aumenta significativamente a confiabilidade ao detectar possíveis acessos a null antes da execução, adicionando operadores e regras sintáticas (?, ?:, !!) que prejudicam a facilidade de aprendizado e a redigibilidade. O Smalltalk preserva ortogonalidade e simplicidade sintática ao tratar nil como objeto comum, porém, transporta o risco de falhas por ausência de valor para o tempo de execução. O operador !! devolve ao programador a responsabilidade pelo erro e reabre, em execução, o risco que o sistema de tipos evitava

## Experimento
Arquivos: linguagem-contemporanea\memoria\Exemplo.kt e linguagem-historica\memoria\Exemplo.st
Comando para rodar: docker compose run --rm -T kotlin memoria e docker compose run --rm -T smalltalk memoria

Saídas:
KOTLIN
Mesmo objeto? true
Tamanho de filaA antes de alterar filaB: 1
Tamanho de filaA apos alterar filaB: 2
Copia e o mesmo objeto? false
Copia tem mesmo conteudo? true
Tamanho copiaFila: 1 | filaA: 2
Tratamento seguro com ?: -> tamanho: 0
itemAusente?.length: null
!! lançou NullPointerException

SMALLTALK
Mesmo objeto? true
Tamanho de filaA antes de alterar filaB: 1
Tamanho de filaA apos alterar filaB: 2
Copia e o mesmo objeto? false
Copia tem mesmo conteudo? true
Tamanho copiaFila: 1 | filaA: 2
itemAusente size: 0
Object: nil error: did not understand #asUppercase
MessageNotUnderstood(Exception)>>signal (ExcHandling.st:254)
UndefinedObject(Object)>>doesNotUnderstand: #asUppercase (SysExcept.st:1448)
UndefinedObject>>executeStatements (Exemplo.st:24)
O script continuou após o erro.

## Referências
GNU Smalltalk, Library Reference, classes Object e UndefinedObject: https://www.gnu.org/software/smalltalk/manual-base/gst-base.html;
Kotlin, Null safety: https://kotlinlang.org/docs/null-safety.html;
Kotlin, Equality: https://kotlinlang.org/docs/equality.html;
Goldberg & Robson, Smalltalk-80: The Language and its Implementation, 1983: http://stephane.ducasse.free.fr/FreeBooks/BlueBook/Bluebook.pdf;
Oracle, JVM Specification, SE 21, §2.4: https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-2.html;