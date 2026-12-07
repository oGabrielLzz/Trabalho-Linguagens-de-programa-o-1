# 24 — Modularização

## Pergunta que o tópico responde
Quais mecanismos de modularização (módulos, pacotes, namespaces ou equivalentes) o Smalltalk e o Kotlin oferecem para organizar o código, e quais as consequências dessas escolhas?

> Este tópico trata das **linguagens**. Quando o comportamento observado depende da implementação analisada
> (**GNU Smalltalk 3.2.5** e **Kotlin 2.4.21 na JVM**), isso é indicado explicitamente.

## 1. Como o Smalltalk trata a modularização

**Centrada em classes, métodos e mensagens.** Na base conceitual do Smalltalk, a unidade central de
organização do comportamento e do estado é a classe (e os objetos que dela derivam), com métodos que
respondem a mensagens e encapsulam a memória interna [Kay93, seção IV; GNU-Guia].

**Agrupamento de métodos e organização de pacotes.** Na biblioteca e no ambiente do GNU Smalltalk, métodos
são agrupados em categorias/protocolos e classes/recursos são organizados em pacotes e namespaces da
implementação, mantendo a integração com o modelo de objetos e a biblioteca base [GNU-Guia; GNU-Classes;
Fedora13].

## 2. Como o Kotlin trata a modularização

**Pacotes, arquivos e módulos.** A especificação do Kotlin organiza o código em pacotes (`package`) e
importações (`import`), permitindo declarar funções, propriedades e classes em arquivos e agrupá-las em
módulos no ecossistema da linguagem e da JVM [KSpec, introdução; JB11].

**Visibilidade e composição.** Além da separação por pacotes e módulos, o Kotlin oferece controles de
visibilidade e recursos de extensão/composição para estruturar bases de código maiores mantendo a
compatibilidade com o ecossistema Java [KSpec; JB11].

## 3. Diferenças
| Aspecto                    | Smalltalk                                                                            | Kotlin                                                              |
|---                         |---                                                                                   |---                                                                  |
| Unidade básica de projeto  | Classes, métodos e envio de mensagens [Kay93; GNU-Guia]                              | Pacotes, arquivos, classes/funções e módulos [KSpec; JB11]          |
| Agrupamento de código      | Categorias/protocolos de métodos e pacotes/namespaces da implementação [GNU-Classes] | Declarações `package`/`import` e unidades modulares de compilação/distribuição [KSpec] |
| Relação com o ecossistema  | Modelo próprio de classes e mensagens [Kay93; GNU-Guia]                              | Integração direta com pacotes e bibliotecas da JVM [JB11; KSpec]    |

## 4. Decisões de projeto que explicam as diferenças
- **Smalltalk:** organizar o sistema em torno de objetos e troca de mensagens como unidade primária de
  estruturação, em vez de depender de hierarquias tradicionais de arquivos e módulos [Kay93, Introdução e seção IV].
- **Kotlin:** oferecer estrutura explícita por pacotes e módulos alinhada a bases de código grandes e ao
  ecossistema da JVM, facilitando organização e reuso em projetos industriais [JB11; KSpec, introdução].

## 5. Consequências e trade-offs

### Comparação A: estruturação centrada no modelo de objetos vs. pacotes e módulos explícitos

**Mecanismo**
- Smalltalk: estruturação centrada em classes, métodos e categorias/pacotes do ambiente [Kay93; GNU-Classes].
- Kotlin: estruturação explícita via pacotes (`package`/`import`) e módulos no ambiente da linguagem [KSpec; JB11].

**Decisão de projeto**
- Smalltalk: priorizar a composição de objetos e mensagens como base única de abstração [Kay93, seção IV].
- Kotlin: adotar divisões explícitas em pacotes e módulos para lidar com escala e interoperabilidade na JVM [JB11; KSpec].

**Vantagem**
- Smalltalk: a organização permanece diretamente ligada ao comportamento dos objetos e às mensagens que eles compreendem [Kay93; GNU-Guia].
- Kotlin: facilita separar namespaces, controlar importações e estruturar grandes bases de código de forma padronizada [KSpec; JB11].

**Desvantagem**
- Smalltalk: a organização e a prevenção de colisões de nomes dependem das convenções e recursos da implementação/ambiente (como categorias, namespaces e pacotes do GNU Smalltalk) [GNU-Guia; GNU-Classes; Fedora13].
- Kotlin: exige manter coerência entre estrutura de pacotes/módulos, visibilidade e dependências do projeto [KSpec; JB11].

**Trade-off**
- Smalltalk: centralidade no modelo de objetos × separação formal de namespaces e módulos em escala maior.
- Kotlin: clareza organizacional de pacotes/módulos × maior cerimônia de estruturação em exemplos pequenos.

### Comparação B: extensão e reuso no contexto da implementação

**Mecanismo**
- Smalltalk: classes e métodos organizados no ambiente/biblioteca da implementação [GNU-Guia; GNU-Classes].
- Kotlin: organização modular pensada para coexistir com bibliotecas e códigos da JVM [JB11; KSpec].

**Decisão de projeto**
- Smalltalk: manter coesão dentro do modelo de objetos e da biblioteca do sistema [Kay93; GNU-Guia].
- Kotlin: viabilizar adoção gradual e reuso sobre o ecossistema existente [JB11].

**Vantagem**
- Smalltalk: coesão conceitual entre o modelo da linguagem e as classes da biblioteca base [Kay93; GNU-Guia; GNU-Classes].
- Kotlin: reaproveitamento direto de bibliotecas e organização modular familiar no ecossistema JVM [JB11; KSpec].

**Desvantagem**
- Smalltalk: particularidades de carregamento e organização de classes/pacotes no ambiente do GNU Smalltalk 3.2.5 [GNU-Guia; Fedora13].
- Kotlin: necessidade de configurar pacotes, visibilidade e unidades de build/módulos conforme a estrutura do projeto [KSpec; JB11].

**Trade-off**
- Smalltalk: uniformidade do modelo de objetos × menor familiaridade com separação clássica em módulos/arquivos.
- Kotlin: interoperabilidade e organização modular explícita × mais camadas de configuração em projetos maiores.

## Experimento
- **Objetivo / conceito testado:** ilustrar como cada linguagem organiza e encapsula responsabilidades modulares no mesmo cálculo (`fator = 3` aplicado a `7`, produzindo `21`), comparando a organização centrada em classe, estado interno encapsulado e mensagens em GNU Smalltalk 3.2.5 com a organização em pacote (`package`), classe com propriedade privada, função auxiliar e ponto de entrada em Kotlin 2.4.21.
- **Arquivos:** `linguagem-historica/modularizacao/24-modularizacao.st` e `linguagem-contemporanea/modularizacao/24-modularizacao.kt`.
- **Entrada:** fator `3` e valor `7` (com formatação/identificação do módulo `"tp.modularizacao.exemplo"` em Kotlin e envio das mensagens `comFator: 3` e `aplicar: 7` à classe `CalculadoraModular` em GNU Smalltalk).
- **Saída observada (Kotlin 2.4.21 — `24-modularizacao.kt`):**
  ```text
  Modulo [tp.modularizacao.exemplo] -> total: 21
Saída observada (GNU Smalltalk 3.2.5 — 24-modularizacao.st):

Plaintext
Objeto CalculadoraModular -> total: 21
Comparação entre Kotlin e Smalltalk no experimento: embora ambos executem a mesma operação (3 * 7 = 21) e encapsulem o estado fator, cada linguagem estrutura a modularidade de acordo com seu modelo de projeto:

GNU Smalltalk 3.2.5: organiza toda a unidade modular em torno da classe CalculadoraModular e do envio de mensagens — o construtor de classe comFator: 3 instancia e inicializa o objeto via setFator:, mantendo fator privado à instância e expondo apenas o comportamento aplicar: 7.

Kotlin 2.4.21 (JVM): combina a unidade orientada a objetos (class Calculadora com private val fator) com fronteiras explícitas de organização de código da linguagem, declarando o namespace via package tp.modularizacao.exemplo, uma função de nível superior (formatarResumo) e a função de entrada main