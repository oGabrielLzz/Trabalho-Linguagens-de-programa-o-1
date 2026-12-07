# Referências

## 1. Ambiente e ferramentas (versões usadas)

- Debian. [Pacote gnu-smalltalk (bullseye)](https://packages.debian.org/bullseye/gnu-smalltalk).
  Versão do interpretador (GNU Smalltalk 3.2.5) e arquiteturas disponíveis.
- Fedora Project. [Update: gnu-smalltalk-3.2.5](https://lists.fedoraproject.org/pipermail/package-announce/2013-June/109510.html), 2013.
  Descrição do pacote e recursos da versão 3.2.5 em linha de comando/scripts.
- JetBrains. [Kotlin: compilador de linha de comando](https://kotlinlang.org/docs/command-line.html).
  Uso do `kotlinc` para compilar e executar na JVM.
- JetBrains. [Kotlin v2.4.21 (release)](https://github.com/JetBrains/kotlin/releases/tag/v2.4.21).
  Distribuição do compilador usada nos experimentos.
- Eclipse Adoptium. [Eclipse Temurin: imagens Docker](https://github.com/adoptium/containers).
  Distribuição do JDK 21 usada na imagem Kotlin.

## 2. Documentação das linguagens

### 2.1 Smalltalk (implementação analisada: GNU Smalltalk 3.2.5)

- Free Software Foundation. [GNU Smalltalk: manual oficial](https://www.gnu.org/software/smalltalk/manual/).
  Sintaxe, uso do interpretador `gst` e tutorial.
- Free Software Foundation. [GNU Smalltalk User's Guide — Conditions and decision making](https://www.gnu.org/software/smalltalk/manual/html_node/Conditions.html).
  Mensagens condicionais (`ifTrue:`, `ifFalse:`), blocos e controle de fluxo.
- Free Software Foundation. [GNU Smalltalk Library Reference (classes base)](https://www.gnu.org/software/smalltalk/manual-base/).
  Comportamento das classes (`SmallInteger`, `String`, `BlockClosure`, exceções etc.).
- Pharo. [About Pharo](https://pharo.org/about).
  Referência complementar sobre outras implementações/ambientes do ecossistema Smalltalk.

### 2.2 Kotlin (versão analisada: 2.4.21, Kotlin/JVM)

- Akhin, M.; Belyaev, M. et al. [Kotlin language specification: Kotlin/Core (Introduction)](https://kotlinlang.org/spec/introduction.html).
  JetBrains / JetBrains Research. Semântica de expressões, declarações, tipos e identificadores.
- Akhin, M.; Belyaev, M. et al. [Kotlin language specification: Kotlin/Core](https://kotlinlang.org/spec/kotlin-spec.html).
  Especificação geral da linguagem Kotlin.
- JetBrains. [Documentação oficial do Kotlin](https://kotlinlang.org/docs/).
  Referência geral por assunto.
- JetBrains. [Higher-order functions and lambdas](https://kotlinlang.org/docs/lambdas.html).
  Funções de primeira classe, tipos de função, *lambdas* e funções de ordem superior.
- JetBrains. [Conditions and loops](https://kotlinlang.org/docs/control-flow.html).
  Construções condicionais (`if`, `when` como comando e expressão) e laços (`for`, `while`, `do-while`).

## 3. Origens, objetivos de projeto e contexto (tópicos 1 e 2)

- Kay, Alan C. [The Early History of Smalltalk](https://doi.org/10.1145/155360.155364) (também disponível em [worrydream.com](https://worrydream.com/EarlyHistoryOfSmalltalk/)). HOPL-II, 1993.
  Relato do projetista: Xerox PARC, computação pessoal, experimentos educacionais e modelo de objetos/mensagens.
- JetBrains. [Why JetBrains needs Kotlin](https://blog.jetbrains.com/kotlin/2011/08/why-jetbrains-needs-kotlin/), 2011.
  Requisitos de interoperabilidade com Java, migração gradual e tempo de compilação.
- JetBrains. [The Kotlin Language: 1.0 Beta is Here!](https://blog.jetbrains.com/kotlin/2015/11/the-kotlin-language-1-0-beta-is-here/), 2015.
  Retrospectiva da concepção de Kotlin e de sua adoção em projetos Java.
- JetBrains. [Kotlin on Android. Now official](https://blog.jetbrains.com/kotlin/2017/05/kotlin-on-android-now-official/), 2017.
  Expansão da linguagem para outros alvos/plataformas além do uso inicial em servidores/JVM.
- JetBrains. [Ten Years of Kotlin!](https://blog.jetbrains.com/?p=161291), 2021.
  Panorama histórico e evolução do ecossistema Kotlin.

## 4. Mapeamento das chaves usadas nos textos

- `[Kay93]`: Kay, A. C. *The Early History of Smalltalk*. HOPL-II, 1993.
- `[GNU-Guia]`: Free Software Foundation. *GNU Smalltalk User's Guide*.
- `[GNU-Classes]`: Free Software Foundation. *GNU Smalltalk Library Reference*, "Base classes".
- `[Fedora13]`: Fedora Project. *Update: gnu-smalltalk-3.2.5*, 2013.
- `[KSpec]`: Akhin, M.; Belyaev, M. et al. *Kotlin language specification: Kotlin/Core*.
- `[KDocs-Lambdas]`: JetBrains. *Higher-order functions and lambdas*.
- `[KDocs-Controle]`: JetBrains. *Conditions and loops*.
- `[KRel]`: JetBrains. *Kotlin v2.4.21 (release)*.
- `[JB11]`: JetBrains. *Why JetBrains needs Kotlin*, 2011.
- `[JB15]`: JetBrains. *The Kotlin Language: 1.0 Beta is Here!*, 2015.
- `[JB17]`: JetBrains. *Kotlin on Android. Now official*, 2017.
- `[JB21]`: JetBrains. *Ten Years of Kotlin!*, 2021.
- `[Pharo]`: Pharo. *About Pharo*.