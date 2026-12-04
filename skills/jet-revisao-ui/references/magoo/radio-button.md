# Radio Button (Magoo 1.6.0)

Permite escolher uma única alternativa em um conjunto de opções relacionadas.

Fonte: https://magoo.cc/pt-br/componentes/formularios/radio-button.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Radio Button.
- Use radio button quando apenas uma opção do grupo puder ser escolhida.
- Não coloque controles interativos dentro de rótulos de radio sem uma estratégia clara de foco e leitura.
- O mesmo atributo name é essencial para criar o grupo em HTML nativo.

#### Notas de implementação e decisões de comportamento
- Cada opção deve ter rótulo programaticamente associado.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Radio Button.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Clicar no controle ou no rótulo seleciona a opção.
- Selecionar uma opção desmarca as demais opções com o mesmo nome de grupo.
- Uma opção já selecionada não é desmarcada pelo segundo clique.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- TAB entra no grupo uma vez.
- Setas direcionais navegam e selecionam opções do grupo.
- SPACE seleciona a opção em foco quando necessário.

#### Interação com teclado (ou gestos) + leitor de telas
- O grupo deve ter nome acessível, preferencialmente com fieldset e legend.
- Ao navegar pelas opções com leitor de telas, a pessoa identifica o nome de cada opção e qual está selecionada.
- O estado selecionado deve ser exposto semanticamente.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém radio button

##### Navegação por teclado
- QUANDO uso a tecla Tab para mover o foco para um grupo de radio buttons
- O foco que VEJO é fortemente indicado visualmente na opção selecionada ou na primeira opção
- ENTÃO, quando uso a tecla Space
- VEJO que a opção em foco é selecionada
- ENTÃO, quando uso as setas direcionais
- VEJO que a seleção muda dentro do grupo

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e movo o foco para o componente
  - OUÇO o rótulo e a finalidade do grupo.
  - OUÇO que cada item é uma opção de radio.
  - OUÇO seu estado atual, como selecionado ou não selecionado.
- ENTÃO, quando aciono ou altero o componente
- OUÇO ou percebo que o estado, valor, conteúdo ou ação correspondente foi atualizado.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para focar no componente, acontece o seguinte:
  - OUÇO o rótulo e a finalidade do grupo.
  - OUÇO que cada item é uma opção de radio.
  - OUÇO seu estado atual, como selecionado ou não selecionado.
- ENTÃO, quando eu toco duas vezes ou uso o gesto adequado para ativar o componente
- OUÇO ou percebo que o estado, valor, conteúdo ou ação correspondente foi atualizado.
