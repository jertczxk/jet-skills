# Input "search" (Magoo 1.6.0)

Permite inserir termos para pesquisar conteúdo.

Fonte: https://magoo.cc/pt-br/componentes/formularios/input-search.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
- Usar um rótulo persistente associado ao input. Placeholder é uma dica complementar e não substitui o rótulo.
- Associar instruções e erros ao campo, por exemplo com aria-describedby, e marcar aria-invalid quando houver erro.
- Informar a obrigatoriedade e usar required quando necessário. Não comunicar erros apenas por cor.
- Manter foco visível e garantir contraste e área de interação adequados.
- Definir se a busca ocorre ao enviar ou durante a digitação. Em busca dinâmica, preservar o foco e comunicar os resultados sem anunciar cada tecla; permitir limpar e tratar resultados vazios.

## Métodos de interação
Escopo: os métodos básicos abaixo descrevem o campo de busca. Resultados, filtros e recuperação de falhas são aprofundados na ampliação editorial da aba Design de interação.
O campo usa type="search" e apresenta um rótulo que explica o que será pesquisado.

#### Interação com mouse
- Clicar no campo ou no rótulo associado coloca o foco no campo.
- Selecionar, editar, copiar e colar segue o comportamento nativo do campo.

#### Interação com teclado
- Tab move o foco para o campo; Shift + Tab retorna ao controle anterior.
- Digitação insere texto; setas, Home, End e comandos de seleção e edição seguem a plataforma.
- Enter segue a ação de envio definida para o formulário; o campo não cria uma nova linha.

#### Interação com gestos
- Tocar no campo ou no rótulo permite editar com o teclado virtual.
- A seleção e edição de texto seguem os gestos disponíveis na plataforma.

#### Interação com teclado (ou gestos) + leitor de telas
- Ao navegar até o campo, o leitor apresenta seu rótulo e tipo, além de estados e instruções associados.
- Erros são associados ao campo e explicam como corrigir a informação; o valor digitado é preservado.

#### Acionar e limpar a busca
- Enter envia a pesquisa quando esse for o modo definido; o botão "Buscar", quando presente, também permite enviá-la.
- O controle "Limpar busca", quando presente, esvazia o campo sem enviar o formulário e permite continuar a edição.
- Comunicar a quantidade de resultados ou a ausência deles sem deslocar o foco inesperadamente.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém Input "search"

##### Navegação por teclado
- QUANDO uso a tecla Tab para mover o foco para o campo
- O foco que VEJO é fortemente indicado visualmente
- ENTÃO, quando digito, seleciono ou edito o conteúdo com os comandos nativos
- VEJO que o valor do campo é atualizado
- E, quando uso Tab ou Shift + Tab, VEJO que o foco segue a ordem da página, sem ficar preso no campo

##### Leitor de telas para desktop
- QUANDO uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e uso a tecla Tab para mover o foco para o campo, acontece o seguinte:
  - OUÇO o rótulo e a finalidade do campo.
  - OUÇO que o componente é um campo de busca.
  - OUÇO a obrigatoriedade, as instruções e os erros associados, quando existirem.
- ENTÃO, quando digito ou edito o conteúdo com os comandos nativos
- OUÇO ou percebo que posso editar o campo e que seu valor foi atualizado.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para focar no campo, acontece o seguinte:
  - OUÇO o rótulo e a finalidade do campo.
  - OUÇO que o componente é um campo de busca.
  - OUÇO a obrigatoriedade, as instruções e os erros associados, quando existirem.
- ENTÃO, quando eu toco duas vezes ou uso o gesto adequado para ativar o campo e editar seu conteúdo
- OUÇO ou percebo que posso editar o campo e que seu valor foi atualizado.

##### Validação da entrada
- QUANDO uma entrada é rejeitada por uma regra de validação informada
- VEJO uma mensagem associada ao campo que explica como corrigir a informação
- E, quando navego até o campo com leitor de telas, OUÇO a indicação de erro e a orientação associada
- ENTÃO, quando volto a editar, VEJO que o valor foi preservado para correção

##### Acionamento da busca
- QUANDO informo um termo e aciono a busca conforme o modo definido
- VEJO os resultados ou uma mensagem de ausência de resultados
- E, quando uso leitor de telas, OUÇO ou percebo o retorno da busca sem deslocamento inesperado do foco

#### Cenários complementares — ampliação editorial

##### Busca dinâmica: respostas fora de ordem
- DADAS duas consultas sucessivas
- QUANDO a resposta da primeira chega depois da segunda
- ENTÃO os resultados continuam correspondendo à consulta mais recente e o foco permanece previsível.

##### Filtros sem correspondências
- DADA uma busca sem correspondências com filtros aplicados
- QUANDO removo um filtro e aplico a alteração conforme o fluxo definido
- ENTÃO os resultados e sua quantidade são atualizados e termo e filtros restantes são preservados.

##### Falha de consulta e nova tentativa
- DADA uma falha na consulta
- QUANDO aciono Tentar novamente
- ENTÃO a busca usa o termo e os filtros preservados e apresenta seu resultado sem confundir falha com ausência de correspondências.
