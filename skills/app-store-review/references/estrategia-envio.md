# Estratégia de envio: vários apps na mesma conta

O risco que mais importa é o da **conta**. Uma conta derrubada leva todos os apps.

## Ordem de envio

- **Escalone.** Mande primeiro o app de menor risco (utilitário, fitness genérico, educação). Nicho saturado (astrologia, IA genérica, VPN, scanner, papel de parede) vai depois.
- **Use o primeiro como termômetro.** Entrou em revisão em 24 a 48h: a fila está normal e qualquer atraso de outro app é específico dele. Travou também: não empilhe mais envios até destravar.
- Uma rejeição 4.3 com três apps parecidos na fila atinge os três.

## Não pareça fábrica

- A Apple compara binários, fluxos e assets entre apps, inclusive de contas diferentes.
- Compartilhe **infraestrutura** (login, paywall, analytics, backend). Nunca a **cara**: onboarding, paywall e telas principais com layout e fluxo diferentes, não só cor e fonte.
- Ícones, prints e textos da loja de cada app feitos do zero.
- Cuidado com remote config que muda o app depois da aprovação: desde out/2026 isso é a 2.5.19.

## Uma conta ou várias?

- **Um nicho por conta.** Dois apps no mesmo nicho só se forem claramente diferentes. Senão, outra empresa de verdade.
- **Não crie contas extras pra espalhar risco.** A Apple liga contas por dono, CNPJ, pagamento, endereço e código. Usar várias contas pra contornar revisão pode encerrar **todas**.
- Conta separada faz sentido com:
  1. Outra empresa, com outro sócio ou dono de fato.
  2. Publisher parceiro publicando na conta dele (perde controle e receita).
  3. Ativo que você pretende vender (mas a Apple permite transferir app entre contas, então nem isso exige conta nova agora).
- Quem publica vários apps: migre de pessoa física pra **organização** (CNPJ + D-U-N-S). No Google isso também isenta do teste fechado.

## Calendário

- **Release manual**: a aprovação chega quando chegar, você lança quando quiser.
- Não marque anúncio pago nem data de lançamento antes da aprovação. Conte 2 semanas de folga no primeiro app de cada nicho.
- **Revisão expedita** só pra emergência real (bug crítico, evento com data). Abusar diminui a chance de ser atendido.
- Produtos de compra in-app novos vão junto com o build (status "Ready to Submit"). Produto esquecido = rejeição 2.1.

## Revisão demorando

- "Waiting for Review" até 48h é normal. Primeiro app da conta e nicho saturado demoram mais.
- **Não cancele nem reenvie**: volta pro fim da fila.
- Passou de ~7 dias: App Review → Contact Us, pergunte o status com o App ID.
- Relatos de 30 dias quase sempre são conta sob investigação ou revisão manual estendida.
- "In Review" por dias costuma ser escalonamento interno. Responda rápido qualquer mensagem do Resolution Center.

## Saúde da conta

- Poucas rejeições, nada de truque em metadata, nada de review comprada, nada de app clone.
- Responda o Resolution Center em até 1 ou 2 dias.
- Registre cada rejeição e o motivo: o mesmo revisor e o mesmo motivo tendem a voltar nos próximos apps.
