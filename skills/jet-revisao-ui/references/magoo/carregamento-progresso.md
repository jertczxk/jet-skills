# Carregamento e progresso (Magoo 1.6.0)

Comunica espera e avanço de operações, distinguindo duração desconhecida, progresso mensurável, conclusão e falha.

Fonte: https://magoo.cc/pt-br/componentes/mensagens/carregamento-progresso.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção

#### Pontos de atenção
Progresso de uma operação é diferente de indicador de etapas de uma jornada. Etapas concluídas não representam necessariamente uma porcentagem de tempo restante.
Respeite a preferência por movimento reduzido e preserve um retorno textual quando reduzir animações. Evite efeitos intermitentes.
Skeleton e spinner não substituem mensagens de erro, conclusão ou indisponibilidade. Evite uma espera que nunca apresenta desfecho.

#### Notas de implementação e decisões de comportamento
O indicador informativo não precisa receber foco. Cancelar e Tentar novamente, quando disponíveis, seguem o comportamento de botões e entram na ordem de Tab.
Não mova o foco a cada atualização. Se um controle focado for removido no encerramento, encaminhe o foco para um destino coerente e documentado.
A barra de progresso precisa de nome e valor quando determinado. Em progresso indeterminado, não exponha um valor numérico falso. Prefira progress nativo quando adequado.
Comunique início e desfecho e, se necessário, marcos relevantes. Uma progressbar não garante anúncio automático de cada mudança; evite forçar anúncios para cada percentual.
Se usar aria-busy em uma região atualizada, volte o estado para falso ao concluir ou falhar. Mantenha a mensagem de status perceptível, inclusive quando a região estiver ocupada.

## Métodos de interação

#### Métodos de Interação

##### Mouse, toque e teclado
O indicador apenas informativo é acompanhado pela leitura da mensagem e do progresso, sem precisar clicar nele. Clicar ou tocar em Cancelar ou Tentar novamente executa essa ação quando disponível.
Tab e Shift + Tab percorrem os controles disponíveis; Enter ou Espaço no botão Cancelar ou Tentar novamente executa a ação. Atualizações de progresso mantêm o foco na tarefa; o indicador estático não cria uma parada de foco.

##### Leitores de tela
Usar os comandos de leitura do leitor de telas permite identificar a operação e o valor quando determinado. Em progresso indeterminado, a pessoa identifica a espera sem receber um percentual fictício.
Ao iniciar ou encerrar a operação, a pessoa percebe a mensagem de andamento, conclusão ou falha sem deslocar o foco para a barra. Para recuperar uma falha, navega até Tentar novamente e ativa o botão.
Com leitor de telas no celular, deslizar o dedo percorre mensagens e controles no modo padrão; tocar duas vezes ativa Cancelar ou Tentar novamente quando disponível.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém Carregamento e progresso
Cenários educacionais para orientar a revisão do comportamento. Devem ser adaptados ao contexto e executados na implementação; a presença deste texto não significa que os testes foram realizados.

##### Navegação por teclado
- QUANDO uma operação é iniciada e navego por teclado durante a espera
- VEJO a identificação da operação e foco visível nos controles disponíveis; o indicador apenas informativo não cria uma parada de foco
- ENTÃO, quando o progresso é atualizado, VEJO que o foco permanece previsível e posso acionar Cancelar ou Tentar novamente quando essas ações estiverem disponíveis

##### Leitor de telas para desktop
- QUANDO acompanho uma operação com leitor de telas no computador
- OUÇO ou percebo qual operação está em andamento e seu valor quando houver progresso determinado, sem um percentual fictício em espera indeterminada
- ENTÃO, quando a operação termina ou falha, OUÇO ou percebo o desfecho sem precisar mover o foco para o indicador nem acompanhar cada mudança percentual

##### Leitor de telas para dispositivos móveis
- QUANDO navego pela região da operação com leitor de telas no celular
- OUÇO ou percebo a mensagem de espera e identifico os controles disponíveis pelos seus nomes
- ENTÃO, quando ocorre conclusão, falha ou cancelamento, OUÇO ou percebo o resultado e consigo continuar a tarefa sem acompanhar a animação

#### Cenários complementares — ampliação editorial

##### Progresso com total desconhecido
- DADA uma operação sem total conhecido
- QUANDO ela começa
- ENTÃO percebo que há uma espera em andamento e não recebo um percentual fictício.

##### Conclusão real
- DADA uma transferência seguida de processamento
- QUANDO a transferência chega ao fim
- ENTÃO a interface informa o processamento pendente e só apresenta sucesso quando a tarefa realmente termina.

##### Falha e recuperação
- DADA uma operação em andamento
- QUANDO ocorre uma falha
- ENTÃO a espera termina, identifico o problema e consigo acionar a recuperação disponível por teclado, toque ou leitor de telas.

##### Foco durante atualizações
- DADO um controle disponível durante a espera
- QUANDO o progresso é atualizado
- ENTÃO o foco não é deslocado pela atualização e a mensagem de resultado pode ser percebida sem acompanhar a animação.
