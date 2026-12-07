# 10 — Strings

## Pergunta que o tópico responde

Como cada linguagem representa e codifica um texto, se ele pode ser alterado depois de criado e quais as consequências disso para operações comuns: medir o tamanho, acessar por índice, alterar e concatenar muitas vezes?

## Conceitos da disciplina usados

Nos slides. string é definida como uma "sequência de caracteres" sobre cuja forma de tratamento "não existe consenso". Ela pode ser vista como tipo primitivo, mapeamento finito ou lista, e implementada de forma **estática**, **semiestática** ou **dinâmica**. Além disso, é importante destacar que caracteres são guardados por códigos numéricos (ASCII, Unicode) e que um sistema atual precisa representar "muito mais do que as letras do alfabeto inglês". Na discussão de mutabilidade, distinguem **literal**, variável imutável e constante.

## Como Smalltalk (GNU Smalltalk 3.2.5) trata

- **Representação:** `String` é uma coleção indexável (subclasse de `ArrayedCollection`, via `CharacterArray`) cujas instâncias "representam cadeias de caracteres de 8 bits". O índice começa em 1. O tamanho é fixo depois da criação (`String new: n`), e a concatenação `,` cria outra `String`.
- **Codificação:** A `String` não conhece a codificação, ela apenas guarda bytes. Para textos multilíngues, o manual orienta tratá-la como "uma representação codificada de uma `UnicodeString`". A `UnicodeString` guarda "valores Unicode de 32 bits", e `Character` pode representar "todos os mais de um milhão de pontos de código". A conversão vem do pacote `Iconv`, distribuído com o GNU Smalltalk. O exemplo usa `asUnicodeString: 'UTF-8'` com a codificação explícita, para não depender da *locale* do contêiner.
- **Mutabilidade.** `String` é **mutável**: `at:put:` altera o objeto no lugar, e todas as referências veem a mudança. Os **literais** que aparecem em métodos, porém, são somente leitura nessa implementação.
- **Symbol.** É uma subclasse de `String` cujas instâncias "são únicas em todo o sistema": duas com o mesmo texto são o mesmo objeto.

Saída observada (`linguagem-historica/strings/Exemplo.st`):

```text
Loading package Iconv
Alterar o literal 'Ana' de um método: erro: Invalid value nil: object is read-only (isReadOnly=true)
Ana: tamanho=3, primeiro=A
A😊: tamanho=5, primeiro=A
Classe de A😊: String; após conversão: UnicodeString
Pontos de código em A😊: 2
Segundo ponto de código: U+1F60A
ação: size=6, caracteres=4
Nome pela segunda referência: Eva
Nome completo: Eva Silva
Concatenação com vírgula: tamanho 30000
Concatenação com WriteStream: tamanho 30000
Mesmo conteúdo? true
[tempo indicativo] , : 719 ms | WriteStream: 3 ms
a = b (conteúdo): true; a == b (identidade): false
#Ana == #Ana: true (Symbol)
```

`'A😊' size` dá 5 porque a `String` contou os **bytes** UTF-8 do arquivo-fonte (1 para "A" e 4 para o emoji), assim como `'ação' size` dá 6.

## Como Kotlin (2.4.21, JVM) trata

- **Representação e codificação:** A especificação define `kotlin.String` como "sequência de símbolos Unicode na codificação UCS-2" e permite que a plataforma a estenda, por exemplo para UTF-16. Na JVM, `String` "representa uma string no formato UTF-16, em que caracteres suplementares são representados por pares substitutos", e os índices "referem-se a unidades de código `char`". Assim, `length` conta unidades UTF-16: um emoji fora do BMP ocupa duas. O índice começa em 0.
- **Mutabilidade:** `String` "é imutável", e operações que parecem alterá-la "criam uma nova string". Não existe operador de atribuição por índice (`nome[0] = 'E'` não compila). Para montar ou alterar texto, usa-se `StringBuilder` ou `buildString()`.
- **Concatenação:** `+` cria um novo objeto a cada operação. A documentação recomenda *templates* (`"$nome"`) para legibilidade e `StringBuilder`/`buildString()` em laços.

Saída observada (`linguagem-contemporanea/strings/Exemplo.kt`):

```text
Ana: tamanho=3, primeiro=A
A😊: tamanho=3, primeiro=A
Pontos de código em A😊: 2
Bytes em UTF-8: 5
Segundo ponto de código: U+1F60A
ação: length=4, bytes UTF-8=6
Nome inicial: Ana
Nome completo: Eva Silva
StringBuilder alterado: Eva; nome continua: Ana
Concatenação com +: tamanho 30000
Concatenação com StringBuilder: tamanho 30000
Mesmo conteúdo? true
[tempo indicativo] + : 268 ms | StringBuilder: 1 ms
a == b (conteúdo): true; a === b (identidade): false
```

Diagnóstico do caso que falha de propósito (`strings/falhas/MutarString.kt`):

```text
MutarString.kt:6:9: error: no 'set' operator method providing array access.
```

## Diferenças

| Aspecto | Smalltalk (GNU 3.2.5) | Kotlin (2.4.21/JVM) |
|---|---|---|
| Unidade de `size`/`length` | Byte (`String`) ou ponto de código (`UnicodeString`) | Unidade de código UTF-16 (`Char`) |
| `A😊` | `size` 5 (`String`); 2 após `asUnicodeString:` | `length` 3; 2 pontos de código; 5 bytes UTF-8 |
| `ação` | `size` 6 (`String`); 4 caracteres | `length` 4; 6 bytes UTF-8 |
| Índice inicial | 1 | 0 |
| Mutabilidade | `String` mutável (`at:put:`); literais somente leitura | `String` imutável; mutação via `StringBuilder` |
| Detecção da tentativa de mutar | Na execução (erro de objeto somente leitura) | Na compilação (`no 'set' operator`) |
| Concatenação repetida | `,` cria nova `String`; `WriteStream` acumula | `+` cria nova `String`; `StringBuilder` acumula |
| Texto único por conteúdo | `Symbol` (`#Ana == #Ana`) | Não há tipo equivalente na linguagem |
| Interpolação | Concatenação com `,` e `printString` | *Templates* `"$x"` e `"${expr}"` |

## Decisões de projeto que explicam as diferenças

- **Smalltalk-80 (1980) e GNU Smalltalk:** a `String` é tratada como qualquer coleção indexável, coerente com o modelo uniforme da linguagem: as mesmas mensagens (`at:`, `at:put:`, `do:`, `size`) valem para `Array` e `String`. Na época, um caractere cabia em um byte, obsuporte a Unicode foi acrescentado depois, pelo GNU Smalltalk, como classes e pacotes à parte (`UnicodeString`, `Iconv`, `I18N`), e o próprio manual diz que esse suporte "ainda não está completo".
- **Kotlin:** herda a `String` da JVM para interoperar com Java sem conversões. A imutabilidade permite que strings sejam compartilhadas com segurança entre partes do programa ("por serem imutáveis, podem ser compartilhadas"), e o custo é exigir um tipo à parte para construir textos.

## Consequências e trade-offs
### Comparação A: `String` de bytes com `UnicodeString` à parte × `String` em UTF-16

**Mecanismo**

* Smalltalk: `String` guarda caracteres de 8 bits; `UnicodeString` guarda valores Unicode de 32 bits [GST-GUIDE, seção 3.4], com conversão pelo pacote `Iconv`. Observado no experimento: `'A😊' size` → 5 (bytes); após `asUnicodeString: 'UTF-8'` → 2.
* Kotlin: a especificação define `String` em UCS-2 e permite que a plataforma estenda para UTF-16 [KT-SPEC]; na JVM, `length` conta unidades UTF-16 e um caractere fora do BMP ocupa duas [JAVA-STR; KT-CHAR]. Observado no experimento: `"A😊".length` → 3; `codePointCount` → 2.

**Decisão de projeto**

* Smalltalk: o Smalltalk-80 é de uma época em que um caractere cabia em um byte; o GNU Smalltalk acrescentou Unicode depois, em classes e pacotes separados, e o manual diz que esse suporte "ainda não está completo" [GST-GUIDE, seção 3.4].
* Kotlin: usar a `String` da JVM para interoperar com Java sem conversões [JB-2011; JAVA-STR].

**Vantagem**

* Smalltalk: `String` simples e compacta para texto ASCII; a unidade contada (byte ou ponto de código) é escolhida explicitamente pela classe usada.
* Kotlin: textos com acentos são medidos corretamente sem conversão. Observado no experimento: `"ação".length` → 4.

**Desvantagem**

* Smalltalk: `size` conta bytes; um texto acentuado parece maior do que é sem a conversão explícita. Observado no experimento: `'ação' size` → 6. A conversão depende de um pacote opcional (a verificar no contêiner oficial).
* Kotlin: emojis e outros caracteres fora do BMP ocupam duas posições; é preciso usar `codePointCount` quando isso importa [KT-CHAR].

**Trade-off**

* Smalltalk: simplicidade da `String` de bytes × trabalho extra e risco com texto internacional.
* Kotlin: compatibilidade com o ecossistema Java × "tamanho" que não corresponde a caracteres em todos os casos.
* Ponto em comum (leitura do grupo): nas duas, cortar um texto por índice pode separar um caractere ao meio.

### Comparação B: `String` mutável com literais protegidos na execução × `String` imutável garantida pelo tipo

**Mecanismo**

* Smalltalk: `at:put:` altera a `String` no lugar, e todas as referências veem a mudança. Observado no experimento: `mesmaReferencia` passou a mostrar "Eva". Além disso, literais de métodos são somente leitura, e isso foi observado no experimento: `Invalid value nil: object is read-only`.
* Kotlin: `String` é imutável, e operações que parecem alterá-la criam outra, não existe atribuição por índice. Observado no experimento (`falhas/MutarString.kt`): `no 'set' operator method providing array access`. Para alterar, usa-se `StringBuilder`.

**Decisão de projeto**

* Smalltalk: tratar `String` como qualquer coleção indexável, com as mesmas mensagens de `Array` (`at:`, `at:put:`, `do:`).
* Kotlin: herdar a imutabilidade da `String` da JVM, que "por serem imutáveis, podem ser compartilhadas".

**Vantagem**

* Smalltalk: alterar no lugar evita alocar uma nova string a cada mudança, e a `String` segue as mesmas regras das outras coleções (ortogonalidade).
* Kotlin: quem recebe uma `String` não precisa copiá-la por precaução, porque nenhuma outra parte do programa pode alterá-la. Observado no experimento: depois do `StringBuilder`, `nome continua: Ana`.

**Desvantagem**

* Smalltalk: uma `String` compartilhada pode ser alterada por qualquer referência (*aliasing*). Observado no experimento: a proteção dos literais falhou depois de um `at:put:` em outra `String` no mesmo `Eval` (`falhas/LiteralSomenteLeitura.st`).
* Kotlin: é preciso um segundo tipo (`StringBuilder`) para montar ou alterar texto.

**Trade-off**

* Smalltalk: eficiência e uniformidade × confiabilidade em código com referências compartilhadas.
* Kotlin: segurança no compartilhamento × um tipo a mais e novas alocações a cada alteração.

### Comparação C: construção e comparação de textos

**Mecanismo**

* Smalltalk: a concatenação com `,` cria uma nova `String`; `WriteStream` acumula em um *buffer* [GST-GUIDE, seção 6.10.4]. `Symbol` garante uma instância única por texto. Observado no experimento: `,` ≈ 719 ms e `WriteStream` ≈ 3 ms para 30 000 passos; `#Ana == #Ana` → `true`.
* Kotlin: `+` cria uma nova `String` a cada operação, e a documentação recomenda `StringBuilder` ou `buildString()` em laços e *templates* para legibilidade. Observado no experimento: `+` ≈ 268 ms e `StringBuilder` ≈ 1 ms.

**Decisão de projeto**

* Smalltalk: a concatenação é só mais uma mensagem binária (`,`), e `Symbol` existe para buscas rápidas por identidade, como nas chaves de dicionários do sistema.
* Kotlin: a sintaxe de *templates* (`"$nome"`) é parte da linguagem para facilitar a montagem de texto.

**Vantagem**

* Smalltalk: `Symbol` torna barata a comparação de textos repetidos, que vira comparação de identidade.
* Kotlin: *templates* deixam a montagem de mensagens mais curta e legível do que concatenar com `printString`.

**Desvantagem**

* Smalltalk: montar texto com números exige `printString` em cada valor, o que deixa as expressões mais longas. Observado no código dos experimentos.
* Kotlin: não há um tipo de texto único por conteúdo na linguagem, a comparação usa `==` por conteúdo.

**Trade-off**

* Smalltalk: menos sintaxe especial × expressões de texto mais verbosas.
* Kotlin: legibilidade dos *templates* × mais construções sintáticas a aprender.
* Observação: no experimento foi possível observar que nas duas, concatenar repetidamente tem custo quadrático, e o *buffer* (`WriteStream` ou `StringBuilder`) é a solução. Os tempos são indicativos e variam com a máquina.

## Experimento

| | Smalltalk | Kotlin |
|---|---|---|
| Código | `linguagem-historica/strings/Exemplo.st` | `linguagem-contemporanea/strings/Exemplo.kt` |
| Executar | `docker compose run --rm smalltalk strings` | `docker compose run --rm kotlin strings` |
| Casos à parte | `gst -q linguagem-historica/strings/falhas/LiteralSomenteLeitura.st` | `kotlinc linguagem-contemporanea/strings/falhas/MutarString.kt` |