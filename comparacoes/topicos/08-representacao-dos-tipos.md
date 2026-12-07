# 08 — Representação dos tipos

## Pergunta que o tópico responde

Para o tipo inteiro de cada linguagem, quem define a representação e o conjunto de valores: a linguagem, a plataforma ou a implementação? E o que acontece quando um cálculo ultrapassa esse conjunto?

## Conceitos da disciplina usados

Os slides lembram que "tipos inteiros implementados em uma máquina possuem conjuntos finitos", que operações "podem produzir resultados matemáticos fora desses conjuntos" e que "as LPs podem adotar diferentes regras para lidar com overflow". Lembram também que algumas linguagens especificam os tamanhos com precisão (como Java), enquanto outras os deixam para a implementação (como C). O tipo escolhido determina o **conjunto de valores** e, em alguns casos, "como um valor é representado internamente".

## Como Smalltalk (GNU Smalltalk 3.2.5) trata

A partir de uma análise feita do tipo `Integer`, com suas subclasses `SmallInteger`, `LargePositiveInteger` e `LargeNegativeInteger`, pode-se fazer as seguintes considerações:

- **Representação.** No GNU Smalltalk, o valor de um `SmallInteger` "é codificado diretamente no OOP" (o ponteiro de objeto), sem um objeto separado na memória. É um inteiro *marcado* (*tagged*). Por isso ele tem menos bits que a palavra da máquina.
- **Conjunto de valores.** A documentação da biblioteca diz que `SmallInteger` representa "inteiros com sinal de 30 bits". Esse texto vem da época em que os computadores trabalhavam com palavras de 32 bits. Na VM de 64 bits usada pelo grupo, a faixa observada foi de −2⁶² a 2⁶² − 1. **A faixa é, portanto, uma propriedade da implementação e da arquitetura, e não da linguagem**. Então, foi possícel descobrir esse número através do experimento, não da documentação.
- **Fora da faixa.** Quando o resultado excede `SmallInteger`, a aritmética produz um `LargePositiveInteger` ou `LargeNegativeInteger`, que "implementam aritmética de precisão arbitrária". O programador não escolhe nem vê a troca, exceto ao consultar `class`.

```smalltalk
SmallInteger largest + 1.     "4611686018427387904 (LargePositiveInteger)"
25 factorial.                 "15511210043330985984000000 (LargePositiveInteger)"
```

Saída observada (`linguagem-historica/representacao/Exemplo.st`):

```text
SmallInteger: de -4611686018427387904 a 4611686018427387903
2147483647 + 1 = 2147483648 (SmallInteger)
SmallInteger largest + 1 = 4611686018427387904 (LargePositiveInteger)
SmallInteger smallest - 1 = -4611686018427387905 (LargeNegativeInteger)
25 factorial = 15511210043330985984000000 (LargePositiveInteger)
25! pelo laço = -17259117917714566348800 (LargeNegativeInteger)
Os dois resultados coincidem? false
(2 raisedTo: 31) * (2 raisedTo: 31) = 4611686018427387904
(2 raisedTo: 32) * (2 raisedTo: 32) = 0  [esperado: 18446744073709551616]
```

As linhas de soma e subtração confirmam a promoção automática.".

## Como Kotlin (2.4.21, JVM) trata

- **Especificação da linguagem.** `kotlin.Int` deve conseguir guardar "pelo menos" a faixa de −2³¹ a 2³¹ − 1. Se uma operação transbordar, "o resultado é não especificado", mas "uma implementação de plataforma pode especificar o comportamento". A especificação também afirma que Kotlin "não tem um tipo inteiro de precisão arbitrária embutido".
- **Plataforma JVM.** A documentação de Kotlin fixa `Int` em 32 bits (−2 147 483 648 a 2 147 483 647) e afirma que o compilador "não produz automaticamente um erro quando ocorre transbordamento de inteiros". O valor "dá a volta" (*wraps around*). Na JVM, isso decorre da "aritmética de inteiros com sinal em complemento de dois".
- **Alternativas.** Para detectar o transbordamento, a JVM oferece os métodos `Math.*Exact`, que lançam `ArithmeticException`. Para precisão arbitrária, há `java.math.BigInteger`, que pertence à biblioteca Java, e não à linguagem Kotlin.

```kotlin
var contador = Int.MAX_VALUE
contador += 1                       // -2147483648
Math.addExact(Int.MAX_VALUE, 1)     // ArithmeticException
```

Saída observada (`linguagem-contemporanea/representacao/Exemplo.kt`):

```text
Int: 32 bits, de -2147483648 a 2147483647
Long: 64 bits, de -9223372036854775808 a 9223372036854775807
Int.MAX_VALUE + 1 = -2147483648
Math.addExact(Int.MAX_VALUE, 1) -> ArithmeticException: integer overflow
130.toByte() = -126
25! com Int: 2076180480
25! com Long: 7034535277573963776
25! com BigInteger: 15511210043330985984000000
```

Com `Int` e `Long`, 25! transborda **sem nenhum aviso** e devolve valores plausíveis, mas errados. Só `BigInteger` dá o resultado matemático, o mesmo de `25 factorial` em Smalltalk.

## Diferenças

| Aspecto | Smalltalk (GNU 3.2.5, VM 64 bits) | Kotlin (2.4.21/JVM) |
|---|---|---|
| Quem fixa a faixa | A implementação (`SmallInteger`: documentado como 30 bits; observado 63 bits com sinal, de −2⁶² a 2⁶² − 1) | A especificação fixa um mínimo (−2³¹ a 2³¹ − 1); a plataforma JVM fixa exatamente 32 bits |
| Representação | Inteiro marcado no ponteiro (`SmallInteger`) ou objeto de precisão arbitrária (`Large…Integer`) | Complemento de dois, 32 bits (`int` da JVM) |
| Comportamento ao exceder | Muda de classe e preserva o valor matemático | Não especificado pela linguagem; na JVM dá a volta silenciosamente |
| Precisão arbitrária | Embutida e automática | Biblioteca (`BigInteger`), escolha explícita do programador |
| Detecção de transbordamento | Desnecessária no modelo da linguagem | Opcional, via `Math.addExact` e similares |
| `2147483647 + 1` | `2147483648` | `-2147483648` |


## Decisões de projeto que explicam as diferenças

- **Smalltalk:** Como inteiros são objetos e a aritmética é escrita na própria biblioteca, a linguagem pode trocar a representação por trás da mesma mensagem `+`. O caso comum (`SmallInteger`) é rápido, e o caso raro (`Large…Integer`) é correto, mas mais caro. O programador vê apenas "um inteiro".
- **Kotlin:** `Int` corresponde ao `int` da JVM, com tamanho fixo e operações em uma instrução, o que facilita a interoperabilidade com bibliotecas Java que exigem 32 bits. A especificação deixa o transbordamento "não especificado" justamente para não amarrar a linguagem a uma plataforma.

## Consequências e trade-offs

### Comparação A: promoção automática × transbordamento silencioso

**Mecanismo**

* Smalltalk: quando o resultado excede `SmallInteger`, a operação devolve `LargePositiveInteger` ou `LargeNegativeInteger`, de precisão arbitrária. Observado no experimento: `SmallInteger largest + 1` → `LargePositiveInteger`.
* Kotlin: o transbordamento de `Int` não gera erro, na JVM o valor "dá a volta". Observado no experimento: `Int.MAX_VALUE + 1` → `-2147483648`.

**Decisão de projeto**

* Smalltalk: inteiros são objetos e a aritmética é escrita na biblioteca, de modo que a representação pode mudar por trás da mesma mensagem `+`.
* Kotlin: `Int` corresponde ao `int` da JVM, de tamanho fixo, por compatibilidade com Java, a especificação deixa o resultado do transbordamento "não especificado" para não amarrar a linguagem a uma plataforma.

**Vantagem**

* Smalltalk: no modelo da linguagem, o valor matemático é preservado sem que o programador pense na faixa. Observado no experimento: `25 factorial` correto.
* Kotlin: custo constante e previsível de cada operação, o tamanho fixo facilita trabalhar com APIs e formatos que exigem exatamente 32 bits.

**Desvantagem**

* Smalltalk: como foi possível observar no experimento, a implementação testada não cumpre o modelo na multiplicação, pois 25! calculado em laço deu negativo e 2³² × 2³² deu 0. 
* Kotlin: o erro é mais silencioso e produz resultados mais próximos. Observado no experimento: 25! com `Int` → `2076180480`; com `Long` → `7034535277573963776`.

**Trade-off**

* Smalltalk: exatidão automática (no modelo) × dependência da qualidade da implementação.
* Kotlin: previsibilidade de custo × responsabilidade do programador de prever a faixa.

### Comparação B: faixa definida pela implementação × faixa mínima na especificação e fixada pela plataforma

**Mecanismo**

* Smalltalk: a faixa de `SmallInteger` depende da VM, mas a documentação diz "inteiros com sinal de 30 bits". Isso foi observado no experimento na VM de 64 bits: −2⁶² a 2⁶² − 1.
* Kotlin: a especificação exige "pelo menos" −2³¹ a 2³¹ − 1, em Kotlin/JVM, `Int` tem exatamente 32 bits em complemento de dois. Observado no experimento: `Int: 32 bits`.

**Decisão de projeto**

* Smalltalk: visa esconder a representação do programador, e para isso `SmallInteger` é um detalhe de eficiência, porque o valor fica marcado no ponteiro.
* Kotlin: visa tornar a faixa parte do tipo, visível no nome (`Int`, `Long`) e nas constantes (`Int.MAX_VALUE`).

**Vantagem**

* Smalltalk: o programa não precisa mudar quando a VM muda de 32 para 64 bits, só o desempenho se altera.
* Kotlin: na JVM, o mesmo programa tem a mesma faixa em qualquer máquina.

**Desvantagem**

* Smalltalk: a documentação pode ficar desatualizada em relação à implementação, e isso foi comprovado pelo experimento: 30 bits documentados contra 63 bits observados.
* Kotlin: o comportamento no transbordamento é garantido pela plataforma, não pela linguagem.

**Trade-off**

* Smalltalk: abstração da representação (portabilidade do código) × incerteza sobre limites e custo.
* Kotlin: faixa explícita e documentada × acoplamento do comportamento à plataforma escolhida.

### Comparação C: precisão arbitrária embutida × precisão arbitrária opcional em biblioteca

**Mecanismo**

* Smalltalk: inteiros grandes fazem parte da hierarquia numérica e são usados automaticamente.
* Kotlin: a especificação afirma que não há "tipo inteiro de precisão arbitrária embutido", usa-se `java.math.BigInteger`, escolhido explicitamente. Observado no experimento: só `BigInteger` deu 25! correto.

**Decisão de projeto**

* Smalltalk: um único conceito, "inteiro", para o programador.
* Kotlin: reaproveitar a biblioteca Java em vez de ampliar a linguagem.

**Vantagem**

* Smalltalk: o mesmo operador `*` serve para qualquer tamanho, por isso o código do fatorial é idêntico para 5! e para 100!.
* Kotlin: quem não precisa de números grandes não paga por eles, portanto o custo extra só existe onde `BigInteger` foi escolhido.

**Desvantagem**

* Smalltalk: a mesma linha pode passar a alocar objetos grandes sem que o código mude, o que dificulta prever o desempenho.
* Kotlin: `BigInteger` não usa os operadores comuns no exemplo (`multiply`, `valueOf`), o que reduz a legibilidade. Observado no código do experimento.

**Trade-off**

* Smalltalk: redigibilidade e correção × custo invisível.
* Kotlin: custo sob controle do programador × código mais longo quando se precisa de exatidão.

## Experimento

| | Smalltalk | Kotlin |
|---|---|---|
| Código | `linguagem-historica/representacao/Exemplo.st` | `linguagem-contemporanea/representacao/Exemplo.kt` |
| Executar | `docker compose run --rm smalltalk representacao` | `docker compose run --rm kotlin representacao` |