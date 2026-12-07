# 22 — Tipos abstratos de dados (TADs)

## Pergunta que o tópico responde

O que um cliente pode esperar de um boletim quando tenta registrar uma nota inválida? Um tipo abstrato de dados é definido pelos valores que representa, pelas operações disponíveis e pelas regras que essas operações devem respeitar. Para o boletim, podemos descrever essas regras antes de escolher a coleção que armazenará as notas.

## Contrato do boletim

A **invariante** é que toda nota registrada seja um inteiro no intervalo fechado de 0 a 10. Ela vale para o boletim vazio e deve continuar verdadeira depois de cada operação.

| Operação | Comportamento previsto |
|---|---|
| Criar | O boletim começa vazio. |
| Registrar uma nota válida | Acrescenta a nota e aumenta a quantidade em um. Os limites 0 e 10 são válidos. |
| Tentar registrar um inteiro fora da faixa | Sinaliza uma falha e preserva as notas anteriores. |
| Consultar a quantidade | Devolve o número de registros sem alterar o boletim. |

## Como cada linguagem implementa o contrato

Em **GNU Smalltalk**, o cliente envia a mensagem `registrar:`. O método verifica se o argumento é uma instância de `Integer` ou de uma de suas subclasses. Só então avalia a faixa com `between: 0 and: 10`. Se a condição falhar, `error:` sinaliza o erro antes que o método chegue a `notas add: nota`. A representação escolhida é uma `OrderedCollection`. [Código Smalltalk](../../linguagem-historica/tads/Boletim.st) · [GNU Smalltalk User’s Guide, tutorial, seções sobre condições e tratamento de exceções](https://www.gnu.org/software/smalltalk/manual/gst.html)

Em **Kotlin/JVM**, a assinatura `registrar(nota: Int)` já permite ao compilador verificar o tipo do argumento. A faixa de notas depende de uma regra do boletim: tanto 6 quanto 11 são valores de `Int`. Por isso, o método executa `require(nota in 0..10)` antes de `notas.add(nota)`. Se a condição for falsa, a biblioteca lança uma `IllegalArgumentException`. A representação escolhida é uma lista mutável de inteiros. [Código Kotlin](../../linguagem-contemporanea/tads/Boletim.kt) · [Kotlin, Functions, seção Parameters](https://kotlinlang.org/docs/functions.html#parameters) · [Biblioteca padrão de Kotlin, require](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/require.html)

## Experimento e resultado observado

Em GNU Smalltalk 3.2.5 e Kotlin/JVM 2.4.21, o cliente criou um boletim e submeteu a mesma sequência. A cada tentativa, consultou a quantidade antes e depois. As notas válidas intercaladas com as inválidas também permitiram verificar que o boletim continuava utilizável após o erro.

```text
Quantidade inicial: 0
Nota 6: aceita | 0 -> 1
Nota -1: rejeitada | 1 -> 1
Nota 0: aceita | 1 -> 2
Nota 11: rejeitada | 2 -> 2
Nota 10: aceita | 2 -> 3
```

Os dois programas produziram essa saída. As contagens mostram que as rejeições não aumentaram nem reduziram o número de registros. A leitura do método explica por que o conteúdo anterior também foi preservado: a única instrução que modifica a coleção fica depois da validação.

Para reproduzir, com as imagens do projeto construídas, execute na raiz:

```sh
docker compose run --rm -T --entrypoint gst smalltalk -q /codigo/tads/Boletim.st
docker compose run --rm -T --entrypoint sh kotlin -c 'kotlinc /codigo/tads/Boletim.kt -include-runtime -d /tmp/tad.jar && java -jar /tmp/tad.jar'
```

## Consequências para o projeto

A assinatura Kotlin informa ao cliente qual tipo fornecer e antecipa a detecção de um argumento incompatível. Em Smalltalk, o método decide durante a execução quais objetos aceita, o que lhe dá flexibilidade e exige uma verificação explícita para este domínio. Nas duas implementações, concentrar a regra dentro de `registrar` permite que todos os clientes contem com a mesma garantia. Se a validação ocorresse após a inserção, a exceção avisaria sobre o erro quando a nota inválida já estivesse no boletim.
