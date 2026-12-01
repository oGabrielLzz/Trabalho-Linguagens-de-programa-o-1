# Smalltalk e Kotlin — plano de trabalho

## Três próximas ações

- [x] Confirmar a aprovação de Smalltalk e Kotlin. O grupo confirmou a aprovação pelo professor.
- [ ] Consultar o PVANet/Moodle e a agenda da turma. Anotem aqui a data e a hora limite para o PDF e a data da apresentação. Ambas estão pendentes de confirmação.
- [x] Configurar GNU Smalltalk e Kotlin/JVM e executar o primeiro experimento em Docker. Ver comandos e versões no README.

## Ponto de partida

- [x] Identificar os cinco integrantes, registrar o par e justificar a escolha no [README](README.md).
- [x] Organizar pastas temáticas nas duas linguagens e reservar [espaço para os experimentos](comparacoes/experimentos/README.txt).
- O primeiro exemplo implementado e testado é a conta bancária. As demais pastas temáticas ainda contêm descrições. O PDF em `docs/apresentação.pdf` tem zero bytes. Visibilidade pública e submissão aguardam verificação.

Os conteúdos, mínimos e condições de entrega abaixo vêm do enunciado. A divisão entre pessoas, os experimentos e os destinos de registro são sugestões de organização.

## 1. Ambiente e pesquisa

- [ ] Documentar em **Ambiente** e **Execução** do README o sistema, versões das linguagens e ferramentas, dependências, preparação, compilação quando aplicável, execução e saída do exemplo mínimo. Para Smalltalk, incluir como carregar o código a partir de uma imagem limpa, caso o dialeto use imagens.
- [ ] Distribuir os blocos segundo a tabela de apresentação abaixo. Cada responsável pesquisa as duas linguagens e combina a revisão com o colega seguinte da tabela. O último revisa o primeiro.
- [ ] Montar a bibliografia em `docs/referencias.md`. Vincular cada afirmação técnica à especificação, manual, livro ou artigo que a sustenta, indicando versão ou seção. Identificar código adaptado e sua origem. Distinguir o modelo histórico de Smalltalk das escolhas do dialeto atual e a semântica de Kotlin das escolhas do alvo.
- [ ] Preencher a matriz abaixo. Cada linha fica pronta quando a análise explica os dois mecanismos, a diferença, a decisão de projeto, a vantagem, o custo e uma situação em que a escolha importa. Vincular fonte e exemplo testado sempre que aplicável.

## 2. Experimentos em pares

Guardar os programas nas pastas temáticas de `linguagem-historica/` e `linguagem-contemporanea/`. Em `comparacoes/experimentos/`, registrar para cada experimento a entrada comum, links para os dois programas, versões, comandos, saída ou diagnóstico literal e interpretação. Usar as mesmas entradas nas duas versões. Um caso que falha deliberadamente deve ter instruções próprias. Todos os resultados estão em aberto.

| Feito | Experimento e tópicos | Pergunta e procedimento | Evidência de conclusão |
|---|---|---|---|
| - [ ] | A · Enviar uma operação (2–5, 26, 28–29) | O que acontece quando dois receptores aceitam a mesma operação e um terceiro não a aceita? Testar também uma variação de assinatura e investigar se a falha pode ser tratada no programa. | Código de cada variante, etapa alcançada, saída ou diagnóstico e explicação de como a operação foi selecionada. |
| - [ ] | B · Processar um cadastro (7–10) | Como representar um registro com nome e quantidade e indexá-lo por chave? Usar inteiros próximos de um limite documentado e uma string com caractere fora do alfabeto ASCII. | Entradas, consultas, operações sobre texto, valores observados e fonte para representação interna. |
| - [ ] | C · Compartilhar uma lista (6, 11–13, 18–19) | O que muda para o chamador quando duas variáveis designam a mesma lista e um subprograma altera seu conteúdo? Tentar religar o parâmetro e observar o escopo de um nome local. | Estado antes/depois, resultado da tentativa de reatribuição e diagrama de referências. Fundamentar pilha, heap e coleta na documentação. |
| - [ ] | D · Totalizar valores com desconto (14–17, 19–21) | Como calcular o mesmo total usando seleção, repetição e retorno? Passar a regra de desconto como argumento, capturar uma taxa local e testar quando um argumento com efeito observável é avaliado. | Totais para entrada vazia e preenchida, ordem dos efeitos e trechos que mostram quais construções produzem valores. |
| - [ ] | E · Proteger um saldo (17–18, 21–25, 29) | Como manter saldo não negativo quando implementação e cliente ficam em unidades distintas? Tentar saque válido, inválido e acesso direto à representação. | Estado final, retorno ou erro, limites de acesso e passos para carregar ou compilar o cliente e sua dependência. |
| - [ ] | F · Reutilizar uma coleção (4, 26–28) | Como reutilizar uma operação com elementos de dois tipos e o que ocorre ao inserir um elemento incompatível com o uso pretendido? | Duas utilizações válidas, variante incompatível e registro das garantias e limitações de cada solução. |

## 3. Matriz dos 29 tópicos obrigatórios

Registrar cada linha na seção indicada. **História** e **Síntese** são seções do README. **A–F** remetem ao registro do experimento correspondente em `comparacoes/experimentos/`. A análise do README deve apontar para esses registros.

| Nº | Tópico | Pergunta comparativa | Evidência prevista | Registro |
|---:|---|---|---|---|
| 1 | Contexto histórico | Quem projetou cada linguagem, quando, para qual problema e domínio? | Linha do tempo com fontes de época | História |
| 2 | Paradigmas | Que estilos cada uma permite e qual predomina na solução? | Mesmo problema com objetos e comportamento passado como argumento | A, D |
| 3 | Implementação | Que etapas levam o código à execução em cada ambiente? | Fluxos documentados de compilação, interpretação, bytecode ou JIT, conforme aplicável | A |
| 4 | Propriedades desejáveis | Como as escolhas afetam legibilidade, redigibilidade e confiabilidade? | Três comparações justificadas com trechos equivalentes e diagnósticos | Síntese, A, F |
| 5 | Identificadores e amarrações | Como se nomeia, declara e define um elemento? O que se infere e quando nome, tipo e operação são associados? | Declarações anotadas e resolução de uma chamada | A |
| 6 | Escopo | Onde um nome local pode ser usado ou capturado? | Tentativas dentro e fora do bloco | C, D |
| 7 | Tipos primitivos | Como cada modelo representa inteiros e booleanos? Em que sentido são básicos, objetos ou primitivos? | Dois pares equivalentes, operações e documentação | B |
| 8 | Representação dos tipos | Para um tipo inteiro de cada linguagem, quem define representação e conjunto de valores? | Limites documentados, casos de fronteira e identificação da implementação | B |
| 9 | Tipos compostos | Como expressar produto e mapeamento? | Registro com dois campos e índice por chave nas duas linguagens | B |
| 10 | Strings | Como representação, codificação e mutabilidade afetam as operações? | Comprimento, acesso e tentativa de alteração de um mesmo texto | B |
| 11 | Ponteiros e referências | Que acesso ao objeto ou ao endereço é permitido, e com quais riscos? | Alias, mutação observada e limites documentados | C |
| 12 | Variáveis e constantes | Como declarar, restringir reatribuição e determinar tempo de vida? | Contraste entre vínculo e conteúdo mutável, com regras documentadas | C |
| 13 | Gerenciamento de memória | Quem aloca e recupera memória? Como pilha e heap entram no ambiente escolhido? | Diagrama fundamentado e exemplo de objeto alcançável | C |
| 14 | Expressões | Como se avaliam expressões aritméticas, relacionais e lógicas? | Três pares de expressões com operandos, precedência e resultados | D |
| 15 | Comandos | Como se expressam seleção, repetição e retorno? | Três pares de estruturas para o mesmo cálculo | D |
| 16 | Expressões × comandos | Atribuição, condicional e bloco podem fornecer valor ao contexto? | Tentativas de usar cada construção onde se espera valor | D |
| 17 | Subprogramas | Como definir, invocar e devolver um resultado? | Assinatura ou seletor, corpo, chamada e retorno | D, E |
| 18 | Parâmetros | Como formais e reais correspondem? Qual o papel de posição, nomes e valores padrão? | Chamadas equivalentes e regras para recursos ausentes | E |
| 19 | Passagem de parâmetros | Em que direção e momento ocorre a passagem? O que é copiado ou compartilhado? | Mutação, tentativa de reatribuição e ordem de avaliação | C, D |
| 20 | Funções como valores | Como guardar, passar e invocar comportamento anônimo que captura uma variável? | Regra de desconto capturando a taxa local | D |
| 21 | Abstração | Como separar uma operação do seu algoritmo e um dado da sua representação? | Regra de desconto e interface da conta | D, E |
| 22 | TADs | Como representar uma conta e preservar a invariante de saldo? | Contrato, operação válida e violação tentada | E |
| 23 | Encapsulamento | O que o cliente pode acessar ou alterar diretamente? | Tentativa de acesso e regra de visibilidade | E |
| 24 | Modularização | Como agrupar conta e cliente e referenciar a dependência? | Organização em pacotes, módulos ou equivalentes | E |
| 25 | Compilação separada | Como produzir ou carregar unidades distintas e executar o cliente? | Procedimento repetível e limites da implementação | E |
| 26 | Polimorfismo | Quais formas permitem usar a mesma operação com tipos diferentes? | Dois receptores e explicação das formas presentes | A, F |
| 27 | Programação genérica | Como reutilizar código para vários tipos e que restrições se podem expressar? | Coleção usada com dois tipos e justificativa para recursos ausentes | F |
| 28 | Sobrecarga | Como nomes, seletores, assinaturas e operadores distinguem operações? | Variação de chamada e de operador, com regras de resolução | A |
| 29 | Tratamento de exceções | Como sinalizar e tratar uma falha durante a execução? | Saque inválido, mecanismo de recuperação e estado posterior | E |

## 4. Síntese e revisão

- [ ] Selecionar pelo menos três diferenças históricas sustentadas pelos resultados. Investigar como candidatas a detecção de operações incompatíveis, a reutilização de coleções e a organização de unidades executáveis. Para cada diferença, relacionar a necessidade histórica, os dois mecanismos e o custo assumido pelo programador, compilador ou runtime.
- [ ] Responder quais decisões de Smalltalk ainda interessam hoje. Sustentar pelo menos uma situação concreta em que a solução histórica oferece uma vantagem.
- [ ] Explicar quais problemas ou limitações Kotlin trata de outra maneira. Citar resultados do grupo e discutir o custo da solução para o caso observado.
- [ ] Escolher um domínio para uma nova linguagem e justificar quais características de cada linguagem o grupo preservaria nele.
- [ ] Consolidar no README identificação, motivação, contexto histórico, ambiente, execução, análise dos 29 tópicos, síntese comparativa, conclusão e referências. Explicitar objetivo, metodologia e links para os experimentos.
- [ ] Preencher **Uso de Inteligência Artificial** no README com ferramentas e finalidades reais, incluindo o apoio ao planejamento. Verificar as informações técnicas sugeridas pela IA em fontes confiáveis.
- [ ] Reproduzir todos os exemplos em uma cópia limpa usando apenas o README. Designar um colega diferente do autor, comparar sua saída com o registro e corrigir qualquer passo faltante.

## 5. Apresentação e entrega

Divisão inicial sugerida. Os blocos somam 18 minutos, com dois minutos de margem até o limite de 20. Reservar até cinco minutos adicionais para perguntas.

| Integrante | Bloco comparativo | Tempo |
|---|---|---:|
| Gabriel Lázaro | Contexto, questão de pesquisa, paradigmas e ambientes | 3 min |
| Francyelle | Tipagem, diagnóstico e reutilização de coleções (A, F) | 4 min |
| Rayanne | Representação, referências e memória (B, C) | 4 min |
| Gabriel Luiz | Controle, avaliação e funções como valores (D) | 3 min |
| Matheus | Abstração, módulos (E) e conclusão histórica do grupo | 4 min |

- [ ] Selecionar para os slides as comparações com evidências mais esclarecedoras. Mostrar código legível, saídas reais, consequências e o link público do GitHub.
- [ ] Ensaiar com os cinco integrantes e cronometrar a apresentação. Na rodada de perguntas, cada pessoa explica um experimento de outro integrante e justifica uma conclusão usando sua evidência.
- [ ] Exportar os slides para o PDF previsto em `docs/`. Abrir o arquivo exportado, percorrer todas as páginas e testar o link do repositório em sessão sem login.

### Conferência final — rubrica e seção 16

| Critério de avaliação | Pontos | O que conferir |
|---|---:|---|
| Correção e profundidade técnica | 8 | Afirmações verificadas e distinção entre linguagem e implementação |
| Qualidade da comparação entre as linguagens | 7 | Análise lado a lado nos 29 tópicos |
| Relação com os conceitos estudados na disciplina | 5 | Conceitos nomeados e aplicados aos exemplos |
| Qualidade e relevância dos exemplos e experimentos | 4 | Problemas equivalentes e resultados observados |
| Análise das decisões de projeto e trade-offs | 4 | Pelo menos três diferenças históricas com ganhos e custos |
| Organização e qualidade do repositório/README | 3 | Documento principal completo e links funcionais |
| Qualidade da apresentação | 3 | Slides legíveis, seleção de resultados e tempo respeitado |
| Domínio do conteúdo durante apresentação e perguntas | 3 | Todos explicam código e resultados de outro bloco |
| Qualidade e utilização das referências | 2 | Fontes ligadas às afirmações e atribuição de código |
| Reprodutibilidade dos experimentos | 1 | Execução confirmada em cópia limpa |
| **Total** | **40** | |

- [ ] Conferir aprovação, acesso público ao único repositório, README, matriz completa e comparações explícitas.
- [ ] Verificar exemplos testados, versões, instruções reproduzidas, referências, declaração de IA e respostas às três perguntas da conclusão.
- [ ] Enviar o PDF conferido na atividade do PVANet/Moodle até o prazo anterior à apresentação e verificar a confirmação de envio.
- [ ] Realizar a apresentação com os cinco integrantes e manter o repositório público pelo menos até o encerramento da disciplina.
