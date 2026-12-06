# 06 — Escopo

## Pergunta que o tópico responde
Qual é o tipo de escopo utilizado por Smalltalk e Kotlin, como os nomes são visíveis e capturados em diferentes níveis e blocos, e quais as consequências práticas dessa comparação?

> Este tópico trata das **linguagens**. Quando o comportamento observado depende da implementação analisada
> (**GNU Smalltalk 3.2.5** e **Kotlin 2.4.21 na JVM**), isso é indicado explicitamente.

## 1. Como o Smalltalk trata o escopo

**Escopo estático/léxico e hierarquia de objetos.** A visibilidade de identificadores no Smalltalk segue
regras de escopo léxico associadas às definições de classes, métodos e blocos, dentro de um modelo em que
tudo gira em torno de objetos e envio de mensagens [Kay93, seção IV; GNU-Guia].

**Variáveis e blocos.** Variáveis de instância e de classe pertencem ao escopo da respectiva classe/objeto,
variáveis temporárias ficam restritas ao método ou bloco onde são declaradas, e blocos de código (`BlockClosure`)
podem referenciar variáveis do escopo circundante, funcionando como closures na manipulação de valores e
estados acessíveis no contexto [Kay93, seção IV; GNU-Guia; GNU-Classes].

## 2. Como o Kotlin trata o escopo

**Escopo léxico estruturado por declarações.** O Kotlin utiliza escopo estático/léxico organizado por níveis
como pacotes/arquivos (*top-level*), classes/objetos, funções (incluindo funções locais) e expressões
lambda [KSpec, introdução; KDocs-Lambdas; KDocs-Controle].

**Captura em lambdas e sombreamento.** Expressões lambda e funções locais podem acessar variáveis declaradas
em escopos externos (formando closures), e nomes declarados em escopos internos podem sombrear (*shadow*)
identificadores de escopos externos conforme as regras da linguagem [KSpec; KDocs-Lambdas].

## 3. Diferenças
| Aspecto                | Smalltalk                                                                 | Kotlin                                                              |
|---                     |---                                                                        |---                                                                  |
| Tipo de escopo         | Escopo léxico ligado a classes, métodos e blocos [Kay93; GNU-Guia]        | Escopo léxico estruturado em níveis (top-level, classe, função, lambda) [KSpec] |
| Níveis principais      | Classe/instância, método, bloco (`BlockClosure`) [GNU-Guia; GNU-Classes]  | Pacote/top-level, classe/membro, função local, lambda [KSpec; KDocs-Lambdas] |
| Blocos / lambdas       | Blocos como objetos capazes de acessar contexto circundante [GNU-Classes] | Lambdas e funções locais com captura de variáveis do escopo externo [KDocs-Lambdas] |
| Organização do código  | Centrada em classes, métodos e blocos dentro do modelo de objetos         | Centrada em pacotes, classes, funções e blocos de expressão/controle [KSpec] |

## 4. Decisões de projeto que explicam as diferenças
- **Smalltalk:** ancorar o escopo e a captura de contexto no modelo de objetos, métodos e blocos para manter
  a uniformidade do paradigma orientado a objetos [Kay93, seção IV; GNU-Guia].
- **Kotlin:** estruturar o escopo léxico de forma clara em múltiplos níveis (do nível de arquivo/pacote até
  funções e lambdas) para apoiar programação modular e expressões funcionais em bases de código maiores
  [JB11; KSpec, introdução].

## 5. Consequências e trade-offs
Itens marcados como *leitura do grupo* ou *a verificar no experimento* devem ser confrontados com os testes do
repositório antes da entrega final.

### Comparação A: escopo léxico em blocos/lambdas e captura de variáveis

**Mecanismo**
- Smalltalk: blocos de código (`BlockClosure`) associados ao contexto léxico onde são avaliados [Kay93; GNU-Classes].
- Kotlin: lambdas e funções locais com acesso a variáveis de escopos envolventes [KSpec; KDocs-Lambdas].

**Decisão de projeto**
- Smalltalk: manter blocos como objetos coesos dentro do modelo de envio de mensagens [Kay93; GNU-Guia].
- Kotlin: integrar lambdas e funções locais ao escopo léxico padrão da linguagem [KSpec; KDocs-Lambdas].

**Vantagem**
- Smalltalk: permite escrever trechos adiados/condicionais e iterações como blocos integrados ao envio de
  mensagens [GNU-Guia].
- Kotlin: facilita composição funcional e encapsulamento de auxiliares locais sem poluir escopos externos
  [KDocs-Lambdas].

**Desvantagem**
- Smalltalk: *a verificar no experimento* (atenção a efeitos colaterais e captura de estado em blocos executados
  posteriormente ou repetidamente).
- Kotlin: *a verificar no experimento* (atenção ao sombreamento de nomes e mutabilidade de variáveis capturadas).

**Trade-off**
- Smalltalk: uniformidade de blocos como objetos × cuidado com efeitos em escopos compartilhados.
- Kotlin: clareza de níveis léxicos e expressividade funcional × maior quantidade de níveis e regras de visibilidade.

### Comparação B: organização de escopos internos e sombreamento de nomes

**Mecanismo**
- Smalltalk: escopos delimitados por classe, método e bloco, com variáveis temporárias locais ao contexto [GNU-Guia].
- Kotlin: escopos aninhados em arquivos, classes, funções e blocos/lambdas, sujeitos a regras de sombreamento
  entre escopo interno e externo [KSpec; KDocs-Controle].

**Decisão de projeto**
- Smalltalk: restringir a visibilidade ao objeto e ao método/bloco sem introduzir múltiplos níveis sintáticos de
  escopo de arquivo/função [Kay93; GNU-Guia].
- Kotlin: suportar múltiplos níveis de escopo para acomodar estilos imperativo, orientado a objetos e funcional
  [KSpec, introdução].

**Vantagem**
- Smalltalk: delimitação direta e enxuta ao redor do objeto e do método em execução [GNU-Guia].
- Kotlin: flexibilidade para definir funções locais, propriedades/funções no topo e lambdas no escopo exato
  necessário [KSpec; KDocs-Lambdas].

**Desvantagem**
- Smalltalk: *leitura do grupo:* exige atenção ao nomear variáveis temporárias para não obscurecer a leitura
  dentro de métodos e blocos longos.
- Kotlin: *leitura do grupo:* aninhamento profundo ou sombreamento frequente de nomes pode reduzir a clareza se
  não houver disciplina de nomenclatura.

**Trade-off**
- Smalltalk: simplicidade do modelo de escopo ligado a objetos × menor granularidade de níveis léxicos.
- Kotlin: granularidade de escopos e modularidade × maior atenção a sombreamento e aninhamento.

## Experimento
- **Cenário sugerido (para vincular ao repositório):** executar o mesmo cenário de escopo nas duas linguagens
  com uma variável externa, uma variável interna de mesmo nome e um bloco/lambda que acessa ou atualiza um
  valor do escopo circundante, registrando os valores observados e a saída completa.
- **Arquivos e saída:** *preencher aqui os caminhos dos arquivos em `linguagem-historica/` e `linguagem-contemporanea/`,
  os comandos exatos de execução e a saída obtida.*

## Pontos em que a solução histórica ainda se destaca
- A integração natural de blocos ao modelo de objetos mostra como o escopo léxico pode sustentar construções
  de controle e abstração sem depender de mecanismos sintáticos isolados [Kay93; GNU-Guia; GNU-Classes].

## Referências
- [Kay93] Kay, A. C. *The Early History of Smalltalk*. HOPL-II, 1993. https://worrydream.com/EarlyHistoryOfSmalltalk/
- [GNU-Guia] Free Software Foundation. *GNU Smalltalk User's Guide*. https://www.gnu.org/software/smalltalk/manual/
- [GNU-Classes] Free Software Foundation. *GNU Smalltalk Library Reference*, "Base classes". https://www.gnu.org/software/smalltalk/manual-base/
- [KSpec] Akhin, M.; Belyaev, M. et al. *Kotlin language specification: Kotlin/Core*. https://kotlinlang.org/spec/introduction.html
- [KDocs-Lambdas] JetBrains. *Higher-order functions and lambdas*. https://kotlinlang.org/docs/lambdas.html
- [KDocs-Controle] JetBrains. *Conditions and loops*. https://kotlinlang.org/docs/control-flow.html
- [JB11] JetBrains. *Why JetBrains needs Kotlin*, 2011.