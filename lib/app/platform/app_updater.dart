import 'package:auto_updater/auto_updater.dart';
import 'package:flutter/foundation.dart';

/// Проверка обновлений вручную (пункт меню «Проверить обновления…»). Фоновые проверки при запуске и раз в
/// несколько часов делает сам Sparkle по настройкам в `macos/Runner/Info.plist` (ADR-0010).
abstract interface class AppUpdater {
  Future<void> checkNow();
}

/// Реализация на Sparkle 2 через плагин `auto_updater`; вне macOS ничего не делает.
/// Адрес ленты (`SUFeedURL`) и публичный ключ подписи (`SUPublicEDKey`) берутся из Info.plist собранного `.app`.
class SparkleAppUpdater implements AppUpdater {
  SparkleAppUpdater({TargetPlatform? platform, Future<void> Function()? check})
    : _platform = platform ?? defaultTargetPlatform,
      _check = check ?? _checkWithDialog;

  final TargetPlatform _platform;
  final Future<void> Function() _check;

  static Future<void> _checkWithDialog() => autoUpdater.checkForUpdates(inBackground: false);

  @override
  Future<void> checkNow() async {
    if (_platform != TargetPlatform.macOS) {
      return;
    }
    try {
      await _check();
    } on Object catch (error) {
      // Сборка без Sparkle (запуск из `flutter run` в отладке) не должна ронять приложение.
      debugPrint('Проверка обновлений не удалась: $error');
    }
  }
}

/// Пустой вариант для тестов и платформ без обновлений.
class NoAppUpdater implements AppUpdater {
  const NoAppUpdater();

  @override
  Future<void> checkNow() async {}
}
