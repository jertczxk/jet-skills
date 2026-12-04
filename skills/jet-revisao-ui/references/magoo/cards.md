# Cards (Magoo 1.6.0)

Agrupam conteúdo sobre um assunto, com hierarquia clara e distinção entre informação, navegação e ações.

Fonte: https://magoo.cc/pt-br/componentes/estrutura/cards.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção

#### Pontos de atenção
Card é uma composição visual, sem um papel ARIA universal chamado card. Escolha elementos pela função do conteúdo e dos controles.
Não substitua dados tabulares por cards se isso impedir comparar relações importantes entre linhas e colunas.
O USWDS apresenta cards acionáveis; a variante apenas informativa deste guia é uma ampliação editorial. A aparência não deve prometer interação inexistente.

#### Notas de implementação e decisões de comportamento
Enter aciona links; Enter e Espaço acionam botões. Um contêiner com evento de clique não substitui um controle semântico.
Use títulos e agrupamento compatíveis com o conteúdo. Imagens informativas precisam de alternativa útil; imagens decorativas não devem repetir o título desnecessariamente.
Verifique nomes dos links e botões e a ordem de exploração no celular. Quando uma ação alterna um estado, esse estado precisa estar disponível além da aparência.

## Métodos de interação

#### Métodos de Interação

##### Mouse e toque
Links e botões apresentam áreas acionáveis identificáveis. Acionar uma ação secundária não deve também abrir o destino principal do card.

##### Teclado
Cards estáticos não recebem foco apenas por terem borda ou destaque. Tab percorre links e botões na ordem do conteúdo.
Enter abre o link focado; Enter ou Espaço executa a ação do botão focado. Acionar um botão secundário não abre também o destino principal do card.

##### Leitores de tela
Os comandos de leitura e de navegação por títulos ou links do leitor de telas permitem percorrer a coleção e identificar o assunto e o destino de cada card.
Com leitor de telas no celular, deslizar o dedo percorre conteúdo e controles no modo padrão; tocar duas vezes ativa o link ou botão focado. Ao alternar Favoritar, a pessoa percebe o novo estado.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém Cards
Cenários educacionais para orientar a revisão do comportamento. Devem ser adaptados ao contexto e executados na implementação; a presença deste texto não significa que os testes foram realizados.

##### Navegação por teclado
- QUANDO percorro uma coleção de cards com Tab e Shift + Tab
- VEJO foco nos links e botões, sem paradas criadas apenas para cards estáticos
- ENTÃO, quando aciono uma ação secundária, VEJO seu resultado sem abrir também o destino principal

##### Leitor de telas para desktop
- QUANDO navego pela coleção com leitor de telas no computador
- OUÇO os títulos e nomes de links que distinguem os destinos e identifico ações independentes
- ENTÃO, quando aciono um link ou botão, OUÇO ou percebo o destino ou estado correspondente sem depender da imagem do card

##### Leitor de telas para dispositivos móveis
- QUANDO exploro os cards com leitor de telas no celular
- OUÇO o conteúdo em ordem compreensível e identifico cada controle por seu nome
- ENTÃO, quando aciono um controle com o gesto da plataforma, OUÇO ou percebo somente a ação correspondente e continuo a navegação

#### Cenários complementares — ampliação editorial

##### Card informativo
- DADO um card sem ações
- QUANDO percorro a página por teclado e leitor de telas
- ENTÃO leio o conteúdo em ordem e não encontro uma parada de foco criada apenas para o contêiner.

##### Destino principal e ação secundária
- DADO um card com link e botão Favoritar
- QUANDO aciono Favoritar
- ENTÃO o estado é atualizado sem abrir o link principal e posso perceber a mudança com leitor de telas.

##### Título longo e tela pequena
- DADO um título longo
- QUANDO a coleção é apresentada em tela pequena ou com ampliação
- ENTÃO o título, o contexto e os controles permanecem disponíveis sem sobreposição.

##### Identificar destinos
- DADA uma coleção de cards
- QUANDO navego pela lista de links do leitor de telas
- ENTÃO os nomes permitem distinguir os destinos sem depender de imagens ou da posição visual.
