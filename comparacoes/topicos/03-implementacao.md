# 03 — Implementação

## Pergunta que o tópico responde
Como cada linguagem é implementada (compilação, interpretação, bytecode, JIT ou estratégias híbridas), qual a diferença entre a linguagem e suas implementações, e o que muda ao comparar GNU Smalltalk 3.2.5 e Kotlin 2.4.21 na JVM?

> Este tópico trata das estratégias de implementação e da separação entre **linguagem** e **implementação**,
> com foco nas implementações usadas no trabalho: **GNU Smalltalk 3.2.5** e **Kotlin 2.4.21 (JVM)**.

## 1. Linguagem vs. implementação e como o GNU Smalltalk implementa

**Linguagem e implementação.** A definição de uma linguagem especifica sintaxe, semântica e regras do seu
modelo (por exemplo, o modelo de objetos e envio de mensagens do Smalltalk [Kay93] ou a especificação do
Kotlin [KSpec]), enquanto uma implementação concretiza a execução desse modelo em um ambiente específico —
podendo haver múltiplas implementações ou alvos para a mesma linguagem [JB17; KSpec].

**Estratégia do GNU Smalltalk.** O GNU Smalltalk adota uma arquitetura de máquina virtual e imagem: o código
em Smalltalk é compilado para um formato intermediário/bytecode executado por uma máquina virtual, com
persistência de estado em arquivo de imagem e suporte a scripts/execução em linha de comando [GNU-Guia; Fedora13].
Na versão 3.2.5 analisada, o foco em scripts e uso em linha de comando se destaca em relação a ambientes
gráficos interativos tradicionais [Fedora13].

## 2. Como o Kotlin (na JVM) implementa

**Estratégia na JVM.** O compilador `kotlinc` (versão 2.4.21) compila o código-fonte Kotlin para bytecode da
Java Virtual Machine (`.class`/`.jar`), que é então executado na JVM — onde o runtime realiza carregamento de
classes, gerenciamento de memória e otimizações em tempo de execução, como compilação JIT (Just-In-Time)
[KSpec; KRel].

**Outras implementações da linguagem.** A mesma linguagem Kotlin possui outros alvos/implementações
(como Kotlin/JS e Kotlin/Native), o que reforça que a semântica da linguagem é distinta do mecanismo de
execução da JVM [JB17; KSpec].

## 3. Diferenças
| Aspecto                   | GNU Smalltalk (3.2.5)                               | Kotlin 2.4.21 (JVM)                                 |
|---                        |---                                                  |---                                                  |
| Papel da implementação    | Executa o modelo Smalltalk via VM e imagem [GNU-Guia; Fedora13] | Compila para bytecode JVM executado na máquina virtual [KSpec; KRel] |
| Estratégia de execução    | Compilação para representação de VM + execução na VM [GNU-Guia] | Compilação estática para bytecode + execução na JVM (JIT) [KSpec] |
| Relação com o sistema     | Modelo de objetos e imagem; uso em scripts/CLI [Kay93; Fedora13] | Artefatos JVM (`.class`/`.jar`) integrados ao ecossistema [JB11; KSpec] |
| Outras implementações     | Outras implementações Smalltalk existem (ex.: Pharo) [Kay93] | Outros alvos existem (ex.: Kotlin/JS, Kotlin/Native) [JB17; KSpec] |

## 4. Decisões de projeto que explicam as diferenças
- **Smalltalk:** manter o modelo de objetos e envio de mensagens como base de execução, viabilizado por uma VM e
  imagem/ambiente de execução próprios [Kay93; GNU-Guia].
- **Kotlin:** gerar bytecode compatível com a JVM para aproveitar a máquina virtual, ferramentas e ecossistema
  já existentes sem perder velocidade de compilação [JB11; KSpec].

## 5. Consequências e trade-offs
Itens marcados como *leitura do grupo* ou *a verificar no experimento* devem ser confirmados ou ajustados conforme
os testes executados no ambiente do trabalho.

**GNU Smalltalk (3.2.5)**
- *Decisão:* execução baseada em VM e imagem/ambiente próprio com suporte a scripts [GNU-Guia; Fedora13].
- *Vantagem:* integração direta com o modelo de objetos e possibilidade de executar scripts/rotinas em linha de
  comando sem depender de um fluxo pesado de build externo [GNU-Guia; Fedora13] (*leitura do grupo*).
- *Desvantagem:* *a verificar no experimento* (por exemplo, sobrecarga de execução em relação a código nativo ou
  compilado estaticamente, e particularidades de instalação/uso da versão 3.2.5).
- *Trade-off:* flexibilidade e integração ao modelo dinâmico da VM × desempenho bruto e portabilidade de binário nativo [Kay93; GNU-Guia; Fedora13].

**Kotlin 2.4.21 (JVM)**
- *Decisão:* compilação via `kotlinc` para bytecode da JVM, delegando execução e otimizações dinâmicas ao runtime
  da JVM [KSpec; KRel].
- *Vantagem:* reutilização da infraestrutura da JVM (ferramentas, bibliotecas, JIT) e verificação estática antes
  de gerar o bytecode [JB11; KSpec].
- *Desvantagem:* *a verificar no experimento* (por exemplo, dependência do runtime/JVM e tempo de partida/aquecimento
  do JIT).
- *Trade-off:* alcance de ecossistema e otimizações da JVM × dependência de máquina virtual e custo de runtime [JB11; KSpec].

## Experimento
- **Arquivos e comandos:** *preencher aqui os caminhos dos arquivos em `linguagem-historica/` e `linguagem-contemporanea/`, os comandos exatos usados no `testar.sh` (incluindo `gst --version`, `kotlinc -version` e `java -version`) e a saída observada.*
- **Dependência de versão/implementação:** resultados válidos para GNU Smalltalk 3.2.5 e Kotlin 2.4.21 na JVM [Fedora13; KRel].

## Pontos em que a solução histórica ainda se destaca
- A separação nítida entre o modelo conceitual da linguagem e a máquina virtual que o executa, permitindo
  rodar código de forma interativa ou em scripts dentro de um ambiente coeso [Kay93; GNU-Guia; Fedora13].

## Referências
- [Kay93] Kay, A. C. *The Early History of Smalltalk*. HOPL-II, 1993. https://worrydream.com/EarlyHistoryOfSmalltalk/
- [GNU-Guia] Free Software Foundation. *GNU Smalltalk User's Guide*. https://www.gnu.org/software/smalltalk/manual/
- [Fedora13] Fedora Project. *Update: gnu-smalltalk-3.2.5* (descrição do pacote), 2013. https://lists.fedoraproject.org/pipermail/package-announce/2013-June/109510.html
- [KSpec] Akhin, M.; Belyaev, M. et al. *Kotlin language specification: Kotlin/Core*. https://kotlinlang.org/spec/introduction.html
- [JB11] JetBrains. *Why JetBrains needs Kotlin*, 2011. https://blog.jetbrains.com/kotlin/2011/08/why-jetbrains-needs-kotlin/
- [JB17] JetBrains. *Kotlin on Android. Now official*, 2017. https://blog.jetbrains.com/kotlin/2017/05/kotlin-on-android-now-official/
- [KRel] JetBrains. Kotlin v2.4.21 (release). https://github.com/JetBrains/kotlin/releases/tag/v2.4.21