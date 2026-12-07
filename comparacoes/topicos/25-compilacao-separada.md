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
| Aspecto                      | Smalltalk                                                                                    | Kotlin                                                              |
|---                           |---                                                                                           |                               ---                                                                  |
| Fluxo principal              | Atualização/carregamento incremental no ambiente/VM/imagem [Kay93; GNU-Guia]                 | Compilação de fontes/módulos para artefatos (`.class`/`.jar`) na JVM [KSpec; KRel] |
| Relação com arquivos/build   | Menor ênfase em fluxo clássico de objeto+linker; uso em scripts/pacotes [GNU-Guia; Fedora13] | Compilação separada de módulos/arquivos com verificação estática de dependências [JB11; KSpec] |
| Dependência da implementação | Forte ligação ao modelo de objetos/VM/imagem da implementação [Kay93; Fedora13]              | Depende do compilador (`kotlinc`) e do formato de artefato do alvo (JVM) [KSpec; KRel] |

## 4. Decisões de projeto que explicam as diferenças
- **Smalltalk:** manter a interação centrada em objetos, métodos e ambiente de execução contínuo, evitando
  fragmentar o modelo conceitual em fases rígidas de compilação e ligação externas [Kay93, Introdução e seção IV].
- **Kotlin:** suportar compilação separada por arquivos/módulos com checagem estática e rapidez de compilação,
  facilitando projetos grandes e integração gradual com bases Java [JB11; KSpec, introdução].

## 5. Consequências e trade-offs
Itens marcados como *leitura do grupo* ou *a verificar no experimento* devem ser confrontados com os testes do
repositório antes da entrega final.

### Comparação A: atualização incremental/ambiente vivo vs. compilação separada em artefatos

**Mecanismo**
- Smalltalk: carregamento e atualização de definições/métodos no ambiente/VM da implementação [Kay93; GNU-Guia; Fedora13].
- Kotlin: compilação estática de unidades/módulos em bytecode da JVM antes da execução [KSpec; KRel].

**Decisão de projeto**
- Smalltalk: privilegiar a continuidade do ambiente de objetos e a rapidez de interação no sistema [Kay93; GNU-Guia].
- Kotlin: privilegiar compilação modular verificada estaticamente e compatível com ferramentas/ecossistema da JVM [JB11; KSpec].

**Vantagem**
- Smalltalk: *leitura do grupo:* evita o ciclo tradicional de recompilar e religar todo um binário externo apenas
  para testar ou atualizar definições no ambiente.
- Kotlin: permite isolar mudanças em módulos/arquivos e validar contratos estáticos entre partes do sistema
  antes de executar [KSpec; JB11].

**Desvantagem**
- Smalltalk: *a verificar no experimento* (reprodutibilidade fora da imagem/ambiente ou efeitos de estado acumulado
  podem exigir atenção no fluxo de execução).
- Kotlin: *a verificar no experimento* (mudanças em interfaces/assinaturas compartilhadas exigem recompilação
  das partes dependentes).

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
- Smalltalk: *leitura do grupo:* alta flexibilidade para evoluir métodos e comportamentos de forma iterativa.
- Kotlin: reduz o risco de incompatibilidades silenciosas entre unidades compiladas em momentos distintos [KSpec].

**Desvantagem**
- Smalltalk: *a verificar no experimento* (erros de incompatibilidade só aparecem quando o método/mensagem é
  efetivamente exercitado em execução).
- Kotlin: *a verificar no experimento* (erros de tipo ou referência entre unidades impedem a compilação até serem
  corrigidos).

**Trade-off**
- Smalltalk: flexibilidade iterativa em tempo de execução × garantia estática entre unidades antes de rodar.
- Kotlin: segurança estática entre unidades compiladas × necessidade de satisfazer o compilador a cada alteração.

## Experimento
- **Cenário sugerido (para vincular ao repositório):** trabalhar com múltiplas unidades/arquivos ou definições
  separadas nas duas linguagens (por exemplo, duas unidades/arquivos em Kotlin compilados para a JVM e o
  carregamento/uso de definições separadas em GNU Smalltalk 3.2.5), registrando os comandos e a saída.
- **Arquivos e saída:** *preencher aqui os caminhos dos arquivos em `linguagem-historica/` e `linguagem-contemporanea/`,
  os comandos exatos de execução e a saída obtida.*

## Pontos em que a solução histórica ainda se destaca
- A abordagem do Smalltalk mostra que nem toda linguagem precisa tratar a compilação de múltiplos trechos
  como um processo isolado de "arquivos objeto + linker" desconectado do ambiente de execução [Kay93; GNU-Guia].

## Referências
- [Kay93] Kay, A. C. *The Early History of Smalltalk*. HOPL-II, 1993. https://worrydream.com/EarlyHistoryOfSmalltalk/
- [GNU-Guia] Free Software Foundation. *GNU Smalltalk User's Guide*. https://www.gnu.org/software/smalltalk/manual/
- [Fedora13] Fedora Project. *Update: gnu-smalltalk-3.2.5* (descrição do pacote), 2013. https://lists.fedoraproject.org/pipermail/package-announce/2013-June/109510.html
- [KSpec] Akhin, M.; Belyaev, M. et al. *Kotlin language specification: Kotlin/Core*. https://kotlinlang.org/spec/introduction.html
- [JB11] JetBrains. *Why JetBrains needs Kotlin*, 2011. https://blog.jetbrains.com/kotlin/2011/08/why-jetbrains-needs-kotlin/
- [KRel] JetBrains. Kotlin v2.4.21 (release). https://github.com/JetBrains/kotlin/releases/tag/v2.4.21