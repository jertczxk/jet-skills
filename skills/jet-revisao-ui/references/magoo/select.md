# Select (Combo) (Magoo 1.6.0)

Apresenta um conjunto de opções em um controle de seleção compacto.

Fonte: https://magoo.cc/pt-br/componentes/formularios/select.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Select (Combo).
- Esta página considera o uso de select nativo ou componente equivalente de seleção de formulário.
- Combobox customizado, listbox e autocomplete possuem comportamentos próprios e precisam de documentação específica.
- Não use placeholder como substituto de rótulo persistente.

#### Notas de implementação e decisões de comportamento
- O campo deve ter rótulo programaticamente associado.
- Ajuda e erro devem estar associados ao campo quando existirem.
- Select customizado deve seguir padrão próprio de combobox ou listbox, não apenas imitar visualmente o nativo.

## Métodos de interação
Escopo: os métodos básicos abaixo descrevem a seleção simples. Combobox editável e seleção múltipla têm decisões e cenários próprios na ampliação editorial da aba Design de interação.
Possíveis métodos de interação em componentes do tipo Select (Combo).
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Clicar no campo abre o seletor ou lista de opções.
- Clicar em uma opção atualiza o valor selecionado.
- Clicar fora do seletor deve fechar a lista quando aplicável.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- TAB move o foco para o campo.
- Setas direcionais navegam ou alteram opções conforme comportamento nativo do navegador.
- ENTER, SPACE ou combinações do sistema podem abrir ou confirmar seleção conforme plataforma.

#### Interação com teclado (ou gestos) + leitor de telas
- Ao focar o seletor com leitor de telas, a pessoa identifica seu nome e o valor escolhido.
- Ao navegar até o campo, a pessoa identifica as instruções e eventuais erros antes de escolher ou corrigir o valor.
- No seletor nativo, abrir, percorrer e confirmar seguem a plataforma. Em um combobox personalizado, a pessoa usa os comandos descritos na documentação específica de Autocomplete.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém select

##### Navegação por teclado
- QUANDO uso a tecla Tab para mover o foco para um select
- O foco que VEJO é fortemente indicado visualmente
- ENTÃO, quando uso teclado para abrir ou navegar pelas opções
- VEJO que as opções podem ser percorridas
- ENTÃO, quando seleciono uma opção
- VEJO que o valor do campo é atualizado

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e movo o foco para o componente
  - OUÇO o rótulo e a finalidade do campo.
  - OUÇO o valor selecionado.
  - OUÇO que existem opções selecionáveis.
- ENTÃO, quando aciono ou altero o componente
- OUÇO ou percebo que o estado, valor, conteúdo ou ação correspondente foi atualizado.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para focar no componente, acontece o seguinte:
  - OUÇO o rótulo e a finalidade do campo.
  - OUÇO o valor selecionado.
  - Consigo abrir o seletor e escolher uma opção com os gestos do sistema.
- ENTÃO, quando eu toco duas vezes ou uso o gesto adequado para ativar o componente
- OUÇO ou percebo que o estado, valor, conteúdo ou ação correspondente foi atualizado.

#### Cenários complementares — ampliação editorial

##### Combobox: cancelar uma sugestão
- DADO um combobox editável com um valor confirmado
- QUANDO percorro sugestões e pressiono Esc
- ENTÃO a lista fecha sem confirmar a sugestão apenas percorrida e posso continuar editando o campo.

##### Seleção múltipla: remover uma escolha
- DADO mais de um item selecionado
- QUANDO aciono a remoção de um deles por teclado
- ENTÃO somente essa escolha é removida, o foco permanece em um controle disponível e a atualização pode ser percebida com leitor de telas.
