# Google Play: o que trava publicação

Políticas: https://support.google.com/googleplay/android-developer/topic/9858052
O Play revisa mais por formulário e política do que por inspeção manual. A maioria das recusas vem de formulário mal preenchido.

## Antes do primeiro envio

| Item | O que fazer |
|---|---|
| **Teste fechado** (contas pessoais criadas depois de 13/nov/2023) | 12 testadores com opt-in por 14 dias seguidos, **por app**, antes de pedir produção. Conta de organização com D-U-N-S é isenta. Pausar a faixa de teste reinicia o prazo. Confira a regra atual em https://support.google.com/googleplay/android-developer/answer/14151465 |
| **Data safety** | Declare tudo que todos os SDKs coletam (Firebase, PostHog, Sentry, Meta, RevenueCat). Tem que bater com a política de privacidade. Divergência = remoção. |
| **Health apps declaration** | Obrigatória pra **todo** app, mesmo os que não são de saúde (marque "não é app de saúde"). Treino entra em "Activity and Fitness". |
| **App access** | Conta de teste e instruções se tem login ou conteúdo pago. |
| **Ads declaration** | Marque "contém anúncios" se tiver qualquer SDK de anúncio. |
| **Público-alvo e conteúdo** | Se incluir menores de 13, entra na política Families: SDKs certificados, sem identificadores de anúncio. App *pra pais* = público adulto. |
| **Classificação (IARC)** | Questionário de conteúdo. |
| **Exclusão de conta** | Link **na web** pra pedir exclusão (sem precisar reinstalar o app), além da opção dentro do app. Cadastre a URL no Console. |
| **Target API level** | Precisa mirar a API exigida no ano (sobe todo ano por volta de agosto). Expo atualizado resolve. |
| **Permissões sensíveis** | SMS, call log, localização em segundo plano, acessibilidade, `QUERY_ALL_PACKAGES`, foto/vídeo amplo exigem declaração e justificativa. Prefira o Photo Picker a `READ_MEDIA_IMAGES`. |

## Pagamentos

- Conteúdo digital = Google Play Billing (fora de exceções regionais/programas de faturamento alternativo).
- Assinatura: preço, período e renovação claros. Trial com data de cobrança clara. Link pra gerenciar/cancelar.

## Metadados

- Sem keyword stuffing, sem "melhor app", sem preço/promoção no título ou ícone.
- Print mostra o app de verdade.
- Sem marca de terceiro.

## Saúde e alegações

- Mesma lógica da Apple: nada de promessa médica ou de resultado garantido.
- Apps de saúde regulados (dispositivo médico) exigem documentação.

## Quando recusa

- O e-mail cita a política e às vezes um print. Corrija e reenvie pelo Console, ou recorra pelo formulário de apelação se for engano.
- Recusas repetidas pesam na conta. Suspensão de conta associada (mesmo dono, pagamento, código) também acontece no Google.
