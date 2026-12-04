---
name: jet-revisao-ui
description: Revisão de UI do time JET por três lentes (acabamento visual "sem cara de IA", receita/conversão e interação/acessibilidade), com achados por gravidade, evidência e correção em tokens. Use para revisar uma entrega nova de tela/componente ANTES de passar pro humano (gate do jet-designer e do jet-dev-frontend) e para auditar UI que já existe (tela, fluxo ou produto). Gatilhos: "revisa essa tela", "audita a UI", "tá com cara de IA", "unslop", "isso converte?", "checa acessibilidade do componente", fim de qualquer task visual. Somente leitura: aponta e prescreve, não corrige.
---

# Revisão de UI (três lentes)

Revisa interface como um designer sênior revisaria: **mede antes de opinar**, separa gosto de defeito e devolve achados acionáveis. Não altera arquivos; quem corrige é o `jet-designer` ou o `jet-dev-frontend`.

## Modo

- **Entrega** (gate): escopo é o que a task mudou. Rode antes de declarar a task pronta. Veredito final: `APROVADO`, `APROVADO COM RESSALVAS` ou `REPROVADO` (qualquer Bloqueante reprova).
- **Auditoria**: escopo é uma tela, fluxo ou produto existente. Sem veredito; entrega um backlog priorizado.

Pergunte (ou infira do pedido) **quem usa a tela e qual ação ela deve provocar**. Sem isso a lente de receita fica no chute; registre a suposição no relatório.

## 1. Obter a UI (evidência primeiro)

Use a fonte mais próxima do que o usuário vê, nesta ordem:
1. **App rodando** (URL local/preview): capture em **375, 768 e 1280 px**, tema claro e escuro se existirem, e os estados (vazio, carregando, erro, preenchido, hover/foco). Playwright do projeto ou Claude in Chrome. Rode o **script de medição** de `references/acabamento-visual.md` para listar espaçamentos, tamanhos de fonte, cores e raios realmente usados.
2. **Figma**: `get_screenshot` + `get_variable_defs` (para comparar com tokens).
3. **Código**: componentes + tokens/tema do projeto. Bom para achar valor fora de token (`grep` por `px`, hex, `rgb(`, classes arbitrárias tipo `p-[13px]`).
4. **Screenshot enviado**: vale, mas marque medições como estimadas.

Leia o **design system do projeto** (tokens, DESIGN.md, guia de estilo) antes de julgar. A régua é o sistema do projeto; na falta dele, uma escala de 4/8 px e WCAG AA.

## 2. As três lentes

Rode as três; em entrega pequena (um componente), a lente 2 pode ser curta.

| Lente | Pergunta | Abra |
|---|---|---|
| **1. Acabamento visual** | Parece desenhado com sistema ou "vibecodado"? | `references/acabamento-visual.md` |
| **2. Receita** | A tela direciona o usuário para o valor e para o negócio? | `references/receita.md` → skill `revenue-centric-design` |
| **3. Interação e acessibilidade** | Cada componente se comporta certo no mouse, teclado, leitor de tela e toque? | `references/interacao-acessibilidade.md` → fichas em `references/magoo/` |

## 3. Gravidade

- **Bloqueante**: impede a tarefa, quebra acessibilidade essencial (sem foco/teclado, sem nome acessível, contraste ilegível), dado errado ou enganoso na tela, overflow que esconde ação.
- **Alto**: prejudica conversão ou compreensão (sem ação principal clara, hierarquia invertida, estado vazio inútil), quebra o design system de forma visível.
- **Médio**: inconsistência perceptível (espaçamento fora da escala, ícones misturados, cor decorativa).
- **Polimento**: refinamento que um olho treinado nota.

Não infle gravidade para parecer rigoroso; não esconda Bloqueante como Médio.

## 4. Relatório

```
# Revisão de UI · <tela/componente> · <modo> · <data>
Fonte da evidência: <URL/Figma/código/screenshot> · larguras: <...> · suposições: <quem usa / ação esperada>
Veredito (só em entrega): APROVADO | APROVADO COM RESSALVAS | REPROVADO

## Achados
| # | Gravidade | Lente | Onde | Problema (com evidência) | Correção |
|---|---|---|---|---|---|
| 1 | Alto | Receita | Início > card de receita | KPI principal no meio da tela, abaixo de um "Bem-vindo" de 40px | KPI no topo à esquerda; saudação em `text-sm` ou fora |

## O que está bom (curto)
## Próximo passo
```

Regras do relatório:
- **Evidência em todo achado**: medida (`gap 21px; escala é 4/8`), `arquivo:linha`, screenshot ou critério Magoo/RCD citado.
- **Correção no idioma do sistema**: token/componente do projeto (`space-6`, `<Button variant="primary">`), não valor solto.
- Agrupe repetições ("12 ocorrências de emoji como ícone na nav: Inbox, Projects…") em vez de 12 linhas.
- Cite o princípio quando vier da RCD (nome do mecanismo + link) e a ficha quando vier do Magoo (componente + versão 1.6.0).
- Sem achado inventado para encher tabela. Tela boa recebe relatório curto.

## Limites
- Somente leitura. Não edita, não commita, não faz merge.
- Revenue-centric-design: **nunca aplicar em produto de aposta, cassino ou jogo de azar** (condição de licença do autor). Nesse caso, rode só as lentes 1 e 3 e diga por quê.
- Magoo é referência educacional; passar nos critérios não certifica acessibilidade. Diga isso quando a revisão de a11y for o foco.
