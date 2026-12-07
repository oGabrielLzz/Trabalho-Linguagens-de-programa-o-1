# 07 — Tipos primitivos

## Pergunta que o tópico responde

Quais tipos básicos cada linguagem oferece e o que acontece quando o mesmo cálculo simples (a média das notas 7 e 8) é feito com inteiros, números reais, booleanos e caracteres em cada uma?

## Conceitos da disciplina usados

De acordo com o que vimos nas aulas, o slide define **tipo** como um "conjunto de valores que possuem comportamento uniforme", e os **tipos primitivos** como um conjunto que "possuem valores que, no modelo da linguagem, não são decompostos em valores mais simples". Sua implementação "pode sofrer influência direta do hardware", e cada linguagem oferece seu próprio conjunto: inteiros, ponto flutuante, caractere e booleano. O slide de polimorfismo acrescenta a **coerção** (conversão implícita), que "aumenta conveniência, mas pode ocultar erros".

## Como Smalltalk (GNU Smalltalk 3.2.5) trata

Em Smalltalk, as variáveis são automaticamente inicializadas com uma instância da classe `UndefinedObject`. Isso significa que, o Smalltalk não distingue, para o programador, valores primitivos de objetos. Um inteiro é um objeto que recebe mensagens: `9 + 7` envia a mensagem `+` ao objeto 9 com o argumento 7, visto que, de acordo com o  GNU Smalltalk library reference, "a matemática não é um caso especial". O Smalltalk-80 oferece inteiros (SmallInteger, LargePositiveInteger e LargeNegativeInteger), frações (Fraction), reais (Float), booleanos e caracteres (Character). O GNU Smalltalk divide Float em três precisões, FloatE, FloatD e FloatQ, e usa FloatD para os literais reais. Os valores true e false são objetos das classes True e False, como o experimento confirmou.

```smalltalk
soma := 7 + 8.
soma / 2.              "15/2 — uma Fraction: / entre inteiros é exata"
soma // 2.             "7  — divisão inteira"
(soma / 2) asFloat.    "7.5 — conversão pedida por mensagem"
(1/10) + (2/10) = (3/10).   "true — a fração é exata"
[3 + 'a'] on: Error do: [...]  "erro só na execução"
```

Saída observada (`linguagem-historica/tipos/Exemplo.st`):

```text
Soma: 15 (SmallInteger)
Soma / 2: 15/2 (Fraction)
Soma // 2: 7 (SmallInteger)
(Soma / 2) asFloat: 7.5 (FloatD)
0.1 + 0.2 = 0.3? false
1/10 + (2/10) = (3/10)? true
Aprovada: true (True)
Conceito: A, código 65 (Character)
3 + 'a' -> MessageNotUnderstood: did not understand #generality
```

A última linha mostra como a operação mista é resolvida. `SmallInteger>>+` não sabe somar uma `String`, então tenta converter o argumento para a "generalidade" numérica dele. A `String` não entende a mensagem `generality`, e o erro só aparece **durante a execução**. Entre números, o mesmo mecanismo faz a coerção automática: `(1/2) = 0.5` responde `true`, e `1/3 + 0.5` produz um `FloatD`. A coerção é implementada na própria biblioteca, na classe `Number`.

## Como Kotlin (2.4.21, JVM) trata

Kotlin oferece os tipos numéricos `Byte`, `Short`, `Int` e `Long` (inteiros) e `Float` e `Double`, além de `Boolean` e `Char`. No código, todos esses valores se comportam como objetos, com métodos e propriedades. Na JVM, porém, os valores não anuláveis costumam serem transformados em primitivos (`int`, `double`) e só são encaixotados (*boxing*) quando o tipo é anulável (`Int?`) ou genérico. Essa é uma decisão do **alvo JVM**, não da linguagem: a especificação diz que esses tipos "podem ou não ter representações diferentes em tempo de execução, dependendo da plataforma".

Os tipos numéricos "não são subtipos uns dos outros", e Kotlin "não suporta conversão implícita em atribuições ou argumentos de função". A conversão é explícita (`toDouble()`, `toInt()`, etc.). Nas expressões aritméticas mistas (`Int + Long`, `Int / Double`), os operadores são sobrecarregados e devolvem o tipo mais largo. `Char` **não é um tipo numérico**:, é um tipo próprio, e quando é preciso do código númerico, tem que pedir explicitamente com `.code`.

```kotlin
val soma = 7 + 8           // Int (inferido)
soma / 2                   // 7   — divisão inteira descarta a fração
soma / 2.0                 // 7.5 — Double
val somaReal: Double = soma.toDouble()   // conversão explícita
// val m: Double = soma    // não compila
```

Saída observada (`linguagem-contemporanea/tipos/Exemplo.kt`):

```text
Soma: 15 (Int)
Soma / 2: 7 (Int)
Soma / 2.0: 7.5 (Double)
soma.toDouble(): 15.0
0.1 + 0.2 = 0.3? false
Aprovada: true (Boolean)
Conceito: A, código 65 (Char)
```

Diagnóstico do caso que falha de propósito (`tipos/falhas/ErroConversao.kt`, compilado à parte):

```text
ErroConversao.kt:6:23: error: initializer type mismatch: expected 'Double', actual 'Int'.
ErroConversao.kt:7:19: error: none of the following candidates is applicable:
fun plus(other: Int): Int: Argument type mismatch: actual type is 'String', but 'Int' was expected.
...
```

## Diferenças

| Aspecto | Smalltalk (GNU 3.2.5) | Kotlin (2.4.21/JVM) |
|---|---|---|
| Natureza dos valores básicos | Objetos que recebem mensagens; nenhum primitivo visível | Tipos da linguagem com métodos; na JVM, primitivos quando não anuláveis |
| Inteiros | `SmallInteger` + inteiros grandes com troca automática de classe (ver tópico 08) | `Byte`, `Short`, `Int`, `Long` com faixa fixa |
| `7 + 8` dividido por 2 | `15/2` (`Fraction`, exato); `//` para o quociente | `7` (`Int`); `/ 2.0` para 7.5 |
| Racionais | `Fraction` nativa | Não há tipo racional na biblioteca padrão |
| Reais | `FloatD` (e `FloatE`, `FloatQ`) | `Float`, `Double` (IEEE 754) |
| Conversão entre numéricos | Coerção automática por "generalidade" | Explícita em atribuições e argumentos; operadores aritméticos mistos sobrecarregados |
| Caractere | `Character`, com código via `value` | `Char` (unidade UTF-16), código via `.code`, não numérico |
| Booleano | Objetos `true`/`false` (classes `True`/`False`) | `Boolean` |
| Operação sem sentido (`3 + "a"`) | Erro na execução (`MessageNotUnderstood`) | Erro de compilação |

## Decisões de projeto que explicam as diferenças

- **Smalltalk:** O Smalltalk-80 foi concebido para que tudo fosse objeto, e toda computação fosse envio de mensagem. Números não poderiam ser exceção. A aritmética é escrita na própria linguagem, na hierarquia `Number`, e por isso pode devolver uma `Fraction` quando o resultado exato não é inteiro. Isso favorece a ortogonalidade, já que as mesmas regras de mensagem valem para números, textos e objetos do usuário.
- **Kotlin:** Kotlin foi projetada para conviver com bases Java existentes e para ter compilação rápida. Os tipos `Int` e `Double` mapeiam diretamente para `int` e `double` da JVM, de representação conhecida e operações baratas. A ausência de conversão implícita é justificada pela própria documentação: evitar "perda silenciosa de dados e comportamento inesperado".

## Consequências e trade-offs

### Comparação A: divisão exata (frações) × divisão inteira de tamanho fixo

**Mecanismo**

* Smalltalk: `/` entre inteiros devolve o valor exato, uma `Fraction` quando a divisão não é exata, `//` dá o quociente inteiro. Observado no experimento: `15 / 2` → `15/2 (Fraction)`.
* Kotlin: `/` entre dois `Int` é divisão inteira e descarta a parte fracionária, para obter 7,5 é preciso um operando `Double`. Observado no experimento: `15 / 2` → `7 (Int)`.

**Decisão de projeto**

* Smalltalk: a aritmética é escrita na própria biblioteca, na hierarquia `Number`, e por isso pode escolher a classe do resultado.
* Kotlin: `Int` corresponde ao `int` da JVM, cuja divisão é a da máquina, por compatibilidade com Java e desempenho.

**Vantagem**

* Smalltalk: o resultado é exato e preserva igualdades que o ponto flutuante perde. Observado no experimento: `1/10 + (2/10) = (3/10)` → `true`. É útil em médias, proporções e notas.
* Kotlin: a divisão tem custo de uma instrução e o tipo do resultado é sempre conhecido (`Int / Int` é `Int`).

**Desvantagem**

* Smalltalk: leitura do grupo: quem lê o código precisa saber que `/` pode devolver uma `Fraction`, e cada fração é um objeto alocado, mais caro que um inteiro.
* Kotlin: a fração é descartada sem aviso, e esquecer o `.0` em `/ 2.0` produz uma média errada que compila normalmente. É possível observar isso no experimento, que resultou em 7 em vez de 7,5.

**Trade-off**

* Smalltalk: exatidão do resultado × custo e menor previsibilidade do tipo devolvido.
* Kotlin: desempenho e tipo previsível × perda silenciosa da parte fracionária.

### Comparação B: coerção automática e erro na execução × conversão explícita e erro na compilação

**Mecanismo**

* Smalltalk: operações mistas entre números são resolvidas por coerção automática na classe `Number`, um argumento não numérico só falha quando a linha executa. Observado no experimento: `3 + 'a'` → `MessageNotUnderstood: did not understand #generality`.
* Kotlin: os tipos numéricos "não são subtipos uns dos outros" e não há conversão implícita em atribuições e argumentos. Observado no experimento (`falhas/ErroConversao.kt`): `val media: Double = soma` e `3 + "a"` são rejeitados pelo compilador.

**Decisão de projeto**

* Smalltalk: tipagem dinâmica, em que o tipo pertence ao objeto e a validade da operação é decidida no envio da mensagem.
* Kotlin: tipagem estática, com conversão explícita para evitar "perda silenciosa de dados e comportamento inesperado".

**Vantagem**

* Smalltalk: não é preciso escolher tipos nem escrever conversões, `(1/2) = 0.5` funciona diretamente. Isso foi observado no experimento.
* Kotlin: erros de tipo aparecem antes da execução, inclusive em caminhos do programa que raramente executam.

**Desvantagem**

* Smalltalk: leitura do grupo: um erro de tipo em um trecho pouco executado pode passar despercebido até ser alcançado em uso real.
* Kotlin: mais código (`toDouble()`, `toInt()`) e mais regras para aprender, por exemplo que `Int + Long` é permitido mas `val x: Double = umInt` não é.

**Trade-off**

* Smalltalk: redigibilidade e flexibilidade × detecção tardia de erros (confiabilidade).
* Kotlin: confiabilidade × redigibilidade de regras e conversões.

### Comparação C: valores básicos como objetos uniformes × tipos mapeados para primitivos da JVM

**Mecanismo**

* Smalltalk: números, booleanos e caracteres são objetos de classes (`SmallInteger`, `True`, `Character`) e respondem a mensagens. O GNU Smalltalk otimiza `SmallInteger` guardando o valor no próprio ponteiro.
* Kotlin: os valores se comportam como objetos no código, mas na JVM os não anuláveis "geralmente" são primitivos (`int`, `double`) e são encaixotados quando anuláveis ou genéricos. Isso quer dizer que, a especificação define como os tipos se comportam, mas não diz como eles devem ser guardados na memória.

**Decisão de projeto**

* Smalltalk: uniformidade do modelo, em que tudo é objeto e toda operação é mensagem.
* Kotlin: oferecer uma visão de objetos ao programador sem abrir mão das representações eficientes da JVM.

**Vantagem**

* Smalltalk: ortogonalidade, pois as mesmas regras valem para números e para classes do usuário. Além de ser possível criar novas classes numéricas que participam da coerção, como o `Complex`.
* Kotlin: eficiência, pois `Int` e `Double` não anuláveis são operados sem alocação de objetos.

**Desvantagem**

* Smalltalk: cada operação é um envio de mensagem, e tipos como `Fraction` e `FloatD` exigem objetos na memória.
* Kotlin: a dupla representação aparece para o programador; comparar `Int?` por identidade (`===`) depende do cache de -128 a 127 da JVM.

**Trade-off**

* Smalltalk: simplicidade conceitual e extensibilidade × custo de execução.
* Kotlin: desempenho × exceções na uniformidade do modelo (menor ortogonalidade).

**Ponto em comum:** nas duas linguagens `0.1 + 0.2 = 0.3` é falso, porque ambas usam ponto flutuante binário (IEEE 754). Observado no experimento.

## Experimentos

| | Smalltalk | Kotlin |
|---|---|---|
| Código | `linguagem-historica/tipos/Exemplo.st` | `linguagem-contemporanea/tipos/Exemplo.kt` |
| Executar | `docker compose run --rm smalltalk tipos` | `docker compose run --rm kotlin tipos` |
| Caso que falha | — (o erro de tipo aparece na própria execução, linha `3 + 'a'`) | `kotlinc linguagem-contemporanea/tipos/falhas/ErroConversao.kt` (dentro do contêiner) |

