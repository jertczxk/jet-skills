# Carrossel (Magoo 1.6.0)

Apresenta uma sequência de conteúdos em um espaço compartilhado, com controles para navegar entre eles.

Fonte: https://magoo.cc/pt-br/componentes/navegacao/carrossel.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
- Se houver rotação automática, deve existir uma forma clara de pausar, parar ou controlar a animação.
- O carrossel deve pausar quando recebe foco de teclado ou quando o mouse passa sobre sua área.
- Conteúdos importantes não devem existir apenas em slides que desaparecem automaticamente.
- As animações devem respeitar preferências de redução de movimento.
- Indicadores visuais, como pontos, precisam ter nome acessível e estado ativo perceptível.
- Use carrosséis com critério, pois eles adicionam complexidade de navegação e podem ocultar conteúdo.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Carrossel.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Ao passar o mouse, cada controle acionável deve retornar feedback visual confirmando possibilidade de interação.
- Ao clicar no botão de próximo, o próximo slide deve ser apresentado.
- Ao clicar no botão de anterior, o slide anterior deve ser apresentado.
- Ao clicar em um indicador, o slide correspondente deve ser apresentado.
- Ao clicar no controle de pausa, a rotação automática deve ser interrompida.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- Ao focar com teclado, cada controle acionável deve retornar feedback visual com foco visível.
- Deve ser possível navegar para o próximo item ou para o anterior utilizando as teclas TAB ou SHIFT+TAB respectivamente.
- Botões de controle devem ser acionados com as teclas ENTER e SPACE.
- Setas direcionais podem existir como interação complementar, desde que não sejam o único método de uso e não conflitem com padrões esperados.
- Ao receber foco, o carrossel com rotação automática deve pausar a troca de slides.

#### Interação com teclado (ou gestos) + leitor de telas
- Ao chegar no carrossel é possível identificar seu nome acessível e sua finalidade.
- Ao focar em controles como anterior, próximo, pausar ou indicadores, seus nomes devem descrever a ação executada.
- O slide ativo e sua posição no conjunto devem ser perceptíveis quando necessário para orientação.
- A troca de slide não deve deslocar o foco inesperadamente.
- Em dispositivos móveis, controles devem ser alcançáveis por gestos do leitor de tela e acionáveis por duplo toque.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém carrossel

##### Navegação por teclado
- QUANDO uso a tecla Tab para mover o foco para os controles do carrossel
- O foco que VEJO é fortemente indicado visualmente
- ENTÃO, quando uso as teclas Enter ou Space para acionar um controle
- VEJO que o slide correspondente é apresentado
- E VEJO que o indicador do slide atual é atualizado
- E o foco permanece em uma posição previsível

##### Rotação automática
- QUANDO o carrossel possui rotação automática
- VEJO um controle para pausar, parar ou controlar a animação
- ENTÃO, quando o foco entra no carrossel ou o mouse passa sobre sua área
- VEJO que a rotação automática é pausada
- E, quando aciono o controle de pausa, a troca automática de slides é interrompida

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e navego até o carrossel, acontece o seguinte:
  - OUÇO o nome acessível do carrossel ou da região onde ele está.
  - OUÇO o nome de cada controle, como slide anterior, próximo slide, pausar carrossel ou selecionar slide.
  - OUÇO o estado ou posição do slide atual quando isso for necessário para orientação.
- ENTÃO, quando ativo um controle do carrossel
- OUÇO ou percebo que o slide foi atualizado sem anúncios repetitivos ou interrupções excessivas.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para navegar pelo carrossel, acontece o seguinte:
  - OUÇO o nome acessível do carrossel ou da região onde ele está.
  - OUÇO controles e indicadores em ordem lógica.
  - OUÇO nomes que deixam clara a ação de cada controle.
- ENTÃO, quando eu toco duas vezes para ativar um controle
- OUÇO ou percebo que o slide correspondente foi apresentado sem perda de contexto.
