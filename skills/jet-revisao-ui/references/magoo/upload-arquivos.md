# Upload de arquivos (Magoo 1.6.0)

Permite selecionar, enviar e gerenciar arquivos, com limites, estados e recuperação de falhas claros.

Fonte: https://magoo.cc/pt-br/componentes/formularios/upload-arquivos.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção

#### Pontos de atenção
O atributo accept ajuda a filtrar o seletor, mas não substitui validação dos arquivos no servidor. Tamanho, quantidade e conteúdo também exigem verificação na implementação.
Não prometa retomar um envio ou preservar arquivos após recarregar sem suporte real. Documente os limites dessa recuperação.
O File input do USWDS é uma referência de seleção de arquivos; o fluxo de envio assíncrono descrito aqui é uma adaptação editorial e exige implementação própria.

#### Notas de implementação e decisões de comportamento
Remover, Cancelar envio e Tentar novamente são controles distintos quando essas ações existem.
Tab e Shift + Tab percorrem o campo e os controles de cada arquivo. A ativação do seletor segue o controle nativo e os comandos da plataforma.
O gesto de arrastar não pode ser a única forma de adicionar arquivos. A ordem de foco acompanha a lista apresentada.
Associe rótulo, restrições e erros ao campo. Identifique o arquivo nos nomes de ações repetidas, como Remover comprovante.pdf.
Comunique início, conclusão e falha do envio sem mover o foco para cada atualização. Um indicador de progresso precisa identificar a operação correspondente.

## Métodos de interação

#### Métodos de Interação

##### Mouse e toque
Acionar Selecionar arquivos abre o seletor nativo. Arrastar e soltar, quando disponível, executa as mesmas verificações da seleção.
Clicar ou tocar em Remover retira o arquivo da lista; Cancelar envio interrompe sua transferência; Tentar novamente repete o envio que falhou, quando essas ações estiverem disponíveis.

##### Teclado
Tab e Shift + Tab percorrem o campo e os controles dos arquivos. Enter ou Espaço em Selecionar arquivos abre o seletor nativo; a escolha e o cancelamento no seletor seguem a plataforma.
Após escolher um arquivo, Tab permite alcançar Enviar quando houver envio explícito. Enter ou Espaço aciona Enviar, Remover, Cancelar envio ou Tentar novamente no botão focado.

##### Leitores de tela
Ao navegar pelo campo e pelos arquivos com leitor de telas, a pessoa identifica rótulo, restrições, nome e estado de cada arquivo. Ativar Selecionar arquivos abre o seletor da plataforma.
Com leitor de telas no celular, deslizar o dedo percorre os controles no modo de navegação padrão e tocar duas vezes ativa o controle focado. Ao enviar ou remover, a pessoa percebe o resultado correspondente.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém Upload de arquivos
Cenários educacionais para orientar a revisão do comportamento. Devem ser adaptados ao contexto e executados na implementação; a presença deste texto não significa que os testes foram realizados.

##### Navegação por teclado
- QUANDO uso Tab para chegar ao controle Selecionar arquivos
- VEJO foco visível e consigo abrir o seletor com o comando da plataforma, sem arrastar arquivos
- ENTÃO, quando escolho um arquivo, VEJO seu nome e estado na lista e posso alcançar os controles de remoção e nova tentativa quando disponíveis

##### Leitor de telas para desktop
- QUANDO navego pelo campo e pela lista com leitor de telas no computador
- OUÇO o rótulo, as restrições e a identificação de cada arquivo e de suas ações
- ENTÃO, quando envio ou removo um arquivo, OUÇO ou percebo o resultado sem perder o foco para um elemento indisponível

##### Leitor de telas para dispositivos móveis
- QUANDO exploro o campo e os arquivos com TalkBack ou VoiceOver no celular
- OUÇO os nomes e estados e consigo abrir o seletor com o gesto da plataforma
- ENTÃO, quando aciono uma ação de arquivo, OUÇO ou percebo a atualização correspondente e continuo navegando pelos controles disponíveis

#### Cenários complementares — ampliação editorial

##### Adicionar sem arrastar
- DADO o campo de arquivos
- QUANDO seleciono um arquivo pelo controle acessível por teclado
- ENTÃO ele aparece identificado na lista e o estado diferencia seleção de envio.

##### Rejeição de um arquivo
- DADOS arquivos válidos e um arquivo que excede o limite informado
- QUANDO adiciono o conjunto
- ENTÃO o erro identifica o arquivo rejeitado e os arquivos válidos seguem a regra de preservação documentada.

##### Nova tentativa e remoção
- DADO um envio com falha
- QUANDO aciono Tentar novamente
- ENTÃO somente o envio correspondente é retomado; ao remover um item, o foco permanece em um controle disponível.

##### Revisão com leitor de telas no celular
- DADA uma lista de arquivos
- QUANDO navego com leitor de telas no celular
- ENTÃO identifico cada nome, estado e ação e consigo selecionar arquivos pelos gestos da plataforma.
