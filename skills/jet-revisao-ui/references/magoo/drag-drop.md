# Drag'n'Drop (Magoo 1.6.0)

Permite mover e reorganizar elementos, considerando alternativas ao gesto de arrastar e soltar.

Fonte: https://magoo.cc/pt-br/componentes/navegacao/drag-drop.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Drag'n'Drop.
- componentes do tipo Drag'n'Drop são complexos de se manter a consistência da interação em diferentes métodos. Eles devem ser utilizados apenas quando realmente necessários.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Drag'n'Drop.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Ao passar o mouse, o componente deve retornar feedback visual confirmando possibilidade de interação.
- Ao clicar com o botão do mouse o componente deve retornar feedback visual confirmando o clique.
- Ao clicar com o botão do mouse e segurar, o componente deve retornar feedback visual confirmando estar pronto para ser arrastado.
- Ao soltar o botão do mouse o componente deve se posicionar no local de destino.
- Deve ser possível cancelar o movimento sem perder nenhum tipo de dado armazenado.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- Ao focar com teclado, ocomponente deve retornar feedback visual com foco visível.
- Deve ser possível navegar para o próximo item ou para o anterior utilizando as teclas TAB ou SHIFT+TAB respectivamente.
- Deve ser possível selecionar componentes com a tecla ENTER.
- Deve ser possível cancelar a seleção do componente com a tecla ESC.
- Após acionamento com a tecla ENTER, deve ser possível utilizar utilizar as setas direcionais northseta para cima e southseta para baixo e eastseta para direita e westseta para esquerda para reposicionar o componente.
- Após reposição do componente, pode-se navegar novamente através das teclas TAB ou SHIFT+TAB.

#### Interação com teclado (ou gestos) + leitor de telas
- Ao focar no agrupamento de componentes é possível ouvir do que se trata o agrupamento.
- Ao focar em um componente do agrupamento é possível ouvir qual é o componente é "arrastável".
- Ao focar o componente é possível ouvir instruções claras do que fazer para reposicionar o componente.
- Após reposicionar o componente é possível ouvir a localização de sua nova posição.
- Caso posição não seja permitida, deve ser possível ouvir o motivo de não ser possível.
- Caso reposicionamento do componente obrigue uma ação do sistema (exemplo: reiniciar), deve ser informado essa necessidade e deve ser possível cancelar o reposicionamento.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém Drag'n'Drop

##### Navegação por teclado
- QUANDO uso a tecla Tab para mover o foco para um item arrastável
- O foco que VEJO é fortemente indicado visualmente
- ENTÃO, quando uso a tecla Enter para selecionar o item
- VEJO que o item selecionado está pronto para ser reposicionado
- ENTÃO, quando uso as setas direcionais para mover o item
- VEJO que a posição do item é atualizada
- E, quando uso a tecla Esc, VEJO que a seleção ou movimentação é cancelada sem perda de dados

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e uso a tecla Tab para mover o foco para um item arrastável
  - OUÇO o nome do item em foco.
  - OUÇO que o item pode ser reposicionado.
  - OUÇO instruções claras de como iniciar, mover, confirmar ou cancelar a interação.
- ENTÃO, quando reposiciono o item com teclado
- OUÇO a nova posição do item ou uma mensagem informando que a posição escolhida não é permitida.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para focar em um item arrastável, acontece o seguinte:
  - OUÇO o nome do item em foco.
  - OUÇO que o item pode ser reposicionado.
  - OUÇO instruções claras de como interagir com o componente usando gestos disponíveis.
- ENTÃO, quando reposiciono o item
- OUÇO a nova posição do item ou uma mensagem informando que a posição escolhida não é permitida.
