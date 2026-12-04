# Apple: o que o App Review cobra, seção por seção

Conferido contra as App Review Guidelines com "Last Updated" de **16 de outubro de 2026**.
Fonte: https://developer.apple.com/app-store/review/guidelines/ · novidades: https://developer.apple.com/news/
Se a página mostrar data mais nova, leia o anúncio antes de concluir qualquer coisa.

Cada item: **o que pedem** → **como checar** → **sinal de rejeição**.

## O que mudou em 2026

| Data | Mudança | O que fazer |
|---|---|---|
| 06/fev | 1.2 passa a cobrir chat aleatório ou anônimo | Chat entre desconhecidos sem moderação = rejeição |
| 08/jun | 4.3(b) mais dura contra apps "indistinguíveis do que já existe" | Diferencial explícito nas notas e no produto |
| 08/jun | 4.5.3: Live Activities entram na regra de spam | Live Activity só pra algo que a pessoa acompanha de verdade |
| 16/out | **2.3.14** (novo): assets criativos têm que bater com o app, servir pra todo público, sem preço/desconto nem alegação não verificável | Revisar prints, ícone, vídeo e textos da loja |
| 16/out | **2.5.19** (novo, antes era 2.3.1): proibido feature escondida, dormente ou não documentada, inclusive ativar depois da aprovação ("bait-and-switch") | Remote config/feature flag que muda o tipo do app = risco. Feature nova = build novo + nota |
| 16/out | 1.2 cobre imagem íntima não consentida, inclusive gerada por IA; falta de salvaguarda pode virar violação do Code of Conduct (risco pra conta) | Apps de geração de imagem precisam de filtro forte |
| 16/out | 3.1.1(a): entitlement de streaming de música incorporado ao de External Purchase Link | Só relevante se usa link externo |
| 02/nov | Questionário de idade pede "Shared Location" e "Dating and Relationships" (companheiro virtual romântico = 18+). Prazo 12/jan/2027 | Responder de novo no App Store Connect |
| 05/out | A partir de abril/2027, envios precisam de prints pra iPhone Duo | Planejar os prints |

## 1. Segurança

- **1.1 Conteúdo ofensivo.** 1.1.7: nada que lucre com tragédia, guerra ou epidemia.
- **1.2 Conteúdo gerado por usuário, redes sociais e apps de criação com IA.** Precisa das quatro coisas: filtro de conteúdo impróprio, botão de denunciar com resposta rápida, bloquear usuário e contato publicado. Proibido: chat aleatório/anônimo estilo Chatroulette, objetificação de pessoas reais, ameaça, bullying. NSFW incidental fica escondido por padrão.
  - Checar: tem chat, feed, comentário, geração de imagem/texto exibida? Procure `report`, `denunciar`, `block`, `bloquear` na UI.
- **1.3 Kids Category.** Sem link pra fora, compra ou distração sem parental gate. Sem analytics/ads de terceiros (exceções raras). Sem dado pessoal pra terceiros.
  - Checar: se o app é *pra pais* (ex.: atividades com o bebê), **não** coloque na Kids Category. Aí PostHog/Meta podem ficar.
- **1.4.1 Saúde.** Escrutínio maior. Alegação de precisão exige dado e metodologia. Medir pressão, temperatura, glicose ou oxigênio só com sensores do aparelho é proibido.
  - Checar: textos de loja, onboarding, paywall e notificações. Sinal: "perca X kg", "cura", "diagnóstico", "clinicamente comprovado". Seguro: "registre", "acompanhe", "consulte um médico antes de começar".
- **1.5 Desenvolvedor.** Contato de suporte fácil de achar no app e na loja.
- **1.6 Segurança de dados.** Dados do usuário protegidos (HTTPS, regras de banco). Regras do Firestore/Supabase abertas = risco real além da revisão.

## 2. Desempenho

- **2.1 Completo.** Build final, sem crash, sem link quebrado, backend **ligado**. Login → conta demo nas notas. Compra in-app completa e visível pro revisor (produtos em "Ready to Submit" junto com o build).
  - Sinal clássico: revisor não passou do login, ou o paywall não carregou produtos no sandbox.
- **2.2 Beta.** Nada de "beta", "teste", "versão de demonstração" na loja ou no app. Beta é TestFlight.
- **2.3 Metadados corretos.**
  - 2.3.1(a): feature nova descrita nas notas.
  - 2.3.3: print mostra o app em uso, não só splash ou login.
  - 2.3.7: nome até 30 caracteres, sem keyword stuffing, sem preço no nome/subtítulo.
  - 2.3.8: ícone, prints e vídeo adequados pra 4+, mesmo que o app seja 12+. "For Kids" é reservado.
  - 2.3.10: sem nome/ícone de Android ou outra loja.
  - **2.3.14**: assets batem com o app, sem referência enganosa a outro app, sem alegação não verificável, sem preço/desconto específico.
- **2.4 Hardware.** iPhone app tem que rodar no iPad (modo compatível) sem quebrar, a não ser que você desmarque.
- **2.5 Software.** 2.5.4: background só pra áudio, VoIP, localização etc. de verdade. 2.5.14: gravar atividade exige consentimento e indicador. 2.5.18: anúncio só no binário principal, com como denunciar. **2.5.19**: nada escondido ou ativado depois.

## 3. Negócio

- **3.1.1 Compra in-app.** Desbloquear feature ou conteúdo digital = IAP. Nada de chave de licença, QR code ou cripto pra destravar.
  - Fora dos EUA: sem botão, link ou chamada pra pagar fora, salvo entitlement. Na loja dos EUA as regras de link externo são mais livres (3.1.1(a)/3.1.3); confira o texto atual antes de usar.
  - **Restaurar compras** é obrigatório pra assinatura e não-consumível.
- **3.1.2 Assinatura.** Período mínimo de 7 dias, disponível em todos os aparelhos do usuário. Proibido bait-and-switch e golpe.
  - 3.1.2(c): antes de pedir a assinatura, deixe claro o que a pessoa ganha. Na tela do paywall: **preço total cobrado**, período, renovação automática, o que acontece no fim do trial, links de **Termos (EULA)** e **Privacidade**. Preço "por semana" em destaque com o total anual escondido = rejeição.
  - Hard paywall (sem X) é aceito quando fica claro que o app é pago, os produtos carregam no sandbox e restaurar compras está visível. Soft paywall: X visível.
  - Contador regressivo e "oferta acaba em" só com prazo real; prazo falso é bait-and-switch.
- **3.1.3** Exceções: apps "reader", serviço pessoa a pessoa, bem consumido fora do app (comida, corrida, produto físico) podem cobrar fora.
- **3.2.2(x)** Não force avaliação, review ou download de outro app pra liberar funcionalidade.

## 4. Design

- **4.1 Cópia.** Ideia própria, sem usar marca, ícone ou nome de outro.
- **4.2 Funcionalidade mínima.** Mais que um site embrulhado. 4.2.2: não pode ser só marketing, agregador ou coleção de links.
- **4.3 Spam.**
  - (a) Não crie vários Bundle IDs do mesmo app (um por cidade, um por tema).
  - (b) Não envie app indistinguível do que já existe. Citados pela Apple: namoro, lanterna, efeitos sonoros, papel de parede, timer simples, **adivinhação/astrologia**. Precisa de experiência "significativamente diferente ou melhor".
  - Também vale entre apps **seus**: mesmo template com outra cor = 4.3(a) na prática.
- **4.5.3/4.5.4 Serviços Apple e push.** Push não pode ser obrigatório pro app funcionar. Push promocional só com opt-in explícito e jeito de sair. Nada de spam por Live Activity ou Game Center.
- **4.7 Mini apps, chatbots, jogos em HTML5.** Chatbot pode ficar fora do binário, mas com filtro, denunciar e bloquear (4.7.1).
- **4.8 Login.** Login social de terceiro (Google, Facebook) exige oferecer também uma opção equivalente que: limite a coleta a nome e e-mail, deixe esconder o e-mail e não rastreie pra anúncio sem consentimento. Sign in with Apple cumpre. Exceção: só conta própria da empresa.

## 5. Legal

- **5.1.1 Coleta e armazenamento.**
  - Política de privacidade com link na loja **e dentro do app**.
  - Pedir permissão com texto que explique o uso real ("pra salvar o cartão do seu dia nas fotos quando você tocar em Salvar"). Texto genérico = rejeição.
  - Não exigir dado que o app não precisa. Não exigir login pra feature que não depende de conta.
  - **(v) Exclusão de conta dentro do app** se o app cria conta. Tem que apagar de verdade (pode ter etapa de confirmação; app regulado pode ter processo próprio). "Mande um e-mail pro suporte" não basta.
  - **Privacy manifest** (`PrivacyInfo.xcprivacy`) com as required reason APIs, e SDKs de terceiros com o deles.
- **5.1.2 Uso e compartilhamento.**
  - **ATT**: rastrear entre apps (Meta, AppsFlyer, Adjust, IDFA) exige o pedido do App Tracking Transparency **antes** de coletar. Recusou → não rastreia.
  - **(i) IA de terceiro**: se dado pessoal vai pra uma IA de terceiro, diga claramente e peça permissão explícita antes.
  - Rótulos de privacidade (App Store Connect) batem com o que todos os SDKs coletam.
- **5.1.3 Saúde.** Dado de HealthKit/saúde não vai pra anúncio nem data broker, e não fica no iCloud sem cuidado.
- **5.3 Jogo de azar, 5.4 VPN, 5.5 MDM:** exigem conta de organização e licenças. Fora de escopo de app indie.
- **5.6 Code of Conduct.** 5.6.1: pedido de avaliação só pela API da Apple (`SKStoreReviewController`/`expo-store-review`), sem prompt customizado que filtra quem está feliz. Na prática a Apple vem rejeitando **pedido de avaliação no onboarding**, antes de qualquer uso real: peça depois de um momento bom. 5.6.2: dados do desenvolvedor verdadeiros e atualizados. Padrão de manipulação, review falsa ou fraude derruba a **conta**.

## Notas pro revisor (App Store Connect → App Review Information)

```
What the app does: <1 frase com o diferencial, não a categoria>
Demo account: <email> / <senha>   (ou "No login required")
How to reach paid content: <passos>. Products are in Ready to Submit with this build.
Permissions: <permissão> is used to <motivo concreto>.
AI: <provedor> generates <o quê>; output is filtered by <como>; users can report via <onde>.
Notifications: <o que é agendado e com qual consentimento>. The app works without notification permission.
Server-controlled behaviour: <remote config/flags e o que mudam>. All features are in the binary.   (2.5.19)
Services / SDKs: <lista>. Tracking: <yes/no — tem que bater com o binário e os rótulos>.
Video of the main flow: <link>   (quando login, paywall ou hardware escondem o conteúdo)
```

O campo Notes aceita até 4.000 caracteres. Se passar, corte contexto de mercado antes de cortar instrução de teste.

Escreva em inglês. Curto. Se o app está num nicho da 4.3(b), a primeira linha é o diferencial.
