# Checkbox (Magoo 1.6.0)

Permite selecionar uma ou mais opções independentes, com estados claramente identificáveis.

Fonte: https://magoo.cc/pt-br/componentes/formularios/checkbox.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Checkbox.
- Não use checkbox quando a pessoa só puder escolher uma opção dentro de um grupo; para isso, use radio button.
- O rótulo deve ser clicável/tocável e associado ao campo.
- Checkbox customizado precisa preservar foco, nome, papel e estado.

#### Notas de implementação e decisões de comportamento
- O componente deve ter rótulo programaticamente associado.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Checkbox.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Clicar no controle ou no rótulo alterna entre marcado e desmarcado.
- Em checkbox misto, a regra para alternar entre misto, marcado e desmarcado deve ser previsível.
- Estados desabilitados não devem executar ação.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- TAB move o foco para cada checkbox disponível.
- SPACE alterna o estado do checkbox em foco.
- SHIFT+TAB retorna ao item anterior do fluxo.

#### Interação com teclado (ou gestos) + leitor de telas
- Ao focar a opção com leitor de telas, a pessoa ouve seu rótulo e se está marcada, desmarcada ou em estado misto quando aplicável.
- Grupos devem utilizar fieldset e legend quando aplicável.
- O estado deve ser exposto semanticamente.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém checkbox

##### Navegação por teclado
- QUANDO uso a tecla Tab para mover o foco para um checkbox
- O foco que VEJO é fortemente indicado visualmente
- ENTÃO, quando uso a tecla Space
- VEJO que o checkbox alterna entre marcado e desmarcado

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e movo o foco para o componente
  - OUÇO o rótulo e a finalidade do campo.
  - OUÇO que o componente é um checkbox.
  - OUÇO seu estado atual, como marcado, desmarcado ou misto.
- ENTÃO, quando aciono ou altero o componente
- OUÇO ou percebo que o estado, valor, conteúdo ou ação correspondente foi atualizado.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para focar no componente, acontece o seguinte:
  - OUÇO o rótulo e a finalidade do campo.
  - OUÇO que o componente é um checkbox.
  - OUÇO seu estado atual, como marcado, desmarcado ou misto.
- ENTÃO, quando eu toco duas vezes ou uso o gesto adequado para ativar o componente
- OUÇO ou percebo que o estado, valor, conteúdo ou ação correspondente foi atualizado.
