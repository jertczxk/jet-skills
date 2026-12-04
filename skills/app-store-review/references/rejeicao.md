# Rejeição: como classificar e responder

## Passo a passo

1. Peça o texto **inteiro** da mensagem do Resolution Center, o número da diretriz e os prints que o revisor anexou.
2. Classifique:

| Tipo | Exemplo | Ação |
|---|---|---|
| **Metadado** | print, descrição, nome, rótulo de privacidade, classificação etária | Corrige no App Store Connect e reenvia. Não precisa build novo. |
| **Binário** | falta exclusão de conta, ATT, restaurar, Sign in with Apple, crash | Corrige no código, build novo, nota explicando o que mudou. |
| **Mal-entendido** | revisor não achou a função, não passou do login, sandbox não carregou produtos | Responde no Resolution Center com passo a passo e vídeo. Não muda nada. |
| **Produto** | 4.3 spam, 4.2 funcionalidade mínima, 4.1 cópia | O mais difícil. Explica o diferencial real; se não existe, muda o produto. |

3. Responda **em inglês**, curto, educado, citando a diretriz e o que mudou ou onde está a função.
4. **Appeal** (App Review Board) só quando tiver certeza de que a regra foi mal aplicada, com argumento objetivo.
5. Registre o motivo no checklist dos próximos apps.

## Modelos de resposta

### 2.1 Não conseguiu acessar / conta demo
```
Hello, thank you for the review.
We've updated the demo account in App Review Information:
  Email: <email>  Password: <senha>
Steps to reach the main feature: 1) <...> 2) <...> 3) <...>
A short video of the flow: <link>
Please let us know if anything else is needed.
```

### 2.1 Compra in-app não encontrada / produtos não carregaram
```
Hello, the in-app purchase products are now attached to this version and in "Ready to Submit".
To reach the paywall: <passos>. The products load from the sandbox environment.
Video showing the purchase and restore flow: <link>
```

### 3.1.2 Paywall sem informação
```
Hello, we've updated the subscription screen. It now shows, before purchase:
- the total billed amount and the subscription period
- that the subscription renews automatically unless cancelled
- what happens when the free trial ends
- functional links to Terms of Use (EULA) and Privacy Policy
Screenshot attached. New build: <versão (build)>.
```

### 5.1.1(v) Exclusão de conta
```
Hello, users can now delete their account inside the app:
Profile > Settings > Delete account. This permanently deletes the account and associated data.
New build: <versão (build)>. Video: <link>
```

### 4.8 Login
```
Hello, we've added Sign in with Apple as an equivalent login option alongside Google Sign-In,
available on the same screen. New build: <versão (build)>.
```

### 5.1.2 ATT
```
Hello, the app now requests permission through the App Tracking Transparency framework before
any tracking. If the user declines, no tracking data is collected and <SDK> runs with advertiser ID
collection disabled. New build: <versão (build)>.
```
Se o app **não** rastreia: diga isso e corrija os rótulos de privacidade, em vez de colocar ATT à toa.

### 5.1.1 Texto de permissão vago
```
Hello, we've updated the purpose string for <permissão> to explain the specific use:
"<texto novo>". New build: <versão (build)>.
```

### 1.4.1 / 2.3.14 Alegação de saúde ou resultado
```
Hello, we've removed the claims about <resultado> from the app and the App Store metadata.
The app helps users <registrar/acompanhar/praticar>; it does not measure or diagnose any health condition.
A note recommending users consult a doctor before starting is shown during onboarding.
```

### 4.3 Spam (design igual a outros apps ou nicho saturado)
Não tem modelo mágico. A resposta precisa de fatos:
```
Hello, thank you for the feedback. <App> differs from other <categoria> apps in the following ways:
1. <função concreta que os outros não têm>
2. <conteúdo próprio: quantidade, autoria>
3. <experiência: personalização, fluxo>
It does not share code, content or design with other apps on the store <ou: with our other apps,
which serve different audiences: ...>.
Screenshots of these features are attached.
```
Se a Apple repetir a 4.3 depois disso, mude o produto antes de reenviar. Insistir com o mesmo binário arrisca a conta.

### 2.5.19 Feature escondida
```
Hello, the app does not contain hidden or dormant features. <Explique a feature/remote config que
gerou a dúvida e por que ela está documentada>. All functionality is available to the reviewer
using the demo account above.
```

## Sinais de que é a conta, não o app

- Vários apps travados ao mesmo tempo sem mensagem.
- Mensagem citando "Developer Code of Conduct" ou "manipulation".
- Pedido de documentação da empresa.

Aí pare envios novos e trate direto com a Apple pelo Contact Us.
