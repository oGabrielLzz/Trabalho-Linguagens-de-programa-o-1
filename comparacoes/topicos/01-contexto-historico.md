# 01 — Contexto histórico

## Pergunta que o tópico responde
Em que contexto, por quem e para quê cada linguagem foi criada, e como esses objetivos explicam as escolhas
que aparecem nos demais tópicos?

> Implementações analisadas: GNU Smalltalk 3.2.5 e Kotlin 2.4.21 (JVM). Este tópico trata das **linguagens**;
> as diferenças entre implementações estão no tópico 03.

## 1. Como o Smalltalk trata o contexto

**Origem e período.** Smalltalk surgiu no Xerox PARC, dentro do Learning Research Group (LRG), criado por
Alan Kay depois que a Xerox fundou o centro em 1970 [Kay93, seção III]. O nome apareceu em 1971, num projeto de
computador pessoal para crianças [Kay93, seção III]. A primeira versão funcional (Smalltalk-72) nasceu em
setembro de 1972, quando Kay apostou que seria possível definir a linguagem mais poderosa do mundo em "uma
página de código"; Dan Ingalls a implementou em poucos dias [Kay93, seção IV]. As versões seguintes foram
Smalltalk-74, Smalltalk-76 (a partir de 1976) e a versão de lançamento, Smalltalk-80 (1980–83) [Kay93, índice
e seções V e VI].

**Projetistas.** Kay foi o instigador e projetista original, e ele próprio afirma que o sistema pertence mais
a quem o fez funcionar, em especial Dan Ingalls e Adele Goldberg [Kay93, Introdução]:
- **Ingalls** foi a figura central do desenvolvimento; além de grande implementador, passou a projetar também
  a linguagem e a interface [Kay93, Introdução]. Desenhou o Smalltalk-76, com a sintaxe de palavras-chave e
  operadores [Kay93, seção V].
- **Goldberg** (com Steve Weyer, vindos de Stanford) passou a conduzir os experimentos com crianças a partir de
  1973 e criou o "Joe Book" e os *design templates* [Kay93, seção IV].

**Objetivos.** O ponto de partida foi o computador pessoal como meio de expressão e aprendizagem, estendido
à infância [Kay93, seção II]. A ideia era que crianças criassem **ferramentas interativas**, e não só
desenhos na tela [Kay93, seção IV]. Kay descreve o resultado como um novo paradigma de projeto, o orientado a
objetos, para atacar problemas grandes de programadores profissionais e tornar possíveis os pequenos
para iniciantes [Kay93, Introdução]. Em 1972 o modelo já se resumia a seis ideias: tudo é objeto; objetos se
comunicam por mensagens; cada objeto tem memória própria; todo objeto é instância de uma classe; a classe guarda o
comportamento compartilhado; e a avaliação passa o controle ao primeiro objeto [Kay93, seção IV].

**Implementação analisada.** O GNU Smalltalk segue de perto o Smalltalk-80 descrito no livro de Goldberg e
Robson, mas dá mais peso ao uso em scripts do que ao ambiente gráfico tradicional [Fedora13].

**Domínio hoje.** O Smalltalk tem implementações ativas, como o Pharo, que se descreve como linguagem dinâmica,
pura e reflexiva "na tradição do Smalltalk", com IDE próprio, apoio de um consórcio industrial e associação de
usuários [Pharo]. É uma autodescrição do projeto; este trabalho não afirma números de uso.

## 2. Como o Kotlin trata o contexto

**Origem e período.** A ideia surgiu na JetBrains em 2010 [JB15] e foi apresentada ao público em 19 de julho de
2011, no JVM Language Summit [JB21]. Em maio de 2017 o Android anunciou suporte de primeira classe à linguagem
[JB17].

**Projetistas.** A linguagem é projetada por uma equipe da JetBrains; em 2017 Andrey Breslav era o *Lead
Language Designer* [JB17].

**Objetivos.** O post de 2011 diz que o primeiro motivo era a produtividade interna: a JetBrains escrevia quase
todas as suas IDEs em Java e queria uma linguagem mais expressiva. Dois requisitos eram inegociáveis:
**interoperabilidade com Java** (adoção gradual sobre o código existente) e **velocidade de compilação** (não
podia ser mais lenta que o `javac`). O texto admite ainda um motivo comercial, impulsionar as vendas do IntelliJ
IDEA, e diz que não pretendia substituir o ecossistema de bibliotecas da JVM [JB11]. Em 2015 a JetBrains afirmou
que o Kotlin já estava em produção em seus produtos e vinha sendo introduzido em bases Java existentes, como
planejado [JB15]. A especificação o descreve como linguagem multiplataforma, de tipagem estática e propósito
geral, orientada a objetos com muitos elementos funcionais, inspirada em Java, Scala, C# e Groovy [KSpec,
introdução].

**Domínio hoje.** Android e a JVM no servidor e no desktop; a JetBrains cita também Kotlin/JS e Kotlin/Native
[JB17]. A versão 2.4.21, usada nos experimentos, é uma release do repositório oficial [KRel].

## 3. Diferenças
| Aspecto                   | Smalltalk                                                  | Kotlin                                          |
|---                        |---                                                         |---                                              |
| Época e lugar             | Início dos anos 1970; laboratório de pesquisa (Xerox PARC) | 2010–2011; empresa de ferramentas (JetBrains)   |
| Problema de partida       | Computação pessoal e aprendizagem, até para crianças       | Produtividade em uma grande base Java existente |
| Relação com o ecossistema | Sistema próprio, com seu modelo de objetos                 | Convive com Java e suas bibliotecas             |
| Natureza do projeto       | Novo paradigma de projeto (orientação a objetos)           | Linguagem pragmática de uso geral               |
| Situação atual            | Várias implementações (ex.: Pharo)                         | Desenvolvimento ativo (release 2.4.21)          |

## 4. Decisões de projeto que explicam as diferenças
- **Smalltalk:** o objetivo era um meio de computação para aprendizagem, então o projeto buscou um modelo
  uniforme (tudo é objeto, tudo por mensagens) em vez de compatibilidade com sistemas existentes [Kay93].
- **Kotlin:** o objetivo era melhorar o trabalho diário numa base Java, então a interoperabilidade, a adoção
  gradual e o tempo de compilação foram tratados como requisitos [JB11].


## 5. Consequências e trade-offs (no nível do contexto)
Aqui temos apenas como o objetivo de origem moldou cada linguagem. Os mecanismos em si 
(tipos, memória, orientação a objetos etc.) são analisados nos tópicos próprios.

**Smalltalk**
- *Decisão:* um modelo uniforme (tudo é objeto, tudo por mensagens), pensado para aprendizagem e modelagem [Kay93].
- *Consequência apontada pela fonte:* paradigmas fortes acabam moldando as aplicações à imagem do próprio sistema [Kay93, seção V].
- *Trade-off:* coerência do modelo × liberdade de abordagem.

**Kotlin**
- *Decisão:* adoção gradual sobre código Java existente, sem rejeitar o ecossistema da JVM [JB11].
- *Consequência apontada pela fonte:* a especificação avisa que as plataformas podem estender, reduzir ou alterar aspectos do núcleo da linguagem [KSpec].
- *Trade-off:* pragmatismo e reuso × comportamento uniforme entre plataformas.

**Síntese.** A origem acadêmica e voltada a um modelo novo (Smalltalk) contrasta com a origem industrial e
voltada à compatibilidade (Kotlin). Esse contraste reaparece nos tópicos 2 (paradigmas), 3 (implementação)
e 5 (identificadores e amarrações).



## Pontos em que a solução histórica ainda se destaca
- O modelo uniforme (tudo é objeto, sem exceção) continua sendo o princípio central do Pharo [Pharo].
- Escrever código diretamente no depurador, que o Pharo descreve como parte do seu fluxo de trabalho, é uma
  ideia da tradição Smalltalk [Pharo].

## Referências
**Fontes-base**
- [Kay93] Kay, A. C. *The Early History of Smalltalk*. HOPL-II, 1993. https://worrydream.com/EarlyHistoryOfSmalltalk/
- [JB11] JetBrains. *Why JetBrains needs Kotlin*, 2011. https://blog.jetbrains.com/kotlin/2011/08/why-jetbrains-needs-kotlin/
- [JB15] JetBrains. *The Kotlin Language: 1.0 Beta is Here!*, 2015. https://blog.jetbrains.com/kotlin/2015/11/the-kotlin-language-1-0-beta-is-here/
- [KSpec] Akhin, M.; Belyaev, M. et al. *Kotlin language specification: Kotlin/Core*. https://kotlinlang.org/spec/introduction.html

**Extras (só para afirmações que as fontes-base não cobrem)**
- [JB17] JetBrains. *Kotlin on Android. Now official*, 2017. https://blog.jetbrains.com/kotlin/2017/05/kotlin-on-android-now-official/
- [JB21] JetBrains. *Ten Years of Kotlin!*, 2021. https://blog.jetbrains.com/?p=161291 (trocar pela URL canônica ao abrir)
- [Pharo] Pharo. *About Pharo*. https://pharo.org/about
- [Fedora13] Fedora Project. *Update: gnu-smalltalk-3.2.5* (descrição do pacote), 2013. https://lists.fedoraproject.org/pipermail/package-announce/2013-June/109510.html
- [KRel] JetBrains. Kotlin v2.4.21 (release). https://github.com/JetBrains/kotlin/releases/tag/v2.4.21