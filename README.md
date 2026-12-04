# JET Skills

O time de agentes e as skills de processo que a JET Digital usa no dia a dia com Claude Code. São 15 agentes com papel e limite definidos e 8 skills que fazem todos trabalharem do mesmo jeito: explorar antes de decidir, planejar antes de codar, testar antes de implementar e provar antes de dizer "pronto".

Nenhum agente publica em produção nem faz merge. Cada um entrega em arquivo, commit ou pull request, e quem aprova é uma pessoa.

## O time

### Dev

| Agente | O que faz |
|---|---|
| [`jet-dev-backend`](agents/jet-dev-backend/) | Lógica de servidor, APIs e serviços, em TDD, na stack do projeto. |
| [`jet-dev-frontend`](agents/jet-dev-frontend/) | Interface no framework do projeto, acessibilidade e testes E2E, em TDD. |
| [`jet-dev-dados`](agents/jet-dev-dados/) | PostgreSQL: schema, migrações, índices e performance de query, com medição antes e depois. |
| [`jet-dev-devops`](agents/jet-dev-devops/) | Containers, CI/CD e deploy. Infra como código e rollback escrito antes de qualquer deploy. |
| [`jet-implementador`](agents/jet-implementador/) | Generalista: implementa uma task de um plano em TDD quando ela não é de uma especialidade só. |

### Agência

| Agente | O que faz |
|---|---|
| [`jet-copywriter`](agents/jet-copywriter/) | Copy de anúncio, página, e-mail e CTA, no tom de voz da marca do cliente. |
| [`jet-trafego`](agents/jet-trafego/) | Campanha, criativo, segmentação e leitura de métrica em Meta Ads e Google Ads. |
| [`jet-seo`](agents/jet-seo/) | Keyword, brief de artigo, cluster de conteúdo e otimização on-page. |
| [`jet-designer`](agents/jet-designer/) | Layout, wireframe, protótipo navegável, Figma e design system. |
| [`jet-analista-dados`](agents/jet-analista-dados/) | Dashboard, GA4 e relatório de performance com recomendação de negócio. |
| [`jet-gestor-projetos`](agents/jet-gestor-projetos/) | Transforma pedido de cliente em tarefas com dono e prazo e acompanha o status. |

### Processo

| Agente | O que faz |
|---|---|
| [`jet-maestro`](agents/jet-maestro/) | Conduz o loop autônomo: pega a próxima task no rastreador, delega ao especialista e registra o resultado. |
| [`jet-revisor`](agents/jet-revisor/) | Revisa o diff de uma task em dois eixos, conformidade com o spec e qualidade/segurança. Só leitura. |
| [`jet-pesquisador`](agents/jet-pesquisador/) | Pesquisa em várias fontes, confere cada alegação e entrega relatório com links. |
| [`jet-doc`](agents/jet-doc/) | Escreve e atualiza documentação: ADR, README, PRD e runbook. |

## As skills

### Método

| Skill | O que faz |
|---|---|
| [`jet-brainstorm`](skills/jet-brainstorm/) | Leva uma ideia solta a um design aprovado, antes de qualquer código. |
| [`jet-plano`](skills/jet-plano/) | Quebra o design aprovado em tasks pequenas e testáveis, prontas para subagentes. |
| [`jet-subagentes`](skills/jet-subagentes/) | Executa o plano com um subagente por task e revisão entre uma e outra. |
| [`jet-tdd`](skills/jet-tdd/) | Ciclo RED, GREEN, REFACTOR e commit em toda mudança de código. |
| [`jet-verificacao`](skills/jet-verificacao/) | Bloqueia qualquer "terminei" sem um comando rodado e a saída lida. |

### Revisão e entrega

| Skill | O que faz |
|---|---|
| [`jet-revisao-ui`](skills/jet-revisao-ui/) | Revisa tela ou componente por três lentes: acabamento visual, receita e acessibilidade. Gate do `jet-designer` e do `jet-dev-frontend`. |
| [`app-store-review`](skills/app-store-review/) | Varredura de pré-envio para App Store e Google Play, estratégia de envio e resposta a rejeição. |

### Arquitetura

| Skill | O que faz |
|---|---|
| [`agent-architect`](skills/agent-architect/) | Planeja a arquitetura de um agente de IA camada por camada, com custo estimado. |

## Como o fluxo se encaixa

```mermaid
flowchart LR
    I[Pedido] --> B(jet-brainstorm)
    B --> P(jet-plano)
    P --> S(jet-subagentes)
    S --> T(jet-tdd)
    T --> V(jet-verificacao)
    V --> R(jet-revisor)
    V --> U(jet-revisao-ui)
    R --> H[Preview e aprovação humana]
    U --> H

    O{{jet-maestro}} -. orquestra .-> S
    O -. orquestra .-> R
```

Uma mudança começa no `jet-brainstorm` e só vira código depois de ter design aprovado e plano. Cada task roda em TDD, passa pela `jet-verificacao` e pela revisão (`jet-revisor` para o diff, `jet-revisao-ui` quando muda tela). Depois vai para um ambiente de preview, e a pessoa responsável aprova o merge e a ida para produção.

O `jet-maestro` fecha o loop quando o trabalho é autônomo. Sem ele, o time roda sob comando direto, um agente por vez.

## Instalação

Copie a pasta do agente ou da skill para o diretório correspondente do Claude Code:

```bash
# um agente
cp -r agents/jet-dev-backend ~/.claude/agents/

# uma skill
cp -r skills/jet-tdd ~/.claude/skills/

# tudo
cp -r agents/* ~/.claude/agents/
cp -r skills/* ~/.claude/skills/
```

Cada agente e cada skill tem um README com o que faz e quando usar.

## Licença e atribuições

MIT, com exceções. Cinco skills de método são adaptações do [Superpowers](https://github.com/obra/superpowers), de Jesse Vincent (MIT). A `jet-revisao-ui` usa fichas do [Magoo](https://magoo.cc/pt-br) (MIT) e perguntas derivadas do Revenue-Centric Design, de Richard ([@richardrx](https://x.com/richardrx)), cujo arquivo segue a licença de origem e não pode ser usado em produto de aposta, cassino ou jogo de azar. Detalhes no [`NOTICE`](./NOTICE).

Mantido pela [JET Digital](https://wearejet.digital).
