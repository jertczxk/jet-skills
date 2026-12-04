#!/usr/bin/env bash
# preflight.sh [pasta-do-app]
# Varredura estática dos riscos mais comuns de rejeição na App Store / Google Play.
# Só lê arquivos. Funciona com Expo/React Native, Swift/ObjC e Flutter.
# Saída: uma linha por item com [OK] [FALTA] [CONFERIR] e a evidência.
# Código de saída: 1 se houver algum [FALTA] (dá pra usar em CI), 0 caso contrário.
# ponytail: é grep, não AST. Pega o óbvio e aponta onde olhar; o agente confirma lendo o código.

set -u
ROOT="${1:-.}"
cd "$ROOT" || { echo "pasta não encontrada: $ROOT" >&2; exit 2; }

EXC=(--exclude-dir=node_modules --exclude-dir=.git --exclude-dir=Pods --exclude-dir=build
     --exclude-dir=dist --exclude-dir=.expo --exclude-dir=web-build --exclude-dir=coverage
     --exclude-dir=.next --exclude-dir=DerivedData --exclude-dir=.dart_tool --exclude-dir=.gradle
     --exclude-dir=__tests__ --exclude-dir=scripts --exclude-dir=test --exclude-dir=tests --exclude-dir=e2e)
INC=(--include=*.ts --include=*.tsx --include=*.js --include=*.jsx --include=*.mjs --include=*.cjs
     --include=*.swift --include=*.m --include=*.mm --include=*.h --include=*.dart --include=*.kt
     --include=*.java --include=*.json --include=*.plist --include=*.xml --include=*.strings
     --include=*.arb --include=*.yaml --include=*.yml --include=*.gradle --include=*.kts
     --include=Podfile --include=*.xcprivacy)
LOCKS='(package-lock\.json|yarn\.lock|pnpm-lock\.yaml|Podfile\.lock|pubspec\.lock)$'

# arquivos (até N) que batem com a regex
files() { grep -rIlE "${EXC[@]}" "${INC[@]}" -- "$1" . 2>/dev/null | grep -vE "$LOCKS" | head -"${2:-3}" | sed 's|^\./||' | paste -sd ',' - | sed 's/,/, /g'; }
# linhas (até N) que batem com a regex, ignorando maiúsculas
lines() { grep -rIinE "${EXC[@]}" "${INC[@]}" -- "$1" . 2>/dev/null | grep -vE '^[^:]*(package-lock\.json|yarn\.lock|pnpm-lock\.yaml|Podfile\.lock|pubspec\.lock|package\.json):' | head -"${2:-5}" | sed 's|^\./||' | perl -sne 'if (/^([^:]+:\d+:)(.*)$/) { my ($p,$t)=($1,$2); my $s = ($t =~ /$re/i) ? $-[0]-50 : 0; $s=0 if $s<0; print $p, substr($t,$s,140), "\n" }' -- -re="$1"; }

N_FALTA=0
row() { # status regra item evidência
  [ "$1" = FALTA ] && N_FALTA=$((N_FALTA + 1))
  printf '[%s] %s | %s' "$1" "$2" "$3"
  [ -n "${4:-}" ] && printf ' | %s' "$4"
  printf '\n'
}

echo "# Preflight de App Review: $(basename "$(pwd)")"
STACK=""
{ [ -f app.json ] || ls app.config.* >/dev/null 2>&1; } && STACK="$STACK Expo"
[ -f package.json ] && grep -q '"react-native"' package.json && STACK="$STACK ReactNative"
ls -d ./*.xcodeproj ios/*.xcodeproj >/dev/null 2>&1 && STACK="$STACK iOS-nativo"
[ -f pubspec.yaml ] && STACK="$STACK Flutter"
echo "Stack detectado:${STACK:- desconhecido}"
echo

# --- Conta e login -----------------------------------------------------------
LOGIN=$(files 'firebase/auth|@react-native-firebase/auth|FirebaseAuth|firebase_auth|GoogleSignin|google_sign_in|expo-auth-session|supabase\.auth|@clerk/|auth0|createUserWith|signInWith')
if [ -n "$LOGIN" ]; then
  DEL=$(files 'deleteUser|deleteAccount|delete_account|accountDeletion|apagarConta|excluirConta|deletarConta|(apagar|excluir) (os )?meus dados|delete my data|(user|currentUser|u)\.delete\(|excluir (a |minha |sua )?conta|apagar (a |minha |sua )?conta|delete (my |your )?account|eliminar (mi |tu )?cuenta')
  if [ -n "$DEL" ]; then row OK "5.1.1(v)" "Exclusão de conta dentro do app" "$DEL (confirme que apaga no backend e que dá pra chegar no botão SEM assinar: paywall/guards de rota)"
  else row FALTA "5.1.1(v)" "App tem login mas não achei exclusão de conta" "login em: $LOGIN"; fi
else
  row OK "5.1.1(v)" "Sem login detectado: exclusão de conta não se aplica"
fi

SOCIAL=$(files 'react-native-google-signin|GoogleSignin|GIDSignIn|google_sign_in|expo-auth-session/providers/(google|facebook)|FBSDKLoginKit|LoginManager\.logIn|flutter_facebook_auth')
if [ -n "$SOCIAL" ]; then
  APPLE=$(files 'expo-apple-authentication|AuthenticationServices|ASAuthorizationAppleID|sign_in_with_apple|react-native-apple-authentication')
  if [ -n "$APPLE" ]; then row OK "4.8" "Login social com opção equivalente (Sign in with Apple)" "$APPLE"
  else row FALTA "4.8" "Login social sem Sign in with Apple ou opção equivalente" "$SOCIAL"; fi
fi

# --- Compras -----------------------------------------------------------------
IAP=$(files 'react-native-purchases|react-native-iap|expo-iap|SKPaymentQueue|StoreKit|purchases_flutter|in_app_purchase|RevenueCat')
if [ -n "$IAP" ]; then
  RESTORE=$(files 'restorePurchases|restoreTransactions|restoreCompletedTransactions|AppStore\.sync|restore_purchases')
  if [ -n "$RESTORE" ]; then row OK "3.1.1" "Restaurar compras" "$RESTORE"
  else row FALTA "3.1.1" "Tem compra in-app mas não achei 'restaurar compras'" "$IAP"; fi

  PW=$(find . \( -name node_modules -o -name .git -o -name Pods -o -name build -o -name dist -o -name .expo -o -name web-build -o -name coverage -o -name scripts -o -name __tests__ -o -name '*.check.*' \) -prune -o -type f \( -name '*.tsx' -o -name '*.jsx' -o -name '*.ts' -o -name '*.js' -o -name '*.swift' -o -name '*.dart' \) -print 2>/dev/null | grep -iE '(paywall|oferta|offer|subscri|assinatura|assinar|upgrade|premium|cancel)[^/]*$')
  [ -z "$PW" ] && PW=$(grep -rIliE "${EXC[@]}" "${INC[@]}" -- 'paywall' . 2>/dev/null | grep -vE "$LOCKS|package.json" | grep -viE '\.json$|/(i18n|locales?|translations)/')
  if [ -z "$PW" ]; then
    row CONFERIR "3.1.2(c)" "Não achei a tela de paywall pelo nome. Confira: preço total, período, renovação automática, fim do trial, links de Termos e Privacidade"
  else
    PWT=$(echo "$PW" | tr '\n' '\0' | xargs -0 grep -liE 'terms|termos|t[eé]rminos|eula|privacy|privacidade|privacidad|legal' 2>/dev/null | head -3 | sed 's|^\./||' | paste -sd ',' -)
    if [ -n "$PWT" ]; then row CONFERIR "3.1.2(c)" "Telas de venda citam termos/privacidade. Abra cada uma: preço total, período, renovação, fim do trial" "$PWT"
    else row FALTA "3.1.2(c)" "Paywall sem link de Termos (EULA) e Privacidade" "$(echo "$PW" | head -3 | sed 's|^\./||' | paste -sd ',' -)"; fi
  fi
fi

EXT=$(lines 'stripe\.com|checkout\.stripe|@stripe/|paypal|mercadopago|hotmart|kiwify|buy\.stripe' 3)
[ -n "$EXT" ] && row CONFERIR "3.1.1/3.1.3" "Pagamento fora da Apple no app: só pode pra bem físico/serviço fora do app, ou com entitlement/região permitida" "$(echo "$EXT" | head -1)"

# --- Rastreamento e privacidade ----------------------------------------------
TRACK=$(files 'react-native-fbsdk-next|FBSDKCoreKit|FBAudienceNetwork|appsflyer|react-native-adjust|AdjustSdk|google-mobile-ads|GoogleMobileAds|advertisingIdentifier|tiktok-business|applovin|unity-ads')
if [ -n "$TRACK" ]; then
  ATT=$(files 'expo-tracking-transparency|ATTrackingManager|requestTrackingPermission|app_tracking_transparency')
  ATTD=$(files 'NSUserTrackingUsageDescription|userTrackingPermission')
  if [ -n "$ATT" ] && [ -n "$ATTD" ]; then row OK "5.1.2" "ATT presente com texto de permissão" "$ATT. Confira: SDK só coleta IDFA depois da resposta. Em Expo, dependência nativa entra no binário mesmo sem plugin: notas e rótulos têm que refletir isso"
  elif [ -n "$ATT" ]; then row FALTA "5.1.2" "ATT sem NSUserTrackingUsageDescription próprio" "$ATT"
  else row FALTA "5.1.2" "SDK de anúncio/atribuição sem pedido de ATT" "$TRACK"; fi
fi

# texto de permissão: lib presente sem texto próprio = texto genérico do plugin = risco 5.1.1
perm() { # lib regex_da_chave nome
  if grep -qE "\"$1\"" package.json pubspec.yaml Podfile 2>/dev/null; then
    [ -z "$(grep -rIlE "${EXC[@]}" "${INC[@]}" -- "\"?($2)\"?[[:space:]]*:[[:space:]]*[\"']" . 2>/dev/null | head -1)" ] && [ -z "$(grep -rIlE "${EXC[@]}" "${INC[@]}" -- "($2)\"?[[:space:]]*:[[:space:]]*false" . 2>/dev/null | head -1)" ] && row CONFERIR "5.1.1" "$3: usa $1 mas não achei texto de permissão próprio (o padrão genérico costuma ser rejeitado)"
  fi
}
perm expo-camera 'NSCameraUsageDescription|cameraPermission' "Câmera"
perm expo-image-picker 'NSPhotoLibraryUsageDescription|photosPermission' "Fotos"
perm expo-media-library 'NSPhotoLibrary(Add)?UsageDescription|photosPermission|savePhotosPermission' "Fotos"
perm expo-location 'NSLocation(WhenInUse|Always)\w*UsageDescription|locationWhenInUsePermission|locationAlwaysAndWhenInUsePermission' "Localização"
perm expo-contacts 'NSContactsUsageDescription|contactsPermission' "Contatos"
perm expo-calendar 'NSCalendarsUsageDescription|calendarPermission' "Calendário"
perm expo-audio 'NSMicrophoneUsageDescription|microphonePermission|recordAudioAndroid' "Microfone (se grava áudio)"
perm image_picker 'NSPhotoLibraryUsageDescription' "Fotos"
perm camera 'NSCameraUsageDescription' "Câmera"

PERMS=$(grep -rIhoE "${EXC[@]}" --include=*.json --include=*.js --include=*.ts --include=*.plist -- '"?(NS[A-Za-z]+UsageDescription|[a-zA-Z]+Permission)"?[[:space:]]*:[[:space:]]*"[^"]{0,140}"' . 2>/dev/null | sort -u | head -12)
[ -n "$PERMS" ] && { row CONFERIR "5.1.1" "Textos de permissão encontrados: leia cada um, precisa dizer o uso real e concreto"; echo "$PERMS" | sed 's/^/      /'; }

if find . -name 'PrivacyInfo.xcprivacy' -not -path '*/node_modules/*' -not -path '*/Pods/*' 2>/dev/null | grep -q . || [ -n "$(files 'privacyManifests' 1)" ]; then
  row OK "5.1.1" "Privacy manifest declarado"
else
  if [ -n "$(echo "$STACK" | grep Expo)" ]; then row CONFERIR "5.1.1" "Sem ios.privacyManifests no app.json/app.config: o Expo (CNG) gera um padrão e os SDKs trazem os deles. Declare os motivos se o app usa required reason APIs por conta própria; veja se chegou e-mail ITMS-91053"
  else row CONFERIR "5.1.1" "Sem PrivacyInfo.xcprivacy no projeto: o build final precisa declarar as required reason APIs (UserDefaults, file timestamp etc.)"; fi
fi

# --- Pedido de avaliação ------------------------------------------------------
RV=$(grep -rIlE "${EXC[@]}" "${INC[@]}" -- 'requestReview|SKStoreReviewController|InAppReview|in_app_review|react-native-in-app-review' . 2>/dev/null | grep -vE "$LOCKS|package.json" | sed 's|^\./||')
if [ -n "$RV" ]; then
  RVON=$(echo "$RV" | grep -iE 'onboard|quiz|welcome|intro|signup|sign-up|cadastro|paywall' | head -3 | paste -sd ',' -)
  if [ -n "$RVON" ]; then row FALTA "5.6.1/3.2.2(x)" "Pedido de avaliação no onboarding/quiz/paywall: peça só depois de um momento bom de uso" "$RVON"
  else row CONFERIR "5.6.1" "Pedido de avaliação: confira que só dispara depois de uso real e nunca condiciona acesso" "$(echo "$RV" | head -3 | paste -sd ',' -)"; fi
fi

# --- Conteúdo ----------------------------------------------------------------
PH=$(lines 'lorem ipsum|coming soon|em breve|pr[oó]ximamente|placeholder text|test@test|asdf' 20 | grep -vE '^[^:]*/(i18n|locales?|translations|l10n)/' | head -5)
[ -n "$PH" ] && { row CONFERIR "2.1/2.3" "Texto de placeholder ou 'em breve' no app"; echo "$PH" | sed 's/^/      /'; }

HC=$(lines '(lose|perca|perder|emagre[cç]a|queime) [0-9]+ ?(kg|lbs?|pounds|quilos|cm)|(^|[^a-z])cur(e|a|ar)([^a-z]|$)|diagn[oó]stic|clinically|clinicamente|resultados? garantid|guaranteed results?|100% (eficaz|effective)|cientificamente comprovad' 20 | grep -viE 'n[aã]o (é|e|substitui)|nem (é|um)|not an? |nor an? |no es |ni un|no sustituye|BANNED' | head -5)
[ -n "$HC" ] && { row CONFERIR "1.4.1/2.3.14" "Possível promessa de resultado ou alegação de saúde"; echo "$HC" | sed 's/^/      /'; }

AI=$(files 'api\.openai\.com|"openai"|@anthropic-ai|anthropic|openrouter|deepseek|generativelanguage|@google/genai|groq|replicate\.com|mistral')
[ -n "$AI" ] && row CONFERIR "5.1.2(i)/1.2/4.7" "Usa IA de terceiro: consentimento explícito antes de mandar dado pessoal; se o usuário vê conteúdo gerado, precisa de filtro, denunciar e bloquear" "$AI"

NOTIF=$(files 'expo-notifications|UNUserNotificationCenter|firebase_messaging|@react-native-firebase/messaging|OneSignal' 2)
[ -n "$NOTIF" ] && row CONFERIR "4.5.4" "Push: o app funciona sem a permissão? Compare o texto do pedido com TUDO que é agendado; push de venda/oferta exige opt-in próprio" "agenda em: $(files 'scheduleNotificationAsync|UNNotificationRequest|zonedSchedule|presentNotificationAsync' 5)"

WV=$(files 'react-native-webview|WKWebView|webview_flutter' 2)
[ -n "$WV" ] && row CONFERIR "4.2" "Usa WebView: o app não pode ser só um site embrulhado" "$WV"

echo
echo "Só dá pra conferir à mão (ver references/): nicho e diferencial 4.3, prints e ícone 2.3.8/2.3.14,"
echo "rótulos de privacidade x SDKs, classificação etária, conta demo e notas pro revisor 2.1, Google Play (Data safety,"
echo "Health apps declaration, teste fechado), features escondidas/remote config 2.5.19."
echo
echo "Resumo: $N_FALTA item(ns) FALTA."
[ "$N_FALTA" -gt 0 ] && exit 1
exit 0
