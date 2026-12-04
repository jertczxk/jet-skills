# Botão (Magoo 1.6.0)

Aciona uma tarefa ou altera um estado. Rótulos, feedback e comportamento tornam a ação previsível.

Fonte: https://magoo.cc/pt-br/componentes/formularios/botao.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Botão.
- Botões devem ter o comportamento de botão e não de um link.
- Botões podem ter a aparência de links, mas se eles executam uma ação na mesma tela em que a pessoa está, este é um comportamento de botão e deve ser construído como botão.
- Botões desabilitados não devem receber foco por teclado. É uma boa prática (não obrigatória) projetar ações específicas para ajudar as pessoas, como a exibição de uma mensagem informando o que a pessoa precisa fazer para que o botão seja habilitado.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Botão.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Ao passar o mouse, o componente deve retornar feedback visual confirmando possibilidade de interação.
- Ao clicar com o botão do mouse, o componente deve retornar feedback visual confirmando o clique.
- Ao clicar com o botão do mouse, a ação deve ser executada.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- Ao focar com teclado, o componente deve retornar feedback visual com foco visível.
- Deve ser possível acionar botões com a tecla ENTER ou BARRA DE ESPAÇO.

#### Interação com teclado (ou gestos) + leitor de telas
- Ao focar em um botão é possível ouvir de que se trata de um botão.
- Ao focar em um botão deve ser possível identificar o objetivo do botão com clareza.
- Em telas que possuem mais de um botão, deve ser possível identificar o objetivo de cada um com clareza.
- Após acionar a tecla "enter" ou "barra de espaço" é possível identificar que a ação foi executada.
- Para botões que acionam menus ou componentes ocultos, ao focar é possível identificar o estado do componente (exemplo: aberto ou fechado).
- Para botões que acionam menus ou componentes ocultos, após acionar o botão é possível identificar o estado do componente (exemplo: aberto ou fechado).

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém botões

##### Navegação por teclado
- QUANDO uso a tecla Tab para mover o foco para um botão habilitado
- O foco que VEJO é fortemente indicado visualmente
- ENTÃO, quando uso Enter ou Barra de espaço para acionar o botão
- VEJO que a ação correspondente é executada
- E, quando o botão estiver desabilitado, VEJO que ele não recebe foco por teclado e não executa ação

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e uso a tecla Tab para mover o foco para um botão
  - OUÇO que o componente é identificado como botão.
  - OUÇO um nome acessível que descreve claramente a ação do botão.
  - OUÇO o estado do botão quando ele aciona componentes ocultos, como aberto ou fechado.
- ENTÃO, quando uso Enter ou Barra de espaço para ativar o botão
- OUÇO ou percebo que a ação foi executada.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para focar em um botão, acontece o seguinte:
  - OUÇO que o componente é identificado como botão.
  - OUÇO um nome acessível que descreve claramente a ação do botão.
  - OUÇO o estado do botão quando ele aciona componentes ocultos, como aberto ou fechado.
- ENTÃO, quando eu toco duas vezes para ativar o botão
- OUÇO ou percebo que a ação foi executada.
