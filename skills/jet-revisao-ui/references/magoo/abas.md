# Abas (Magoo 1.6.0)

Organizam conteúdos relacionados em painéis alternativos, exibidos a partir de uma navegação compartilhada.

Fonte: https://magoo.cc/pt-br/componentes/elementos-ocultos/abas.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Abas.
- Responsividade: Este componente pode ser substituído por outro mais adequado em telas menores.
- componentes do tipo Abas devem ser utilizados apenas quando outros recursos não puderem ser utilizados.
- A interação com setas direcionais nem sempre é compreendida por todas as pessoas apesar de ser um padrão de design.
- As pessoas que desenvolvem telas também tem dificuldade em compreender padrões de interações de teclado, podendo ocasionar construções incorretas se a documentação não for seguida.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Abas.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Ao passar o mouse, cada componente deve retornar feedback visual confirmando possibilidade de interação.
- Ao clicar com o botão do mouse, o componente deve retornar feedback visual confirmando o clique e o conteúdo do agrupamento selecionado deve ser exibido.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- Ao focar com teclado, cada componente deve retornar feedback visual com foco visível.
- Quando o foco está fora do conjunto de abas em um componente anterior ao conjunto e a tecla TAB é pressionada, o componente do conjunto previamente ativo deve receber o foco.
- Quando o foco já estiver no conjunto de abas com um determinado agrupamento ativado, ao pressionar TAB, o foco é movido para o primeiro componente acionável dentro deste conjunto aberto. Caso não existe nenhum componente acionável no conjunto, o foco vai para o próximo componente acionável na tela.
- A navegação entre os demais componentes do conjunto de abas deve ocorrer através das setas direcionais eastseta para direita e westseta para esquerda.
- A configuração padrão para o carregamento de conteúdo de cada agrupamento é que ele ocorra de forma automática após a utilização das setas direcionais. É possível configurar de forma que o carregamento de conteúdo ocorra apenas após o acionamento da tecla "enter" ou "barra de espaço", no entanto isso não é recomendado.
- Quando o último componente em um conjunto de abas estiver selecionado, a utilização da tecla eastseta para direita deve mover o foco para o primeiro item do conjunto de abas.
- Quando o primeiro componente em um conjunto de abas estiver selecionado, a utilização da tecla westseta para esquerda deve mover o foco para o último item do conjunto de abas.

#### Interação com teclado (ou gestos) + leitor de telas
- Ao focar em um componente de um conjunto de abas é possível ouvir qual é este componente, a sua posição (exemplo: 1 de 4) e se está ativado ou não.
- Ao focar em outros componentes de um conjunto de abas é possível ouvir qual é o componente, a sua posição e se está ativado ou não.
- Ao focar em algum componente de um conjunto de abas é possível ouvir de que se trata de uma "aba" e ela faz parte de um conjunto de abas.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém um conjunto de abas

##### Navegação por teclado
- QUANDO uso a tecla Tab para mover o foco para o conjunto de abas
- O foco que VEJO é fortemente indicado visualmente na aba ativa
- ENTÃO, quando uso as setas direcionais eastseta para direita e westseta para esquerda
- VEJO que o foco se move entre as abas do agrupamento
- ENTÃO, quando a ativação for manual e uso Enter ou Barra de espaço
- VEJO que o painel da aba focada é exibido
- ENTÃO, quando uso a tecla Tab novamente
- VEJO que o foco vai para o painel de conteúdo ativo ou para o primeiro componente acionável dentro dele

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e uso a tecla Tab para mover o foco para uma aba
  - OUÇO o nome da aba.
  - OUÇO que o componente é identificado como aba.
  - OUÇO sua posição no conjunto, quando disponível.
  - OUÇO se a aba está selecionada ou não.
- ENTÃO, quando navego entre as abas e ativo uma delas
- OUÇO ou percebo que o painel correspondente à aba selecionada está disponível.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para focar em uma aba, acontece o seguinte:
  - OUÇO o nome da aba.
  - OUÇO que o componente é identificado como aba.
  - OUÇO se a aba está selecionada ou não.
- ENTÃO, quando eu toco duas vezes para ativar uma aba
- OUÇO ou percebo que o painel correspondente à aba selecionada está disponível.
