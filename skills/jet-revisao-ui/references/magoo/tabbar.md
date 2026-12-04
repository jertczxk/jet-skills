# Tabbar (Magoo 1.6.0)

Barra de acesso às principais áreas de uma interface, com indicação do destino atual e navegação consistente.

Fonte: https://magoo.cc/pt-br/componentes/estrutura/tabbar.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
- Tabbar de navegação e abas de conteúdo podem ter aparência semelhante, mas possuem comportamentos diferentes. Não usar tablist apenas porque os links estão alinhados em uma barra.
- Na web, usar links para destinos navegáveis e aria-current="page" para o atual. Usar o padrão de abas e aria-selected quando houver painéis alternados na mesma página.
- Manter uma quantidade reduzida de destinos principais. A quantidade e a posição devem seguir o contexto e as recomendações da plataforma adotada.
- Não usar a barra para ações isoladas, como salvar, excluir ou enviar um formulário.
- Manter rótulos visíveis sempre que possível. Se houver apenas ícones, fornecer nomes acessíveis e avaliar se sua finalidade é reconhecível. Preferir Material Icons em exemplos web.
- Ícones decorativos devem ser ocultados das tecnologias assistivas. Contagens e badges informativos precisam ter significado acessível e evitar anúncios duplicados.
- Não depender apenas de cor para indicar o destino atual; combinar texto e indicação visual perceptível.
- Se a barra for fixa, reservar espaço no conteúdo e respeitar as áreas seguras da plataforma. Conferir foco, ampliação e teclado virtual.
- Mudanças de rota precisam atualizar título, foco e histórico de navegação conforme o fluxo. Evitar apagar dados ou o progresso ao alternar áreas.
- Os padrões nativos Apple e Material usam recursos próprios de suas plataformas. Adaptar os exemplos web conforme a finalidade do componente e verificar o comportamento com tecnologias assistivas.

#### Notas de implementação e decisões de comportamento
- Atualizar aria-selected e a associação com o painel; o foco permanece na aba após a seleção, e Tab permite seguir para o conteúdo.
- Na navegação web entre destinos, identificar a região de navegação, o nome de cada link e a área atual por aria-current="page".
- Em aplicativos nativos, usar a semântica e os comandos fornecidos pela plataforma para a barra e seus itens.

## Métodos de interação

#### Interação com mouse
- Clicar em um item abre o destino correspondente e atualiza a indicação de área atual.
- No padrão de links, preservar comportamentos nativos como abrir um destino em outra aba.
- Ao selecionar a área atual, evitar recarregamentos ou redefinições inesperadas; comportamentos adicionais precisam ser previsíveis e documentados.

#### Interação com gestos
- Tocar em um item permite acessar a área correspondente.
- A indicação de seleção é atualizada e a barra permanece consistente entre os destinos.
- Gestos adicionais podem complementar a navegação, mantendo cada destino disponível por um controle explícito.

#### Interação com teclado — navegação entre destinos
- Em uma Tabbar web que navega entre páginas ou rotas, Tab e Shift + Tab percorrem os links na ordem da interface.
- Enter ativa o link focado. Não exigir Barra de espaço para links nem interceptar setas como se fossem abas.
- Ao mudar de rota sem recarregar a página, atualizar o título e posicionar o foco em um destino lógico, como o título ou início do conteúdo.

#### Interação com teclado — alternância de painéis
- Quando o componente realmente alterna painéis na mesma página, aplicar o padrão de abas: Tab entra pela aba selecionada e depois sai do conjunto para o próximo elemento na sequência.
- Seta para a direita e Seta para a esquerda movem o foco entre abas horizontais, incluindo a passagem da última à primeira e vice-versa.
- Na ativação manual, Enter ou Barra de espaço exibe o painel da aba focada. Ativação automática só é adequada quando o painel aparece sem atraso perceptível.
- Home e End podem mover o foco para a primeira e última aba. Esse comportamento é opcional e deve ser consistente.
- Ao confirmar uma aba, seu painel é exibido e o foco permanece na aba; Tab permite seguir para o conteúdo.

#### Interação com teclado (ou gestos) + leitor de telas
- Ao percorrer os destinos com leitor de telas, a pessoa identifica a região de navegação, o nome de cada link e qual área é a atual.
- Na alternância de painéis, identificar o conjunto como tablist, cada controle como aba e o painel como tabpanel, com rótulos e associações adequados.
- Em aplicativos nativos, os comandos de navegação do leitor de telas percorrem os itens e o comando de ativação abre a área escolhida, conforme a plataforma.
- Com leitor de telas móvel, navegar pelos itens com os gestos da plataforma e tocar duas vezes ou usar o gesto de ativação para abrir o destino.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página ou aplicativo que contém uma Tabbar

##### Navegação por teclado — destinos
- QUANDO uso Tab para mover o foco para um link da Tabbar
- O foco que VEJO é fortemente indicado visualmente
- ENTÃO, quando uso Enter para ativar o link
- VEJO a área correspondente e a indicação de destino atual é atualizada
- E percebo que o foco permite continuar a navegação no novo conteúdo
- QUANDO uso Tab ou Shift + Tab, VEJO que posso percorrer os links sem prender o foco na barra

##### Leitor de telas para desktop
- QUANDO uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e uso Tab para focar um item de navegação
- OUÇO o nome do destino, a identificação de link ou controle nativo equivalente e a indicação de área atual, quando aplicável
- ENTÃO, quando aciono o item com o comando adequado à plataforma
- OUÇO ou percebo que a área correspondente foi aberta e posso continuar a navegação pelo conteúdo

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para focar um item de navegação
- OUÇO o nome do destino, a identificação de link ou controle nativo equivalente e a indicação de área atual, quando aplicável
- ENTÃO, quando toco duas vezes ou uso o gesto adequado
- OUÇO ou percebo que a área correspondente foi aberta e posso continuar a navegação pelo conteúdo

##### Alternância de painéis na mesma página
- QUANDO a Tabbar foi implementada como conjunto de abas e uso Tab para entrar no conjunto
- VEJO que o foco chega à aba selecionada
- ENTÃO, quando uso Seta para a direita ou Seta para a esquerda
- VEJO que o foco se move entre as abas
- E, na ativação manual, quando uso Enter ou Barra de espaço, VEJO o painel correspondente
- QUANDO uso leitor de telas, OUÇO o nome da aba e seu estado selecionado atualizado
- E posso seguir para o conteúdo do painel com Tab

##### Interação com mouse ou toque
- QUANDO clico ou toco em um item da barra
- VEJO a área correspondente e a indicação de área atual
- E VEJO que a barra não encobre o conteúdo ou os controles necessários para continuar a tarefa
