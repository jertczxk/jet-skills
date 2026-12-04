# Toasts (Magoo 1.6.0)

Comunicam retornos breves sobre ações e atualizações sem bloquear a tarefa em andamento.

Fonte: https://magoo.cc/pt-br/componentes/mensagens/toasts.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Toasts.
- Não use toast para erros críticos, confirmação destrutiva ou conteúdo que exige decisão obrigatória.
- Cuidado com tempo de desaparecimento automático.
- Ações dentro de toast precisam continuar disponíveis tempo suficiente para uso com teclado e leitor de telas.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Toasts.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Toasts informativos podem aparecer sem exigir interação.
- Clicar em uma ação do toast executa a ação relacionada.
- Clicar em fechar remove a mensagem quando aplicável.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- O foco não deve ser sequestrado para toast puramente informativo.
- Se houver ação, ela deve ser alcançável por teclado enquanto o toast estiver disponível.
- ENTER ou SPACE aciona botões internos.

#### Interação com teclado (ou gestos) + leitor de telas
- Mensagens de status podem usar região viva educada.
- Mensagens críticas devem avaliar se toast é realmente o padrão correto.
- A mensagem não deve sumir antes de ser percebida ou antes de a ação ser usada.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém toasts

##### Navegação por teclado
- QUANDO um toast aparece após uma ação
- VEJO a mensagem temporária sem perder o foco atual
- ENTÃO, quando o toast possui ação ou botão fechar e uso Tab
- VEJO que consigo alcançar e acionar o controle enquanto ele estiver disponível

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e navego pelo componente
  - OUÇO a mensagem quando ela representa uma atualização relevante.
  - OUÇO controles internos com nomes claros quando existirem.
  - Não perco o contexto de foco da tarefa principal sem necessidade.
- ENTÃO, quando interajo com o componente quando aplicável
- OUÇO ou percebo que a informação, estado, conteúdo ou ação correspondente está disponível.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para navegar pelo componente, acontece o seguinte:
  - OUÇO a mensagem quando ela representa uma atualização relevante.
  - Consigo chegar à ação do toast quando ela existir.
  - Não perco o contexto da tarefa principal sem necessidade.
- ENTÃO, quando interajo com o componente quando aplicável
- OUÇO ou percebo que a informação, estado, conteúdo ou ação correspondente está disponível.
