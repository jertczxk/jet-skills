# Breadcrumb (Magoo 1.6.0)

Mostra a localização da página na hierarquia e oferece caminhos de volta aos níveis anteriores.

Fonte: https://magoo.cc/pt-br/componentes/navegacao/breadcrumb.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Breadcrumb.
- É importante que os separadores de componentes sejam construídos de forma apenas visual e não recebam foco ao se navegar por teclado ou sejam lidos por leitores de tela.
- Breadcrumbs são componentes de navegação em formato de lista ordenada. Devem ser construídos com a semântica adequada.
- O último item de um breadcrumb não deve ser acionável, pois é a tela atual. No entanto, é possível configurar o foco por teclado informando apenas que é a tela atual.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Breadcrumb.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Ao passar o mouse, o componente deve retornar feedback visual confirmando possibilidade de interação.
- Ao clicar com o botão do mouse, o componente deve retornar feedback visual confirmando o clique.
- Ao clicar com o botão do mouse, o conteúdo deve ser carregado.
- Ao clicar com o botão do mouse, o último componente do agrupamento não direciona para nenhum local e ele representa a tela atual?

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- Ao focar com teclado, o componente deve retornar feedback visual com foco visível.
- Deve ser possível navegar para o próximo item ou para o anterior utilizando as teclas TAB ou SHIFT+TAB respectivamente.
- Deve ser possível acionar componentes acionáveis com a tecla ENTER.
- O último componente do agrupamento pode receber foco, mas não deve ser acionável.
- Os separadores de componentes não recebem foco por teclado.

#### Interação com teclado (ou gestos) + leitor de telas
- Ao focar no agrupamento de componentes em um breadcrumb é possível identificar de que se trata de uma lista ordenada.
- Ao focar em um componente acionável em um breadcrumb é possível ouvir de que se trata de um link.
- Ao focar em um componente acionável em um breadcrumb deve ser possível identificar o objetivo do link com clareza.
- Caso seja configurado o foco no último componente do agrupamento em um breadcrumb deve ser possível ouvir de que se trata da tela atual.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém breadcrumb

##### Navegação por teclado
- QUANDO uso a tecla Tab para acionar um link
- O foco que VEJO é fortemente indicado visualmente
- ENTÃO, quando uso a tecla Enter para acionar o link
- VEJO que meu navegador está indo para algum lugar

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e uso a tecla Tab para mover o foco para um link
  - VEJO que os nomes dos links correspondem aos títulos das páginas de destino
  - OUÇO links identificados como pontos de referência em um sistema de navegação por trilha de navegação.
  - OUÇO que o link da página atual é indicado quando o foco está na página.
  - Posso OUVIR os atalhos de leitor de tela como um ponto de referência de navegação (landmarks).
- ENTÃO, quando uso a tecla Enter para ativar o link
- OUÇO dizer que meu navegador está indo para algum lugar.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para focar em um link, acontece o seguinte:
  - OUÇO que os nomes dos links correspondem aos títulos das páginas de destino
  - OUÇO links identificados como pontos de referência em um sistema de navegação por trilha de navegação.
  - OUÇO que o link da página atual é indicado quando o foco está na página.
  - Posso OUVIR os atalhos de leitor de tela como um ponto de referência de navegação (landmarks).
- ENTÃO, quando eu toco duas vezes para ativar o link
- OUÇO dizer que meu navegador está indo para algum lugar.
