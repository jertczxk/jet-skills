# Lente 3: interação e acessibilidade (Magoo)

Base: **Magoo 1.6.0** (https://magoo.cc/pt-br), biblioteca pré-design system de Marcelo Sales e do Tudo é Acessibilidade. Licença MIT para o conteúdo autoral. As fichas em `magoo/` foram geradas a partir dos JSON oficiais em 27/10/2026 e trazem, por componente: pontos de atenção, métodos de interação (mouse, teclado, teclado com leitor de tela, toque) e critérios de aceite em Gherkin.

> O Magoo é referência educacional. Passar nos critérios não certifica que a implementação é acessível.

## Passo a passo

1. Liste os componentes presentes na tela (modal, abas, select, tabela, toast...).
2. Abra `magoo/_indice.md` e depois **só** as fichas desses componentes.
3. Para cada componente, confira os pontos de atenção e rode os cenários Gherkin aplicáveis:
   - teclado: TAB/SHIFT+TAB, ENTER/SPACE, ESC, setas onde o padrão pede;
   - foco: visível, ordem lógica, entra e volta para o lugar certo (modal, menu, popover);
   - leitor de tela: nome acessível, papel, estado (expandido, selecionado, inválido), anúncios (toast, erro, carregamento);
   - toque: alvo de 44 px ou mais, gesto com alternativa.
4. Se o MCP do Magoo estiver disponível (`magoo`), use-o para buscar a versão mais recente da ficha. Sem ele, use as fichas locais ou `https://magoo.cc/content/componentes/<id>.json`.

## Base mínima para qualquer tela (mesmo sem ficha)

- HTML semântico: botão é `<button>`, link navega, títulos em ordem (h1 → h2 → h3), regiões (`header`, `nav`, `main`, `footer`).
- Todo campo com label visível; erro ao lado do campo e resumo de erros em formulário longo.
- Foco visível em tudo que é interativo; nada de `outline: none` sem substituto.
- Imagem informativa com texto alternativo; decorativa com `alt=""`.
- Nada que dependa só de cor, hover ou gesto.
- Zoom de 200% sem perder conteúdo; respeita `prefers-reduced-motion`.

## Como registrar

Cite componente e critério: "Modal (Magoo 1.6.0), teclado: foco não entra na modal ao abrir". A correção diz o comportamento esperado e, se possível, o atributo ou padrão (`aria-modal`, `inert` no fundo, devolver foco ao gatilho).
