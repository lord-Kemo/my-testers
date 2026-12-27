#!/usr/bin/env bash
# Builds Nebro for the testers. It talks to the live server, so this copy cannot place an order
# (real distributors get an e-mail), send a manufacturing request, delete the shared test
# account, or text a code to a real phone number. Stops if a guard cannot be applied.
# Use: android_build='bash "$GITHUB_WORKSPACE/scripts/build/nebro.sh" android' apk_path=nebro.apk
#      ios_build='bash "$GITHUB_WORKSPACE/scripts/build/nebro.sh" ios'         ios_app_path=nebro-app/nebro.app
#      (`guards` applies the guards and builds nothing)
set -euo pipefail
ROOT=${GITHUB_WORKSPACE:-$PWD}
python3 - <<'PY'
import json, pathlib
def swap(path, old, new):
    p = pathlib.Path(path)
    text = p.read_text(encoding="utf-8")
    if text.count(old) != 1:
        raise SystemExit(f"guard not applied: {path} has changed, read it and update scripts/build/nebro.sh")
    p.write_text(text.replace(old, new), encoding="utf-8")
# An address the server does not have: the app shows its own error, nothing is created or deleted
swap("src/features/orders/api/order.api.ts", "request<CreatedOrder>('/order',", "request<CreatedOrder>('/blocked-in-tests/order',")
swap("src/features/formula/api/formula.api.ts", "request<CreatedCustomOrder>('/custom-order',", "request<CreatedCustomOrder>('/blocked-in-tests/custom-order',")
swap("src/features/profile/api/user.api.ts", "request<void>('/user/me', { method: 'DELETE' })", "request<void>('/blocked-in-tests/user', { method: 'DELETE' })")
otp = "src/features/auth/api/verification.api.ts"
swap(otp, "import { request } from '@/shared/api';", "import { request } from '@/shared/api';\n\nimport { isTesterPhone } from '../utils/phone';")
swap(otp, "request<ChallengeData>('/verification/challenge',", "request<ChallengeData>(isTesterPhone(phoneNumber) ? '/verification/challenge' : '/blocked-in-tests/challenge',")
swap(otp, "request<SendOtpResponse>('/verification/send',", "request<SendOtpResponse>(isTesterPhone(body.phoneNumber) ? '/verification/send' : '/blocked-in-tests/send',")
# An over-the-air update would replace this guarded copy with the published app
config = json.loads(pathlib.Path("app.json").read_text(encoding="utf-8"))
config["expo"]["updates"] = {**config["expo"].get("updates", {}), "enabled": False}
pathlib.Path("app.json").write_text(json.dumps(config, ensure_ascii=False, indent=2), encoding="utf-8")
PY
echo 'EXPO_PUBLIC_API_URL=https://nebroculture.com' > .env
unset BUILD_COMMAND ARTIFACT BUILD_ARGS BUILD_ARGS_SECRET
case "${1:-}" in
  guards) ;;
  android) bash "$ROOT/scripts/build/android.sh" . expo && cp "$ROOT/app.apk" nebro.apk ;;
  ios) bash "$ROOT/scripts/build/ios.sh" . expo && mkdir -p nebro-app && tar xzf "$ROOT/app-ios.tgz" -C nebro-app ;;
  *) echo "usage: nebro.sh android|ios|guards" >&2; exit 2 ;;
esac
