# 27 — Programação genérica

## Pergunta que o tópico responde

Podemos escrever uma única operação que devolva o primeiro elemento de uma coleção de notas ou de nomes? E como o cliente sabe quais operações pode aplicar ao elemento recebido? No tópico 26, a implementação da regra mudava conforme o receptor. Aqui, o algoritmo de seleção permanece o mesmo: o que varia é o tipo do elemento.

## Como a reutilização funciona

Em **Kotlin**, a função abaixo declara um parâmetro de tipo `T`. O mesmo `T` aparece no tipo da lista e no retorno. Assim, para uma lista de inteiros o compilador infere um resultado inteiro; para uma lista de textos, um resultado textual. O cliente pode usar o valor diretamente, sem conversão explícita. A seleção pressupõe uma coleção não vazia, condição que `List<T>` por si só não garante. [Código Kotlin](../../linguagem-contemporanea/genericos/Primeiro.kt) · [Kotlin, Generics, seção Generic functions](https://kotlinlang.org/docs/generics.html#generic-functions) · [Biblioteca padrão, first](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.collections/first.html)

```kotlin
fun <T> primeiro(itens: List<T>): T = itens.first()
```

Em **GNU Smalltalk**, usamos um bloco que envia a mensagem `first` ao argumento. Ele devolve o objeto encontrado, seja o número 7 ou o nome Ana. O bloco não declara um parâmetro de tipo nem restringe a entrada a uma classe específica. Seu contrato exige que o objeto entenda `first` e tenha um primeiro elemento. A reutilização vem do protocolo de mensagens e da tipagem dinâmica. [Código Smalltalk](../../linguagem-historica/genericos/Primeiro.st) · [GNU Smalltalk Library Reference, classe SequenceableCollection, protocolo de acesso](https://www.gnu.org/software/smalltalk/manual-base/gst-base.pdf)

```smalltalk
primeiro := [:itens | itens first].
```

## Experimento e resultados observados

| Uso do valor devolvido | GNU Smalltalk 3.2.5 | Kotlin/JVM 2.4.21 |
|---|---|---|
| Selecionar o primeiro de 7 e 9 e calcular seu dobro | 14 | 14 |
| Selecionar o primeiro de Ana e Bia e consultar seu tamanho | 3 | 3 |
| Multiplicar o primeiro nome por 2 | A execução chegou ao envio de `*` e sinalizou `MessageNotUnderstood`. | O compilador identificou o receptor como `String` e rejeitou a operação. |

A diferença apareceu **depois da seleção**. Smalltalk conseguiu devolver o nome; a falha ocorreu quando o cliente pediu ao texto que se multiplicasse por 2. Em Kotlin, a assinatura genérica levou o tipo do elemento até o cliente. O diagnóstico observado foi `unresolved reference 'times' for operator '*' on receiver of type 'String'`. [Cliente Kotlin de diagnóstico](../../linguagem-contemporanea/genericos/diagnosticos/NomeComoNumero.kt) · [GNU Smalltalk Library Reference, MessageNotUnderstood](https://www.gnu.org/software/smalltalk/manual-base/html_node/MessageNotUnderstood.html)

## Consequências para o projeto

Com o bloco Smalltalk, outra coleção que ofereça o mesmo protocolo pode aproveitar a seleção sem implementar uma interface nominal adicional. Cabe a quem usa o resultado garantir que ele entenda a próxima mensagem. Na função Kotlin, declarar `List<T>` restringe as entradas aceitas, mas dá ao compilador informação suficiente para verificar a próxima operação. Nos exemplos, as duas versões evitaram duplicar o algoritmo; a vantagem específica do parâmetro de tipo apareceu ao detectar o uso incorreto do nome antes da execução.

## Reprodução

Com as imagens do projeto construídas, execute na raiz:

```sh
docker compose run --rm -T --entrypoint gst smalltalk -q /codigo/genericos/Primeiro.st
docker compose run --rm -T --entrypoint sh kotlin -c 'cd /codigo/genericos && kotlinc Primeiro.kt -include-runtime -d /tmp/primeiro.jar && java -jar /tmp/primeiro.jar'
```

O exemplo Smalltalk captura a exceção e imprime o seletor. Para observar o erro intencional do Kotlin, compile o cliente separadamente:

```sh
docker compose run --rm -T --entrypoint sh kotlin -c 'cd /codigo/genericos && kotlinc Primeiro.kt -d /tmp/primeiro.jar && kotlinc -classpath /tmp/primeiro.jar diagnosticos/NomeComoNumero.kt -d /tmp/cliente.jar'
```
