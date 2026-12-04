---
name: app-store-review
description: Prepara apps iOS e Android pra passar na revisão da App Store e do Google Play. Roda varredura de pré-envio no código (exclusão de conta 5.1.1(v), Sign in with Apple 4.8, restaurar compras, paywall 3.1.2, ATT, textos de permissão, privacy manifest, pedido de avaliação no onboarding, IA de terceiro, alegações de saúde 1.4.1), revisa metadados e prints (2.3.14), monta a estratégia de quem publica vários apps na mesma conta (4.3 spam, envio escalonado, conta única) e escreve a resposta a rejeições. Use quando aparecer "vou enviar pra Apple", "pré-envio", "app rejeitado", "guideline 4.3", "revisão travada", "Waiting for Review", "App Review", "Google Play recusou", "submit to App Store", "app review checklist", "rejection", ou antes de qualquer primeiro envio de app.
license: MIT
---

# Revisão de apps (App Store + Google Play)

Atualizada até as App Review Guidelines de **16/out/2026**. As regras mudam: antes de afirmar algo que dependa do texto exato, abra https://developer.apple.com/app-store/review/guidelines/ e confira a data de "Last Updated". Se for mais nova, leia o anúncio em https://developer.apple.com/news/ e avise a pessoa do que mudou. Sem acesso à rede: diga isso no relatório e use a data de referência acima.

Descubra qual dos três modos a pessoa precisa e vá direto:

| Modo | Quando | Leia |
|---|---|---|
| **1. Pré-envio** | Tem um repo e vai enviar | esta página + [references/apple.md](references/apple.md) + [references/google-play.md](references/google-play.md) (pule o Play se o app ainda é só iOS) |
| **2. Estratégia** | Vários apps, ou revisão demorando | [references/estrategia-envio.md](references/estrategia-envio.md) |
| **3. Rejeição** | Chegou mensagem do App Review ou do Play | [references/rejeicao.md](references/rejeicao.md) |

---

## Modo 1: auditoria de pré-envio

### Passo 1: varredura automática

```bash
bash <pasta-desta-skill>/scripts/preflight.sh <pasta-do-app>
```

Só lê arquivos. Funciona com Expo/React Native, Swift e Flutter. Cada linha sai como `[OK]`, `[FALTA]` ou `[CONFERIR]`, com a regra e o arquivo. Sai com código 1 se houver `[FALTA]`, então dá pra usar em CI.

O script é grep, não entende o código. **Trate a saída como pista, não como veredito:**
- Todo `[FALTA]`: abra o arquivo e confirme antes de reportar. Pode ser falso negativo (nome de função em outro idioma, lógica em outro módulo).
- Todo `[OK]`: confirme o que o script não vê. Exemplos: a exclusão apaga no backend? O ATT roda antes do SDK de anúncio coletar?
- Todo `[CONFERIR]`: leia e decida.

### Passo 2: o que o script não pega

Leia o código e os assets e marque cada item:

1. **Telas de venda (3.1.2):** abra o paywall, as ofertas e o fluxo de cancelamento. Cada uma precisa mostrar o valor cobrado em destaque, período, renovação automática, o que acontece no fim do trial e links de Termos (EULA) e Privacidade que funcionam. Hard paywall sem X é aceito se fica claro que o app é pago e os produtos carregam no sandbox. Contador regressivo só com prazo real.
2. **Notas e textos que já existem:** se o repo tem notas de revisão, docs de ASO ou rótulos declarados, confira **cada frase contra o código**. Exemplo clássico: as notas dizem "sem SDK X", mas o pacote está no `package.json`. Em Expo, dependência nativa entra no binário mesmo sem o config plugin.
3. **Fluxo do revisor (2.1):** dá pra chegar no conteúdo principal com a conta demo? Os produtos de compra in-app carregam no sandbox? O backend está no ar?
4. **Diferencial (4.3):** o app está num nicho saturado (astrologia, IA genérica, VPN, scanner, papel de parede, timer, namoro)? Se a pessoa tem outros apps, o onboarding e o paywall são parecidos com os deles? Diga em uma frase o que é único.
5. **Assets da loja (2.3.3, 2.3.8, 2.3.14):** os prints mostram o app em uso? São adequados pra 4+? Não têm preço, desconto nem alegação não verificável? Nome com até 30 caracteres e sem keyword stuffing?
6. **Rótulos de privacidade:** liste os SDKs do `package.json`/Podfile **e** o que o próprio app coleta (nome, e-mail, respostas de quiz, dado de saúde, ID do aparelho via RevenueCat/analytics). Compare com o que foi declarado no App Store Connect e no Data safety do Play.
7. **Remote config e feature flags (2.5.19):** algo muda o tipo do app depois da aprovação? Isso é proibido desde out/2026.
8. **Exclusão de conta alcançável:** siga a navegação até o botão. Ele precisa estar acessível pra quem criou conta e **não assinou** (paywall e guards de rota bloqueiam com frequência).
9. **Push (4.5.4):** compare o texto do pedido de permissão com tudo que o app agenda. Push de venda, de recuperação ou que abre oferta precisa de opt-in próprio.
10. **IA:** se dado pessoal vai pra IA de terceiro, tem consentimento explícito antes (5.1.2(i))? Se o usuário vê o conteúdo gerado, tem filtro, botão de denunciar e opção de bloquear (1.2/4.7)?
11. **Kids:** o app está na Kids Category? Se é feito *pra pais*, recomende não colocar lá.
12. **Classificação etária:** o questionário precisa ser respondido de novo? As perguntas novas são Shared Location e Dating and Relationships, com prazo até 12/jan/2027.
13. **Google Play:** veja o checklist em [references/google-play.md](references/google-play.md). Teste fechado, Data safety, Health apps declaration e link web de exclusão de conta.

### Passo 3: entrega

Uma tabela por app:

| Status | Regra | Item | Evidência (arquivo:linha) | O que mudar |
|---|---|---|---|---|

Depois:
- **Os 3 maiores riscos de rejeição**, em ordem.
- **Rascunho das notas pro revisor**, usando o modelo no fim de [references/apple.md](references/apple.md).
- O que a pessoa precisa conferir no App Store Connect ou no Play Console, porque o agente não enxerga essas telas.

Não mude código sem a pessoa pedir. Não invente número de diretriz: se não tiver certeza, escreva "confirmar na página da Apple".

---

## Modo 2: estratégia de envio

Leia [references/estrategia-envio.md](references/estrategia-envio.md). O essencial:
- O risco que importa é o da **conta**, não o de cada app.
- Envie um app por vez, começando pelo de menor risco, e use ele como termômetro da fila.
- Compartilhe a infraestrutura entre os apps, nunca a cara.
- Um nicho por conta. Não crie contas extras pra espalhar risco.
- Use release manual e conte com 2 semanas de folga.
- Revisão parada: não cancele nem reenvie. Passados uns 7 dias, use o Contact Us.

## Modo 3: rejeição

Leia [references/rejeicao.md](references/rejeicao.md). Primeiro peça o texto inteiro da mensagem. Depois classifique o problema (metadado, binário, mal-entendido ou produto) e escreva a resposta em inglês usando o modelo da diretriz citada. Registre o motivo pra checar nos próximos apps.
