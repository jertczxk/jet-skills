# Validação de formulários (Magoo 1.6.0)

Mensagens que identificam erros de preenchimento, orientam a correção e comunicam o resultado do envio de formulários.

Fonte: https://magoo.cc/pt-br/componentes/mensagens/validacao-formularios.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
- Preferir mensagens concretas, como "Informe um e-mail no formato nome@exemplo.com", em vez de apenas "Valor inválido".
- Distinguir campo vazio obrigatório, formato incorreto e regra de negócio. Não tratar uma falha de conexão ou indisponibilidade do serviço como erro de preenchimento.
- Não depender apenas de bordas vermelhas, ícones ou mensagens temporárias. Manter a orientação até que a correção seja confirmada.
- Associar o erro ao campo com aria-describedby e manter as instruções existentes nessa associação. Usar aria-invalid apenas quando o erro for detectado.
- O resumo complementa as mensagens junto aos campos. Seus links devem indicar para leitores de tela que levam ao campo na mesma página e mover o foco para o destino adequado.
- Escolher entre o anúncio pelo foco e uma região dinâmica conforme o fluxo. Usar role="alert" apenas quando a urgência justificar; role="status" pode servir para atualizações não urgentes. Evitar anúncios a cada tecla.
- Preservar valores após um envio inválido. Não incluir senhas ou outros dados sensíveis no resumo ou em mensagens de estado.
- A validação no cliente ajuda a orientar, mas a validação no servidor continua necessária. Verificações assíncronas devem considerar o valor atual e informar falhas da verificação.
- Não desabilitar o botão de envio como única forma de indicar problemas: a pessoa precisa saber o que falta e como corrigir.
- Se usar ícones complementares, preferir Material Icons e ocultar os decorativos das tecnologias assistivas; a informação deve continuar disponível em texto.
- Bootstrap informa limitações de acessibilidade nos estilos personalizados de validação do cliente e tooltips. Avaliar os exemplos antes de adotá-los; cores e estilos não garantem associação ou anúncio acessível.

#### Notas de implementação e decisões de comportamento
- Ao navegar até um campo inválido, apresentar rótulo, indicação de erro e mensagem associada por aria-describedby, preservando também a associação com as instruções.
- Usar aria-invalid para indicar erro detectado; atualizar o estado quando o erro for corrigido e a nova validação confirmar a correção.
- Evitar anunciar a mesma mensagem simultaneamente pelo foco e por várias regiões aria-live.

## Métodos de interação

#### Interação com mouse
- Ao enviar dados inválidos, apresentar mensagens específicas junto aos campos e, quando adequado, um resumo com links para correção.
- Clicar em um link do resumo leva ao campo correspondente na mesma página e posiciona o foco para corrigi-lo.
- Preservar os dados preenchidos, inclusive os que precisam de correção.

#### Interação com teclado
- Tab e Shift + Tab percorrem campos, botão de envio e links do resumo na ordem da interface.
- Enter ou Barra de espaço ativa o botão de envio; Enter ativa os links do resumo.
- Após um envio rejeitado, posicionar o foco no resumo ou no primeiro campo inválido, conforme o padrão escolhido.
- Durante validações ao sair do campo ou durante a edição, manter o fluxo de foco e a entrada de texto.

#### Interação com gestos
- Tocar no botão de envio permite validar o formulário.
- Tocar no link do resumo leva ao campo; a mensagem continua disponível para consulta e correção.

#### Interação com teclado (ou gestos) + leitor de telas
- Ao navegar até um campo inválido com leitor de telas, a pessoa identifica seu rótulo, erro e orientação de correção.
- Após corrigir um campo e executar a validação prevista, a pessoa percebe se o erro foi resolvido ou continua presente.
- Se o foco for movido para um resumo, permitir a leitura de seu título, erros e links. Se o foco permanecer onde estava, anunciar erros dinâmicos com uma região de atualização adequada ao contexto.
- Ao receber o retorno da validação com leitor de telas, a pessoa identifica a mensagem sem várias repetições simultâneas do mesmo erro.

#### Correção e novo envio
- Após uma correção confirmada, remover ou atualizar a mensagem e a entrada correspondente no resumo, sem apagar outros erros.
- Enviar novamente executa a validação necessária; somente confirmar sucesso depois que a operação for concluída.
- Em verificações assíncronas, informar o andamento e evitar que respostas antigas substituam o resultado do valor atual.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém um formulário com validação

##### Navegação por teclado
- QUANDO uso Tab para mover o foco até o botão de envio
- O foco que VEJO é fortemente indicado visualmente
- ENTÃO, quando uso Enter ou Barra de espaço para enviar dados inválidos
- VEJO mensagens que identificam os campos com erro e explicam como corrigir
- E percebo que o foco foi direcionado ao resumo ou ao primeiro campo inválido, conforme o padrão definido
- QUANDO uso Tab para focar um link do resumo e Enter para ativá-lo
- VEJO que o foco chega ao campo correspondente na mesma página e posso corrigi-lo

##### Leitor de telas para desktop
- QUANDO uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e envio um formulário com dados inválidos
- OUÇO ou percebo que o envio não foi concluído e que existem erros a corrigir
- ENTÃO, quando uso Tab para navegar até um campo inválido
- OUÇO o rótulo, a indicação de erro e a orientação de correção
- E, quando uso Enter para ativar um link do resumo, percebo que cheguei ao campo correspondente
- OUÇO ou percebo as mensagens sem anúncios duplicados desnecessários

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e envio um formulário com dados inválidos
- OUÇO ou percebo que o envio não foi concluído e que existem erros a corrigir
- ENTÃO, quando deslizo o dedo para navegar até um campo inválido
- OUÇO o rótulo, a indicação de erro e a orientação de correção
- E, quando toco duas vezes ou uso o gesto adequado para ativar um link do resumo, percebo que cheguei ao campo correspondente
- OUÇO ou percebo as mensagens sem anúncios duplicados desnecessários

##### Correção e novo envio
- QUANDO corrijo um campo e a nova validação confirma a correção
- VEJO que a mensagem e o estado inválido daquele campo são atualizados, preservando os outros erros e os valores preenchidos
- ENTÃO, quando envio o formulário com todas as entradas válidas
- VEJO ou OUÇO a confirmação somente depois que a operação for concluída

##### Validação durante a edição
- QUANDO uma validação ocorre ao sair de um campo ou durante uma verificação específica
- VEJO ou OUÇO uma mensagem no momento definido, sem erro prematuro antes de preencher
- E percebo que o foco e a digitação não foram interrompidos
