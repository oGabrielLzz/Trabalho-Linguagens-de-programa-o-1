# 25 — Compilação separada

## Pergunta que o tópico responde
Como Smalltalk e Kotlin lidam com a possibilidade e os mecanismos de trabalhar com múltiplas unidades de código (compilação separada, carregamento/atualização de definições e geração de artefatos), e quais os trade-offs envolvidos?

> Este tópico trata das **linguagens** e da relação com suas implementações (**GNU Smalltalk 3.2.5** e
> **Kotlin 2.4.21 na JVM**), já que o modo concreto de compilar, carregar ou empacotar depende da
> implementação/ambiente.

## 1. Como o Smalltalk trata a compilação separada

**Modelo centrado na linguagem, na imagem e no ambiente de execução.** No modelo clássico do Smalltalk,
a programação ocorre dentro de um ambiente de objetos vivo, em que definições de classes e métodos são
criadas, inspecionadas e atualizadas incrementalmente no sistema, em vez de seguir o ciclo tradicional
de arquivos-fonte isolados com cabeçalhos e ligação (*linking*) estática [Kay93, seção IV; GNU-Guia].

**No GNU Smalltalk (3.2.5).** O GNU Smalltalk combina o modelo de objetos e classes do Smalltalk com
suporte ao carregamento de código/pacotes e execução via scripts/linha de comando no ambiente da VM e da
imagem, permitindo organizar e carregar definições sem exigir o modelo clássico de arquivos de cabeçalho
compilados separadamente em C/C++ [GNU-Guia; Fedora13].

## 2. Como o Kotlin trata a compilação separada

**Compilação por unidades/módulos para o alvo.** O compilador `kotlinc` (versão 2.4.21) compila arquivos
e módulos Kotlin de forma estática para artefatos da JVM (como `.class`/`.jar`), permitindo que código
compilado separadamente seja referenciado e reutilizado desde que respeite contratos de tipos, pacotes e
assinaturas [KSpec, introdução; JB11; KRel].

**Adoção gradual e ecossistema.** Como o Kotlin foi projetado para conviver com código Java existente sem
perda relevante de velocidade de compilação, o trabalho com múltiplas unidades compiladas e bibliotecas
já existentes é parte central do fluxo da linguagem na JVM [JB11; KSpec].

## 3. Diferenças
| Aspecto                      | Smalltalk                                                                                    | Kotlin                                                                              |
|---                           |---                                                                                           |---                                                                                 |
| Fluxo principal              | Atualização/carregamento incremental no ambiente/VM/imagem [Kay93; GNU-Guia]                 | Compilação de fontes/módulos para artefatos (`.class`/`.jar`) na JVM [KSpec; KRel] |
| Relação com arquivos/build   | Menor ênfase em fluxo clássico de objeto+linker; uso em scripts/pacotes [GNU-Guia; Fedora13] | Compilação separada de módulos/arquivos com verificação estática de dependências [JB11; KSpec] |
| Dependência da implementação | Forte ligação ao modelo de objetos/VM/imagem da implementação [Kay93; Fedora13]              | Depende do compilador (`kotlinc`) e do formato de artefato do alvo (JVM) [KSpec; KRel] |

## 4. Decisões de projeto que explicam as diferenças
- **Smalltalk:** manter a interação centrada em objetos, métodos e ambiente de execução contínuo, evitando
  fragmentar o modelo conceitual em fases rígidas de compilação e ligação externas [Kay93, Introdução e seção IV].
- **Kotlin:** suportar compilação separada por arquivos/módulos com checagem estática e rapidez de compilação,
  facilitando projetos grandes e integração gradual com bases Java [JB11; KSpec, introdução].

## 5. Consequências e trade-offs

### Comparação A: atualização incremental/ambiente vivo vs. compilação separada em artefatos

**Mecanismo**
- Smalltalk: carregamento e atualização de definições/métodos no ambiente/VM da implementação [Kay93; GNU-Guia; Fedora13].
- Kotlin: compilação estática de unidades/módulos em bytecode da JVM antes da execução [KSpec; KRel].

**Decisão de projeto**
- Smalltalk: privilegiar a continuidade do ambiente de objetos e a rapidez de interação no sistema [Kay93; GNU-Guia].
- Kotlin: privilegiar compilação modular verificada estaticamente e compatível com ferramentas/ecossistema da JVM [JB11; KSpec].

**Vantagem**
- Smalltalk: evita o ciclo tradicional de recompilar e religar todo um binário externo apenas para testar ou
  atualizar definições no ambiente [Kay93; GNU-Guia].
- Kotlin: permite isolar mudanças em módulos/arquivos e validar contratos estáticos entre partes do sistema
  antes de executar [KSpec; JB11].

**Desvantagem**
- Smalltalk: reprodutibilidade fora da imagem/ambiente ou efeitos de estado acumulado exigem atenção no fluxo
  de execução [Kay93; GNU-Guia; Fedora13].
- Kotlin: mudanças em interfaces ou assinaturas compartilhadas exigem recompilação das partes dependentes
  [KSpec; JB11].

**Trade-off**
- Smalltalk: agilidade e continuidade no ambiente de execução × reprodutibilidade/empacotamento externo tradicional.
- Kotlin: modularidade estática e reuso de artefatos compilados × dependência de etapas de compilação/build.

### Comparação B: evolução de definições em execução vs. contratos verificados entre unidades

**Mecanismo**
- Smalltalk: envio dinâmico de mensagens a objetos em execução no sistema [Kay93; GNU-Guia].
- Kotlin: verificação estática de tipos e assinaturas entre unidades compiladas separadamente [KSpec].

**Decisão de projeto**
- Smalltalk: manter amarração dinâmica orientada a mensagens em vez de contratos estáticos de compilação [Kay93].
- Kotlin: garantir consistência de tipos entre módulos/arquivos durante a compilação [JB11; KSpec].

**Vantagem**
- Smalltalk: alta flexibilidade para evoluir métodos e comportamentos de forma iterativa [Kay93; GNU-Guia].
- Kotlin: reduz o risco de incompatibilidades silenciosas entre unidades compiladas em momentos distintos [KSpec].

**Desvantagem**
- Smalltalk: erros de incompatibilidade só aparecem quando o método/mensagem é efetivamente exercitado em
  execução [Kay93; GNU-Guia].
- Kotlin: erros de tipo ou referência entre unidades impedem a compilação até serem corrigidos [KSpec].

**Trade-off**
- Smalltalk: flexibilidade iterativa em tempo de execução × garantia estática entre unidades antes de rodar.
- Kotlin: segurança estática entre unidades compiladas × necessidade de satisfazer o compilador a cada alteração.

## Experimento
- **Objetivo / conceito testado:** ilustrar o trabalho com múltiplas unidades/arquivos ou execução modular nas duas
  linguagens (`base = 50` e `bonus = 25`, resultando em `75`), comparando a compilação para artefato JVM
  (`.jar`) com `kotlinc` (2.4.21) e referência a unidades/módulos com a execução de script/trechos modulares
  no GNU Smalltalk 3.2.5 (`gst`).
- **Arquivos:** `linguagem-historica/modularizacao/25-compilacao-separada.st` e `linguagem-contemporanea/modularizacao/25-compilacao-separada.kt`.
- **Entrada:** valores `base = 50` e `bonus = 25` (`ModuloAuxiliar.calcularBonus(50, 25)` em Kotlin e cálculo/saída em `25-compilacao-separada.st` no GNU Smalltalk).
- **Saída observada (Kotlin 2.4.21 — `25-compilacao-separada.kt`):**
  ```text
  Compilacao separada (Kotlin/JVM) -> total: 75