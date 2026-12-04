# Títulos (Cabeçalhos) (Magoo 1.6.0)

Estabelecem a hierarquia do conteúdo e ajudam a localizar e compreender as seções de uma página.

Fonte: https://magoo.cc/pt-br/componentes/estrutura/titulos.html · autor: Marcelo Sales · licença MIT

## Pontos de atenção
Pontos de atenção para se preocupar em componentes do tipo Títulos (Cabeçalhos).
- Não escolha o nível do título pelo tamanho visual, mas pela hierarquia do conteúdo.
- Evite usar múltiplos h1 sem uma estrutura de página bem definida.
- Não substitua cabeçalhos por textos em negrito quando eles estruturam conteúdo.

#### Notas de implementação e decisões de comportamento
- Use níveis h1 a h6 conforme hierarquia real.

## Métodos de interação
Possíveis métodos de interação em componentes do tipo Títulos (Cabeçalhos).
Importante:Apenas os principais métodos estão listados aqui. Componentes customizados devem ter estudos aprofundados.

#### Interação com mouse (qualquer dispositivo de apontamento)
- Títulos estáticos não exigem interação.
- Links dentro de títulos devem se comportar como links.
- Botões próximos a títulos devem ter nome acessível claro.

#### Interação com teclado (qualquer dispositivo que não seja de apontamento)
- Títulos estáticos não entram na ordem de foco.
- Links ou botões associados ao título devem receber foco visível.
- A ordem de navegação deve preservar a sequência lógica do conteúdo.

#### Interação com teclado (ou gestos) + leitor de telas
- Usar a navegação por cabeçalhos do leitor de telas permite percorrer os títulos e identificar seus níveis.
- Evite pular níveis sem motivo estrutural.
- Não use título apenas por aparência visual.

## Critérios de aceite (Gherkin)
Metodologia BDD (Behavior-Driven Development ou Desenvolvimento Orientado ao Comportamento) com foco em 3 pilares: Histórias de Usuário, Critérios de Aceite e Sintaxes Gherkin (Dado (Given), Quando (When), Então (Then)).

#### Cenário: Considerando que estou em uma página que contém títulos e cabeçalhos

##### Navegação por teclado
- QUANDO navego por uma página usando teclado
- VEJO que componentes interativos próximos aos títulos seguem a ordem lógica
- ENTÃO, quando aciono um link ou botão associado a um título
- VEJO que a ação correspondente acontece

##### Leitor de telas para desktop
- Quando uso um leitor de tela no computador (NVDA, JAWS, VoiceOver) e navego pelo componente
  - OUÇO os títulos com seus níveis estruturais.
  - Consigo navegar pelos cabeçalhos usando atalhos do leitor de telas.
  - OUÇO uma ordem coerente de seções e subseções.
- ENTÃO, quando interajo com o componente quando aplicável
- OUÇO ou percebo que a informação, estado, conteúdo ou ação correspondente está disponível.

##### Leitor de telas para dispositivos móveis
- QUANDO uso um leitor de tela no celular (Talkback, VoiceOver) e deslizo o dedo para navegar pelo componente, acontece o seguinte:
  - OUÇO os títulos com seus níveis estruturais.
  - Consigo navegar por cabeçalhos usando recursos do leitor de telas.
  - OUÇO uma ordem coerente de seções e subseções.
- ENTÃO, quando interajo com o componente quando aplicável
- OUÇO ou percebo que a informação, estado, conteúdo ou ação correspondente está disponível.
