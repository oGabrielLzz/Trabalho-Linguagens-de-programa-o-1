# 26 — Polimorfismo

## Pergunta que o tópico responde

Como a nota 6 pode ser recusada na avaliação regular e aceita na recuperação, se o código que pergunta pela aprovação é o mesmo? O experimento mantém a nota e a chamada fixas e troca apenas o objeto que representa a regra. Esse objeto é o **receptor** da operação.

## Como cada linguagem escolhe o comportamento

Em **GNU Smalltalk**, a chamada central é `regra aceita: nota`. As classes `Regular` e `Recuperacao` definem o mesmo seletor, `aceita:`. A primeira compara a nota com 7; a segunda, com 5. Durante a execução, a busca do método começa na classe do receptor. O cliente precisa conhecer a mensagem e o significado da resposta. As duas classes podem oferecer esse protocolo sem declarar uma interface comum à aplicação. [Código Smalltalk](../../linguagem-historica/polimorfismo/Regras.st) · [Goldberg e Robson, *Smalltalk-80*, capítulo 3, relação entre seletor, classe e método](https://vtda.org/books/Computing/Programming/Smalltalk-80_GoldbergRobson.pdf#page=62)

Em **Kotlin/JVM**, a função `avaliar(regra: Regra, nota: Int)` chama `regra.aceita(nota)`. A interface `Regra` declara que a operação recebe um inteiro e devolve um booleano. As classes implementam essa interface e fornecem suas versões com `override`. Há duas decisões: o compilador verifica se o cliente pode fazer a chamada pelo tipo declarado, e o receptor concreto determina qual implementação executa. Esse é um exemplo de **polimorfismo por subtipagem**. [Código Kotlin](../../linguagem-contemporanea/polimorfismo/Regras.kt) · [Kotlin, Interfaces, seção Implementing interfaces](https://kotlinlang.org/docs/interfaces.html#implementing-interfaces)

## Experimento e resultados observados

| Objeto usado com a nota 6 | GNU Smalltalk 3.2.5 | Kotlin/JVM 2.4.21 |
|---|---|---|
| `Regular` | `false` | `false` |
| `Recuperacao` | `true` | `true` |
| `Aviso`, classe sem regra de aprovação | A execução chegou ao envio de `aceita:` e sinalizou `MessageNotUnderstood`. | A compilação do cliente foi interrompida ao passar um `Aviso` onde se exigia `Regra`. |

No GNU Smalltalk, o cliente tratou a exceção e imprimiu `Aviso: MessageNotUnderstood (aceita:)`. Em Kotlin, compilamos o cliente incompatível separadamente. O diagnóstico foi `argument type mismatch: actual type is 'Aviso', but 'Regra' was expected.` O teste com o tipo incompatível identifica **quando** a incompatibilidade é detectada. Os dois primeiros casos mostram **qual implementação** é escolhida entre receptores válidos. [Cliente Kotlin incompatível](../../linguagem-contemporanea/polimorfismo/diagnosticos/SemRegra.kt) · [GNU Smalltalk Library Reference, MessageNotUnderstood](https://www.gnu.org/software/smalltalk/manual-base/html_node/MessageNotUnderstood.html)

## Consequências e relação com os próximos tópicos

Uma terceira política pode responder à mesma pergunta sem alterar o corpo de `avaliar`. Em Smalltalk, implementar o seletor basta para que o cliente tente usá-la. Isso favorece a experimentação e torna importante exercitar os caminhos pelos quais receptores diferentes podem chegar à chamada. Em Kotlin, declarar a relação com a interface exige mais estrutura e permite identificar clientes incompatíveis antes de executar o programa. O tipo de retorno assegura que a resposta seja booleana; cabe ao autor de cada regra escolher o limite correto.

Aqui a variação está no **receptor**. No polimorfismo **paramétrico**, uma operação como obter o primeiro item pode preservar a relação entre o tipo dos elementos e o tipo do resultado (tópico 27). Na **sobrecarga**, forma de polimorfismo *ad hoc*, podem existir assinaturas distintas com o mesmo nome (tópico 28). Neste experimento, as duas regras Kotlin usam exatamente a mesma assinatura.

## Reprodução

Com as imagens construídas, execute na raiz do projeto:

```sh
docker compose run --rm -T --entrypoint gst smalltalk -q /codigo/polimorfismo/Regras.st
docker compose run --rm -T --entrypoint sh kotlin -c 'cd /codigo/polimorfismo && kotlinc Regras.kt -include-runtime -d /tmp/regras.jar && java -jar /tmp/regras.jar'
```

Para reproduzir o erro intencional de compilação do cliente Kotlin:

```sh
docker compose run --rm -T --entrypoint sh kotlin -c 'cd /codigo/polimorfismo && kotlinc Regras.kt -d /tmp/regras.jar && kotlinc -classpath /tmp/regras.jar diagnosticos/SemRegra.kt -d /tmp/aviso.jar'
```
