# Modal (Magoo 1.6.0)

Exibe uma tarefa ou informação sobre a página, exigindo atenção à entrada, à permanência e à saída do foco.

Fonte: https://magoo.cc/pt-br/componentes/elementos-ocultos/modal.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Modal.
- Modais interrompem o fluxo e devem ser usadas apenas quando a interação exigir foco imediato.
- Não esconda o botão de fechar quando a pessoa precisar poder cancelar a ação.
- Confirme antes de fechar a modal caso a pessoa possa perder dados preenchidos.
- O fundo deve ficar inerte ou indisponível para tecnologias assistivas.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Modal.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Clicar no controle de abertura exibe a modal.
- Clicar no botão de fechar, cancelar ou ação principal executa a ação correspondente.
- Clicar fora da modal só deve fechar o componente quando isso for uma decisão de produto segura e documentada.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- ENTER ou SPACE aciona botões internos.
- TAB e SHIFT+TAB circulam entre controles da modal.
- ESC fecha a modal quando aplicável.

#### Interação com teclado (ou gestos) + leitor de telas
- O diálogo deve ter nome acessível.
- O foco deve ser movido para dentro da modal no momento da abertura.
- Enquanto a modal está aberta, a navegação do leitor de telas fica no diálogo; fechar permite voltar à tarefa de origem.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém modal

##### Navegação por teclado
- QUANDO aciono o botão que abre a modal
- VEJO que a modal é exibida acima do conteúdo principal
- ENTÃO, quando uso a tecla Tab
- VEJO que o foco permanece nos controles da modal
- ENTÃO, quando fecho a modal
- VEJO que o foco retorna para um ponto previsível do fluxo

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e movo o foco para o componente
  - OUÇO que o componente é um diálogo.
  - OUÇO o nome acessível da modal.
  - OUÇO o conteúdo ou instrução principal da modal.
- ENTÃO, quando aciono ou altero o componente
- OUÇO ou percebo que o estado, valor, conteúdo ou ação correspondente foi atualizado.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para focar no componente, acontece o seguinte:
  - OUÇO que o componente é um diálogo.
  - OUÇO o nome acessível da modal.
  - Consigo navegar pelos controles da modal sem acessar o conteúdo de fundo.
- ENTÃO, quando eu toco duas vezes ou uso o gesto adequado para ativar o componente
- OUÇO ou percebo que o estado, valor, conteúdo ou ação correspondente foi atualizado.
