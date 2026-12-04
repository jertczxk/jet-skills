# Tabelas (Magoo 1.6.0)

Organizam dados em linhas e colunas, preservando as relações entre células e cabeçalhos.

Fonte: https://magoo.cc/pt-br/componentes/estrutura/tabelas.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Tabelas.
- Não use tabela para layout visual.
- Tabelas complexas exigem associação mais cuidadosa entre cabeçalhos e células.
- Versões responsivas não devem remover relações semânticas importantes.

#### Notas de implementação e decisões de comportamento
- Contêiner rolável pode receber tabindex="0" para permitir rolagem por teclado.
- Use caption para título ou descrição da tabela.
- Use th com scope para cabeçalhos simples.
- Tabelas complexas devem associar cabeçalhos e células de forma programática.

## Métodos de interação
Escopo: os métodos básicos abaixo descrevem tabelas HTML com controles independentes. Ordenação, seleção, ações em lote e detalhes expansíveis são aprofundados na ampliação editorial da aba Design de interação.
Possíveis métodos de interação em componentes do tipo Tabelas.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Tabelas estáticas não exigem interação.
- Clicar em cabeçalho ordenável altera a ordenação quando esse recurso existir.
- Links e botões dentro de células seguem seus próprios padrões.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- Tabelas estáticas não devem adicionar foco em células sem necessidade.
- Controles internos devem ser alcançáveis por TAB.
- Quando a tabela tem rolagem horizontal, focar a região rolável e usar as setas permite alcançar os dados fora da área visível, conforme o navegador.

#### Interação com teclado (ou gestos) + leitor de telas
- Ao chegar à tabela com os comandos do leitor de telas, a pessoa identifica seu título ou descrição.
- Usar os comandos de navegação por células do leitor de telas permite relacionar cada valor aos seus cabeçalhos.
- Ao percorrer uma tabela complexa com os comandos de células do leitor de telas, a pessoa identifica os cabeçalhos correspondentes ao dado atual.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém tabelas

##### Navegação por teclado
- QUANDO uso teclado para navegar por uma tabela com controles interativos
- VEJO foco visível nos controles disponíveis
- ENTÃO, quando a tabela possui rolagem horizontal
- VEJO que consigo acessar e rolar o contêiner quando necessário

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e navego pelo componente
  - OUÇO o título ou legenda da tabela.
  - OUÇO que o conteúdo é uma tabela.
  - OUÇO cabeçalhos relacionados às células de dados.
- ENTÃO, quando interajo com o componente quando aplicável
- OUÇO ou percebo que a informação, estado, conteúdo ou ação correspondente está disponível.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para navegar pelo componente, acontece o seguinte:
  - OUÇO o título ou legenda da tabela.
  - OUÇO que o conteúdo é uma tabela.
  - Consigo compreender a relação entre cabeçalhos e dados.
- ENTÃO, quando interajo com o componente quando aplicável
- OUÇO ou percebo que a informação, estado, conteúdo ou ação correspondente está disponível.

#### Cenários complementares — ampliação editorial

##### Ordenar sem perder o contexto
- DADA uma coluna ordenável
- QUANDO aciono seu controle por teclado
- ENTÃO a ordem dos registros muda conforme a direção indicada, o foco permanece no controle e a nova ordenação fica disponível ao leitor de telas.

##### Seleção e alcance da ação em lote
- DADAS linhas selecionadas
- QUANDO filtro ou mudo de página
- ENTÃO a seleção segue a regra documentada e a quantidade e o alcance dos registros afetados ficam claros antes de executar a ação em lote.

##### Recolher detalhes com foco interno
- DADOS detalhes expandidos com foco em um controle interno
- QUANDO os detalhes são recolhidos
- ENTÃO o foco retorna ao botão de expansão da linha e o estado recolhido pode ser percebido com leitor de telas.
