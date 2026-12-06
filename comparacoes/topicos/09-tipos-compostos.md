# 09 — Tipos compostos

## Pergunta que o tópico responde

Como cada linguagem expressa três categorias de tipos compostos — **produto cartesiano** (cadastro com nome e idade), **mapeamento** (índice por matrícula) e **união** (uma figura é retângulo *ou* triângulo) — e em que momento ela detecta um uso incorreto?

## Conceitos da disciplina usados

Foram aplicados os conceitos ensinados na disciplina sobre os tipos compostos em termos de produto cartesiano, uniões, mapeamentos, conjuntos potência e tipos recursivos, cada um com sua **cardinalidade**.

- **Produto cartesiano:** "combinação de valores de tipos diferentes em tuplas"; em linguagens orientadas a objetos, ele é "definido a partir do conceito de classe". #(S₁ × S₂) = #S₁ × #S₂.
- **União:** valores de tipos distintos formam um novo tipo; na forma livre de C, "há possibilidade de violação no sistema de tipos".
- **Mapeamento:** S → T, com #(S → T) = (#T)^#S. Vetores e dicionários são mapeamentos finitos.

Este tópico compara esses três conceitos acima. Os tipos recursivos aparecem implicitamente e são melhor abordado no tópico 11 (referências).

## Como Smalltalk (GNU Smalltalk 3.2.5) trata

- **Produto cartesiano:** representa uma classe com variáveis de instância. `Aluna` tem `nome` e `idade`, acessíveis só por mensagens (`aluna nome`). As variáveis não têm tipo declarado, de modo que a classe descreve a *estrutura*, não o conjunto de valores de cada campo. A igualdade `=` herdada de `Object` é **identidade**: duas alunas com os mesmos campos são diferentes, a menos que a classe redefina `=` e `hash`.
- **Mapeamento:** `Dictionary`, com chaves e valores de qualquer classe. Consultar uma chave ausente com `at:` sinaliza erro e `at:ifAbsent:` permite tratar o caso.
- **União:** Não há tipo união na linguagem. O equivalente é uma superclasse abstrata (`Forma`, com `area` respondendo `subclassResponsibility`) e subclasses que a redefinem. O cliente envia `area` sem perguntar qual é o caso, e o despacho dinâmico faz a seleção. O conjunto de casos é **aberto**, isto é, qualquer código pode criar outra subclasse.

```smalltalk
Object subclass: Forma [ | base altura | area [ ^self subclassResponsibility ] ... ]
Forma subclass: Retangulo [ area [ ^base * altura ] ]
Forma subclass: Triangulo [ area [ ^base * altura / 2 ] ]
Forma subclass: Circulo [ ]          "esqueceu de implementar area"
```

Saída observada (`linguagem-historica/tipos-compostos/Exemplo.st`):

```text
Registro: Aluna(nome=Ana, idade=20)
Campos: nome=Ana, idade=20
Igualdade estrutural: false
A02 -> Bia
A03 -> nil
Retangulo: área 12
Triangulo: área 12
Circulo: área erro: method is responsibility of a subclass
```

A classe `Circulo` foi aceita sem nenhum aviso. A falta de `area` só apareceu quando a mensagem foi enviada a uma instância.

## Como Kotlin (2.4.21, JVM) trata

- **Produto cartesiano:** `data class Aluna(val nome: String, val idade: Int)`. O tipo de cada campo restringe o conjunto de valores (`String × Int`), e o compilador gera `equals()`, `hashCode()`, `toString()`, `componentN()` e `copy()` . A igualdade é **estrutural**, e a desestruturação `val (nome, idade) = ana` é possível. A biblioteca também tem `Pair` e `Triple`, mas a documentação recomenda classes com nomes, por legibilidade .
- **Mapeamento:** `Map<String, Aluna>`, que é um conjunto de pares chave-valor com chaves únicas. O tipo das chaves e dos valores é verificado na compilação. `cadastros["A03"]` devolve `null` (tipo `Aluna?`), e `getValue` lança exceção para chave ausente.
- **União:** `sealed interface Forma` com `Retangulo` e `Triangulo`. "Todas as subclasses diretas de uma classe selada são conhecidas em tempo de compilação" e devem estar no mesmo pacote. Com isso, um `when` sobre `Forma` é verificado quanto à **exaustividade**, sem precisar de `else`. É uma **união discriminada**, já que o caso de cada valor é sempre conhecido (`is Retangulo`), o que evita a violação de tipos da `union` de C.

```kotlin
sealed interface Forma
data class Retangulo(val base: Int, val altura: Int) : Forma
data class Triangulo(val base: Int, val altura: Int) : Forma
fun area(f: Forma): Int = when (f) {
    is Retangulo -> f.base * f.altura
    is Triangulo -> f.base * f.altura / 2
}
```

Saída observada (`linguagem-contemporanea/tipos-compostos/Exemplo.kt`):

```text
Registro: Aluna(nome=Ana, idade=20)
Campos: nome=Ana, idade=20
Igualdade estrutural: true
Desestruturado: Ana, 20
A02 -> Bia
A03 -> null
Retangulo: área 12
Triangulo: área 12
```

Caso equivalente ao `Circulo` do Smalltalk (`tipos-compostos/falhas/FormaNaoTratada.kt`, compilado à parte):

```text
FormaNaoTratada.kt:10:27: error: 'when' expression must be exhaustive. Add the 'is Circulo' branch or an 'else' branch.
```

## Diferenças

| Aspecto | Smalltalk (GNU 3.2.5) | Kotlin (2.4.21/JVM) |
|---|---|---|
| Produto cartesiano | Classe com variáveis de instância sem tipo | `data class` com campos tipados |
| Conjunto de valores do produto | Qualquer objeto em cada campo (cardinalidade não restringida) | `#String × #Int` |
| Igualdade padrão | Identidade (`false` para cópias iguais) | Estrutural, gerada pelo compilador (`true`) |
| Mapeamento | `Dictionary` heterogêneo | `Map<K, V>` tipado; `MutableMap` separado |
| Chave ausente | `at:` → erro; `at:ifAbsent:` → valor alternativo | `get`/`[]` → `null` (tipo anulável); `getValue` → exceção |
| União | Hierarquia **aberta** + despacho dinâmico | `sealed` (hierarquia **fechada**) + `when` exaustivo |
| Caso novo sem tratamento | Aceito; falha ao executar (`subclassResponsibility`) | Rejeitado na compilação (`'when' expression must be exhaustive`) |

## Decisões de projeto que explicam as diferenças

- **Smalltalk:** tudo é objeto e o comportamento fica no objeto. Uma "união" é modelada como polimorfismo, isso significa que cada caso sabe calcular sua área. Isso segue a ideia de que, "para um observador externo, o objeto é uma caixa-preta" que responde a mensagens. Como não há tipos estáticos, não há como o compilador saber quais são "todos os casos". A hierarquia é aberta por definição.
- **Kotlin:** os tipos algébricos são verificáveis. `data class` e `sealed` reduzem o código repetitivo de Java (`equals`, `hashCode`, `toString` e a hierarquia com `else` defensivo). Isso está alinhado ao objetivo declarado de expressar operações "com menos código repetitivo" sem perder a verificação estática. Fechar a hierarquia é o que permite a verificação de exaustividade.

## Consequências e trade-offs

### Comparação A: produto cartesiano como classe sem tipos × `data class` tipada

**Mecanismo**

* Smalltalk: classe com variáveis de instância sem tipo, acesso só por mensagens, `=` herdado de `Object` compara identidade. Observado no experimento: `Igualdade estrutural: false`.
* Kotlin: `data class Aluna(val nome: String, val idade: Int)`, o compilador gera `equals`, `hashCode`, `toString`, `componentN` e `copy`. Observado no experimento: `Igualdade estrutural: true` e desestruturação `val (nome, idade) = ana`.

**Decisão de projeto**

* Smalltalk: o objeto é uma caixa-preta que só responde a mensagens, e a classe descreve estrutura e comportamento, não o tipo dos campos.
* Kotlin: reduzir o código repetitivo das classes de dados de Java sem perder a verificação estática [KT-DATA; JB-2011].

**Vantagem**

* Smalltalk: os campos aceitam qualquer objeto que responda às mensagens usadas, o que facilita reaproveitar a classe.
* Kotlin: o conjunto de valores fica restrito a `String × Int` (cardinalidade #String × #Int), e igualdade, impressão e cópia vêm prontas em uma linha.

**Desvantagem**

* Smalltalk: é preciso escrever à mão acessores, `printOn:` e, se desejado, `=` e `hash`, pois sem isso, duas alunas iguais são consideradas diferentes. Observado no experimento.
* Kotlin: `copy()` faz cópia rasa, de modo que objetos internos ficam compartilhados, e a classe não pode ser `open`, `abstract` nem `sealed`.

**Trade-off**

* Smalltalk: flexibilidade dos campos × trabalho manual e igualdade por identidade.
* Kotlin: concisão e verificação dos campos × restrições sobre herança.

### Comparação B: união como hierarquia aberta × `sealed` com `when` exaustivo

**Mecanismo**

* Smalltalk: como não há tipo união, usa-se uma superclasse abstrata (`area` com `subclassResponsibility`) e subclasses, e o despacho dinâmico escolhe o caso. Observado no experimento: a classe `Circulo` sem `area` foi aceita e falhou só ao executar (`method is responsibility of a subclass`).
* Kotlin: `sealed interface Forma` torna todas as subclasses diretas conhecidas na compilação, e o `when` sobre ela é verificado quanto à exaustividade. Observado no experimento (`falhas/FormaNaoTratada.kt`): `'when' expression must be exhaustive`.

**Decisão de projeto**

* Smalltalk: o comportamento fica em cada objeto, e qualquer código pode criar novas subclasses, e a hierarquia é aberta por definição.
* Kotlin: fechar a hierarquia no mesmo pacote e módulo para permitir ao compilador verificar todos os casos.

**Vantagem**

* Smalltalk: adicionar um caso novo é local, basta criar a subclasse com `area`, e outro pacote pode estender as formas sem alterar o original.
* Kotlin: ao adicionar um caso, o compilador aponta todos os `when` que precisam ser atualizados, e a união é discriminada e evita a violação de tipos da `union` de C.

**Desvantagem**

* Smalltalk: um caso esquecido só aparece quando a mensagem chega a ele, possivelmente em produção. Observado no experimento.
* Kotlin: quem usa a biblioteca não pode criar novos casos fora do pacote do `sealed`.

**Trade-off**

* Smalltalk: extensibilidade por novos casos × detecção tardia de casos não tratados.
* Kotlin: verificação de exaustividade × hierarquia fechada a terceiros.
* Observação: em Smalltalk é fácil adicionar casos e é trabalhoso adicionar operações (cada subclasse precisa da nova mensagem). Já em Kotlin é o inverso, pois uma nova função com `when` adiciona uma operação, e um novo caso exige rever todos os `when`.

### Comparação C: mapeamento heterogêneo (`Dictionary`) × mapeamento tipado (`Map<K, V>`)

**Mecanismo**

* Smalltalk: `Dictionary` com chaves e valores de qualquer classe, `at:` sinaliza erro para chave ausente e `at:ifAbsent:` trata o caso. Observado no experimento: `A03 -> nil` com `at:ifAbsent: [nil]`.
* Kotlin: `Map<String, Aluna>`, um conjunto de pares chave-valor com chaves únicas, `[]` devolve um tipo anulável (`Aluna?`) e `getValue` lança exceção. Observado no experimento: `A03 -> null`.

**Decisão de projeto**

* Smalltalk: coleções genéricas por tipagem dinâmica, e para isso basta que os objetos respondam às mensagens usadas.
* Kotlin: parametrizar a coleção pelos tipos de chave e valor e separar as interfaces somente leitura (`Map`) e mutável (`MutableMap`)

**Vantagem**

* Smalltalk: um mesmo dicionário pode guardar cadastros de classes diferentes, desde que entendam `nome`.
* Kotlin: o compilador verifica o tipo das chaves e dos valores, e a chave ausente aparece no tipo (`Aluna?`), o que obriga a tratar o caso.

**Desvantagem**

* Smalltalk: uma entrada incompatível só falha quando é consultada.
* Kotlin: para guardar valores de tipos diferentes é preciso usar `Map<String, Any>` e verificações manuais, perdendo a vantagem da tipagem.

**Trade-off**

* Smalltalk: flexibilidade do conteúdo × verificação apenas na execução.
* Kotlin: segurança de tipos × menor flexibilidade do conteúdo.

## Experimento

| | Smalltalk | Kotlin |
|---|---|---|
| Código | `linguagem-historica/tipos-compostos/Exemplo.st` | `linguagem-contemporanea/tipos-compostos/Exemplo.kt` |
| Executar | `docker compose run --rm smalltalk tipos-compostos` | `docker compose run --rm kotlin tipos-compostos` |
| Caso que falha | Embutido no exemplo (classe `Circulo`) | `kotlinc linguagem-contemporanea/tipos-compostos/falhas/FormaNaoTratada.kt` |