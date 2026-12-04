# Paginação (Magoo 1.6.0)

Divide conjuntos extensos de conteúdo em páginas e permite navegar entre elas.

Fonte: https://magoo.cc/pt-br/componentes/navegacao/paginacao.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção

#### Notas de implementação e decisões de comportamento
- A página atual deve ser identificada com aria-current="page".

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Paginação.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Ao passar o mouse, cada controle acionável deve retornar feedback visual confirmando possibilidade de interação.
- Ao clicar em um número de página, o conteúdo correspondente deve ser carregado.
- Ao clicar em "anterior" ou "próximo", o conteúdo da página imediatamente anterior ou posterior deve ser carregado.
- A página atual deve possuir indicação visual diferente dos demais itens e também atualização semântica.
- Controles indisponíveis devem possuir aparência de estado desabilitado e não devem executar ação.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- Ao focar com teclado, cada controle acionável deve retornar feedback visual com foco visível.
- Deve ser possível navegar para o próximo item ou para o anterior utilizando as teclas TAB ou SHIFT+TAB respectivamente.
- Links de paginação devem ser acionados com a tecla ENTER.
- Botões de paginação, quando utilizados em experiências dinâmicas, devem ser acionados com as teclas ENTER e SPACE.
- Ao navegar pelos links com leitor de telas, a pessoa identifica qual página é a atual.
- Itens meramente visuais, como reticências, não devem receber foco por teclado.

#### Interação com teclado (ou gestos) + leitor de telas
- Ao focar no agrupamento de componentes em uma paginação é possível identificar de que se trata de uma navegação.
- Quando houver mais de uma navegação na página, o nome acessível da paginação deve diferenciar sua finalidade, por exemplo "Paginação dos resultados de busca".
- Ao focar em um controle acionável deve ser possível ouvir seu nome acessível, papel e estado.
- A página atual deve ser anunciada como página atual.
- Quando a troca de página recarregar apenas parte da tela, a mudança de conteúdo deve ser perceptível e o foco deve seguir uma estratégia consistente.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém paginação

##### Navegação por teclado
- QUANDO uso a tecla Tab para mover o foco para os controles de paginação
- O foco que VEJO é fortemente indicado visualmente
- ENTÃO, quando uso a tecla Enter para acionar um link de página
- VEJO que o conteúdo correspondente à página selecionada é carregado
- E VEJO que a indicação visual da página atual é atualizada

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e uso a tecla Tab para mover o foco para um controle de paginação
  - OUÇO que a paginação é identificada como uma região de navegação.
  - OUÇO o nome acessível da navegação de paginação.
  - OUÇO o nome de cada controle, como página anterior, próxima página ou página específica.
  - OUÇO que a página atual é indicada quando o foco está no item correspondente.
- ENTÃO, quando uso a tecla Enter para ativar um controle de paginação
- OUÇO ou percebo que o navegador está indo para outro conteúdo ou que o conteúdo da página foi atualizado.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para focar em um controle de paginação, acontece o seguinte:
  - OUÇO que a paginação é identificada como uma região de navegação.
  - OUÇO o nome acessível da navegação de paginação.
  - OUÇO o nome de cada controle, como página anterior, próxima página ou página específica.
  - OUÇO que a página atual é indicada quando o foco está no item correspondente.
- ENTÃO, quando eu toco duas vezes para ativar um controle de paginação
- OUÇO ou percebo que o navegador está indo para outro conteúdo ou que o conteúdo da página foi atualizado.
