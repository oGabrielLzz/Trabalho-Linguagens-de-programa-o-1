# 17. Subprogramas

## Pergunta que o tópico responde
Como Smalltalk e Kotlin definem, organizam e invocam subprogramas, e de que maneira suas decisões de projeto refletem a transição entre o paradigma puramente orientado a objetos e o multiparadigma moderno?

---

## Como Smalltalk trata
Em Smalltalk, o conceito tradicional de "função" ou "procedimento" global, solto em um escopo de arquivo, não existe. Como a linguagem segue um modelo estritamente orientado a objetos, todo subprograma é definido como um método pertencente a uma classe ou como um bloco (`BlockClosure`), que representa um trecho de código encapsulado como um objeto de primeira classe.

* **Definição:** Um método é sempre associado ao protocolo de uma classe. Ele possui um seletor (nome), zero ou mais parâmetros formais, variáveis temporárias locais (declaradas entre barras verticais `| var |`) e um corpo de expressões.
* **Retorno:** Todo método retorna um objeto. Caso não haja uma instrução explícita de retorno com o operador circunflexo (`^`), o método retorna implicitamente `self` (o próprio objeto receptor da mensagem).
* **Invocação:** Não ocorre uma "chamada de função" procedural, mas sim o envio de uma mensagem a um objeto receptor. O ambiente de execução (VM) localiza o método correspondente na hierarquia de classes do receptor em tempo de execução (despacho dinâmico).

---

## Como Kotlin (JVM) trata
Kotlin adota uma abordagem **multiparadigma** (orientada a objetos, funcional e procedural), oferecendo múltiplas formas de declarar e invocar subprogramas de acordo com o contexto de engenharia de software.

* **Definição e Escopo:** Subprogramas são declarados com a palavra-chave `fun` e podem existir em diversos níveis:
  * **Funções *top-level*:** declaradas diretamente em um arquivo/pacote, sem necessidade de pertencerem a uma classe (eliminando a necessidade de classes utilitárias estáticas comuns em Java).
  * **Funções membro (métodos):** definidas dentro de classes, interfaces ou objetos (`object`).
  * **Funções locais (aninhadas):** declaradas dentro de outras funções, com acesso às variáveis locais do escopo envolvente.
  * **Funções de extensão (*extension functions*):** permitem adicionar novos comportamentos a classes existentes sem herança ou modificação do código-fonte original.
* **Sintaxe concisa e modificadores:** Suporta funções de expressão única (single-expression functions), onde o corpo é substituído por `= expressao` e o tipo de retorno pode ser inferido, além do modificador `inline` para otimização em tempo de compilação.
* **Retorno:** Subprogramas que não retornam um valor útil devolvem o tipo singleton `Unit` (que pode ser omitido na assinatura).
* **Invocação:** Ocorre via chamada direta (para funções top-level ou locais) ou via despacho em instância/receptor (para funções membro e de extensão), com resolução estática de tipos em tempo de compilação.

---

## Diferenças

| Aspecto | Smalltalk (Pharo) | Kotlin (JVM) |
| :--- | :--- | :--- |
| **Unidade básica** | Métodos (ligados a classes) e blocos (`BlockClosure`). | Funções (`fun`) top-level, membro, locais e de extensão. |
| **Existência fora de classes** | Não possui funções globais/soltas; tudo exige um receptor. | Possui funções top-level independentes de classes. |
| **Modelo de invocação** | Envio de mensagem a um objeto (message passing). | Chamada de função / invocação de método em receptor. |
| **Momento de amarração** | Dinâmico (late binding em tempo de execução). | Estático para resolução de assinatura/extensão; dinâmico para despacho virtual de métodos abertos. |
| **Retorno padrão** | Retorna `self` quando o operador `^` é omitido. | Retorna `Unit` quando o tipo de retorno é omitido. |
| **Sintaxe de declaração** | Baseada em seletores (unários, binários ou keyword) sem palavras-chave de tipo. | Palavra-chave `fun`, tipagem estática explícita nos parâmetros e suporte a expressão única (`=`). |

---

## Decisões de projeto que explicam as diferenças

1. **Pureza Conceitual vs. Pragmatismo Multiparadigma:**
   * **Smalltalk** foi projetada nos anos 1970 (Xerox PARC) com o princípio de que tudo é um objeto e toda computação acontece por meio da troca de mensagens entre objetos. Permitir funções soltas quebraria a uniformidade do modelo mental da linguagem e exigiria regras especiais fora da hierarquia de objetos.
   * **Kotlin** foi projetada na década de 2010 (JetBrains) para resolver problemas práticos de desenvolvimento em larga escala e interoperar com a JVM. A inclusão de funções *top-level* e de extensão responde diretamente à verbosidade do Java (que obrigava a criação de classes utilitárias como `Collections` ou `Math` apenas para agrupar funções puras).

2. **Dinamismo Exploratório vs. Segurança Estática:**
   * A ausência de assinaturas tipadas e a resolução dinâmica de mensagens em Smalltalk refletem o foco em prototipagem rápida, ambientes vivos e máxima flexibilidade.
   * A exigência de tipos nos parâmetros e o suporte a funções de expressão única e `inline` em Kotlin refletem a prioridade dada à verificação em tempo de compilação, suporte de IDEs (autocompletar, refatoração segura) e desempenho na JVM.

---

## Consequências e trade-offs

* **Ortogonalidade e Simplicidade vs. Flexibilidade Estrutural:**
  * **Vantagem do Smalltalk:** Altíssima ortogonalidade e facilidade de aprendizado da sintaxe básica. O programador não precisa decidir entre criar uma função top-level, um método estático ou uma função de extensão — existe apenas um mecanismo uniforme (métodos em objetos). Além disso, o retorno implícito de `self` facilita naturalmente o encadeamento de mensagens (method chaining).
  * **Desvantagem do Smalltalk:** Para algoritmos matemáticos ou utilitários puramente procedurais, a necessidade de associar o subprograma a uma classe (ou estender classes base como `Integer`) adiciona cerimônia estrutural desnecessária.
* **Confiabilidade e Eficiência vs. Complexidade Sintática:**
  * **Vantagem do Kotlin:** Maior confiabilidade (erros de nome de função ou tipos incompatíveis são capturados antes da execução) e melhor legibilidade/redigibilidade para funções puras e transformações de dados graças às funções top-level, locais e de expressão única. Recursos como `inline` também aumentam a eficiência ao eliminar sobrecarga de chamadas em funções de ordem superior.
  * **Desvantagem do Kotlin:** Menor uniformidade conceitual e curva de aprendizado maior, pois o desenvolvedor precisa dominar regras distintas de escopo, resolução estática (no caso de *extension functions*) versus despacho dinâmico (métodos sobrescritos) e modificadores de visibilidade/compilação.
* **Trade-off central:** Smalltalk troca a detecção estática de erros e a organização procedural direta pela uniformidade absoluta do modelo de objetos e envio de mensagens; Kotlin faz o caminho inverso, aceitando uma gramática mais rica e cheia de regras para entregar segurança estática, concisão expressiva e organização modular flexível.

---

## Experimento

* **Saída observada:**
  * Fatorial de 5: `120` (em ambas as linguagens).
  * Máximo entre 10 e 25: `25` (em ambas as linguagens).
  * Observação relevante: Em Smalltalk, a invocação exige um receptor explicitamente instanciado (ou enviado à própria classe, caso definido no lado de classe); em Kotlin, `fatorial(5)` e `maximo(10, 25)` são invocados diretamente pelo nome no escopo do pacote.

---

## Referências
* GOLDBERG, Adele; ROBSON, David. *Smalltalk-80: The Language and its Implementation*. Reading, MA: Addison-Wesley, 1983. (Blue Book).
* JETBRAINS. *Kotlin Language Specification* — Functions. Disponível em: https://kotlinlang.org/spec/declarations.html#function-declaration. Acesso em: dez. 2026.
* JETBRAINS. *Kotlin Documentation* — Functions. Disponível em: https://kotlinlang.org/docs/functions.html. Acesso em: dez. 2026.
* PHARO PROJECT. *Pharo by Example* (Documentação oficial e guia da linguagem). Disponível em: https://books.pharo.org/. Acesso em: dez. 2026.
* SEBESTA, Robert W. *Conceitos de Linguagens de Programação*. 11. ed. Porto Alegre: Bookman, 2018. (Capítulo 9: Subprogramas).