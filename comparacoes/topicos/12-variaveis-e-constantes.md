# 12 — Variáveis e constantes


## Pergunta que o tópico responde

Como cada linguagem declara variáveis, impede a reatribuição, define constantes e determina o tempo de vida? E qual a diferença entre fixar o **vínculo** de um nome e fixar o **conteúdo** do objeto?

## Conceitos da disciplina usados

Nos slides, variável é definida como entidade com nome, tipo, valor, endereço, escopo e tempo de vida. Também é importante reforçar que **escopo ≠ tempo de vida** e que "tempo de vida da variável ≠ tempo de vida do objeto referenciado". Também distinguem quatro ideias que costumam ser confundidas:

| Conceito | Ideia (slide) |
|---|---|
| Literal | Valor escrito diretamente no código |
| Variável mutável | O valor associado pode mudar |
| Variável imutável | Não pode ser reatribuída |
| Constante | Entidade constante declarada |

O momento em que nome, tipo e valor são associados (a amarração) é tratado no tópico 05 .

## Como Smalltalk (GNU Smalltalk 3.2.5) trata

- **Declaração:** As variáveis temporárias são declaradas entre barras (`| vagas inscritos |`), sem tipo, pois o tipo pertence ao objeto. A atribuição é `:=`. Uma temporária ainda não atribuída vale `nil`: não existe erro de "uso antes de inicializar".
- **Reatribuição:** Toda temporária e toda variável de instância pode ser reatribuída. A exceção são os **argumentos** de método e de bloco: o compilador rejeita `nome := ...` (`invalid assignment to argument nome`).
- **Constantes:** Não há palavra-chave de constante. Os idiomas usuais são um método de classe que devolve o valor (`Turma vagas`) ou uma variável de classe inicializada uma vez. A "constância" depende da disciplina do programador.
- **Literais:** Literais de métodos, inclusive vetores `#('Ana' 'Bia')`, são objetos **somente leitura** no GNU Smalltalk. A tentativa de alterá-los falha na execução.
- **Tempo de vida:** A temporária de um bloco (`| livres |`) é recriada a cada execução do bloco. O objeto criado em um método sobrevive à temporária que o referenciava enquanto houver referência a ele.

Saída observada (`linguagem-historica/variaveis/Exemplo.st`):

```text
Antes de Ana: 2
Depois de Ana: 1
Antes de Bia: 1
Depois de Bia: 0
Inscritos: 2
Segunda referência enxerga a alteração: 3 inscritos
Alterar o literal #('Ana' 'Bia'): erro: Invalid value nil: object is read-only (isReadOnly=true)
Turma vagas = 2
Temporária ainda sem valor: nil
Turma: Computação
Lista criada em outro método continua acessível: OrderedCollection ('Dani' )
```

Caso que falha de propósito (`variaveis/falhas/ReatribuirArgumento.st`):

```text
.../ReatribuirArgumento.st:8: invalid assignment to argument nome
Object: Turma new "<0x...>" error: did not understand #inscrever:
```

O compilador rejeitou o método inteiro. Por isso, o envio seguinte não encontrou `inscrever:`.

## Como Kotlin (2.4.21, JVM) trata

- **Declaração:** `val` declara uma variável "atribuída apenas uma vez", somente leitura; `var` declara uma variável reatribuível. O tipo pode ser inferido. Uma variável só pode ser usada depois de inicializada, e o compilador verifica isso (`variable 'x' must be initialized`).
- **Constante de compilação:** `const val` exige que a declaração esteja no nível superior ou em um `object`, que o tipo seja `String` ou primitivo e que o valor seja computável na compilação. O compilador **insere o valor** em cada uso.
- **`val` não é imutabilidade do objeto:** `val inscritos = mutableListOf<String>()` fixa o vínculo, mas a lista continua alterável por `add`. Kotlin separa interfaces de coleção somente leitura (`List`) e mutáveis (`MutableList`): uma vista `List` do mesmo objeto impede `add` **por aquela referência**, mas enxerga as alterações feitas pela outra.
- **Inicialização adiada:** `lateinit var` vale só para `var` de tipo não anulável e não primitivo. Acessar antes de inicializar lança `UninitializedPropertyAccessException`.
- **Tempo de vida:** É igual ao do Smalltalk no que importa aqui: a variável local some no retorno da função, e o objeto continua vivo enquanto alcançável (ver tópico 13).

Saída observada (`linguagem-contemporanea/variaveis/Exemplo.kt`):

```text
Antes de Ana: 2
Depois de Ana: 1
Antes de Bia: 1
Depois de Bia: 0
Inscritos: 2
Vista somente leitura enxerga a alteração: [Ana, Bia, Caio]
Lista de listOf: [Ana, Bia] (tamanho 2)
VAGAS = 2; CRIADA_EM é positiva? true
Turma: Computação
Lista criada em outra função continua acessível: [Dani]
```

Diagnósticos do caso que falha de propósito (`variaveis/falhas/Reatribuicao.kt`):

```text
Reatribuicao.kt:8:5: error: 'val' cannot be reassigned.
Reatribuicao.kt:9:5: error: 'val' cannot be reassigned.
Reatribuicao.kt:11:14: error: unresolved reference 'add' on receiver of type 'List<String>'.
Reatribuicao.kt:13:13: error: variable 'x' must be initialized.
```

A segunda linha mostra que, para o compilador, `const val VAGAS` é um `val`: a proteção contra reatribuição é a mesma.

## Diferenças

| Aspecto | Smalltalk (GNU 3.2.5) | Kotlin (2.4.21/JVM) |
|---|---|---|
| Declaração | `| x |`, sem tipo | `val`/`var`, tipo declarado ou inferido |
| Reatribuição | Sempre permitida (exceto argumentos) | Proibida para `val`, verificada na compilação |
| Constante | Não há na linguagem; idioma: método de classe | `const val` (compilação) e `val` (somente leitura) |
| Variável não inicializada | Vale `nil` | Erro de compilação |
| Imutabilidade do objeto | Literais somente leitura (marca no objeto, verificada na execução) | Interfaces somente leitura (`List`) + tipos imutáveis (`String`) |
| Vista somente leitura de objeto mutável | Não há; quem tem a referência pode alterar | `List` sobre um `MutableList`: impede alterar por aquela referência |
| Argumentos de função/método | Não podem ser reatribuídos (compilador) | Também não: `x = 1` em um parâmetro dá `'val' cannot be reassigned` |
| Tempo de vida | Temporária: duração da ativação; objeto: enquanto alcançável | Igual |

## Decisões de projeto que explicam as diferenças

- **Smalltalk:** opta por simplicidade e ambiente vivo. A linguagem tem pouquíssimas construções sintáticas (temporárias, atribuição, mensagens). Uma constante seria mais uma regra. No ambiente interativo para o qual Smalltalk foi criada, valores "constantes" como a quantidade de vagas costumam ser alterados durante a exploração. Um método `Turma vagas` pode ser redefinido com o sistema rodando, e todos os usos passam a ver o novo valor.
- **Kotlin:** possui imutabilidade como padrão recomendado e verificável. O par `val`/`var` torna visível, na declaração, quais vínculos mudam. `const val` permite ao compilador substituir o valor no uso, o que dispensa a chamada de um *getter* em cada acesso. A separação `List`/`MutableList` expressa no **tipo** a intenção de não alterar.

## Consequências e trade-offs

### Comparação A: constantes por convenção × constantes verificadas pelo compilador

**Mecanismo**

* Smalltalk: não há palavra-chave de constante, é usado um método de classe que devolve o valor (`Turma vagas`). Toda temporária pode ser reatribuída, só argumentos são protegidos. Observado no experimento (`falhas/ReatribuirArgumento.st`): `invalid assignment to argument nome`.
* Kotlin: `val` não pode ser reatribuída e `const val` é uma constante de compilação, inserida pelo compilador em cada uso. Observado no experimento (`falhas/Reatribuicao.kt`): `'val' cannot be reassigned`, inclusive para `VAGAS`.

**Decisão de projeto**

* Smalltalk: manter a linguagem com poucas construções (temporárias, atribuição, mensagens) e permitir alterar o sistema enquanto ele roda.
* Kotlin: tornar visível na declaração quais vínculos mudam e permitir ao compilador substituir constantes no uso.

**Vantagem**

* Smalltalk: `Turma vagas` é um ponto único de definição e pode ser redefinido com o sistema em execução. Com isso, pode-se concluir que isso é útil em protótipos, em que parâmetros mudam várias vezes.
* Kotlin: reatribuir por engano uma constante ou um `val` é rejeitado antes da execução. Observado no experimento.

**Desvantagem**

* Smalltalk: pode-se observar que a "constância" depende da disciplina do programador, então nada impede `vagas := 3`.
* Kotlin: mudar um `const val` exige recompilar todos os módulos que o usam, porque o valor foi inserido em cada uso.

**Trade-off**

* Smalltalk: simplicidade e alteração ao vivo × ausência de garantia contra reatribuição.
* Kotlin: garantia verificada × menor flexibilidade para alterar valores e mais regras (`val`, `var`, `const val`).

### Comparação B: vínculo fixo × conteúdo mutável

**Mecanismo**

* Smalltalk: duas variáveis podem referenciar a mesma coleção, e qualquer uma pode alterá-la; não há vista somente leitura na linguagem. Observado no experimento: `Segunda referência enxerga a alteração: 3 inscritos`. Literais de vetor são somente leitura, com verificação na execução [GST-GUIDE, seção 2.11]; observado no experimento: `object is read-only`.
* Kotlin: `val inscritos = mutableListOf()` fixa o vínculo, mas `add` continua permitido, uma vez que a interface `List` impede alterar por aquela referência. Observado no experimento: `Vista somente leitura enxerga a alteração: [Ana, Bia, Caio]` e, em `falhas/`, `unresolved reference 'add' on receiver of type 'List<String>'`.

**Decisão de projeto**

* Smalltalk: toda variável é só um nome para um objeto, e a proteção, quando existe, é uma marca no próprio objeto.
* Kotlin: expressar no tipo a intenção de não alterar, separando `List` e `MutableList`.

**Vantagem**

* Smalltalk: uma vantagem seria possuir um único modelo de variável, sem distinção entre tipos somente leitura e mutáveis.
* Kotlin: uma função que recebe `List` não consegue alterar a coleção por aquela referência, e isso é verificado na compilação. Observado no experimento.

**Desvantagem**

* Smalltalk: qualquer referência pode alterar o objeto compartilhado (*aliasing*), e a proteção de literais só atua na execução.
* Kotlin: `val` pode enganar quem confunde vínculo com conteúdo, pois a vista `List` não impede que outra referência `MutableList` altere o mesmo objeto. Observado no experimento.

**Trade-off**

* Smalltalk: modelo único e simples × menos controle sobre quem altera o objeto.
* Kotlin: intenção expressa no tipo × distinção sutil entre fixar o nome e fixar o objeto.
* Ponto em comum: fixar o nome não fixa o objeto.

### Comparação C: inicialização e tempo de vida

**Mecanismo**

* Smalltalk: uma temporária ainda sem valor vale `nil`, a temporária de um bloco é recriada a cada execução e o objeto sobrevive à variável enquanto houver referência. Observado no experimento: `Temporária ainda sem valor: nil` e `OrderedCollection ('Dani' )`.
* Kotlin: usar uma variável antes de inicializá-la é erro de compilação, `lateinit var` adia a inicialização, com restrições, e o objeto sobrevive à variável local da função. Observado no experimento: `variable 'x' must be initialized` e `[Dani]`.

**Decisão de projeto**

* Smalltalk: toda variável sempre tem um valor (`nil` por padrão), e erros de uso aparecem como mensagens não entendidas por `nil`.
* Kotlin: análise de fluxo no compilador para garantir inicialização, com uma saída explícita (`lateinit`) para casos como injeção de dependência.

**Vantagem**

* Smalltalk: leitura do grupo: nenhuma regra extra para declarar e inicializar depois.
* Kotlin: o uso antes da inicialização é detectado na compilação. Observado no experimento.

**Desvantagem**

* Smalltalk: uma desvantagem seria o fato de um `nil` esquecido só falhar mais adiante, longe do ponto em que deveria ter sido atribuído.
* Kotlin: `lateinit` só vale para `var` de tipo não anulável e não primitivo, e acessá-lo cedo demais gera exceção na execução.

**Trade-off**

* Smalltalk: simplicidade × erro de inicialização detectado tarde.
* Kotlin: verificação antecipada × regras adicionais e exceções em casos especiais.
* Ponto em comum: nas duas linguagens, o tempo de vida da variável difere do tempo de vida do objeto referenciado.

## Experimento

| | Smalltalk | Kotlin |
|---|---|---|
| Código | `linguagem-historica/variaveis/Exemplo.st` | `linguagem-contemporanea/variaveis/Exemplo.kt` |
| Executar | `docker compose run --rm smalltalk variaveis` | `docker compose run --rm kotlin variaveis` |
| Casos que falham | `gst -q linguagem-historica/variaveis/falhas/ReatribuirArgumento.st` | `kotlinc linguagem-contemporanea/variaveis/falhas/Reatribuicao.kt` |