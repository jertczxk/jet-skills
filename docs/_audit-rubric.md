# Rubric de audit (lente do agent-architect, adaptada a um subagente/skill do Claude Code)

Para cada peça, aplicar SÓ as camadas que fazem sentido num `.md` de subagente/skill, e
**aplicar as melhorias** na definição:

- **Camada 01 — Segurança & Governança:** o agente tem fronteiras claras e guardrails? (ex.: "nunca faz merge", aprovação humana em ação irreversível/externa). Se falta um guardrail óbvio para o papel, adicionar.
- **Camada 06 — Ferramentas & Integração:** o `tools` bate com o que o agente faz? Sobra ferramenta perigosa que ele não usa, ou falta uma que ele precisa? Ajustar.
- **Camada 08 — Conceitos & Arquitetura:** o papel é único e bem-escopado, ou se sobrepõe/conflita com outro agente? A instrução deixa claro quando NÃO usar este agente? Clarificar.
- **Camada 09 — Programação & Prompting:** a instrução é clara, sem contradição interna, com critério de sucesso e formato de saída explícitos? Reescrever trechos ambíguos.
- **Camada 02 — Monitoramento:** o agente diz como reporta resultado/evidência ao final? Se não, adicionar.

**Ignorar de propósito** (não se aplicam — a peça não configura o próprio runtime): Camada 03 (RAG), 04 (Memória), 05 (Orquestração de infra), 07 (LLMs/APIs).

Regra de ouro do audit: **melhoria é cirúrgica**. Corrigir fronteira frouxa, contradição, tool errada, critério de sucesso ausente. NÃO reescrever a persona do zero, NÃO inflar com features novas. Se a peça já está boa numa camada, não invente problema.
