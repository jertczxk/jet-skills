# Tooltip e Popover (Magoo 1.6.0)

Apresentam informações adicionais associadas a um elemento da interface.

Fonte: https://magoo.cc/pt-br/componentes/elementos-ocultos/tooltip-popover.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Tooltip ou Popover.
- Ainda não existe um consenso open_in_newlink externo - abre em uma nova janela(abre em uma nova aba) de métodos de interação para este componente funcionar adequadamente. As construções em diferentes locais não trazem consistência nem de funcionamento e nem de nomenclatura (há variações de nomes em diferentes bibliotecas). Neste caso, as interações indicadas neste material se baseiam em modelos mentais relacionados a componentes similares.
- A utilização de tooltip ou componentes similares é comumente interpretado como um indício de "design ruim", justamente devido a sua complexidade de interpretação das interações. Caso seja realmente necessário dar algum tipo de dica, considere a utilização de "modal" ou componentes expansores como "accordion".
- Em telas menores (responsividade), a atenção ao seu uso deve ser redobrada. Evite sempre que possível.
- Interações com eventos do mouse do tipo "mouseover" ou "mouseout" não são recomendados, principalmente para conteúdos que exibam mais de uma linha de informação.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Tooltip ou Popover.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Ao passar o mouse, o componente deve retornar feedback visual confirmando possibilidade de interação.
- Ao clicar com o botão do mouse, o componente deve retornar feedback visual confirmando o clique.
- Ao clicar com o botão do mouse, o conteúdo deve ser aberto.
- Ao clicar com o botão do mouse fora do componente, o conteúdo que estiver aberto e for referente a ele, deve ser fechado.
- Caso haja controle de fechamento no componente (exemplo: botão fechar), ele deve ser fechado após clique com o mouse.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- Ao focar com teclado, o componente deve retornar feedback visual com foco visível.
- Deve ser possível acionar o componente que abre o conteúdo adicional com a tecla ENTER ou BARRA DE ESPAÇO.
- Após a abertura do conteúdo adicional, existindo controle de fechamento do conteúdo aberto, ao se pressionar a tecla TAB, deve ser possível ir direto para este controle.
- O fechamento do conteúdo adicional deve ocorre quando o controle de fechamento for pressionado (quando este existir) ou quando as teclas ENTER ou BARRA DE ESPAÇO forem pressionadas enquanto o foco estiver no componente responsável pela abertura do conteúdo adicional.
- Pressionar a tecla ESC também ocasiona o fechamento do conteúdo adicional, caso ele esteja aberto.

#### Interação com teclado (ou gestos) + leitor de telas
- Ao focar no componente que abre o conteúdo adicional é possível identificar de que se trata de um botão.
- Ao focar no componente que abre o conteúdo adicional é possível ouvir qual é o conteúdo que será aberto.
- Após a abertura do conteúdo adicional é possível ouvir o conteúdo que foi aberto.
- Caso exista um controle de fechamento (no caso do conteúdo adicional estar aberto) deve ser possível ao pressionar a tecla "tab", ouvir que o controle é um botão e que ele é responsável pelo fechamento do conteúdo adicional.
- Com o conteúdo adicional aberto, caso a tecla "esc" seja pressionada, deve ser possível identificar que o conteúdo adicional não está mais aberto.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém Tooltip ou Popover

##### Navegação por teclado
- QUANDO uso a tecla Tab para mover o foco para o componente que abre conteúdo adicional
- O foco que VEJO é fortemente indicado visualmente
- ENTÃO, quando uso Enter ou Barra de espaço para acionar o componente
- VEJO que o conteúdo adicional é exibido
- ENTÃO, quando uso a tecla Esc ou aciono o controle de fechamento
- VEJO que o conteúdo adicional é fechado

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e uso a tecla Tab para mover o foco para o componente que abre conteúdo adicional
  - OUÇO o nome do componente.
  - OUÇO que o componente é identificado como botão quando sua função é abrir ou fechar conteúdo.
  - OUÇO qual conteúdo adicional será aberto ou qual é a finalidade do componente.
- ENTÃO, quando ativo o componente
- OUÇO o conteúdo adicional ou consigo chegar até ele pela ordem de navegação.
- E, quando fecho o conteúdo adicional, OUÇO ou percebo que ele não está mais aberto.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para focar no componente que abre conteúdo adicional, acontece o seguinte:
  - OUÇO o nome do componente.
  - OUÇO que o componente é identificado como botão quando sua função é abrir ou fechar conteúdo.
  - OUÇO qual conteúdo adicional será aberto ou qual é a finalidade do componente.
- ENTÃO, quando eu toco duas vezes para ativar o componente
- OUÇO o conteúdo adicional ou consigo chegar até ele pela ordem de navegação.
