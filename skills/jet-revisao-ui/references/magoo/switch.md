# Switch (Magoo 1.6.0)

Alterna uma configuração entre dois estados, como ativado e desativado.

Fonte: https://magoo.cc/pt-br/componentes/formularios/switch.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Switch.
- Use switch para configurações binárias que entram em vigor imediatamente.
- Se a ação precisa de confirmação, checkbox ou outro padrão pode ser mais adequado.
- Não altere o rótulo de forma que o nome acessível mude e confunda o estado anunciado.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Switch.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Clicar no switch alterna entre ligado e desligado.
- Clicar no rótulo deve alternar o estado quando estiver associado ao controle.
- A ação geralmente é aplicada imediatamente, sem botão de confirmação.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- TAB move o foco para o switch.
- SPACE alterna o estado.
- ENTER pode funcionar em implementações customizadas, mas não deve substituir o suporte à barra de espaço.

#### Interação com teclado (ou gestos) + leitor de telas
- O componente deve expor nome, papel e estado.
- O estado deve ser binário e permanecer ligado/desligado, sem estado misto.
- A mudança deve ser anunciada pelo novo estado.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém switch

##### Navegação por teclado
- QUANDO uso a tecla Tab para mover o foco para um switch
- O foco que VEJO é fortemente indicado visualmente
- ENTÃO, quando uso a tecla Space
- VEJO que o switch alterna entre ligado e desligado

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e movo o foco para o componente
  - OUÇO o rótulo e a finalidade do switch.
  - OUÇO que o componente é um switch.
  - OUÇO seu estado atual, como ligado ou desligado.
- ENTÃO, quando aciono ou altero o componente
- OUÇO ou percebo que o estado, valor, conteúdo ou ação correspondente foi atualizado.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para focar no componente, acontece o seguinte:
  - OUÇO o rótulo e a finalidade do switch.
  - OUÇO que o componente é um switch.
  - OUÇO seu estado atual, como ligado ou desligado.
- ENTÃO, quando eu toco duas vezes ou uso o gesto adequado para ativar o componente
- OUÇO ou percebo que o estado, valor, conteúdo ou ação correspondente foi atualizado.
