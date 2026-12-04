# Lente 1: acabamento visual ("tirar a cara de IA")

Inspiração: vídeo "Unslopping a vibecoded dashboard", de Damir Sokolovsky (https://x.com/heydamir/status/2115063463063998736, 27/10/2026). O vídeo compara o mesmo dashboard em duas versões. A versão vibecodada tinha fundo em gradiente roxo, brilho nas bordas, emoji como ícone, título em gradiente, selo colorido em cada item da navegação e espaçamentos sem escala (21, 34, 41, 17 px). A versão limpa tinha paleta contida, ícones de linha de um conjunto só e espaçamentos numa escala (16, 24, 28, 36 px), medidos com réguas na tela.

A lição: **cara de IA é quase sempre ausência de sistema**, não ausência de enfeite. Por isso esta lente mede primeiro.

## Script de medição (cole no console ou rode via Playwright/Claude in Chrome)

```js
(() => {
  const els = [...document.querySelectorAll('body *')].filter(e => e.offsetParent !== null);
  const conta = (m, v) => v && v !== '0px' && v !== 'normal' && (m[v] = (m[v] || 0) + 1);
  const esp = {}, fonte = {}, cor = {}, fundo = {}, raio = {}, sombra = {};
  for (const e of els) {
    const s = getComputedStyle(e);
    ['paddingTop','paddingRight','paddingBottom','paddingLeft','marginTop','marginBottom','gap','rowGap','columnGap']
      .forEach(p => conta(esp, s[p]));
    conta(fonte, `${s.fontSize}/${s.fontWeight}`);
    conta(cor, s.color);
    if (s.backgroundColor !== 'rgba(0, 0, 0, 0)') conta(fundo, s.backgroundColor);
    if (s.backgroundImage.includes('gradient')) conta(fundo, 'GRADIENTE: ' + s.backgroundImage.slice(0, 60));
    conta(raio, s.borderRadius);
    if (s.boxShadow !== 'none') conta(sombra, s.boxShadow.slice(0, 50));
  }
  const ord = m => Object.entries(m).sort((a, b) => b[1] - a[1]);
  const foraEscala = ord(esp).filter(([v]) => v.endsWith('px') && parseFloat(v) % 4 !== 0);
  return { espacamentos: ord(esp), foraDaEscala4: foraEscala, fontes: ord(fonte), cores: ord(cor),
           fundos: ord(fundo), raios: ord(raio), sombras: ord(sombra) };
})()
```

Leitura do resultado: muitos valores distintos = sistema frouxo. Cuidado com falso positivo: `-1px` costuma ser truque de borda, e escala em `rem` aparece como px quebrado (1.1rem = 17,6 px). Confirme contra os tokens antes de virar achado. Compare com os tokens do projeto (se o projeto usa escala de 4 ou 8, `foraDaEscala4` deveria vir vazio; se usa outra escala, ajuste o filtro).

## Checklist

### Espaçamento e alinhamento
- Todo padding, margin e gap sai da escala de tokens. Valor quebrado (13, 17, 21, 34, 41 px) é achado.
- Elementos irmãos têm o mesmo respiro interno (cards da mesma linha, itens da mesma lista).
- Bordas esquerdas alinham numa grade visível. Conteúdo do card alinha com o título da seção.
- Proximidade comunica grupo: espaço entre grupos maior que espaço dentro do grupo.

### Cor
- Neutros mais **um** acento de marca. Cor tem função (ação, status, dado), não decoração.
- Sinais de vibecodado: fundo em gradiente roxo/azul/violeta por padrão, glow ou neon em borda, texto em gradiente, cada badge de uma cor, verde/vermelho usados como enfeite e não como status.
- Status nunca só por cor (ícone ou texto junto).
- Contraste AA: 4,5:1 texto normal, 3:1 texto grande e componentes de interface.

### Ícones e imagens
- Um conjunto só (mesmo traço, mesmo tamanho, mesmo alinhamento óptico). Misturar bibliotecas é achado.
- **Emoji como ícone em UI de produto é achado** (nav, títulos de card, labels de métrica). Emoji só quando é conteúdo do usuário ou da marca.
- Ilustração/foto decorativa que não ajuda a decidir sai.

### Tipografia
- Poucos tamanhos (em geral 4 a 6) e pesos com função. Tamanho novo fora da escala é achado.
- Números de métrica com algarismos tabulares (`font-variant-numeric: tabular-nums`) e unidade/moeda consistentes.
- Saudação ou título decorativo não pode competir com o dado principal ("Bem-vindo de volta!" gigante acima do KPI).
- Comprimento de linha confortável em texto corrido (~45 a 75 caracteres).

### Superfície (raio, borda, sombra)
- Um raio por nível (controles, cards, modais) e poucas elevações.
- Não empilhar borda + sombra + glow + fundo translúcido no mesmo card. Escolha uma forma de separar.
- Glassmorphism só se for linguagem do design system, nunca como default.

### Hierarquia e foco
- Uma coisa principal por tela e **um** CTA primário por contexto. Secundárias com peso menor.
- Selos e contadores só onde mudam decisão (não em todo item da nav).
- O olho percorre: título → dado/ação principal → detalhe. Se o primeiro ponto de atenção é decoração, é achado.

### Copy de interface
- Rótulos concretos e curtos. Nada de "Supercharge your workflow", "✨ AI-powered" ou exclamação em label.
- Número com contexto ("+12% vs. mês passado"), não número solto com emoji de fogo.

### Estados e responsivo
- Existem e foram desenhados: vazio, carregando, erro, sucesso, desabilitado, hover, foco visível.
- 375 px sem rolagem horizontal; alvos de toque com 44 px ou mais; tabelas com estratégia mobile (rolagem contida, cards ou colunas prioritárias).
- Tema escuro com contraste próprio (não só inversão).

## Assinatura típica de UI vibecodada (atalho de triagem)

Gradiente roxo de fundo · glow em borda · emoji na navegação · título em gradiente · badge colorido em tudo · cards com borda + sombra + blur · espaçamentos ímpares · 3 ou mais pesos de fonte no mesmo card · "Welcome back, Nome!" ocupando o topo · ícone de fogo/foguete ao lado de percentual · tudo centralizado · CTA "Get Started" genérico.

Três ou mais desses na mesma tela: registre um achado agregado "Assinatura de UI vibecodada" (Alto) e detalhe os itens.
