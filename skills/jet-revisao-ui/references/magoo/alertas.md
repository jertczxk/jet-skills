# Alertas (Magoo 1.6.0)

Mensagens que comunicam informações importantes, orientam decisões e ajudam a entender o que aconteceu.

Fonte: https://magoo.cc/pt-br/componentes/mensagens/alertas.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Alertas.
- Não use alerta para qualquer mensagem decorativa; reserve para informação relevante ao fluxo.
- Evite alertas que desaparecem rápido demais ou sem controle da pessoa.
- Não dependa apenas de cor para comunicar sucesso, erro, aviso ou informação.

#### Notas de implementação e decisões de comportamento
- Mensagens dinâmicas importantes podem usar role="alert".
- Mensagens de status menos urgentes podem usar role="status".
- Erros de formulário devem estar associados aos respectivos campos quando aplicável.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Alertas.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Ler o alerta não exige interação.
- Clicar em links ou botões internos executa a ação relacionada.
- Clicar no controle de fechamento remove ou oculta o alerta quando aplicável.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- TAB deve alcançar apenas controles interativos dentro do alerta.
- ENTER aciona links e botões internos.
- Alertas puramente informativos não devem receber foco apenas para serem lidos.

#### Interação com teclado (ou gestos) + leitor de telas
- Quando uma mensagem urgente aparece, seu conteúdo pode ser anunciado sem deslocar o foco da tarefa.
- Quando uma mensagem de status aparece, a pessoa recebe o retorno sem precisar focar o texto nem interromper a entrada em andamento.
- Ao navegar até um campo com erro, a pessoa encontra a mensagem correspondente e pode corrigir o valor.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém alertas

##### Navegação por teclado
- QUANDO um alerta aparece na tela
- VEJO a mensagem e seu tipo visualmente indicados
- ENTÃO, quando uso Tab
- VEJO foco apenas nos controles interativos dentro do alerta, se existirem
- ENTÃO, quando aciono um controle do alerta
- VEJO que a ação correspondente é executada

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e navego pelo componente
  - OUÇO a mensagem do alerta quando ela for crítica ou dinâmica.
  - OUÇO links e botões internos com nomes claros.
  - OUÇO a relação entre erro e campo quando o alerta estiver ligado a validação.
- ENTÃO, quando interajo com o componente quando aplicável
- OUÇO ou percebo que a informação, estado, conteúdo ou ação correspondente está disponível.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para navegar pelo componente, acontece o seguinte:
  - OUÇO a mensagem do alerta quando ela for crítica ou dinâmica.
  - Consigo navegar pelos controles internos quando existirem.
  - OUÇO a relação entre erro e campo quando o alerta estiver ligado a validação.
- ENTÃO, quando interajo com o componente quando aplicável
- OUÇO ou percebo que a informação, estado, conteúdo ou ação correspondente está disponível.
