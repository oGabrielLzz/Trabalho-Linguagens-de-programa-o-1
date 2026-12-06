# 07 — Tipos primitivos

## Pergunta que o tópico responde

Quais tipos básicos cada linguagem oferece e o que acontece quando o mesmo cálculo simples (a média das notas 7 e 8) é feito com inteiros, números reais, booleanos e caracteres em cada uma?

## Conceitos da disciplina usados

De acordo com o que vimos nas aulas, o slide define **tipo** como um "conjunto de valores que possuem comportamento uniforme", e os **tipos primitivos** como um conjunto que "possuem valores que, no modelo da linguagem, não são decompostos em valores mais simples". Sua implementação "pode sofrer influência direta do hardware", e cada linguagem oferece seu próprio conjunto: inteiros, ponto flutuante, caractere e booleano. O slide de polimorfismo acrescenta a **coerção** (conversão implícita), que "aumenta conveniência, mas pode ocultar erros".

## Como Smalltalk (GNU Smalltalk 3.2.5) trata

Em Smalltalk, as variáveis são automaticamente inicializadas com uma instância da classe `UndefinedObject`. Isso significa que, o Smalltalk não distingue, para o programador, valores primitivos de objetos. Um inteiro é um objeto que recebe mensagens: `9 + 7` envia a mensagem `+` ao objeto 9 com o argumento 7, visto que, de acordo com o  GNU Smalltalk library reference, "a matemática não é um caso especial". O Smalltalk-80 oferece inteiros (SmallInteger, LargePositiveInteger e LargeNegativeInteger), frações (Fraction), reais (Float), booleanos e caracteres (Character). O GNU Smalltalk divide Float em três precisões, FloatE, FloatD e FloatQ, e usa FloatD para os literais reais. Os valores true e false são objetos das classes True e False, como o teste confirmou.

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

- **Uniformidade do modelo de objetos (Smalltalk).** O Smalltalk-80 foi concebido para que tudo fosse objeto, e toda computação fosse envio de mensagem. Números não poderiam ser exceção. A aritmética é escrita na própria linguagem, na hierarquia `Number`, e por isso pode devolver uma `Fraction` quando o resultado exato não é inteiro. Isso favorece a ortogonalidade, já que as mesmas regras de mensagem valem para números, textos e objetos do usuário.
- **Tipagem estática e compatibilidade com a JVM (Kotlin).** Kotlin foi projetada para conviver com bases Java existentes e para ter compilação rápida. Os tipos `Int` e `Double` mapeiam diretamente para `int` e `double` da JVM, de representação conhecida e operações baratas. A ausência de conversão implícita é justificada pela própria documentação: evitar "perda silenciosa de dados e comportamento inesperado".

## Consequências e trade-offs

| Propriedade | Smalltalk | Kotlin |
|---|---|---|
| **Confiabilidade** | Divisão exata evita o erro clássico de `7/2 = 3` sem aviso, e a fração preserva igualdades (`1/10 + 2/10 = 3/10`). Em compensação, `3 + 'a'` só falha quando a linha é executada. | O compilador rejeita `3 + "a"` e a atribuição `Double ← Int` antes da execução. Em compensação, `soma / 2` descarta a fração sem aviso. |
| **Legibilidade** | `/` e `//` deixam explícito qual divisão se quer. O leitor precisa saber, porém, que `/` pode devolver uma `Fraction`. | O tipo visível ou inferido indica a faixa e as operações. O resultado de `/` depende do tipo dos operandos, o que exige atenção. |
| **Redigibilidade** | Não é preciso escolher tipo nem converter: a coerção é automática. | É preciso escolher entre `Int`, `Long`, `Double` e converter explicitamente quando os tipos não coincidem. |
| **Eficiência** | Cada operação é um envio de mensagem. O GNU Smalltalk otimiza `SmallInteger` codificando o valor no próprio ponteiro do objeto [GST-GUIDE, seção 5.7], mas `Fraction` e coerções têm custo de objetos. | Na JVM, `Int` e `Double` não anuláveis usam instruções primitivas, sem alocação. |
| **Ortogonalidade** | Alta: números seguem as mesmas regras de qualquer objeto. Um programador pode criar novas classes numéricas que participam da coerção (o tutorial define `Complex` [GST-GUIDE, seção 6.9.3]). | Menor: `Int` e `Int?` têm representações diferentes na JVM (a comparação por identidade `===` de `Int?` depende do cache de -128 a 127 [KT-NUM]). |

**Situação em que a escolha histórica é melhor:** cálculos de média, proporção ou nota em que o resultado exato importa. `Fraction` dá o valor exato sem que o programador precise escolher um tipo decimal. Em Kotlin, seria preciso recorrer a `BigDecimal` ou a uma classe racional própria.

**Situação em que a escolha contemporânea é melhor:** módulos grandes com vários autores, em que um valor de tipo errado deve ser detectado ao compilar, e não quando um caminho raro do programa for executado.

**Ponto em comum:** nas duas linguagens, `0.1 + 0.2 = 0.3` é falso. Os dois ambientes usam ponto flutuante binário, de modo que o problema vem da representação IEEE 754, e não da linguagem.

## Testes

| | Smalltalk | Kotlin |
|---|---|---|
| Código | `linguagem-historica/tipos/Exemplo.st` | `linguagem-contemporanea/tipos/Exemplo.kt` |
| Executar | `docker compose run --rm smalltalk tipos` | `docker compose run --rm kotlin tipos` |
| Caso que falha | — (o erro de tipo aparece na própria execução, linha `3 + 'a'`) | `kotlinc linguagem-contemporanea/tipos/falhas/ErroConversao.kt` (dentro do contêiner) |

