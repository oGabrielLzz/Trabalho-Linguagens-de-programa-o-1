# 03 — Implementação

## Pergunta que o tópico responde
Como cada linguagem é implementada (compilação, interpretação, bytecode, JIT ou estratégias híbridas), qual a diferença entre a linguagem e suas implementações, e o que muda ao comparar GNU Smalltalk 3.2.5 e Kotlin 2.4.21 na JVM?

> Este tópico trata das estratégias de implementação e da separação entre **linguagem** e **implementação**,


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

**GNU Smalltalk (3.2.5)**
- *Decisão:* execução baseada em VM e imagem/ambiente próprio com suporte a scripts [GNU-Guia; Fedora13].
- *Vantagem:* integração direta com o modelo de objetos e possibilidade de executar scripts/rotinas em linha de
  comando sem depender de um fluxo pesado de build externo [GNU-Guia; Fedora13].
- *Desvantagem:* exige a presença da VM/ambiente do GNU Smalltalk e apresenta maior sobrecarga de execução em
  comparação a código compilado estaticamente/nativo, além de particularidades da versão 3.2.5 em ambiente de
  linha de comando [GNU-Guia; Fedora13].
- *Trade-off:* flexibilidade e integração ao modelo dinâmico da VM × desempenho bruto e portabilidade de binário nativo [Kay93; GNU-Guia; Fedora13].

**Kotlin 2.4.21 (JVM)**
- *Decisão:* compilação via `kotlinc` para bytecode da JVM, delegando execução e otimizações dinâmicas ao runtime
  da JVM [KSpec; KRel].
- *Vantagem:* reutilização da infraestrutura da JVM (ferramentas, bibliotecas, JIT) e verificação estática antes
  de gerar o bytecode [JB11; KSpec].
- *Desvantagem:* depende do runtime/JVM para execução e pode sofrer custo de partida e aquecimento (*warmup*)
  do JIT em execuções curtas [KSpec; KRel].
- *Trade-off:* alcance de ecossistema e otimizações da JVM × dependência de máquina virtual e custo de runtime [JB11; KSpec].

## Experimento
- **Objetivo / conceito testado:** evidenciar o contraste entre a execução direta de script na máquina virtual do
  GNU Smalltalk 3.2.5 (`gst`) e a compilação estática via `kotlinc` (2.4.21) para bytecode da JVM com execução
  no runtime Java (`java`), avaliando a mesma expressão de cálculo (`entrada * 2 + 1` para `entrada = 10`,
  resultando em `21`).
- **Arquivos:** `linguagem-historica/fundamentos/03-implementacao.st` e `linguagem-contemporanea/fundamentos/03-implementacao.kt`.
- **Entrada:** valor inteiro `10` (operação `"dobroMaisUm"` com `entrada = 10`).
- **Saída observada (GNU Smalltalk 3.2.5 — `03-implementacao.st`):**
  ```text
  Implementacao: GNU Smalltalk VM | Entrada: 10 | Resultado: 21