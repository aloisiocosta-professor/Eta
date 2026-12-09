#!/usr/bin/env bash
# Usage: bash scripts/install-standard-android.sh APK [ADB_SERIAL]
set -euo pipefail
apk=${1:-}
if [[ -z "$apk" || ! -f "$apk" ]]; then
  echo 'Informe um APK existente: bash scripts/install-standard-android.sh APK [SERIAL]' >&2
  exit 2
fi
command -v adb >/dev/null || { echo 'ADB não encontrado no PATH.' >&2; exit 2; }
args=()
if [[ -n "${2:-}" ]]; then args=(-s "$2"); fi
adb "${args[@]}" get-state >/dev/null
sdk=$(adb "${args[@]}" shell getprop ro.build.version.sdk | tr -d '\r\n')
abis=$(adb "${args[@]}" shell getprop ro.product.cpu.abilist | tr -d '\r\n')
[[ "$sdk" =~ ^[0-9]+$ ]] && (( sdk >= 34 )) || {
  echo 'O Eta exige Android 14 (API 34) ou superior.' >&2; exit 1;
}
[[ ",$abis," == *,arm64-v8a,* ]] || {
  echo 'Este APK exige suporte a arm64-v8a.' >&2; exit 1;
}
echo "Compatibilidade básica: API $sdk; ABIs $abis."
# Preserve existing data; a signature mismatch must fail rather than uninstall.
adb "${args[@]}" install -r "$apk"
package=io.github.mangi.eta
adb "${args[@]}" shell pm path "$package"
component=$(adb "${args[@]}" shell cmd package resolve-activity --brief \
  -a android.intent.action.MAIN -c android.intent.category.LAUNCHER "$package" | tr -d '\r' | tail -n 1)
[[ "$component" == "$package/"* ]] || { echo 'Atividade inicial não encontrada.' >&2; exit 1; }
adb "${args[@]}" shell am start -W -n "$component"
# Open Android's own chooser; permissions and default assistant remain user choices.
adb "${args[@]}" shell am start -W -a android.settings.VOICE_INPUT_SETTINGS || \
  adb "${args[@]}" shell am start -W -a android.settings.MANAGE_DEFAULT_APPS_SETTINGS
echo 'Escolha Eta como assistente digital e configure o provedor no aplicativo.'
