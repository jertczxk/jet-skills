# app-store-review

> Prepara apps iOS e Android para passar na revisão da App Store e do Google Play.

## O que faz

Três modos:

1. **Pré-envio.** Roda `scripts/preflight.sh` no repo do app e depois confere à mão o que o script não vê: exclusão de conta (5.1.1(v)), Sign in with Apple (4.8), restaurar compras, paywall (3.1.2), ATT, textos de permissão, privacy manifest, IA de terceiro, alegações de saúde (1.4.1), metadados e prints (2.3.14).
2. **Estratégia.** Para quem publica vários apps na mesma conta: risco de 4.3 (spam), envio escalonado, revisão travada.
3. **Rejeição.** Lê a mensagem do App Review ou do Play e escreve a resposta.

O script só lê arquivos e funciona com Expo/React Native, Swift e Flutter. Cada linha sai como `[OK]`, `[FALTA]` ou `[CONFERIR]`, e o código de saída é 1 quando há `[FALTA]`, então dá para usar em CI.

## Quando usar

- "vou enviar pra Apple", "pré-envio", "app rejeitado", "guideline 4.3", "revisão travada", "Google Play recusou".
- Antes de qualquer primeiro envio de app.

## Instalação

```bash
cp -r skills/app-store-review ~/.claude/skills/
```

Referência: App Review Guidelines de 16/10/2026. A skill manda conferir a data da versão em vigor antes de citar o texto exato.
