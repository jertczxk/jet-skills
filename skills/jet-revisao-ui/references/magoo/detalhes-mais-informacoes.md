# Detalhes e Mais informações (Magoo 1.6.0)

Oferece informações complementares sem interromper o caminho principal de leitura.

Fonte: https://magoo.cc/pt-br/componentes/elementos-ocultos/detalhes-mais-informacoes.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Detalhes e Mais informações.
- Este componente representa conteúdo complementar oculto que é revelado por uma ação, como "ler mais", "ver detalhes" ou "mais informações".
- Não esconda informações essenciais sem indicar claramente que há mais conteúdo disponível.
- Se o conteúdo revelado for longo ou composto por várias seções, accordion pode ser um padrão mais adequado.
- Se a ação leva para outra página ou outro local, o comportamento é de link, não de disclosure.

#### Notas de implementação e decisões de comportamento
- Quando usado, aria-expanded deve refletir o estado aberto ou fechado.
- O elemento nativo details com summary pode ser usado quando seu comportamento atender ao contexto.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Detalhes e Mais informações.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Clicar no acionador abre ou fecha o conteúdo complementar.
- O estado visual do acionador deve mudar junto com o conteúdo exibido.
- O texto, ícone ou indicador visual deve continuar compreensível nos estados aberto e fechado.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- TAB move o foco para o acionador.
- ENTER ou SPACE alterna o estado quando o acionador é um botão ou summary.
- Após a abertura, a navegação continua para o conteúdo revelado conforme a ordem do documento.

#### Interação com teclado (ou gestos) + leitor de telas
- O acionador deve expor nome, papel e estado.
- Ao acionar o controle com teclado ou leitor de telas, o conteúdo abre ou fecha e o novo estado fica perceptível.
- Após abrir os detalhes, os comandos de leitura permitem percorrer o conteúdo; acionar novamente o controle o recolhe.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém detalhes e mais informações

##### Navegação por teclado
- QUANDO uso a tecla Tab para mover o foco para o acionador de mais informações
- O foco que VEJO é fortemente indicado visualmente
- ENTÃO, quando uso Enter ou Barra de espaço
- VEJO que o conteúdo complementar é exibido
- ENTÃO, quando aciono novamente o mesmo controle
- VEJO que o conteúdo complementar é ocultado

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e movo o foco para o acionador
  - OUÇO o nome do acionador.
  - OUÇO que o componente pode ser acionado.
  - OUÇO se o conteúdo está aberto ou fechado.
- ENTÃO, quando aciono o componente
- OUÇO ou percebo que o conteúdo complementar ficou disponível ou foi ocultado.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para focar no acionador, acontece o seguinte:
  - OUÇO o nome do acionador.
  - OUÇO que o componente pode ser acionado.
  - OUÇO se o conteúdo está aberto ou fechado.
- ENTÃO, quando eu toco duas vezes para ativar o componente
- OUÇO ou percebo que o conteúdo complementar ficou disponível ou foi ocultado.
