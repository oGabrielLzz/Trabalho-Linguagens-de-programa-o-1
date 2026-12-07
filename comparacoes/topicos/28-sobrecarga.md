# 28 — Sobrecarga

## Pergunta que o tópico responde

Ao escrever uma chamada, o que determina qual código será executado? Comparamos três situações: rotular o valor 7, consultar a modalidade de uma avaliação e somar dois objetos que representam pontos.

## Sobrecarga: o mesmo nome tem assinaturas diferentes

Em Kotlin, definimos duas funções chamadas `rotulo`: uma recebe `Int` e produz o prefixo “Nota”; a outra recebe `Any` e produz “Valor”. O caso decisivo mantém o valor 7 nas duas chamadas:

```kotlin
val nota: Int = 7
val valor: Any = nota
println(rotulo(nota))   // Nota: 7
println(rotulo(valor))  // Valor: 7
```

Na primeira chamada, as duas assinaturas são aplicáveis e a de `Int` é a mais específica. Na segunda, a expressão passada tem tipo estático `Any`; o compilador escolhe `rotulo(Any)`. A execução não refaz essa escolha ao encontrar o inteiro. A mesma regra de resolução de sobrecarga também se aplica a métodos com múltiplas assinaturas candidatas. [Especificação Kotlin, Overload resolution, seções sobre candidatos aplicáveis e escolha do mais específico](https://kotlinlang.org/spec/overload-resolution.html)

Em GNU Smalltalk, mantivemos o mesmo receptor e o mesmo inteiro. Para pedir os dois formatos, o cliente enviou mensagens com **seletores diferentes**, `Rotulos nota: nota` e `Rotulos valor: nota`. O seletor identifica o método procurado na classe do receptor e, se necessário, em suas superclasses. Duas definições de `rotulo:` na mesma classe não criariam duas assinaturas selecionáveis pelo tipo do argumento. Para distinguir os formatos, o projeto pode usar seletores explícitos, como no exemplo. [Goldberg e Robson, *Smalltalk-80*, capítulo 3, seletores e métodos](https://vtda.org/books/Computing/Programming/Smalltalk-80_GoldbergRobson.pdf#page=62)

## Sobrescrita e despacho dinâmico: o receptor muda

No segundo caso, `Avaliacao` define a modalidade “regular” e a subclasse `Recuperacao` redefine a operação para devolver “recuperação”. **Sobrescrita** é essa redefinição na subclasse; **despacho dinâmico** é a seleção da implementação quando a chamada é executada. Em Kotlin, o método da classe base é `open` e a redefinição usa `override`. O laço trabalha com elementos do tipo estático `Avaliacao` e executa `avaliacao.modalidade()` para ambos. Em Smalltalk, envia `avaliacao modalidade` para ambos. A chamada permanece igual, mas as respostas mudam com o receptor. [Kotlin, Inheritance, seção Overriding methods](https://kotlinlang.org/docs/inheritance.html#overriding-methods) · [GNU Smalltalk User’s Guide, tutorial sobre classes e herança](https://www.gnu.org/software/smalltalk/manual/gst.html)

## Operadores: o que significa somar pontos?

Em Kotlin, a classe `Pontos` define `operator fun plus(outros: Pontos)`. Isso permite escrever `Pontos(3) + Pontos(4)`: o operador segue a convenção de chamada a `plus`. Em GNU Smalltalk, `+` é um seletor binário. Na expressão `(Pontos com: 3) + (Pontos com: 4)`, o primeiro objeto recebe a mensagem e o segundo é seu argumento. Em ambos os programas, o método soma os totais inteiros e cria um novo objeto com 7 pontos. [Kotlin, Operator overloading, seção Binary operations](https://kotlinlang.org/docs/operator-overloading.html#binary-operations) · [GNU Smalltalk User’s Guide, sintaxe de mensagens binárias](https://www.gnu.org/software/smalltalk/manual/gst.html)

## Experimento e resultados observados

As duas execuções produziram as cinco linhas abaixo. As duas primeiras decorrem da escolha estática de assinatura em Kotlin e da escolha explícita de seletor em Smalltalk. As duas seguintes isolam o efeito do receptor. [Código Kotlin](../../linguagem-contemporanea/sobrecarga/Rotulos.kt) · [Código GNU Smalltalk](../../linguagem-historica/sobrecarga/Rotulos.st)

```text
Nota: 7
Valor: 7
Modalidade: regular
Modalidade: recuperação
Total de pontos: 7
```

Com as imagens do projeto construídas, execute na raiz:

```sh
docker compose run --rm -T --entrypoint gst smalltalk -q /codigo/sobrecarga/Rotulos.st
docker compose run --rm -T --entrypoint sh kotlin -c 'kotlinc /codigo/sobrecarga/Rotulos.kt -include-runtime -d /tmp/rotulos.jar && java -jar /tmp/rotulos.jar'
```

## Consequências para o projeto

A sobrecarga Kotlin conserva um vocabulário curto no cliente. Em contrapartida, para prever o rótulo escolhido, o leitor precisa conhecer o tipo estático da expressão; generalizar uma variável de `Int` para `Any` já alterou a saída. Os seletores Smalltalk `nota:` e `valor:` tornam a escolha legível no local da chamada e deixam essa decisão com o cliente. Para modalidades de avaliação, onde o objetivo é justamente deixar a política variar com o objeto recebido, a sobrescrita permite manter o mesmo cliente nas duas linguagens.
