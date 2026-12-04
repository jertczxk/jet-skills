# jet-revisao-ui

> Revisão de UI por três lentes: acabamento visual, receita e interação/acessibilidade.

## O que faz

Revisa uma tela ou componente como um designer sênior: mede antes de opinar, separa gosto de defeito e devolve achados por gravidade, com evidência (medida, `arquivo:linha` ou screenshot) e a correção em tokens do design system. É somente leitura. Quem corrige é o `jet-designer` ou o `jet-dev-frontend`.

As três lentes:

1. **Acabamento visual.** Espaçamento, tipografia, cor e raio contra a escala do projeto. Pega o que deixa a tela com cara de gerada por IA.
2. **Receita.** A tela leva o usuário à ação que importa? Perguntas derivadas do Revenue-Centric Design (ver Atribuições).
3. **Interação e acessibilidade.** Teclado, leitor de tela, toque e estados, com fichas por componente derivadas do Magoo.

## Quando usar

- Antes de declarar pronta uma task visual (modo entrega, com veredito `APROVADO`, `APROVADO COM RESSALVAS` ou `REPROVADO`).
- Para auditar uma tela, fluxo ou produto que já existe (modo auditoria, com backlog priorizado).
- "revisa essa tela", "audita a UI", "tá com cara de IA", "isso converte?", "checa acessibilidade do componente".

## Instalação

```bash
cp -r skills/jet-revisao-ui ~/.claude/skills/
```

A lente de receita usa a skill [revenue-centric-design](https://github.com/heliocosta-dev/revenue-centric-design), instalada à parte.

## Atribuições

- `references/magoo/`: fichas derivadas do [Magoo 1.6.0](https://magoo.cc/pt-br), de Marcelo Sales e da iniciativa Tudo é Acessibilidade, licença MIT. Detalhes em `references/magoo/_LICENCA.md`.
- `references/receita.md`: perguntas derivadas do Revenue-Centric Design, de Richard ([@richardrx](https://x.com/richardrx)). Uso com atribuição e **proibido em produto de aposta, cassino ou jogo de azar**. Termos completos no [`NOTICE`](../../NOTICE).
