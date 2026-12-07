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
Itens marcados como *leitura do grupo* ou *a verificar no experimento* devem ser confrontados com os testes do
repositório antes da entrega final.

### Comparação A: estruturação centrada no modelo de objetos vs. pacotes e módulos explícitos

**Mecanismo**
- Smalltalk: estruturação centrada em classes, métodos e categorias/pacotes do ambiente [Kay93; GNU-Classes].
- Kotlin: estruturação explícita via pacotes (`package`/`import`) e módulos no ambiente da linguagem [KSpec; JB11].

**Decisão de projeto**
- Smalltalk: priorizar a composição de objetos e mensagens como base única de abstração [Kay93, seção IV].
- Kotlin: adotar divisões explícitas em pacotes e módulos para lidar com escala e interoperabilidade na JVM [JB11; KSpec].

**Vantagem**
- Smalltalk: *leitura do grupo:* a organização permanece diretamente ligada ao comportamento dos objetos e às
  mensagens que eles compreendem.
- Kotlin: facilita separar namespaces, controlar importações e estruturar grandes bases de código de forma
  padronizada [KSpec; JB11].

**Desvantagem**
- Smalltalk: *a verificar no experimento* (conflitos de nomes ou organização de grandes conjuntos de classes
  dependem das convenções e recursos da implementação/ambiente).
- Kotlin: *leitura do grupo:* exige manter coerência entre estrutura de pacotes/módulos e dependências do projeto.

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
- Smalltalk: *leitura do grupo:* coesão conceitual entre o modelo da linguagem e as classes da