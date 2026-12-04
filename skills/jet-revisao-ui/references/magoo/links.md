# Links (Magoo 1.6.0)

Conectam páginas, recursos e trechos de conteúdo por meio de destinos compreensíveis.

Fonte: https://magoo.cc/pt-br/componentes/navegacao/links.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Link
- Links devem ter o comportamento de link e não de um botão.
- Links podem ter a aparência de botões, mas se eles levam a pessoa para outro local com mais conteúdo, este é um comportamento de link e ele deve ser construído como link.
- Há diferentes contextos em que um link pode ser utilizado, escolher o contexto correto aumenta consideravelmente as chances de compreensão do componente.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Link.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Ao passar o mouse, o componente deve retornar feedback visual confirmando possibilidade de interação.
- Ao clicar com o botão do mouse o componente deve retornar feedback visual confirmando o clique.
- Ao clicar com o botão do mouse o conteúdo deve ser carregado.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- Ao focar com teclado, o componente deve retornar feedback visual com foco visível.
- Deve ser possível acionar links com a tecla ENTER.

#### Interação com teclado (ou gestos) + leitor de telas
- Ao focar em um link é possível ouvir de que se trata de um link.
- Ao focar em um link deve ser possível identificar o objetivo do link com clareza.
- Em telas que possuem mais de um link, deve ser possível identificar o objetivo de cada um com clareza.
- Após acionar a tecla "enter" é possível identificar que outro conteúdo foi carregado na tela.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém links

##### Navegação por teclado
- QUANDO uso a tecla Tab para mover o foco para um link
- O foco que VEJO é fortemente indicado visualmente
- ENTÃO, quando uso a tecla Enter para acionar o link
- VEJO que o navegador carrega o destino relacionado ao link

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e uso a tecla Tab para mover o foco para um link
  - OUÇO que o componente é identificado como link.
  - OUÇO um nome acessível que descreve claramente o destino ou a finalidade do link.
  - OUÇO informação adicional quando o link abre em nova janela ou leva para um destino externo.
- ENTÃO, quando uso a tecla Enter para ativar o link
- OUÇO ou percebo que o navegador está indo para outro local ou carregando outro conteúdo.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para focar em um link, acontece o seguinte:
  - OUÇO que o componente é identificado como link.
  - OUÇO um nome acessível que descreve claramente o destino ou a finalidade do link.
  - OUÇO informação adicional quando o link abre em nova janela ou leva para um destino externo.
- ENTÃO, quando eu toco duas vezes para ativar o link
- OUÇO ou percebo que o navegador está indo para outro local ou carregando outro conteúdo.
