# Accordion (Magoo 1.6.0)

Agrupa seções de conteúdo que podem ser expandidas e recolhidas conforme a necessidade.

Fonte: https://magoo.cc/pt-br/componentes/elementos-ocultos/accordion.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Accordion.
- Accordion deve ser usado para revelar conteúdo relacionado, não para esconder informações essenciais sem indicação clara.
- Conteúdo fechado não deve receber foco por teclado.
- Quando apenas uma seção puder permanecer aberta, essa regra precisa ser previsível e testada.

#### Notas de implementação e decisões de comportamento
- O botão deve expor o estado com aria-expanded.
- Quando usado, aria-controls deve apontar para o painel controlado.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Accordion.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Clicar no cabeçalho abre ou fecha a seção relacionada.
- O estado visual do cabeçalho deve mudar junto com o conteúdo exibido.
- O conteúdo recolhido não deve permanecer navegável por teclado.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- TAB move o foco entre cabeçalhos e demais componentes acionáveis.
- ENTER ou SPACE alterna o estado da seção em foco.
- Setas direcionais podem ser usadas como recurso adicional, quando documentadas e consistentes.

#### Interação com teclado (ou gestos) + leitor de telas
- Ao navegar até o cabeçalho com leitor de telas, a pessoa identifica se a seção está aberta ou fechada.
- Ao acionar o cabeçalho, a seção correspondente abre ou fecha e seu estado é atualizado.
- O conteúdo aberto deve ficar disponível na ordem de leitura e navegação.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém accordion

##### Navegação por teclado
- QUANDO uso a tecla Tab para mover o foco para um cabeçalho de accordion
- O foco que VEJO é fortemente indicado visualmente
- ENTÃO, quando uso Enter ou Barra de espaço
- VEJO que a seção relacionada alterna entre aberta e fechada

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e movo o foco para o componente
  - OUÇO o nome do cabeçalho.
  - OUÇO que o componente é um botão.
  - OUÇO se a seção está expandida ou recolhida.
- ENTÃO, quando aciono ou altero o componente
- OUÇO ou percebo que o estado, valor, conteúdo ou ação correspondente foi atualizado.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para focar no componente, acontece o seguinte:
  - OUÇO o nome do cabeçalho.
  - OUÇO que o componente é um botão.
  - OUÇO se a seção está expandida ou recolhida.
- ENTÃO, quando eu toco duas vezes ou uso o gesto adequado para ativar o componente
- OUÇO ou percebo que o estado, valor, conteúdo ou ação correspondente foi atualizado.
