# Referências

## 1. Ambiente e ferramentas (versões usadas)

- Debian. [Pacote gnu-smalltalk (bullseye)](https://packages.debian.org/bullseye/gnu-smalltalk).
  Versão do interpretador (GNU Smalltalk 3.2.5) e arquiteturas disponíveis. 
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
- Free Software Foundation. [GNU Smalltalk Library Reference (classes base)](https://www.gnu.org/software/smalltalk/manual-base/).
  Comportamento das classes (`SmallInteger`, `String`, `BlockClosure`, exceções etc.). 

### 2.2 Kotlin (versão analisada: 2.4.21, Kotlin/JVM)

- Akhin, M.; Belyaev, M. et al. [Kotlin language specification: Kotlin/Core](https://kotlinlang.org/spec/kotlin-spec.html).
  JetBrains / JetBrains Research. Semântica de expressões, declarações, tipos e identificadores.
  **Atenção:** a versão publicada é a 1.9 e se declara experimental; para recursos mais novos usar a documentação oficial (item abaixo).
  
- JetBrains. [Documentação oficial do Kotlin](https://kotlinlang.org/docs/).
  Referência por assunto. **Em cada tópico, citar a página específica** (tipos, funções, null safety, exceções etc.).


## 3. Origens e objetivos de projeto (tópico 1)

- Kay, Alan C. [The Early History of Smalltalk](https://doi.org/10.1145/155360.155364). HOPL-II, 1993.
  Relato do projetista: Xerox PARC, computação pessoal e experimentos educacionais.
- JetBrains. [Why JetBrains needs Kotlin](https://blog.jetbrains.com/kotlin/2011/08/why-jetbrains-needs-kotlin/), 2011.
  Requisitos de interoperabilidade com Java, migração gradual e tempo de compilação.
- JetBrains. [The Kotlin Language: 1.0 Beta is Here!](https://blog.jetbrains.com/kotlin/2015/11/the-kotlin-language-1-0-beta-is-here/), 2015.
  Retrospectiva da concepção de Kotlin e de sua adoção em projetos Java.


## 5. Quais fontes sustentam cada tópico

| Tópico                         | Fontes principais                                                 | Página específica a citar |
|---                             |---                                                                |---                        |
| 1 Contexto histórico           | Kay (1993); posts da JetBrains (2011, 2015)                       |                           |
| 2 Paradigmas                   | Spec. Kotlin (introdução); manual GNU                             |                           |
| 3 Implementação                | Manual GNU; Kotlin `command-line`; docs Kotlin                    |                           |
| 4 Propriedades                 | Sebesta; manual GNU; docs Kotlin                                  |                           |
| 5 Identificadores e amarrações | Spec. Kotlin (declarações e identificadores); manual GNU; Sebesta |                           |
| 6 Escopo                       | Spec. Kotlin; manual GNU; Sebesta                                 |                           |
| 24 Modularização               | Manual GNU (namespaces); docs Kotlin (packages)                   |                           |
| 25 Compilação separada         | `kotlinc`; manual GNU (`fileIn:`)                                 |                           |

ir completando com os respectivo topicos 
