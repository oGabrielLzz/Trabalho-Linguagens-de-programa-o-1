# 21 — Abstração

## Pergunta que o tópico responde

Para retirar o último livro colocado em uma pilha, o programa que usa a pilha precisa saber como os livros estão armazenados? Comparamos a mesma sequência de operações em GNU Smalltalk 3.2.5 e Kotlin/JVM 2.4.21.

## Abstração de processo e de dados

**Abstração de processo.** Desempilhar consiste em retirar o livro do topo e devolvê-lo a quem fez a chamada. O nome da operação reúne esses dois efeitos. O cliente pode imprimir o livro retirado sem procurar sua posição nem escrever a remoção. Consultar o topo é outra operação: ela devolve o livro e o deixa na pilha.

**Abstração de dados.** Uma pilha representa uma sequência em que o último livro colocado é o primeiro a sair (LIFO). Para usá-la, o cliente conhece três operações: empilhar, consultar o topo e desempilhar. A escolha de uma coleção e de qual extremidade representa o topo fica dentro da implementação. Neste exemplo, consultamos e retiramos livros apenas quando a pilha contém pelo menos um elemento.

## Como as duas linguagens expressam a ideia

| Aspecto | GNU Smalltalk | Kotlin/JVM |
|---|---|---|
| Colocar um livro | `pilha empilhar: 'Livro A'` envia ao receptor a mensagem com o livro como argumento. | `pilha.empilhar("Livro A")` chama um método cujo parâmetro é do tipo `String`. |
| Retirar o topo | `pilha desempilhar` devolve o resultado de `livros removeLast`. | `pilha.desempilhar()` devolve o resultado de `livros.removeLast()`. |
| Representação escolhida | Uma `OrderedCollection`; o fim da coleção representa o topo. | Uma lista mutável de títulos; o último elemento representa o topo. |

No modelo de Smalltalk, as mensagens que o receptor entende formam seu protocolo. Em Kotlin, as declarações dos métodos também informam ao compilador o tipo do argumento e do resultado. Para o cliente, a diferença aparece ao chamar a operação: a assinatura Kotlin explicita que empilhamos títulos do tipo `String`; em Smalltalk, o parâmetro `livro` deixa em aberto a classe do objeto enviado. Os exemplos exercitam somente títulos textuais. [Goldberg e Robson, *Smalltalk-80: The Language and Its Implementation*, início do capítulo 3](https://vtda.org/books/Computing/Programming/Smalltalk-80_GoldbergRobson.pdf#page=62) · [GNU Smalltalk User’s Guide, capítulo 6, Tutorial](https://www.gnu.org/software/smalltalk/manual/gst.html) · [Kotlin, Functions, seções Function usage e Parameters](https://kotlinlang.org/docs/functions.html)

## Experimento e resultado observado

Nos dois programas, o cliente empilha A, empilha B, imprime o título retirado e consulta o topo restante. Se o cliente manipulasse diretamente uma lista, precisaria conhecer a convenção de que o fim da lista é o topo. Aqui essa decisão aparece apenas nos métodos da pilha. [Código Smalltalk](../../linguagem-historica/abstracao/PilhaDeLivros.st) · [Código Kotlin](../../linguagem-contemporanea/abstracao/PilhaDeLivros.kt)

Com as imagens do projeto construídas, executamos na raiz do repositório:

```sh
docker compose run --rm -T --entrypoint gst smalltalk -q /codigo/abstracao/PilhaDeLivros.st
docker compose run --rm -T --entrypoint sh kotlin -c 'kotlinc /codigo/abstracao/PilhaDeLivros.kt -include-runtime -d /tmp/pilha.jar && java -jar /tmp/pilha.jar'
```

Saída observada nas duas execuções:

```text
Livro retirado: Livro B
Topo atual: Livro A
```

## Decisão de projeto e consequências

As duas versões dão ao cliente o vocabulário do problema. Uma troca de representação, por exemplo guardar o topo no início da coleção, exigiria adaptar os métodos que inserem, consultam e removem. O cliente poderia conservar as mesmas chamadas desde que a ordem de saída continuasse a mesma. O benefício é concentrar essa decisão em um único lugar. O custo é definir com precisão o significado de cada operação: quem lê apenas `topo` e `desempilhar` precisa saber qual delas altera a pilha.
