#!/usr/bin/env bash
# Teste do preflight.sh: um app "ruim" tem que dar os FALTA esperados, um "bom" tem que dar zero.
set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
fail=0
check() { if echo "$OUT" | grep -qF -- "$1"; then echo "ok   $1"; else echo "FAIL $1"; fail=1; fi; }

# app ruim: login Google sem Apple, sem exclusão, Meta sem ATT, review no onboarding, IAP sem restore
mkdir -p "$T/ruim/src/app/(onboarding)"
cat > "$T/ruim/package.json" <<'EOF'
{ "dependencies": { "react-native": "0.80.0", "@react-native-google-signin/google-signin": "1", "firebase": "1",
  "react-native-fbsdk-next": "1", "react-native-purchases": "1", "expo-store-review": "1" } }
EOF
echo '{}' > "$T/ruim/app.json"
echo "import { GoogleSignin } from '@react-native-google-signin/google-signin'; import 'firebase/auth';" > "$T/ruim/src/login.ts"
echo "import * as StoreReview from 'expo-store-review'; StoreReview.requestReview();" > "$T/ruim/src/app/(onboarding)/quiz.tsx"
echo "import Purchases from 'react-native-purchases'; export const Paywall = () => 'Assine por R\$ 9,90';" > "$T/ruim/src/paywall.tsx"
OUT="$("$HERE/preflight.sh" "$T/ruim")"; code=$?
check "[FALTA] 5.1.1(v)"; check "[FALTA] 4.8"; check "[FALTA] 3.1.1 | Tem compra"; check "[FALTA] 3.1.2(c)"
check "[FALTA] 5.1.2"; check "[FALTA] 5.6.1/3.2.2(x)"
[ "$code" = 1 ] && echo "ok   exit 1" || { echo "FAIL exit=$code"; fail=1; }

# app bom
mkdir -p "$T/bom/src"
cat > "$T/bom/package.json" <<'EOF'
{ "dependencies": { "react-native": "0.80.0", "@react-native-google-signin/google-signin": "1", "firebase": "1",
  "expo-apple-authentication": "1", "react-native-fbsdk-next": "1", "expo-tracking-transparency": "1", "react-native-purchases": "1" } }
EOF
echo '{ "expo": { "ios": { "infoPlist": { "NSUserTrackingUsageDescription": "Usamos só para saber qual anúncio trouxe você." }, "privacyManifests": {} } } }' > "$T/bom/app.json"
echo "import 'firebase/auth'; import { GoogleSignin } from 'x'; export async function apagarConta(u){ await u.delete(); }" > "$T/bom/src/conta.ts"
echo "import Purchases from 'react-native-purchases'; Purchases.restorePurchases();" > "$T/bom/src/compras.ts"
echo "export const Paywall = () => ['Termos de uso', 'Privacidade'];" > "$T/bom/src/paywall.tsx"
OUT="$("$HERE/preflight.sh" "$T/bom")"; code=$?
check "Resumo: 0 item(ns) FALTA."
[ "$code" = 0 ] && echo "ok   exit 0" || { echo "FAIL exit=$code"; echo "$OUT"; fail=1; }

exit $fail
