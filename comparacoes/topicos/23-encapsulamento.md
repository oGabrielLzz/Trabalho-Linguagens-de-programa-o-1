# 23 — Encapsulamento

## Pergunta que o tópico responde

Se a operação de registro só aceita notas de 0 a 10, o que impede um cliente de inserir 11 por outro caminho? No tópico 22, o teste chamava a operação pública e verificava o estado após a rejeição. Aqui mantemos a mesma regra e mudamos o ponto de observação: o cliente tenta acessar a coleção e chamar o auxiliar que insere uma nota.

## Como cada linguagem estabelece o limite

Em **GNU Smalltalk**, `| notas |` declara uma variável de instância. O cliente `boletim notas` envia uma mensagem com o seletor `notas`. A declaração da variável não cria um método com esse nome. Já `adicionar:` é um método existente, classificado no exemplo na categoria `private`. Essa categoria comunica a intenção do autor para quem navega pelos métodos. A busca da mensagem ainda encontra e executa o auxiliar quando o cliente o chama. [Código Smalltalk](../../linguagem-historica/encapsulamento/Boletim.st) · [Goldberg e Robson, *Smalltalk-80*, capítulo 3, relação entre mensagens e métodos](https://vtda.org/books/Computing/Programming/Smalltalk-80_GoldbergRobson.pdf#page=62) · [GNU Smalltalk Library Reference, MessageNotUnderstood](https://www.gnu.org/software/smalltalk/manual-base/html_node/MessageNotUnderstood.html)

Em **Kotlin/JVM**, a classe declara tanto a propriedade `notas` quanto a função `adicionar` com o modificador `private`. Os métodos da classe podem usar esses membros; o compilador rejeita o acesso que parte do cliente. O `val` fixa a referência à coleção; é o `private` que restringe a visibilidade. O cliente consulta a quantidade sem receber a lista mutável. [Código Kotlin](../../linguagem-contemporanea/encapsulamento/Boletim.kt) · [Documentação de Kotlin, Visibility modifiers, seção Class members](https://kotlinlang.org/docs/visibility-modifiers.html#class-members)

## Experimento e resultados observados

Na execução com GNU Smalltalk 3.2.5 e Kotlin/JVM 2.4.21, ambos registraram a nota 7 pela interface pública e informaram um registro. As tentativas seguintes partiram de código externo à classe.

| Tentativa do cliente | GNU Smalltalk | Kotlin/JVM |
|---|---|---|
| Ler a coleção | `boletim notas` sinalizou `MessageNotUnderstood` durante a execução. O cliente tratou a exceção e prosseguiu. | `boletim.notas` falhou na compilação. O diagnóstico identificou a propriedade como privada em `Boletim`. |
| Inserir 11 pelo auxiliar | `boletim adicionar: 11` foi executado. A quantidade passou de 1 para 2. | `boletim.adicionar(11)` falhou na compilação. O diagnóstico identificou a função como privada em `Boletim`. |

## Consequências e trade-offs

A diferença decisiva apareceu no auxiliar. Em Smalltalk, uma ferramenta ou outro cliente pode enviar a mensagem de um método marcado como interno. Isso facilita explorar o objeto, mas cria uma obrigação para quem precisa garantir a faixa de notas por qualquer chamada comum: concentrar a validação no ponto que efetivamente insere o valor ou eliminar o auxiliar que permite contorná-la. Em Kotlin, a restrição verificada pelo compilador permite manter o auxiliar separado e impede essa chamada externa direta. Ainda caberia ao autor evitar expor a própria lista por uma operação pública. O experimento trata do acesso comum em código de aplicação; reflexão não foi exercitada.

## Reprodução

A partir da raiz, com as imagens do projeto construídas:

```sh
docker compose run --rm -T --entrypoint gst smalltalk -q /codigo/encapsulamento/Boletim.st
docker compose run --rm -T --entrypoint sh kotlin -c 'cd /codigo/encapsulamento && kotlinc Boletim.kt -include-runtime -d /tmp/boletim.jar && java -jar /tmp/boletim.jar'
```

Os dois clientes Kotlin abaixo são exemplos de erro intencional. Compile cada um separadamente para observar o diagnóstico correspondente:

```sh
docker compose run --rm -T --entrypoint sh kotlin -c 'cd /codigo/encapsulamento && kotlinc Boletim.kt diagnosticos/Campo.kt -d /tmp/campo.jar'
docker compose run --rm -T --entrypoint sh kotlin -c 'cd /codigo/encapsulamento && kotlinc Boletim.kt diagnosticos/Auxiliar.kt -d /tmp/auxiliar.jar'
```
