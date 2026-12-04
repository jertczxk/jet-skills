# Menu (Magoo 1.6.0)

Reúne opções de navegação ou ações em uma estrutura organizada e previsível.

Fonte: https://magoo.cc/pt-br/componentes/navegacao/menu.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Menu.
- Menu de navegação de site não deve ser tratado automaticamente como role="menu"; esse padrão é mais adequado para menus de aplicação.
- Submenus acionados apenas por hover deixam pessoas usuárias de teclado e toque de fora.
- Menu mobile deve manter ordem visual e ordem de foco coerentes.

#### Notas de implementação e decisões de comportamento
- Use nav para menus de navegação.
- Use listas quando houver agrupamento de links.
- Use aria-expanded em acionadores de submenu.
- Evite aplicar role="menu" em navegação comum de site.

## Métodos de interação
Escopo: os métodos básicos abaixo descrevem navegação comum de site. Para menus de ações ARIA e menus contextuais, consulte as diferenças de foco e teclado na ampliação editorial da aba Design de interação.
Possíveis métodos de interação em componentes do tipo Menu.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Clicar em links navega para o destino correspondente.
- Clicar em botões de submenu alterna sua exibição.
- Hover pode revelar pistas visuais, mas não deve ser o único método de abertura.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- TAB navega pelos links e botões do menu.
- ENTER aciona links e botões.
- SPACE aciona botões de abertura quando existirem.
- ESC fecha menus ou submenus temporários quando aplicável.

#### Interação com teclado (ou gestos) + leitor de telas
- Usar os comandos de regiões do leitor de telas permite localizar a navegação pelo seu nome.
- Percorrer os links com leitor de telas permite identificar cada destino e o agrupamento em que ele está.
- Acionar um botão de submenu abre ou fecha o grupo e permite perceber o novo estado.
- Na navegação comum de site, Tab percorre links e botões; em menu de ações ARIA, setas percorrem os itens e Esc fecha o menu.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém menu de navegação

##### Navegação por teclado
- QUANDO uso a tecla Tab para mover o foco para o menu
- VEJO foco visível nos links e botões do menu
- ENTÃO, quando aciono um link com Enter
- VEJO que o destino correspondente é carregado
- ENTÃO, quando aciono um botão de submenu
- VEJO que o submenu abre ou fecha

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e navego pelo componente
  - OUÇO que o menu pertence a uma região de navegação quando aplicável.
  - OUÇO nomes claros para links e botões.
  - OUÇO o estado aberto ou fechado em acionadores de submenu.
- ENTÃO, quando interajo com o componente quando aplicável
- OUÇO ou percebo que a informação, estado, conteúdo ou ação correspondente está disponível.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para navegar pelo componente, acontece o seguinte:
  - OUÇO que o menu pertence a uma região de navegação quando aplicável.
  - OUÇO nomes claros para links e botões.
  - Consigo abrir, navegar e fechar o menu sem acessar conteúdo escondido indevidamente.
- ENTÃO, quando interajo com o componente quando aplicável
- OUÇO ou percebo que a informação, estado, conteúdo ou ação correspondente está disponível.

#### Cenários complementares — ampliação editorial

##### Navegação comum: abrir um grupo
- DADA uma navegação comum com grupo recolhido
- QUANDO aciono seu botão por teclado
- ENTÃO o estado expandido é comunicado e os links ficam disponíveis na sequência de Tab.

##### Menu de ações: abrir, percorrer e cancelar
- DADO um botão de menu de ações ARIA
- QUANDO abro com Enter ou Espaço, percorro os itens com setas e pressiono Esc
- ENTÃO o menu fecha sem executar uma ação e o foco retorna ao botão.

##### Menu contextual sem clique secundário
- DADO um item com ações contextuais
- QUANDO uso o botão de ações por teclado ou toque
- ENTÃO acesso as mesmas ações e consigo identificar o item ao qual se aplicam.
