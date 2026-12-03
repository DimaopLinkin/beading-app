#!/usr/bin/env bash
# Сборка и запуск «Канители» одной командой: стрелками выбираете действие и платформу.
#   scripts/kanitel.sh                 — интерактивно
#   scripts/kanitel.sh build macos     — без меню (build|run, ios|macos; для run ios спросит устройство)
#   scripts/kanitel.sh release         — выпуск обновления для Mac (Sparkle): сборка + zip + подпись + appcast.xml (см. docs/release.md)
# Всегда --release (macOS только arm64). Результат сборки копируется в artifacts/ (в git не попадает):
#   artifacts/beading-v<версия из pubspec>.app  (macOS, ad-hoc подпись) + .dmg для передачи на другой Mac
#   artifacts/beading-v<версия из pubspec>.ipa  (iPhone)
# Параметры Supabase берутся из config/supabase.json (в git нет, образец: config/supabase.example.json).
# Работает на bash 3.2 (системный macOS), без внешних зависимостей кроме flutter.
set -euo pipefail
cd "$(dirname "$0")/.."

CONFIG=config/supabase.json
ARTIFACTS=artifacts

# menu "Заголовок" "пункт 1" "пункт 2" ...  →  номер выбранного пункта (с 0) в $MENU_CHOICE
menu() {
  local title=$1; shift
  local items=("$@") count=$# sel=0 key rest i
  printf '\n%s\n' "$title" >&2
  while true; do
    for ((i = 0; i < count; i++)); do
      if [ "$i" -eq "$sel" ]; then printf '  \033[7m▸ %s\033[0m\n' "${items[$i]}" >&2
      else printf '    %s\n' "${items[$i]}" >&2; fi
    done
    IFS= read -rsn1 key </dev/tty
    if [ "$key" = $'\033' ]; then
      read -rsn2 -t 1 rest </dev/tty || rest=''
      case "$rest" in
        '[A') sel=$(((sel + count - 1) % count)) ;;
        '[B') sel=$(((sel + 1) % count)) ;;
      esac
    elif [ -z "$key" ]; then
      MENU_CHOICE=$sel
      return
    elif [ "$key" = q ]; then
      echo 'Отмена.' >&2; exit 130
    fi
    printf '\033[%dA' "$count" >&2
  done
}

# Есть ли несохранённые правки в исходниках. Файлы, которые сама сборка пересоздаёт (Pods-интеграция Flutter/CocoaPods
# в macos/ и ios/), не считаются; ALLOW_DIRTY=1 отключает проверку совсем.
dirty() {
  [ "${ALLOW_DIRTY:-0}" != 1 ] || return 1
  [ -n "$(git status --porcelain --untracked-files=no -- . ':!macos/Flutter' ':!macos/Runner.xcodeproj' ':!macos/Runner.xcworkspace' ':!macos/Podfile.lock' ':!ios/Flutter' ':!ios/Runner.xcodeproj' ':!ios/Runner.xcworkspace' 2>/dev/null)" ]
}

die() { echo "Ошибка: $*" >&2; exit 1; }
command -v flutter >/dev/null || die 'flutter не найден в PATH'

# --bump: перед сборкой поднять номер сборки (число после «+» в pubspec), закоммитить и запушить в текущую ветку.
# Номер сборки (CFBundleVersion) один на версию приложения и растёт только так; Sparkle сравнивает именно его.
BUMP=0; ARGS=()
for a in "$@"; do if [ "$a" = --bump ]; then BUMP=1; else ARGS+=("$a"); fi; done
set -- ${ARGS[@]+"${ARGS[@]}"}
if [ "$BUMP" = 1 ]; then
  ! dirty || die '--bump: в рабочей копии есть несохранённые правки, сначала закоммитьте их'
  CUR=$(sed -n 's/^version:[[:space:]]*[^+]*+\([0-9][0-9]*\)[[:space:]]*$/\1/p' pubspec.yaml | head -1)
  [ -n "$CUR" ] || die '--bump: в pubspec.yaml нет версии вида X.Y.Z+N'
  sed -i.bak -E "s/^(version:[[:space:]]*[^+]*\+)[0-9]+/\1$((CUR + 1))/" pubspec.yaml && rm -f pubspec.yaml.bak
  git add pubspec.yaml
  git commit -q -m "Номер сборки $((CUR + 1))"
  git push -q -u origin HEAD
  echo "✓ Номер сборки: $((CUR + 1)) (закоммичен и запушен в $(git rev-parse --abbrev-ref HEAD))"
fi

VERSION=$(sed -n 's/^version:[[:space:]]*//p' pubspec.yaml | head -1 | tr -d '[:space:]')
[ -n "$VERSION" ] || die 'не нашёл version в pubspec.yaml'
SUFFIX="beading-v$VERSION"

ACTION=${1:-}; PLATFORM=${2:-}
if [ -z "$ACTION" ]; then
  menu 'Что делаем? (↑↓ выбрать, Enter подтвердить, q выйти)' 'Запустить (run)' 'Собрать (build)'
  case $MENU_CHOICE in 0) ACTION=run ;; *) ACTION=build ;; esac
fi
if [ -z "$PLATFORM" ] && [ "$ACTION" != release ]; then
  menu 'Платформа' 'iPhone' 'Mac (macOS)'
  case $MENU_CHOICE in 0) PLATFORM=ios ;; *) PLATFORM=macos ;; esac
fi
case $ACTION in run | build | release) ;; *) die "действие: build, run или release, а не '$ACTION'" ;; esac
if [ "$ACTION" = release ]; then
  [ -z "$PLATFORM" ] || [ "$PLATFORM" = macos ] || die 'release бывает только для macos'
  PLATFORM=macos
fi
case $PLATFORM in ios | macos) ;; *) die "платформа: ios или macos, а не '$PLATFORM'" ;; esac

# Параметры сборки: Supabase из gitignored-файла, без него сборка работает без синхронизации.
DEFINES=()
if [ -f "$CONFIG" ]; then
  DEFINES=(--dart-define-from-file="$CONFIG")
else
  echo "⚠ Нет $CONFIG: соберу без синхронизации. Образец: config/supabase.example.json" >&2
fi

# Отпечаток генерации схем (ADR-0009): короткий хэш коммита; «+dirty», если в рабочей копии есть правки.
GIT_SHA=$(git rev-parse --short=10 HEAD 2>/dev/null || true)
if [ -n "$GIT_SHA" ] && dirty; then GIT_SHA="$GIT_SHA+dirty"; fi
[ -z "$GIT_SHA" ] || DEFINES+=(--dart-define=GIT_SHA="$GIT_SHA")

# Кодогенерация drift (в git не лежит): нужна после чистого клона.
if ! ls lib/data/db/*.g.dart >/dev/null 2>&1 && ! find lib/data/db -name '*.g.dart' 2>/dev/null | grep -q .; then
  echo '→ Первый запуск: scripts/setup.sh'
  scripts/setup.sh
fi

if [ "$ACTION" = run ]; then
  if [ "$PLATFORM" = macos ]; then
    exec flutter run --release -d macos ${DEFINES[@]+"${DEFINES[@]}"}
  fi
  IDS=(); NAMES=()
  while IFS= read -r line; do
    case $line in *'• ios •'* | *'• ios'*) ;; *) continue ;; esac
    case $line in *simulator*) continue ;; esac
    NAMES+=("$(echo "$line" | awk -F' • ' '{print $1 " (" $4 ")"}')")
    IDS+=("$(echo "$line" | awk -F' • ' '{print $2}')")
  done < <(flutter devices 2>/dev/null | grep '•' || true)
  [ ${#IDS[@]} -gt 0 ] || die 'iPhone не найден: подключите кабелем, разблокируйте, нажмите «Доверять» (flutter devices)'
  if [ ${#IDS[@]} -eq 1 ]; then DEVICE=${IDS[0]}
  else menu 'Устройство' "${NAMES[@]}"; DEVICE=${IDS[$MENU_CHOICE]}; fi
  exec flutter run --release -d "$DEVICE" ${DEFINES[@]+"${DEFINES[@]}"}
fi

mkdir -p "$ARTIFACTS"
if [ "$PLATFORM" = macos ]; then
  # Чистим старые .app: раньше `find | head -1` мог взять устаревший .app (другое имя продукта, прошлая сборка).
  PRODUCTS=build/macos/Build/Products/Release
  rm -rf "$PRODUCTS"/*.app
  flutter build macos --release ${DEFINES[@]+"${DEFINES[@]}"}
  APP="$PRODUCTS/beading.app"
  [ -d "$APP" ] || die "не нашёл $APP (содержимое: $(ls "$PRODUCTS" 2>/dev/null | tr '\n' ' '))"
  OUT="$ARTIFACTS/$SUFFIX.app"
  rm -rf "$OUT"; ditto "$APP" "$OUT"
  # Версия внутри собранного .app должна совпасть с pubspec, иначе упаковали не то.
  BUILT=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' "$OUT/Contents/Info.plist")
  [ "$BUILT" = "${VERSION%%+*}" ] || die "в .app версия $BUILT, а в pubspec ${VERSION%%+*}"
  # Публичный ключ подписи обновлений (Sparkle, EdDSA) лежит в связке ключей Mac. В git его нет: подставляем в Info.plist
  # собранного .app. Без ключа приложение соберётся, но обновляться само не сможет.
  sparkle_tool() {  # sparkle_tool <имя> — путь к утилите из пакета Sparkle (после первой сборки лежит в macos/Pods/Sparkle/bin)
    local d
    for d in "${SPARKLE_BIN:-}" macos/Pods/Sparkle/bin; do
      if [ -n "$d" ] && [ -x "$d/$1" ]; then echo "$d/$1"; return 0; fi
    done
    return 1
  }
  ED_KEY=''
  if GEN=$(sparkle_tool generate_keys); then ED_KEY=$("$GEN" -p 2>/dev/null || true); fi
  if [ -n "$ED_KEY" ]; then
    /usr/libexec/PlistBuddy -c "Delete :SUPublicEDKey" "$OUT/Contents/Info.plist" 2>/dev/null || true
    /usr/libexec/PlistBuddy -c "Add :SUPublicEDKey string $ED_KEY" "$OUT/Contents/Info.plist"
    echo '✓ Ключ обновлений (SUPublicEDKey) добавлен в Info.plist'
  elif [ "$ACTION" = release ]; then
    die 'нет ключа подписи обновлений: один раз выполните generate_keys (docs/release.md, «Обновления Sparkle»)'
  else
    echo '⚠ Ключ обновлений не найден: эта сборка не сможет обновляться сама (docs/release.md, «Обновления Sparkle»)' >&2
  fi
  BUILD_NUMBER=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleVersion' "$OUT/Contents/Info.plist")
  [ "$BUILD_NUMBER" = "${VERSION#*+}" ] || die "в .app номер сборки $BUILD_NUMBER, а в pubspec ${VERSION#*+}"
  # Номер 1 был у версии 0.7.0 (без Sparkle): обновление найдётся, только если номер выше. Поднимайте --bump.
  if [ "$ACTION" = release ] && [ "$BUILD_NUMBER" -le 1 ]; then die 'номер сборки должен быть больше 1: scripts/kanitel.sh release --bump'; fi
  if [ "$ACTION" = release ] && dirty; then
    die 'в рабочей копии есть несохранённые правки: релиз собирайте с чистого коммита, на который ставится тег'
  fi
  # Переподписываем ad-hoc: сборка с рабочей командой Apple Development запускается только на Mac,
  # внесённых в эту команду, на другом Mac (у Насти) значок перечёркнут. Ad-hoc подпись работает на любом
  # Apple Silicon Mac после снятия карантина. Сессия Supabase лежит в обычной связке, ей команда не нужна.
  rm -f "$OUT/Contents/embedded.provisionprofile"
  # Вложенный код подписываем изнутри наружу и без прав приложения: у служб Sparkle (XPC) свои права, а общий
  # --deep раздал бы им песочницу приложения и сломал установку обновлений.
  while IFS= read -r nested; do
    codesign --force --sign - --timestamp=none --preserve-metadata=identifier,entitlements,flags "$nested"
  done < <(find "$OUT/Contents" -depth \( \( -type d \( -name '*.xpc' -o -name '*.app' -o -name '*.framework' \) \) \
    -o \( -type f \( -name Autoupdate -o -name '*.dylib' \) \) \))
  codesign --force --options runtime --timestamp=none \
    --entitlements macos/Runner/Release.entitlements --sign - "$OUT"
  codesign --verify --deep --strict "$OUT" || die 'ad-hoc подпись не прошла проверку'
  # Образ диска, а не zip: мессенджеры и облака при распаковке zip теряют право на запуск и ломают подпись.
  DMG="$ARTIFACTS/$SUFFIX.dmg"
  rm -f "$DMG"
  # В образе: приложение, ярлык «Applications» для установки перетаскиванием и README с командой снятия карантина.
  STAGE=$(mktemp -d)
  ditto "$OUT" "$STAGE/$SUFFIX.app"
  ln -s /Applications "$STAGE/Applications"
  cat > "$STAGE/README.txt" <<README
Установка «Канители»

1. Перетащите $SUFFIX.app на папку Applications рядом.
2. Откройте Терминал и выполните (скопируйте и вставьте целиком), один раз:

xattr -dr com.apple.quarantine /Applications/$SUFFIX.app

3. Запускайте приложение из «Программ». Если macOS всё равно ругается:
   правая кнопка по приложению → Открыть.
README
  hdiutil create -quiet -volname "Канитель" -srcfolder "$STAGE" -ov -format UDZO "$DMG"
  rm -rf "$STAGE"
  MOUNT_CHECK=$(mktemp -d)
  hdiutil attach -quiet -nobrowse -readonly -mountpoint "$MOUNT_CHECK" "$DMG"
  IN_DMG=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' "$MOUNT_CHECK/$SUFFIX.app/Contents/Info.plist" || true)
  hdiutil detach -quiet "$MOUNT_CHECK" || true
  [ "$IN_DMG" = "${VERSION%%+*}" ] || die "в dmg версия '$IN_DMG', а в pubspec ${VERSION%%+*}"
  echo "✓ Версия в dmg: $IN_DMG"
  echo "→ Для другого Mac передайте $DMG: открыть, перетащить приложение на Applications, затем команду из README.txt в образе"
  echo "  (xattr -dr com.apple.quarantine /Applications/$SUFFIX.app)"

  if [ "$ACTION" = release ]; then
    # Обновление для Sparkle: zip приложения (ditto сохраняет права на запуск), его подпись и appcast.xml с одной записью.
    # Лента лежит в GitHub Release как appcast.xml, SUFeedURL в Info.plist ведёт на releases/latest/download/appcast.xml.
    SIGN=$(sparkle_tool sign_update) || die 'не нашёл sign_update (macos/Pods/Sparkle/bin или $SPARKLE_BIN)'
    TAG="v${VERSION%%+*}"
    REMOTE=$(git remote get-url origin | sed -E 's#^(git@github\.com:|https://github\.com/)##; s#\.git$##')
    UPD_DIR="$ARTIFACTS/release-$TAG"
    rm -rf "$UPD_DIR"; mkdir -p "$UPD_DIR/stage"
    ZIP_NAME="$SUFFIX-macos.zip"
    ditto "$OUT" "$UPD_DIR/stage/beading.app"
    ditto -c -k --sequesterRsrc --keepParent "$UPD_DIR/stage/beading.app" "$UPD_DIR/$ZIP_NAME"
    rm -rf "$UPD_DIR/stage"
    SIGNATURE=$("$SIGN" "$UPD_DIR/$ZIP_NAME") || die 'sign_update не сработал (ключ в связке ключей?)'
    cat > "$UPD_DIR/appcast.xml" <<APPCAST
<?xml version="1.0" encoding="utf-8"?>
<rss version="2.0" xmlns:sparkle="http://www.andymatuschak.org/xml-namespaces/sparkle">
  <channel>
    <title>Канитель</title>
    <item>
      <title>Версия ${VERSION%%+*}</title>
      <pubDate>$(LC_ALL=C date -u '+%a, %d %b %Y %H:%M:%S +0000')</pubDate>
      <sparkle:version>$BUILD_NUMBER</sparkle:version>
      <sparkle:shortVersionString>${VERSION%%+*}</sparkle:shortVersionString>
      <sparkle:minimumSystemVersion>26.0</sparkle:minimumSystemVersion>
      <sparkle:fullReleaseNotesLink>https://github.com/$REMOTE/releases/tag/$TAG</sparkle:fullReleaseNotesLink>
      <enclosure url="https://github.com/$REMOTE/releases/download/$TAG/$ZIP_NAME" type="application/octet-stream" $SIGNATURE/>
    </item>
  </channel>
</rss>
APPCAST
    cp "$DMG" "$UPD_DIR/"
    echo "✓ Для обновлений: $UPD_DIR/{$ZIP_NAME,appcast.xml,$(basename "$DMG")}"
    echo "  Дальше (релиз $TAG с заметками уже создан в GitHub): gh release upload $TAG $UPD_DIR/$ZIP_NAME $UPD_DIR/appcast.xml $UPD_DIR/$(basename "$DMG") --clobber"
  fi
else
  flutter build ios --release ${DEFINES[@]+"${DEFINES[@]}"}
  APP=build/ios/iphoneos/Runner.app
  [ -d "$APP" ] || die 'не нашёл build/ios/iphoneos/Runner.app'
  OUT="$ARTIFACTS/$SUFFIX.ipa"
  TMP=$(mktemp -d); mkdir "$TMP/Payload"; ditto "$APP" "$TMP/Payload/Runner.app"
  rm -f "$OUT"; (cd "$TMP" && zip -qry "$OLDPWD/$OUT" Payload); rm -rf "$TMP"
fi
echo "✓ Готово: $OUT"
