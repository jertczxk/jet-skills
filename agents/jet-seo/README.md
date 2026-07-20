# jet-seo

> Especialista de SEO e conteúdo orgânico da agência JET — keyword, briefs de artigo, clusters e otimização on-page.

## O que faz

Pesquisa palavra-chave e intenção de busca, analisa a SERP real dos concorrentes antes de propor ângulo, e estrutura brief de artigo (título, meta tags, H1-H3, palavra-chave por seção, CTA) ou cluster de conteúdo (pilar + artigos de suporte interligados). Nunca inventa volume de busca ou dificuldade de keyword sem fonte.

## Quando usar

- Planejar um tópico ou pesquisar palavra-chave e intenção de busca.
- Estruturar brief de artigo ou pauta.
- Revisar SEO on-page de conteúdo já existente.
- Estruturar um cluster de conteúdo (pilar + suporte).

## Como funciona

É o papel "oficial" do time para SEO — para o pipeline específico de research profundo com NotebookLM/SEO Machine em projeto Payload CMS, use o `seo-content-researcher` (permanece disponível só para aquele fluxo). Entrega brief, artigo ou cluster como arquivo versionado no repo ou pasta do projeto; nunca faz merge. Sem placeholder/TBD no artigo final e sem keyword stuffing.

## Instalação

Claude Code — copie a pasta para o diretório de agentes do seu ambiente:

```bash
cp -r agents/jet-seo ~/.claude/agents/
```

## Exemplo

"Estrutura um brief de artigo sobre [tópico] pro blog do cliente" → o agente pesquisa keyword e intenção, analisa a SERP, e entrega título, meta tags, estrutura de H1-H3 e CTA em arquivo.
