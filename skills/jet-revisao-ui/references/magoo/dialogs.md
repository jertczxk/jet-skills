# Dialogs (Magoo 1.6.0)

Apresentam mensagens e decisões em um contexto de diálogo com a pessoa.

Fonte: https://magoo.cc/pt-br/componentes/mensagens/dialogs.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Dialogs.
- Dialog e Modal podem se sobrepor conceitualmente; esta página trata dialogs como padrão de mensagem ou decisão dentro do fluxo.
- Use alertdialog apenas quando a mensagem exigir atenção imediata e resposta da pessoa.
- Não marque um dialog como modal se o conteúdo de fundo ainda puder ser usado.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Dialogs.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Clicar no acionador abre o dialog.
- Clicar nos controles internos executa as ações correspondentes.
- Fechamento por clique fora só deve existir quando não houver risco de perda de dados.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- ENTER ou SPACE aciona botões.
- TAB navega pelos controles disponíveis.
- ESC fecha o dialog quando essa ação for segura.

#### Interação com teclado (ou gestos) + leitor de telas
- O dialog deve ter nome acessível por título visível ou atributo apropriado.
- Dialogs modais devem impedir interação com o conteúdo de fundo.
- Alert dialogs devem comunicar mensagem e exigir resposta quando interrompem o fluxo.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém dialogs

##### Navegação por teclado
- QUANDO aciono o controle que abre o dialog
- VEJO que o dialog é exibido
- ENTÃO, quando uso Tab
- VEJO que o foco navega pelos controles do dialog
- ENTÃO, quando aciono confirmar, cancelar ou fechar
- VEJO que a ação correspondente acontece

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e navego pelo componente
  - OUÇO que o componente é um dialog quando ele é aberto.
  - OUÇO seu título ou nome acessível.
  - OUÇO a mensagem principal quando ela for essencial para decidir a ação.
- ENTÃO, quando interajo com o componente quando aplicável
- OUÇO ou percebo que a informação, estado, conteúdo ou ação correspondente está disponível.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para navegar pelo componente, acontece o seguinte:
  - OUÇO que o componente é um dialog quando ele é aberto.
  - OUÇO seu título ou nome acessível.
  - Consigo navegar pelos controles internos do dialog.
- ENTÃO, quando interajo com o componente quando aplicável
- OUÇO ou percebo que a informação, estado, conteúdo ou ação correspondente está disponível.
