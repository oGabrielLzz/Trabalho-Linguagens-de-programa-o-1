# 18. Parâmetros

## Pergunta que o tópico responde

Como Smalltalk e Kotlin diferenciam parâmetros formais e argumentos reais, e de que maneira suas estratégias para correspondência (posicional versus nomeada) e valores padrão afetam a legibilidade e a flexibilidade das chamadas de subprogramas?

## Como Smalltalk (Pharo) trata

Em Smalltalk, a passagem de argumentos está intrinsecamente ligada à sintaxe de envio de mensagens, que se divide em três categorias: mensagens unárias (sem argumentos), binárias (um argumento, como `3 + 4`) e de palavra-chave (keyword messages, um ou mais argumentos).

* **Parâmetros formais e reais:** Na definição de um método keyword, os parâmetros formais são intercalados com os segmentos do seletor (por exemplo, `at: indice put: valor`). Durante o envio da mensagem, os argumentos reais ocupam exatamente as posições após cada dois-pontos (`:`).

* **Correspondência (Posicional embutida no seletor):** Smalltalk não possui argumentos nomeados no sentido moderno (onde o chamador pode reordenar argumentos livremente). A ordem dos argumentos é estritamente **posicional** e faz parte da identidade do próprio nome (seletor) do método. Se a ordem mudar, trata-se de outro seletor distinto.

* **Valores *default* e quantidade variável:** A linguagem não suporta valores padrão (default) na declaração de parâmetros nem listas de argumentos variáveis nativas (`vararg`) na assinatura do método. Para simular parâmetros opcionais, o padrão idiomático em Smalltalk é criar múltiplos métodos com seletores crescente, onde os métodos mais curtos delegam a execução para o método mais completo passando valores padrão explicitamente.

* **Imutabilidade do parâmetro formal:** Em Smalltalk (padrão ANSI / Pharo), parâmetros formais de métodos e blocos são somente leitura dentro do corpo do subprograma; tentar reatribuir um parâmetro formal resulta em erro de compilação.

## Como Kotlin (JVM) trata

Kotlin projeta o sistema de parâmetros com foco em expressividade na chamada e redução de código repetitivo (boilerplate), incorporando recursos modernos diretamente na assinatura das funções.

* **Parâmetros formais e reais:** Cada parâmetro formal exige a declaração explícita de seu nome e tipo (`nome: Tipo`). Os argumentos reais fornecidos na chamada devem ser compatíveis com esses tipos estáticos.

* **Correspondência Posicional e Nomeada:** Kotlin suporta tanto a correspondência posicional tradicional quanto argumentos nomeados (named arguments), nos quais o chamador explicita o nome do parâmetro formal (`saudacao = "Bom dia"`). Quando argumentos nomeados são usados, a ordem dos argumentos pode ser alterada livremente, e argumentos posicionais podem ser misturados aos nomeados.

* **Valores *default* e `vararg`:**

  * **Valores padrão:** Qualquer parâmetro formal pode receber um valor padrão diretamente na assinatura (`saudacao: String = "Olá"`). Isso elimina a necessidade de escrever múltiplas sobrecargas manuais para combinações de parâmetros opcionais.

  * **Argumentos variáveis (`vararg`):** Permite passar um número arbitrário de argumentos do mesmo tipo para um único parâmetro, tratado internamente como um array.

* **Imutabilidade do parâmetro formal:** Assim como em Smalltalk, todos os parâmetros formais em Kotlin são implicitamente `val` (somente leitura) e não podem ser reatribuídos no corpo da função.


## Diferenças

| Aspecto | Smalltalk (Pharo) | Kotlin (JVM) | 
| ----- | ----- | ----- | 
| **Sintaxe da assinatura** | Segmentos de seletor intercalados com parâmetros sem tipo (`a: x b: y`). | Lista separada por vírgulas com nome e tipo obrigatório (`a: Int, b: Int`). | 
| **Correspondência na chamada** | Estritamente posicional, mas guiada pelas palavras-chave do seletor. | Posicional e/ou nomeada (`nome = valor`), permitindo reordenação. | 
| **Valores *default*** | Não suportados nativamente; simulados via múltiplos métodos delegados. | Suportados nativamente na assinatura (`param: Tipo = valor`). | 
| **Quantidade variável (`vararg`)** | Não suportado na assinatura (passa-se uma coleção, ex: `Array`). | Suportado nativamente via modificador `vararg`. | 
| **Reatribuição do parâmetro** | Proibida (parâmetros são imutáveis no escopo do método/bloco). | Proibida (parâmetros funcionam implicitamente como `val`). | 

## Decisões de projeto que explicam as diferenças

1. **Legibilidade Embutida no Seletor vs. Assinaturas Flexíveis:**

   * Os projetistas de **Smalltalk** observaram que chamadas posicionais clássicas como `window.move(10, 20, 100, 200)` são opacas. Em vez de criar uma sintaxe separada para argumentos nomeados, integraram os rótulos diretamente ao nome do método (`window moveX: 10 y: 20 width: 100 height: 200`). Como o seletor inteiro identifica o método na tabela de despacho da classe, parâmetros opcionais ou fora de ordem não fazem sentido sem alterar o próprio seletor.

   * **Kotlin**, herdando a sintaxe de chamadas estilo C/Java (`f(a, b, c)`), enfrentava o problema da explosão combinatória de sobrecargas telescópicas (telescoping constructors/methods) em APIs complexas. A adoção de valores default e argumentos nomeados resolve esse problema mantendo uma única assinatura de função.

2. **Minimalismo da Gramática vs. Expressividade na Assinatura:**

   * Smalltalk evita recursos especiais na assinatura (como `vararg` ou valores default) porque coleções literais (`#(1 2 3)` ou `{1. 2. 3}`) e múltiplos métodos pequenos já resolvem esses cenários sem complicar o compilador ou a VM.

   * Kotlin absorve essas responsabilidades na assinatura da função e no compilador, gerando metadados e métodos sintéticos na JVM quando necessário para manter compatibilidade e ergonomia.

## Consequências e trade-offs

* **Auto-documentação Obrigatória vs. Flexibilidade de Combinação:**

  * **Vantagem do Smalltalk:** **Legibilidade** extremamente alta e consistente em todas as chamadas keyword, pois o chamador é forçado pela sintaxe da linguagem a escrever os rótulos de cada argumento (não há como omitir os nomes dos parâmetros em mensagens com múltiplos argumentos). Além disso, a gramática permanece minimalista.

  * **Desvantagem do Smalltalk:** Baixa **redigibilidade** e maior duplicação de código quando uma operação possui vários parâmetros opcionais (exigindo definir N métodos auxiliares que delegam entre si), além da rigidez na ordem em que os argumentos devem ser fornecidos.

* **Ergonomia e Manutenibilidade vs. Complexidade de Resolução:**

  * **Vantagem do Kotlin:** Excelente **redigibilidade** e **modificabilidade** de APIs: adicionar um novo parâmetro com valor default a uma função existente não quebra os pontos de chamada antigos, e argumentos nomeados evitam erros silenciosos quando há vários parâmetros consecutivos do mesmo tipo (ex: `Boolean, Boolean, Int`).

  * **Desvantagem do Kotlin:** O uso de argumentos nomeados é opcional na chamada; se o programador optar por chamadas puramente posicionais em funções com muitos parâmetros, a legibilidade cai. Internamente, o compilador também precisa gerar código adicional para gerenciar máscaras de bits de valores padrão.

* **Trade-off central:** Smalltalk garante legibilidade obrigatória e simplicidade sintática à custa de rigidez na ordem e proliferação de métodos delegados para parâmetros opcionais; Kotlin oferece máxima flexibilidade na chamada e concisão na definição, delegando ao compilador a complexidade de resolver parâmetros opcionais e reordenados.

## Experimento

* **Saída observada:**

  * Chamada omitindo o parâmetro opcional: `Olá, Ana!` (em ambas).

  * Chamada informando o parâmetro opcional (e invertendo a ordem em Kotlin): `Bom dia, Ana!` (em ambas).

  * Observação relevante: Em Kotlin, uma única função com valor default e argumentos nomeados resolveu ambos os casos; em Smalltalk, foram necessários dois seletores distintos (`cumprimentar:` e `cumprimentar:com:`).

## Referências

* GOLDBERG, Adele; ROBSON, David. *Smalltalk-80: The Language and its Implementation*. Reading, MA: Addison-Wesley, 1983. (Capítulo 2: Syntax).

* JETBRAINS. *Kotlin Documentation* — Functions (Default arguments, Named arguments, Variable number of arguments). Disponível em: https://kotlinlang.org/docs/functions.html. Acesso em: dez. 2026.

* JETBRAINS. *Kotlin Language Specification* — Function calls and overload resolution. Disponível em: https://kotlinlang.org/spec/overload-resolution.html. Acesso em: dez. 2026.

* PHARO PROJECT. *Pharo by Example* — Syntax in a Nutshell (Messages and Arguments). Disponível em: https://books.pharo.org/. Acesso em: dez. 2026.

* SEBESTA, Robert W. *Conceitos de Linguagens de Programação*. 11. ed. Porto Alegre: Bookman, 2018. (Capítulo 9: Subprogramas — Parâmetros).