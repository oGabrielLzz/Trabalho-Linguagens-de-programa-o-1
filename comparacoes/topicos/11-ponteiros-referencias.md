# 11 - Ponteiros e referências

Ambiente: GNU Smalltalk 3.2.5 (Debian) e Kotlin 2.4.21 em JDK 21, executados com Docker

## Pergunta que o tópico responde
Como ambas linguagens lidam com referências a objetos e valores nulos? Quais consequências para a segurança e confiabilidade?

## Como Smalltalk trata
Em GNU Smalltalk, não existem ponteiros explícitos nem aritmética de ponteiros. Logo, toda variável armazena a referência a um objeto alocado na heap. O trecho "filaB := filaA" gera aliasing, o que é confirmado nos resultados, onde a inserção de elemento em B aumenta o tamanho de A. Com a cópia é criado um objeto independente, embora o conteúdo seja equivalente.

Para a ausência de valor, Smalltalk utiliza "nil", que é um objeto comum, instância da classe UndefinedObject. Nos resultados "itemAusente size" resulta em 0, considerando que UndefinedObject implementa o método size no GNU Smalltalk.

Trecho de código:
('Mesmo objeto? ', (filaA == filaB) printString) displayNl.

('Tamanho de filaA antes de alterar filaB: ', filaA size printString) displayNl.
filaB add: 'Slides'.
('Tamanho de filaA apos alterar filaB: ', filaA size printString) displayNl.

copiaFila := filaA copy. "Novo objeto"
('Copia e o mesmo objeto? ', (filaA == copiaFila) printString) displayNl.
('Copia tem mesmo conteudo? ', (filaA = copiaFila) printString) displayNl.

## Como Kotlin trata
Kotlin também não expõe ponteiros ou aritmética de ponteiros ao programador, e trabalha com referências gerenciadas a objetos na heap. O trecho "val filaB = filaA" utiliza aliasing assim como Smalltalk, fazendo referência a objetos diferentes caso seja feita uma cópia e ainda se mantendo equivalente.

Kotlin incorpora null safety no sistema de tipos estáticos, onde referências  que podem ser ausentes precisam ser declaradas como anuláveis (String?). Caso seja utilizado o operador !!, a veificação estática é contornada e uma NullPointerException ocorre em tempo de execução.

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
| Ausência de valor | Objeto nil (UndefinedObject) | Tipo anulável (T?) e não nulo (T) |


## Decisões de projeto que explicam as diferenças
Smalltalk foi projetada sob o princípio onde "tudo é objeto" e tipagem dinâmica para maximizar simplicidade conceitual e flexibilidade interativa, por isso nil é objeto como qualquer outro. Já Kotlin foi projetada para modernizar o desenvolvimento na JVM, priorizando eliminar erros de referência nula em tempo de compilação sem abrir mão da interoperabilidade com código Java.

## Consequências e trade-offs
Referências implícitas sem aritmética de ponteiros: Ao substituir ponteiros explícitos por referências gerenciadas, as linguagens eliminam acessos inválidos diretos à memória, o que aumenta o ganho em confiabilidade e segurança, mas exigem atenção ao aliasing em objetos mutáveis, onde alterações por uma referência afetam outras variáveis que apontam para o mesmo objeto.

Null safety estático vs. nil dinâmico: O sistema de tipos anuláveis do Kotlin aumenta significativamente a confiabilidade ao detectar possíveis acessos a null antes da execução, adicionando operadores e regras sintáticas (?, ?:, !!) que prejudicam a facilidade de aprendizado e a redigibilidade. O Smalltalk preserva ortogonalidade e simplicidade sintática ao tratar nil como objeto comum, porém, transporta o risco de falhas por ausência de valor para o tempo de execução.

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

SMALLTALK
Mesmo objeto? true
Tamanho de filaA antes de alterar filaB: 1
Tamanho de filaA apos alterar filaB: 2
Copia e o mesmo objeto? false
Copia tem mesmo conteudo? true
Tamanho copiaFila: 1 | filaA: 2
itemAusente e nil? true
0

## Referências
GNU Project. GNU Smalltalk User's Guide / Library Reference;
Kotlin Language Specification e documentação oficial