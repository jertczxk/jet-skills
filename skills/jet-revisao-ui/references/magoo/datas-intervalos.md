# Datas e intervalos (Magoo 1.6.0)

Permite informar uma data ou um intervalo, com entrada manual, calendário e regras de validação compreensíveis.

Fonte: https://magoo.cc/pt-br/componentes/formularios/datas-intervalos.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção

#### Pontos de atenção
Não exija arrastar para selecionar o período. Ofereça escolha de início e fim sem esse gesto.
Uma data sem horário não deve mudar de dia por uma conversão involuntária de fuso. Essa regra precisa ser verificada no armazenamento e na apresentação.
O exemplo de calendário do APG ilustra um modelo, não uma implementação pronta para produção. A composição de intervalo exige decisões adicionais.

#### Notas de implementação e decisões de comportamento
Campos nativos seguem a plataforma. Em calendário personalizado com grade, documente setas para dias e semanas, Home e End para a semana e Page Up e Page Down para meses.
Verifique rótulo, formato, valor e erro de cada campo. No calendário, o nome do dia precisa permitir identificar a data completa, com mês e ano.
Comunique mês e ano ao mudar a visualização e diferencie foco, seleção e indisponibilidade. Teste os seletores nativos nas plataformas efetivamente usadas.

## Métodos de interação

#### Métodos de Interação

##### Mouse e toque
É possível digitar nos campos ou abrir o calendário pelo botão correspondente. Clicar ou tocar em um dia segue a regra de seleção e confirmação definida.

##### Teclado
Nos campos nativos, os comandos seguem a plataforma. No calendário personalizado em grade, setas para a direita e para a esquerda mudam um dia; setas para cima e para baixo mudam uma semana; Home e End vão ao início e fim da semana; Page Up e Page Down mudam o mês.
Tab percorre os controles e uma posição na grade, em vez de cada dia. Enter ou Espaço confirmam o dia conforme o modelo adotado.
Se o calendário abrir como diálogo modal, mantenha o foco no diálogo enquanto aberto; Esc fecha e devolve o foco ao acionador sem confirmar a data apenas percorrida. Um calendário embutido não deve prender o foco.

##### Leitores de tela
Ao navegar pelos campos com leitor de telas, a pessoa identifica rótulo, formato, valor e erro. No calendário, percorrer os dias permite identificar a data completa e confirmar a seleção.
Ao mudar o mês, a pessoa identifica o novo mês e ano. Com leitor de telas no celular, os gestos de navegação percorrem os campos e controles; tocar duas vezes ativa o controle focado conforme a plataforma.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém Datas e intervalos
Cenários educacionais para orientar a revisão do comportamento. Devem ser adaptados ao contexto e executados na implementação; a presença deste texto não significa que os testes foram realizados.

##### Navegação por teclado
- QUANDO uso Tab para alcançar os campos de início e fim e o botão do calendário
- VEJO foco visível e consigo digitar as datas ou abrir e percorrer o calendário conforme o padrão documentado
- ENTÃO, quando confirmo uma data, VEJO o valor atualizado; ao cancelar um calendário modal com Esc, VEJO o foco retornar ao acionador sem confirmar o dia apenas percorrido

##### Leitor de telas para desktop
- QUANDO navego pelos campos e calendário com leitor de telas no computador
- OUÇO rótulos, formato e valores; no calendário, identifico a data completa, seleção e disponibilidade
- ENTÃO, quando mudo o mês ou confirmo a seleção, OUÇO ou percebo o novo contexto ou valor; erros ficam associados ao campo correspondente

##### Leitor de telas para dispositivos móveis
- QUANDO navego pelos campos com leitor de telas no celular
- OUÇO qual campo representa o início e qual representa o fim e consigo editar pelos gestos da plataforma
- ENTÃO, quando confirmo um período inválido, OUÇO ou percebo a orientação de correção e os valores permanecem disponíveis para editar

#### Cenários complementares — ampliação editorial

##### Digitar e corrigir
- DADO o formato informado
- QUANDO digito uma data inexistente e tento confirmar
- ENTÃO recebo uma orientação associada ao campo e posso corrigir sem perder o valor digitado.

##### Cancelar o calendário
- DADO um calendário modal aberto
- QUANDO percorro dias e pressiono Esc
- ENTÃO ele fecha, o foco retorna ao acionador e o valor confirmado não é substituído pelo dia apenas percorrido.

##### Intervalo inválido
- DADOS início e fim
- QUANDO informo um fim anterior ao início
- ENTÃO a interface explica a relação inválida e preserva os campos para correção conforme a regra documentada.

##### Calendário com leitor de telas
- DADO o calendário
- QUANDO navego com leitor de telas no desktop ou celular
- ENTÃO identifico data completa, seleção e disponibilidade e consigo confirmar ou cancelar pelo método da plataforma.
