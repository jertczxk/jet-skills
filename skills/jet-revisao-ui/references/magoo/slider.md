# Slider (Magoo 1.6.0)

Permite ajustar um valor dentro de um intervalo por meio de um controle deslizante.

Fonte: https://magoo.cc/pt-br/componentes/formularios/slider.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Slider.
- Slider não deve ser usado quando a pessoa precisa inserir um valor exato sem alternativa.
- Ofereça campo numérico complementar quando precisão for importante.
- Sliders customizados exigem testes cuidadosos em leitores de tela móveis.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Slider.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Arrastar o marcador altera o valor.
- Clicar na trilha pode mover o marcador quando esse comportamento for previsto.
- O valor visível deve acompanhar a mudança.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- Setas direcionais alteram o valor em passos menores.
- Home e End movem para mínimo e máximo.
- Page Up e Page Down podem alterar em passos maiores.

#### Interação com teclado (ou gestos) + leitor de telas
- O componente deve expor nome, papel e valor.
- O valor deve ser atualizado de forma perceptível durante a interação.
- Quando houver dois marcadores, cada um deve ter nome e limites claros.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém slider

##### Navegação por teclado
- QUANDO uso a tecla Tab para mover o foco para um slider
- O foco que VEJO é fortemente indicado visualmente
- ENTÃO, quando uso setas direcionais
- VEJO que o valor é alterado em incrementos esperados
- ENTÃO, quando uso Home ou End
- VEJO que o valor vai para mínimo ou máximo

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e movo o foco para o componente
  - OUÇO o rótulo do slider.
  - OUÇO o valor atual.
  - OUÇO a função do controle como slider ou ajuste de valor.
- ENTÃO, quando aciono ou altero o componente
- OUÇO ou percebo que o estado, valor, conteúdo ou ação correspondente foi atualizado.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para focar no componente, acontece o seguinte:
  - OUÇO o rótulo do slider.
  - OUÇO o valor atual.
  - Consigo ajustar o valor com os gestos disponíveis no leitor de telas.
- ENTÃO, quando eu toco duas vezes ou uso o gesto adequado para ativar o componente
- OUÇO ou percebo que o estado, valor, conteúdo ou ação correspondente foi atualizado.
