# Listas (Magoo 1.6.0)

Organizam conjuntos de informações e comunicam relações entre seus itens.

Fonte: https://magoo.cc/pt-br/componentes/estrutura/listas.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Listas.
- Não remova a semântica de listas apenas para facilitar layout visual.
- Evite listas muito longas sem agrupamento, busca ou navegação auxiliar quando necessário.
- Listas aninhadas precisam ter hierarquia clara.

#### Notas de implementação e decisões de comportamento
- Listas usadas como navegação devem preservar semântica de lista e links.
- Use ul quando a ordem não altera o significado.
- Use ol quando a sequência importa.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Listas.
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Listas estáticas não exigem interação.
- Links e botões dentro da lista devem se comportar conforme seus próprios padrões.
- Áreas clicáveis devem ter objetivo claro.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- A navegação por teclado deve alcançar apenas componentes interativos.
- A ordem de foco deve seguir a ordem dos itens.
- Quando a lista contém links, Tab percorre os destinos e Enter abre o link focado.

#### Interação com teclado (ou gestos) + leitor de telas
- Os comandos de leitura do leitor de telas permitem percorrer os itens e perceber seu agrupamento.
- Em uma sequência numerada, a leitura dos itens permite identificar sua ordem.
- Evite simular listas apenas com quebras de linha ou elementos genéricos.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém listas

##### Navegação por teclado
- QUANDO uso teclado para navegar por uma lista com itens acionáveis
- VEJO que o foco segue a ordem esperada dos itens
- ENTÃO, quando aciono um link ou botão dentro da lista
- VEJO que a ação correspondente acontece

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e navego pelo componente
  - OUÇO que o conteúdo é uma lista quando a semântica é apropriada.
  - OUÇO a quantidade de itens quando suportada.
  - OUÇO cada item na ordem correta.
- ENTÃO, quando interajo com o componente quando aplicável
- OUÇO ou percebo que a informação, estado, conteúdo ou ação correspondente está disponível.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para navegar pelo componente, acontece o seguinte:
  - OUÇO que o conteúdo é uma lista quando a semântica é apropriada.
  - OUÇO cada item na ordem correta.
  - Consigo compreender listas aninhadas quando existirem.
- ENTÃO, quando interajo com o componente quando aplicável
- OUÇO ou percebo que a informação, estado, conteúdo ou ação correspondente está disponível.
