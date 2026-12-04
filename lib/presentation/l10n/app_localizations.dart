import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('ru')];

  /// Название приложения
  ///
  /// In ru, this message translates to:
  /// **'Канитель'**
  String get appTitle;

  /// Заголовок главного экрана со списком проектов
  ///
  /// In ru, this message translates to:
  /// **'Мои работы'**
  String get libraryTitle;

  /// Заголовок экрана настроек и подпись кнопки открытия настроек
  ///
  /// In ru, this message translates to:
  /// **'Настройки'**
  String get settingsTitle;

  /// No description provided for @settingsSectionAppearance.
  ///
  /// In ru, this message translates to:
  /// **'Оформление'**
  String get settingsSectionAppearance;

  /// No description provided for @settingsThemeLabel.
  ///
  /// In ru, this message translates to:
  /// **'Тема'**
  String get settingsThemeLabel;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In ru, this message translates to:
  /// **'Как в системе'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In ru, this message translates to:
  /// **'Светлая'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In ru, this message translates to:
  /// **'Тёмная'**
  String get settingsThemeDark;

  /// No description provided for @settingsSectionWork.
  ///
  /// In ru, this message translates to:
  /// **'Работа'**
  String get settingsSectionWork;

  /// No description provided for @settingsKeepScreenAwake.
  ///
  /// In ru, this message translates to:
  /// **'Не гасить экран'**
  String get settingsKeepScreenAwake;

  /// No description provided for @settingsSymbolMode.
  ///
  /// In ru, this message translates to:
  /// **'Символы на схеме'**
  String get settingsSymbolMode;

  /// No description provided for @settingsDefaultBrand.
  ///
  /// In ru, this message translates to:
  /// **'Производитель бисера'**
  String get settingsDefaultBrand;

  /// No description provided for @settingsDefaultFlossBrand.
  ///
  /// In ru, this message translates to:
  /// **'Производитель мулине'**
  String get settingsDefaultFlossBrand;

  /// No description provided for @settingsSectionData.
  ///
  /// In ru, this message translates to:
  /// **'Данные'**
  String get settingsSectionData;

  /// No description provided for @settingsBackup.
  ///
  /// In ru, this message translates to:
  /// **'Резервная копия'**
  String get settingsBackup;

  /// No description provided for @settingsSync.
  ///
  /// In ru, this message translates to:
  /// **'Синхронизация'**
  String get settingsSync;

  /// No description provided for @settingsSyncOff.
  ///
  /// In ru, this message translates to:
  /// **'Не настроена в этой сборке'**
  String get settingsSyncOff;

  /// No description provided for @syncAccount.
  ///
  /// In ru, this message translates to:
  /// **'Аккаунт'**
  String get syncAccount;

  /// No description provided for @syncEmail.
  ///
  /// In ru, this message translates to:
  /// **'Почта'**
  String get syncEmail;

  /// No description provided for @syncPassword.
  ///
  /// In ru, this message translates to:
  /// **'Пароль'**
  String get syncPassword;

  /// No description provided for @syncSignIn.
  ///
  /// In ru, this message translates to:
  /// **'Войти'**
  String get syncSignIn;

  /// No description provided for @syncSignOut.
  ///
  /// In ru, this message translates to:
  /// **'Выйти'**
  String get syncSignOut;

  /// No description provided for @syncNow.
  ///
  /// In ru, this message translates to:
  /// **'Синхронизировать сейчас'**
  String get syncNow;

  /// No description provided for @syncSignedOutHint.
  ///
  /// In ru, this message translates to:
  /// **'Войдите, чтобы работы, прогресс и запас ниток были на всех ваших устройствах. Без входа приложение работает как раньше.'**
  String get syncSignedOutHint;

  /// No description provided for @syncBusy.
  ///
  /// In ru, this message translates to:
  /// **'Синхронизируем…'**
  String get syncBusy;

  /// No description provided for @syncNever.
  ///
  /// In ru, this message translates to:
  /// **'Ещё не синхронизировалось'**
  String get syncNever;

  /// No description provided for @syncUpdatedAt.
  ///
  /// In ru, this message translates to:
  /// **'Обновлено в {time}'**
  String syncUpdatedAt(String time);

  /// No description provided for @syncProblemInvalidCredentials.
  ///
  /// In ru, this message translates to:
  /// **'Неверная почта или пароль'**
  String get syncProblemInvalidCredentials;

  /// No description provided for @syncProblemOffline.
  ///
  /// In ru, this message translates to:
  /// **'Нет сети. Приложение работает без синхронизации, изменения отправятся позже.'**
  String get syncProblemOffline;

  /// No description provided for @syncProblemServer.
  ///
  /// In ru, this message translates to:
  /// **'Сервер синхронизации не отвечает. Возможно, он на паузе.'**
  String get syncProblemServer;

  /// No description provided for @syncProblemOwnerMismatch.
  ///
  /// In ru, this message translates to:
  /// **'На устройстве данные другого аккаунта. Войдите под прежним аккаунтом.'**
  String get syncProblemOwnerMismatch;

  /// No description provided for @syncProblemNeedsAppUpdate.
  ///
  /// In ru, this message translates to:
  /// **'На другом устройстве версия новее. Обновите приложение, чтобы получить все данные.'**
  String get syncProblemNeedsAppUpdate;

  /// No description provided for @syncReplaceLocal.
  ///
  /// In ru, this message translates to:
  /// **'Заменить данные на устройстве'**
  String get syncReplaceLocal;

  /// No description provided for @syncReplaceLocalHint.
  ///
  /// In ru, this message translates to:
  /// **'Данные этого устройства пропадут, придут данные вошедшего аккаунта'**
  String get syncReplaceLocalHint;

  /// No description provided for @syncReplaceLocalConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Проекты и запасы на этом устройстве будут заменены данными вошедшего аккаунта. Данные другого аккаунта на сервере не изменятся. Это нельзя отменить.'**
  String get syncReplaceLocalConfirm;

  /// No description provided for @syncReplaceLocalAction.
  ///
  /// In ru, this message translates to:
  /// **'Заменить'**
  String get syncReplaceLocalAction;

  /// No description provided for @syncCancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get syncCancel;

  /// No description provided for @syncProblemFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не получилось синхронизировать. Попробуйте ещё раз.'**
  String get syncProblemFailed;

  /// No description provided for @settingsSoon.
  ///
  /// In ru, this message translates to:
  /// **'Скоро'**
  String get settingsSoon;

  /// Пункт настроек: отдать все проекты одним файлом
  ///
  /// In ru, this message translates to:
  /// **'Создать резервную копию'**
  String get settingsBackupCreate;

  /// Пункт настроек: импорт файла .biser
  ///
  /// In ru, this message translates to:
  /// **'Восстановить из файла'**
  String get settingsRestore;

  /// Действие над проектом: отправить файл .biser
  ///
  /// In ru, this message translates to:
  /// **'Поделиться файлом'**
  String get projectShareFile;

  /// Действие над схемой: открыть её в мастере «Схема из картинки» и изменить
  ///
  /// In ru, this message translates to:
  /// **'Изменить в генераторе'**
  String get projectEditInGenerator;

  /// Действие над схемой: показать, какой версией и с какими параметрами она создана (T105)
  ///
  /// In ru, this message translates to:
  /// **'Сведения о генерации'**
  String get projectGenerationInfo;

  /// No description provided for @generationInfoNone.
  ///
  /// In ru, this message translates to:
  /// **'О создании этой схемы ничего не записано: она сделана не в генераторе или до того, как приложение стало запоминать версию.'**
  String get generationInfoNone;

  /// No description provided for @generationInfoUnknownVersion.
  ///
  /// In ru, this message translates to:
  /// **'Схема создана до того, как приложение стало запоминать версию генератора. Параметры сохранены, их можно открыть через «Изменить в генераторе».'**
  String get generationInfoUnknownVersion;

  /// No description provided for @generationInfoApp.
  ///
  /// In ru, this message translates to:
  /// **'Приложение: {value}'**
  String generationInfoApp(String value);

  /// No description provided for @generationInfoCommit.
  ///
  /// In ru, this message translates to:
  /// **'Сборка: {value}'**
  String generationInfoCommit(String value);

  /// No description provided for @generationInfoAlgo.
  ///
  /// In ru, this message translates to:
  /// **'Версия генератора: {value}'**
  String generationInfoAlgo(int value);

  /// No description provided for @generationInfoConfig.
  ///
  /// In ru, this message translates to:
  /// **'Параметры: {value}'**
  String generationInfoConfig(String value);

  /// No description provided for @generationInfoPhoto.
  ///
  /// In ru, this message translates to:
  /// **'Фото: {value}'**
  String generationInfoPhoto(String value);

  /// No description provided for @generationInfoSummary.
  ///
  /// In ru, this message translates to:
  /// **'Размер {columns} × {rows}, цветов до {colors}'**
  String generationInfoSummary(int columns, String rows, int colors);

  /// No description provided for @generationInfoNote.
  ///
  /// In ru, this message translates to:
  /// **'Так схема была создана. Правки руками после этого здесь не видны.'**
  String get generationInfoNote;

  /// No description provided for @generationInfoRowsAuto.
  ///
  /// In ru, this message translates to:
  /// **'по фото'**
  String get generationInfoRowsAuto;

  /// No description provided for @ok.
  ///
  /// In ru, this message translates to:
  /// **'Понятно'**
  String get ok;

  /// No description provided for @importConfirmTitle.
  ///
  /// In ru, this message translates to:
  /// **'В файле проектов: {count}'**
  String importConfirmTitle(int count);

  /// No description provided for @importConflictsNote.
  ///
  /// In ru, this message translates to:
  /// **'Уже есть в библиотеке: {count}'**
  String importConflictsNote(int count);

  /// No description provided for @importAction.
  ///
  /// In ru, this message translates to:
  /// **'Добавить в библиотеку'**
  String get importAction;

  /// No description provided for @importAsNew.
  ///
  /// In ru, this message translates to:
  /// **'Добавить как новые'**
  String get importAsNew;

  /// No description provided for @importSkipExisting.
  ///
  /// In ru, this message translates to:
  /// **'Пропустить уже существующие'**
  String get importSkipExisting;

  /// No description provided for @importDoneTitle.
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get importDoneTitle;

  /// No description provided for @importDoneBody.
  ///
  /// In ru, this message translates to:
  /// **'Добавлено проектов: {added}. Пропущено: {skipped}.'**
  String importDoneBody(int added, int skipped);

  /// No description provided for @transferFailedGeneric.
  ///
  /// In ru, this message translates to:
  /// **'Не получилось. Попробуйте ещё раз.'**
  String get transferFailedGeneric;

  /// No description provided for @settingsAbout.
  ///
  /// In ru, this message translates to:
  /// **'О приложении'**
  String get settingsAbout;

  /// No description provided for @settingsSaveFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить настройку. Попробуй ещё раз.'**
  String get settingsSaveFailed;

  /// No description provided for @aboutTitle.
  ///
  /// In ru, this message translates to:
  /// **'О приложении'**
  String get aboutTitle;

  /// No description provided for @aboutTagline.
  ///
  /// In ru, this message translates to:
  /// **'Каждая бусина и каждый крестик на своём месте.'**
  String get aboutTagline;

  /// No description provided for @aboutCredits.
  ///
  /// In ru, this message translates to:
  /// **'Цвета ниток DMC: craft-color-codes, MakeBead (makebead.com), лицензия CC BY 4.0. DMC — торговая марка DMC, приложение с ней не связано. Цвета ниток «Гамма», Anchor и «ПНК Кирова»: firma-gamma.ru и crosti.ru. Цвета Luca-S приблизительные: взяты у ближайших ниток DMC по таблице соответствия corolina.ru. «Гамма», Anchor, «ПНК Кирова» и Luca-S — торговые марки своих владельцев, приложение с ними не связано.'**
  String get aboutCredits;

  /// No description provided for @aboutVersion.
  ///
  /// In ru, this message translates to:
  /// **'Версия {version}'**
  String aboutVersion(String version);

  /// No description provided for @hiddenTitle.
  ///
  /// In ru, this message translates to:
  /// **'Секретный раздел'**
  String get hiddenTitle;

  /// No description provided for @hiddenSectionName.
  ///
  /// In ru, this message translates to:
  /// **'Как к тебе обращаться'**
  String get hiddenSectionName;

  /// No description provided for @hiddenNameHint.
  ///
  /// In ru, this message translates to:
  /// **'Имя'**
  String get hiddenNameHint;

  /// No description provided for @hiddenSectionDates.
  ///
  /// In ru, this message translates to:
  /// **'Особые даты'**
  String get hiddenSectionDates;

  /// No description provided for @hiddenDatesFooter.
  ///
  /// In ru, this message translates to:
  /// **'В эти дни приложение скажет что-нибудь особенное.'**
  String get hiddenDatesFooter;

  /// No description provided for @hiddenAddDate.
  ///
  /// In ru, this message translates to:
  /// **'Добавить дату'**
  String get hiddenAddDate;

  /// No description provided for @hiddenDateLabelHint.
  ///
  /// In ru, this message translates to:
  /// **'Название, например «День рождения»'**
  String get hiddenDateLabelHint;

  /// No description provided for @hiddenDateDefaultLabel.
  ///
  /// In ru, this message translates to:
  /// **'Особый день'**
  String get hiddenDateDefaultLabel;

  /// No description provided for @hiddenDateSave.
  ///
  /// In ru, this message translates to:
  /// **'Добавить'**
  String get hiddenDateSave;

  /// No description provided for @hiddenDateCancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get hiddenDateCancel;

  /// No description provided for @hiddenDateRemove.
  ///
  /// In ru, this message translates to:
  /// **'Удалить дату'**
  String get hiddenDateRemove;

  /// No description provided for @cancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get cancel;

  /// Раздел только в отладочных и профильных сборках
  ///
  /// In ru, this message translates to:
  /// **'Для разработки'**
  String get settingsSectionDev;

  /// No description provided for @settingsGlassCheck.
  ///
  /// In ru, this message translates to:
  /// **'Проверка стекла'**
  String get settingsGlassCheck;

  /// No description provided for @glassCheckTitle.
  ///
  /// In ru, this message translates to:
  /// **'Проверка стекла'**
  String get glassCheckTitle;

  /// No description provided for @glassCheckReduceTransparency.
  ///
  /// In ru, this message translates to:
  /// **'Уменьшить прозрачность: {state}'**
  String glassCheckReduceTransparency(String state);

  /// No description provided for @glassCheckHighContrast.
  ///
  /// In ru, this message translates to:
  /// **'Повышенная контрастность: {state}'**
  String glassCheckHighContrast(String state);

  /// No description provided for @glassCheckOn.
  ///
  /// In ru, this message translates to:
  /// **'вкл'**
  String get glassCheckOn;

  /// No description provided for @glassCheckOff.
  ///
  /// In ru, this message translates to:
  /// **'выкл'**
  String get glassCheckOff;

  /// No description provided for @glassCheckSurface.
  ///
  /// In ru, this message translates to:
  /// **'Стекло: {mode}'**
  String glassCheckSurface(String mode);

  /// No description provided for @glassCheckSurfaceGlass.
  ///
  /// In ru, this message translates to:
  /// **'прозрачное'**
  String get glassCheckSurfaceGlass;

  /// No description provided for @glassCheckSurfaceOpaque.
  ///
  /// In ru, this message translates to:
  /// **'сплошное'**
  String get glassCheckSurfaceOpaque;

  /// No description provided for @glassCheckFrames.
  ///
  /// In ru, this message translates to:
  /// **'Кадров: {count}'**
  String glassCheckFrames(int count);

  /// No description provided for @glassCheckAverage.
  ///
  /// In ru, this message translates to:
  /// **'Среднее {ms} мс, 95% кадров до {p95} мс, худший {worst} мс'**
  String glassCheckAverage(String ms, String p95, String worst);

  /// No description provided for @glassCheckOverBudget.
  ///
  /// In ru, this message translates to:
  /// **'Дольше 8,3 мс: {slow}, дольше 16,7 мс: {jank}'**
  String glassCheckOverBudget(int slow, int jank);

  /// No description provided for @glassCheckProfileHint.
  ///
  /// In ru, this message translates to:
  /// **'Цифры верны только в профильной сборке: flutter run --profile.'**
  String get glassCheckProfileHint;

  /// No description provided for @glassCheckPause.
  ///
  /// In ru, this message translates to:
  /// **'Пауза'**
  String get glassCheckPause;

  /// No description provided for @glassCheckResume.
  ///
  /// In ru, this message translates to:
  /// **'Продолжить'**
  String get glassCheckResume;

  /// No description provided for @glassCheckReset.
  ///
  /// In ru, this message translates to:
  /// **'Сбросить цифры'**
  String get glassCheckReset;

  /// Кнопка в библиотеке: импорт схемы из книги
  ///
  /// In ru, this message translates to:
  /// **'Схема из книги'**
  String get libraryImportBook;

  /// Заголовок экрана импорта
  ///
  /// In ru, this message translates to:
  /// **'Схема из книги'**
  String get importBookTitle;

  /// Закрыть экран импорта
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get importBookCancel;

  /// Подсказка при выборе источника
  ///
  /// In ru, this message translates to:
  /// **'Сфотографируйте страницу книги или выберите готовые фото и PDF.'**
  String get importPickHint;

  /// Источник: камера
  ///
  /// In ru, this message translates to:
  /// **'Снять на камеру'**
  String get importSourceCamera;

  /// Источник: фотопленка
  ///
  /// In ru, this message translates to:
  /// **'Выбрать из Фото'**
  String get importSourcePhotos;

  /// Источник: файлы
  ///
  /// In ru, this message translates to:
  /// **'Выбрать из Файлов (фото или PDF)'**
  String get importSourceFiles;

  /// Заголовок выбора страниц PDF
  ///
  /// In ru, this message translates to:
  /// **'Страницы PDF'**
  String get importPdfTitle;

  /// Счётчик выбранных страниц PDF
  ///
  /// In ru, this message translates to:
  /// **'Выбрано: {count} из {total}'**
  String importPdfSelected(int count, int total);

  /// Выбрать все страницы PDF
  ///
  /// In ru, this message translates to:
  /// **'Все'**
  String get importPdfSelectAll;

  /// Снять выбор страниц PDF
  ///
  /// In ru, this message translates to:
  /// **'Снять'**
  String get importPdfClear;

  /// Перейти к проверке страниц
  ///
  /// In ru, this message translates to:
  /// **'Продолжить'**
  String get importPdfContinue;

  /// Подпись страницы PDF в сетке
  ///
  /// In ru, this message translates to:
  /// **'Страница {page}'**
  String importPdfPageLabel(int page);

  /// Заголовок проверки страниц
  ///
  /// In ru, this message translates to:
  /// **'Страницы схемы'**
  String get importReviewTitle;

  /// Подпись поля названия проекта
  ///
  /// In ru, this message translates to:
  /// **'Название'**
  String get importNameLabel;

  /// Ремесло: бисер
  ///
  /// In ru, this message translates to:
  /// **'Бисер'**
  String get importCraftBeading;

  /// Ремесло: вышивка
  ///
  /// In ru, this message translates to:
  /// **'Вышивка'**
  String get importCraftCrossStitch;

  /// Добавить страницы
  ///
  /// In ru, this message translates to:
  /// **'Добавить ещё'**
  String get importAddMore;

  /// Создать проект из страниц
  ///
  /// In ru, this message translates to:
  /// **'Импортировать'**
  String get importSubmit;

  /// Повернуть страницу
  ///
  /// In ru, this message translates to:
  /// **'Повернуть'**
  String get importRotate;

  /// Обрезать страницу
  ///
  /// In ru, this message translates to:
  /// **'Обрезать'**
  String get importCrop;

  /// Убрать страницу
  ///
  /// In ru, this message translates to:
  /// **'Убрать'**
  String get importRemove;

  /// Пометка у обрезанной страницы
  ///
  /// In ru, this message translates to:
  /// **'Обрезана'**
  String get importCropped;

  /// Подпись страницы в списке
  ///
  /// In ru, this message translates to:
  /// **'Страница {number}'**
  String importPageNumber(int number);

  /// Заголовок обрезки
  ///
  /// In ru, this message translates to:
  /// **'Обрезка'**
  String get importCropTitle;

  /// Сбросить рамку обрезки
  ///
  /// In ru, this message translates to:
  /// **'Сбросить'**
  String get importCropReset;

  /// Применить обрезку
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get importCropDone;

  /// Идёт импорт
  ///
  /// In ru, this message translates to:
  /// **'Сохраняем страницы…'**
  String get importSaving;

  /// Ошибка источника
  ///
  /// In ru, this message translates to:
  /// **'Нет доступа к камере или Фото. Разрешите его в настройках.'**
  String get importProblemSourceUnavailable;

  /// Ошибка чтения картинки
  ///
  /// In ru, this message translates to:
  /// **'Не удалось прочитать картинку. Попробуйте другой файл.'**
  String get importProblemUnreadable;

  /// Ошибка PDF
  ///
  /// In ru, this message translates to:
  /// **'Не удалось открыть PDF.'**
  String get importProblemPdfFailed;

  /// Ошибка сохранения
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить схему. Проверьте свободное место.'**
  String get importProblemSaveFailed;

  /// Подпись шага потока импорта
  ///
  /// In ru, this message translates to:
  /// **'Шаг {number} из {total}'**
  String importStep(int number, int total);

  /// Ожидание: открывается выбранный файл или фото
  ///
  /// In ru, this message translates to:
  /// **'Открываем файл…'**
  String get importOpening;

  /// Ожидание: отрисовываются страницы PDF
  ///
  /// In ru, this message translates to:
  /// **'Готовим страницы…'**
  String get importRendering;

  /// Ошибка: PDF открылся, но пустой
  ///
  /// In ru, this message translates to:
  /// **'В этом PDF нет страниц. Выберите другой файл.'**
  String get importProblemPdfEmpty;

  /// Кнопка в сообщении об ошибке файла
  ///
  /// In ru, this message translates to:
  /// **'Выбрать другой файл'**
  String get importPickAnother;

  /// Нет страниц
  ///
  /// In ru, this message translates to:
  /// **'Выберите хотя бы одну страницу.'**
  String get importProblemNoPages;

  /// Пустое название
  ///
  /// In ru, this message translates to:
  /// **'Введите название.'**
  String get importProblemEmptyName;

  /// Номер текущего ряда на экране работы по схеме
  ///
  /// In ru, this message translates to:
  /// **'Ряд {row}'**
  String bookWorkRow(int row);

  /// Кнопка: линейка на ряд назад
  ///
  /// In ru, this message translates to:
  /// **'Ряд назад'**
  String get bookWorkPrevRow;

  /// Кнопка: линейка на следующий ряд
  ///
  /// In ru, this message translates to:
  /// **'Следующий ряд'**
  String get bookWorkNextRow;

  /// Кнопка выбора страницы многостраничной схемы
  ///
  /// In ru, this message translates to:
  /// **'Страница {current} из {total}'**
  String bookWorkPageLabel(int current, int total);

  /// Заголовок списка страниц схемы
  ///
  /// In ru, this message translates to:
  /// **'Страницы'**
  String get bookWorkPagesTitle;

  /// Пункт списка страниц схемы
  ///
  /// In ru, this message translates to:
  /// **'Страница {number}'**
  String bookWorkPageItem(int number);

  /// Заголовок переключателя направления рядов
  ///
  /// In ru, this message translates to:
  /// **'Направление рядов'**
  String get bookWorkDirection;

  /// Ряды идут сверху вниз
  ///
  /// In ru, this message translates to:
  /// **'Сверху вниз'**
  String get bookWorkDirectionDown;

  /// Ряды идут снизу вверх
  ///
  /// In ru, this message translates to:
  /// **'Снизу вверх'**
  String get bookWorkDirectionUp;

  /// Подпись ручки высоты линейки для VoiceOver
  ///
  /// In ru, this message translates to:
  /// **'Высота линейки: потяни вверх или вниз'**
  String get bookWorkResizeHandle;

  /// Баннер на последнем ряду страницы
  ///
  /// In ru, this message translates to:
  /// **'Страница закончена'**
  String get bookWorkPageEnd;

  /// Кнопка на последнем ряду страницы
  ///
  /// In ru, this message translates to:
  /// **'Следующая страница'**
  String get bookWorkNextPage;

  /// Кнопка тоста: вернуть линейку на прошлый ряд
  ///
  /// In ru, this message translates to:
  /// **'Отменить'**
  String get bookWorkUndo;

  /// Кнопка: вписать страницу по ширине
  ///
  /// In ru, this message translates to:
  /// **'По ширине'**
  String get bookWorkFitWidth;

  /// Индикатор масштаба страницы
  ///
  /// In ru, this message translates to:
  /// **'Масштаб ×{scale}'**
  String bookWorkZoomLevel(String scale);

  /// Кнопка: свернуть панель плетения
  ///
  /// In ru, this message translates to:
  /// **'Свернуть панель'**
  String get bookWorkCollapsePanel;

  /// Кнопка: развернуть панель плетения
  ///
  /// In ru, this message translates to:
  /// **'Развернуть панель'**
  String get bookWorkExpandPanel;

  /// Кнопка выхода с экрана работы по схеме
  ///
  /// In ru, this message translates to:
  /// **'Закрыть'**
  String get bookWorkClose;

  /// Кнопка и заголовок листа настройки линейки
  ///
  /// In ru, this message translates to:
  /// **'Настройка линейки'**
  String get bookWorkRulerSettings;

  /// No description provided for @bookWorkRulerHeight.
  ///
  /// In ru, this message translates to:
  /// **'Высота линейки'**
  String get bookWorkRulerHeight;

  /// No description provided for @bookWorkRulerStep.
  ///
  /// In ru, this message translates to:
  /// **'Шаг сдвига'**
  String get bookWorkRulerStep;

  /// No description provided for @bookWorkRulerColor.
  ///
  /// In ru, this message translates to:
  /// **'Цвет подсветки'**
  String get bookWorkRulerColor;

  /// Заголовок раздела настройки границ схемы на фото страницы
  ///
  /// In ru, this message translates to:
  /// **'Схема на странице'**
  String get bookWorkZoneTitle;

  /// Кнопка: начать выбор границ схемы на странице
  ///
  /// In ru, this message translates to:
  /// **'Обвести схему на фото'**
  String get bookWorkZoneEdit;

  /// Кнопка: схема занимает всю страницу, границы снимаются
  ///
  /// In ru, this message translates to:
  /// **'Вся страница'**
  String get bookWorkZoneReset;

  /// No description provided for @bookWorkZoneHint.
  ///
  /// In ru, this message translates to:
  /// **'Потяни за края рамки, чтобы она обвела только схему. Ряды не выйдут за рамку.'**
  String get bookWorkZoneHint;

  /// Подпись счётчика числа рядов в зоне схемы
  ///
  /// In ru, this message translates to:
  /// **'Рядов в схеме'**
  String get bookWorkZoneRowCount;

  /// Кнопка: не считать высоту ряда по числу рядов
  ///
  /// In ru, this message translates to:
  /// **'Задавать вручную'**
  String get bookWorkZoneRowCountManual;

  /// No description provided for @bookWorkZoneRowCountAuto.
  ///
  /// In ru, this message translates to:
  /// **'Высота ряда считается сама'**
  String get bookWorkZoneRowCountAuto;

  /// No description provided for @bookWorkZoneRowCountUnset.
  ///
  /// In ru, this message translates to:
  /// **'не задано'**
  String get bookWorkZoneRowCountUnset;

  /// No description provided for @bookWorkZoneMore.
  ///
  /// In ru, this message translates to:
  /// **'Больше рядов'**
  String get bookWorkZoneMore;

  /// No description provided for @bookWorkZoneLess.
  ///
  /// In ru, this message translates to:
  /// **'Меньше рядов'**
  String get bookWorkZoneLess;

  /// Подпись ручки, которой двигают границу схемы
  ///
  /// In ru, this message translates to:
  /// **'Край схемы'**
  String get bookWorkZoneHandle;

  /// No description provided for @bookWorkColorYellow.
  ///
  /// In ru, this message translates to:
  /// **'Жёлтый'**
  String get bookWorkColorYellow;

  /// No description provided for @bookWorkColorGreen.
  ///
  /// In ru, this message translates to:
  /// **'Зелёный'**
  String get bookWorkColorGreen;

  /// No description provided for @bookWorkColorBlue.
  ///
  /// In ru, this message translates to:
  /// **'Синий'**
  String get bookWorkColorBlue;

  /// No description provided for @bookWorkColorPink.
  ///
  /// In ru, this message translates to:
  /// **'Розовый'**
  String get bookWorkColorPink;

  /// Кнопка и заголовок листа заметок проекта
  ///
  /// In ru, this message translates to:
  /// **'Заметки'**
  String get bookWorkNotes;

  /// No description provided for @bookWorkNotesHint.
  ///
  /// In ru, this message translates to:
  /// **'Что важно не забыть: цвета, где остановилась, что поменять'**
  String get bookWorkNotesHint;

  /// Метка у страницы в списке страниц: на ней есть пометки маркером
  ///
  /// In ru, this message translates to:
  /// **'Пометки'**
  String get bookWorkPageHasMarkup;

  /// Кнопка входа в режим маркера на странице схемы из книги и название режима
  ///
  /// In ru, this message translates to:
  /// **'Маркер'**
  String get bookWorkMarker;

  /// Кнопка выхода из режима маркера обратно к линейке
  ///
  /// In ru, this message translates to:
  /// **'Линейка'**
  String get bookWorkMarkerBack;

  /// Инструмент: стереть мазок маркера
  ///
  /// In ru, this message translates to:
  /// **'Ластик'**
  String get bookWorkMarkerEraser;

  /// Отменить последнее действие с пометками
  ///
  /// In ru, this message translates to:
  /// **'Отменить'**
  String get bookWorkMarkerUndo;

  /// Вернуть отменённое действие с пометками
  ///
  /// In ru, this message translates to:
  /// **'Вернуть'**
  String get bookWorkMarkerRedo;

  /// Переключатель показа пометок маркером (глаз)
  ///
  /// In ru, this message translates to:
  /// **'Пометки'**
  String get bookWorkMarkerShow;

  /// Толщина маркера: тонкий
  ///
  /// In ru, this message translates to:
  /// **'Тонкий'**
  String get bookWorkMarkerThin;

  /// Толщина маркера: средний
  ///
  /// In ru, this message translates to:
  /// **'Средний'**
  String get bookWorkMarkerMedium;

  /// Толщина маркера: широкий
  ///
  /// In ru, this message translates to:
  /// **'Широкий'**
  String get bookWorkMarkerWide;

  /// Цвет маркера
  ///
  /// In ru, this message translates to:
  /// **'Жёлтый'**
  String get bookWorkMarkerYellow;

  /// Цвет маркера
  ///
  /// In ru, this message translates to:
  /// **'Розовый'**
  String get bookWorkMarkerPink;

  /// Цвет маркера
  ///
  /// In ru, this message translates to:
  /// **'Голубой'**
  String get bookWorkMarkerBlue;

  /// Цвет маркера
  ///
  /// In ru, this message translates to:
  /// **'Зелёный'**
  String get bookWorkMarkerGreen;

  /// Цвет маркера
  ///
  /// In ru, this message translates to:
  /// **'Оранжевый'**
  String get bookWorkMarkerOrange;

  /// Действие: стереть все пометки на странице
  ///
  /// In ru, this message translates to:
  /// **'Очистить страницу'**
  String get bookWorkMarkerClear;

  /// Пояснение в подтверждении очистки страницы
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{Пометка: {count}. Это можно отменить.} few{Пометки: {count}. Это можно отменить.} many{Пометок: {count}. Это можно отменить.} other{Пометок: {count}. Это можно отменить.}}'**
  String bookWorkMarkerClearMessage(int count);

  /// Подсказка под панелью маркера
  ///
  /// In ru, this message translates to:
  /// **'Один палец рисует, два пальца двигают и масштабируют страницу.'**
  String get bookWorkMarkerHint;

  /// Подсказка в режиме маркера на странице без пометок
  ///
  /// In ru, this message translates to:
  /// **'Пометок пока нет'**
  String get bookWorkMarkerEmpty;

  /// Подпись страницы с пометками для VoiceOver
  ///
  /// In ru, this message translates to:
  /// **'Страница {number}, есть пометки'**
  String bookWorkPageItemMarked(int number);

  /// Кнопка закрытия листа
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get bookWorkDone;

  /// No description provided for @bookWorkLoadFailed.
  ///
  /// In ru, this message translates to:
  /// **'Схема не открылась. Закрой экран и попробуй ещё раз.'**
  String get bookWorkLoadFailed;

  /// No description provided for @bookWorkSaveFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не получилось сохранить, где ты остановилась. Проверь, есть ли место на устройстве.'**
  String get bookWorkSaveFailed;

  /// Маркер текущего ряда сеточной схемы у левого края (номер с единицы)
  ///
  /// In ru, this message translates to:
  /// **'Ряд {row}'**
  String gridRowMarker(int row);

  /// Легенда вышивки: сколько полных крестиков этим цветом
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} крестик} few{{count} крестика} many{{count} крестиков} other{{count} крестика}}'**
  String stitchLegendCrosses(int count);

  /// Легенда вышивки: сколько неполных крестиков (½, ¼, ¾, петит) этим цветом
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} неполный} few{{count} неполных} many{{count} неполных} other{{count} неполных}}'**
  String stitchLegendPartials(int count);

  /// Легенда вышивки: общая длина бэкстича и прямых стежков этим цветом, в клетках
  ///
  /// In ru, this message translates to:
  /// **'бэкстич {length} кл.'**
  String stitchLegendBackstitch(String length);

  /// Легенда вышивки: сколько узелков этим цветом
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} узелок} few{{count} узелка} many{{count} узелков} other{{count} узелка}}'**
  String stitchLegendKnots(int count);

  /// Легенда вышивки: сколько ниток мулине в иголке для крестика
  ///
  /// In ru, this message translates to:
  /// **'крестик в {count, plural, one{{count} нитку} few{{count} нитки} many{{count} ниток} other{{count} нитки}}'**
  String stitchLegendCrossStrands(int count);

  /// Легенда вышивки: сколько ниток мулине в иголке для бэкстича
  ///
  /// In ru, this message translates to:
  /// **'бэкстич в {count, plural, one{{count} нитку} few{{count} нитки} many{{count} ниток} other{{count} нитки}}'**
  String stitchLegendBackStrands(int count);

  /// Легенда вышивки: пометка для голосового чтения у подсвеченного цвета
  ///
  /// In ru, this message translates to:
  /// **'подсвечен'**
  String get stitchLegendHighlighted;

  /// Легенда вышивки, когда в палитре нет цветов
  ///
  /// In ru, this message translates to:
  /// **'В схеме пока нет ни одной нитки.'**
  String get stitchLegendEmpty;

  /// No description provided for @bookWorkImageFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не получилось показать эту страницу. Попробуй открыть её ещё раз.'**
  String get bookWorkImageFailed;

  /// Подсказка в поле поиска по проектам
  ///
  /// In ru, this message translates to:
  /// **'Поиск'**
  String get librarySearchPlaceholder;

  /// Кнопка и заголовок листа создания проекта
  ///
  /// In ru, this message translates to:
  /// **'Новый проект'**
  String get libraryNewProject;

  /// Заголовок пустой библиотеки
  ///
  /// In ru, this message translates to:
  /// **'Пока нет работ'**
  String get libraryEmptyTitle;

  /// Подсказка в пустой библиотеке
  ///
  /// In ru, this message translates to:
  /// **'Нажмите «+», чтобы добавить первую схему.'**
  String get libraryEmptyMessage;

  /// Заголовок, когда поиск и фильтры ничего не оставили
  ///
  /// In ru, this message translates to:
  /// **'Ничего не найдено'**
  String get libraryNoMatchesTitle;

  /// Подсказка, когда ничего не найдено
  ///
  /// In ru, this message translates to:
  /// **'Попробуйте изменить запрос или сбросить фильтры.'**
  String get libraryNoMatchesMessage;

  /// Кнопка сброса поиска и фильтров
  ///
  /// In ru, this message translates to:
  /// **'Сбросить фильтры'**
  String get libraryResetFilters;

  /// Заголовок ошибки загрузки списка
  ///
  /// In ru, this message translates to:
  /// **'Не удалось загрузить работы'**
  String get libraryLoadFailedTitle;

  /// Кнопка повторной попытки
  ///
  /// In ru, this message translates to:
  /// **'Повторить'**
  String get libraryRetry;

  /// Ремесло: бисероплетение
  ///
  /// In ru, this message translates to:
  /// **'Бисер'**
  String get craftBeading;

  /// Ремесло: вышивка крестом
  ///
  /// In ru, this message translates to:
  /// **'Вышивка'**
  String get craftCrossStitch;

  /// Статус проекта: ещё не начат
  ///
  /// In ru, this message translates to:
  /// **'Идея'**
  String get statusIdea;

  /// Статус проекта: в процессе
  ///
  /// In ru, this message translates to:
  /// **'В работе'**
  String get statusInProgress;

  /// Статус проекта: закончен
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get statusDone;

  /// Техника бисероплетения: на станке
  ///
  /// In ru, this message translates to:
  /// **'Станок'**
  String get techniqueLoom;

  /// Техника бисероплетения: мозаичное плетение
  ///
  /// In ru, this message translates to:
  /// **'Мозаика'**
  String get techniquePeyote;

  /// Техника бисероплетения: кирпичный стежок
  ///
  /// In ru, this message translates to:
  /// **'Кирпичик'**
  String get techniqueBrick;

  /// Техника бисероплетения: квадратное плетение
  ///
  /// In ru, this message translates to:
  /// **'Квадратное'**
  String get techniqueSquare;

  /// Техника бисероплетения: свободное плетение
  ///
  /// In ru, this message translates to:
  /// **'Без станка'**
  String get techniqueOffLoom;

  /// Техника вышивки: счётный крест
  ///
  /// In ru, this message translates to:
  /// **'Крестик'**
  String get techniqueCrossStitch;

  /// Техника вышивки: полукрест (гобеленовый стежок)
  ///
  /// In ru, this message translates to:
  /// **'Полукрест'**
  String get techniqueTent;

  /// Подпись карточки проекта: ремесло и техника
  ///
  /// In ru, this message translates to:
  /// **'{craft} · {technique}'**
  String libraryCardSubtitle(String craft, String technique);

  /// Готовность проекта на карточке списка
  ///
  /// In ru, this message translates to:
  /// **'{percent}%'**
  String libraryCardProgress(int percent);

  /// Статус проекта и дата последней работы
  ///
  /// In ru, this message translates to:
  /// **'{status} · {date}'**
  String libraryCardLastWorked(String status, DateTime date);

  /// Действие над проектом
  ///
  /// In ru, this message translates to:
  /// **'Переименовать'**
  String get projectRename;

  /// Действие над проектом
  ///
  /// In ru, this message translates to:
  /// **'Дублировать'**
  String get projectDuplicate;

  /// Действие над проектом
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get projectDelete;

  /// Заголовок подтверждения удаления
  ///
  /// In ru, this message translates to:
  /// **'Удалить «{name}»?'**
  String projectDeleteTitle(String name);

  /// Пояснение в подтверждении удаления
  ///
  /// In ru, this message translates to:
  /// **'Работа исчезнет из списка.'**
  String get projectDeleteMessage;

  /// Заголовок диалога переименования
  ///
  /// In ru, this message translates to:
  /// **'Новое название'**
  String get projectRenameTitle;

  /// Подсказка в поле названия проекта
  ///
  /// In ru, this message translates to:
  /// **'Название'**
  String get projectNamePlaceholder;

  /// Подтверждение в диалоге
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get commonSave;

  /// Закрыть сообщение
  ///
  /// In ru, this message translates to:
  /// **'Понятно'**
  String get commonOk;

  /// Заголовок сообщения об ошибке действия
  ///
  /// In ru, this message translates to:
  /// **'Не получилось'**
  String get actionFailedTitle;

  /// Ошибка проверки названия
  ///
  /// In ru, this message translates to:
  /// **'Проверьте название: оно не должно быть пустым или слишком длинным.'**
  String get actionFailedValidation;

  /// Проект не найден
  ///
  /// In ru, this message translates to:
  /// **'Этой работы уже нет.'**
  String get actionFailedNotFound;

  /// Прочая ошибка действия
  ///
  /// In ru, this message translates to:
  /// **'Что-то пошло не так. Попробуйте ещё раз.'**
  String get actionFailedGeneric;

  /// Подсказка над выбором ремесла в листе создания
  ///
  /// In ru, this message translates to:
  /// **'Что будем делать?'**
  String get newProjectCraftQuestion;

  /// Лист создания пуст: ни одна фича не добавила пункты
  ///
  /// In ru, this message translates to:
  /// **'Способы создания появятся в следующих версиях.'**
  String get newProjectNoEntries;

  /// Подпись для VoiceOver у кнопки «+»
  ///
  /// In ru, this message translates to:
  /// **'Добавить проект'**
  String get libraryAddSemantic;

  /// Экран плетения: схема не открылась
  ///
  /// In ru, this message translates to:
  /// **'Не получилось открыть схему. Попробуй ещё раз.'**
  String get weaveLoadFailed;

  /// Закрыть экран плетения
  ///
  /// In ru, this message translates to:
  /// **'Закрыть'**
  String get weaveClose;

  /// Крупный счётчик: номер текущего ряда и всего рядов
  ///
  /// In ru, this message translates to:
  /// **'Ряд {row} из {total}'**
  String weaveRowCounter(int row, int total);

  /// Переключатель: отмечать ряд целиком
  ///
  /// In ru, this message translates to:
  /// **'По ряду'**
  String get weaveModeByRow;

  /// Переключатель: отмечать бусины по одной
  ///
  /// In ru, this message translates to:
  /// **'По бусине'**
  String get weaveModeByBead;

  /// Подпись переключателя символов (VoiceOver)
  ///
  /// In ru, this message translates to:
  /// **'Показать символы на бусинах'**
  String get weaveSymbols;

  /// Кнопка: шаг назад
  ///
  /// In ru, this message translates to:
  /// **'Назад'**
  String get weaveBack;

  /// Кнопка: выложена следующая бусина
  ///
  /// In ru, this message translates to:
  /// **'Следующая бусина'**
  String get weaveNextBead;

  /// Кнопка: ряд готов
  ///
  /// In ru, this message translates to:
  /// **'Ряд готов'**
  String get weaveRowDone;

  /// Тост после отметки ряда
  ///
  /// In ru, this message translates to:
  /// **'Ряд {row} готов'**
  String weaveRowCompleted(int row);

  /// Кнопка тоста: отменить отметку
  ///
  /// In ru, this message translates to:
  /// **'Отменить'**
  String get weaveUndo;

  /// Вопрос после последнего ряда
  ///
  /// In ru, this message translates to:
  /// **'Последний ряд готов. Отметить работу законченной?'**
  String get weaveFinishTitle;

  /// Кнопка: отметить проект готовым
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get weaveFinishYes;

  /// Кнопка: не отмечать сейчас
  ///
  /// In ru, this message translates to:
  /// **'Позже'**
  String get weaveFinishLater;

  /// Предупреждение: прогресс не записался
  ///
  /// In ru, this message translates to:
  /// **'Не получилось сохранить прогресс. Попробую ещё раз.'**
  String get weaveSaveFailed;

  /// Подпись для VoiceOver: сколько бусин выложено
  ///
  /// In ru, this message translates to:
  /// **'Бусина {laid} из {total}'**
  String weaveBeadProgress(int laid, int total);

  /// Направление ряда
  ///
  /// In ru, this message translates to:
  /// **'Нить идёт вправо'**
  String get weaveDirRight;

  /// Направление ряда
  ///
  /// In ru, this message translates to:
  /// **'Нить идёт влево'**
  String get weaveDirLeft;

  /// Направление ряда
  ///
  /// In ru, this message translates to:
  /// **'Нить идёт вниз'**
  String get weaveDirDown;

  /// Направление ряда
  ///
  /// In ru, this message translates to:
  /// **'Нить идёт вверх'**
  String get weaveDirUp;

  /// Подпись word chart (VoiceOver)
  ///
  /// In ru, this message translates to:
  /// **'Бусины ряда'**
  String get weaveWordChart;

  /// Подпись кнопки перехода из плетения в редактор схемы (VoiceOver)
  ///
  /// In ru, this message translates to:
  /// **'Править схему'**
  String get weaveEdit;

  /// Пункт листа «Новый проект»: создать схему в редакторе
  ///
  /// In ru, this message translates to:
  /// **'Нарисовать схему'**
  String get libraryDrawPattern;

  /// Заголовок листа создания схемы
  ///
  /// In ru, this message translates to:
  /// **'Новая схема'**
  String get newGridTitle;

  /// Кнопка закрытия листа создания схемы
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get newGridCancel;

  /// Кнопка создания схемы
  ///
  /// In ru, this message translates to:
  /// **'Создать'**
  String get newGridCreate;

  /// Подпись поля названия схемы
  ///
  /// In ru, this message translates to:
  /// **'Название'**
  String get newGridName;

  /// Название схемы, если ничего не введено
  ///
  /// In ru, this message translates to:
  /// **'Новая схема'**
  String get newGridDefaultName;

  /// Подпись выбора техники
  ///
  /// In ru, this message translates to:
  /// **'Техника'**
  String get newGridTechnique;

  /// Подпись ширины схемы
  ///
  /// In ru, this message translates to:
  /// **'Ширина, бусин'**
  String get newGridWidth;

  /// Подпись высоты схемы
  ///
  /// In ru, this message translates to:
  /// **'Высота, бусин'**
  String get newGridHeight;

  /// Подпись выбора размера бисера
  ///
  /// In ru, this message translates to:
  /// **'Бисер'**
  String get newGridBead;

  /// Предпросмотр размера изделия в сантиметрах
  ///
  /// In ru, this message translates to:
  /// **'Получится примерно {width} × {height} см'**
  String newGridSizeCm(String width, String height);

  /// Подсказка о допустимом размере схемы
  ///
  /// In ru, this message translates to:
  /// **'Размер: от 1 до 500 бусин по каждой стороне'**
  String get newGridSizeInvalid;

  /// Ошибка создания схемы
  ///
  /// In ru, this message translates to:
  /// **'Не удалось создать схему. Попробуй ещё раз.'**
  String get newGridFailed;

  /// Инструмент редактора
  ///
  /// In ru, this message translates to:
  /// **'Кисть'**
  String get editorToolBrush;

  /// Инструмент редактора
  ///
  /// In ru, this message translates to:
  /// **'Ластик'**
  String get editorToolEraser;

  /// Инструмент редактора
  ///
  /// In ru, this message translates to:
  /// **'Заливка'**
  String get editorToolFill;

  /// Инструмент редактора
  ///
  /// In ru, this message translates to:
  /// **'Пипетка'**
  String get editorToolPipette;

  /// Инструмент редактора: заменить цвет бусины во всей схеме
  ///
  /// In ru, this message translates to:
  /// **'Заменить цвет'**
  String get editorToolReplace;

  /// Инструмент редактора
  ///
  /// In ru, this message translates to:
  /// **'Выделение'**
  String get editorToolSelection;

  /// Действие редактора
  ///
  /// In ru, this message translates to:
  /// **'Зеркало по горизонтали'**
  String get editorMirrorHorizontal;

  /// Действие редактора
  ///
  /// In ru, this message translates to:
  /// **'Зеркало по вертикали'**
  String get editorMirrorVertical;

  /// Пояснение к зеркалу в схемах со сдвигом
  ///
  /// In ru, this message translates to:
  /// **'Для мозаики и кирпичика зеркало меняет местами ячейки, а не физическое расположение бусин.'**
  String get editorMirrorNote;

  /// Кнопка меню вставки и удаления рядов и столбцов
  ///
  /// In ru, this message translates to:
  /// **'Ряды и столбцы'**
  String get editorRowsColumns;

  /// Действие редактора
  ///
  /// In ru, this message translates to:
  /// **'Вставить ряд выше'**
  String get editorInsertRowAbove;

  /// Действие редактора
  ///
  /// In ru, this message translates to:
  /// **'Вставить ряд ниже'**
  String get editorInsertRowBelow;

  /// Действие редактора
  ///
  /// In ru, this message translates to:
  /// **'Удалить ряд {row}'**
  String editorDeleteRow(int row);

  /// Действие редактора
  ///
  /// In ru, this message translates to:
  /// **'Вставить столбец слева'**
  String get editorInsertColumnLeft;

  /// Действие редактора
  ///
  /// In ru, this message translates to:
  /// **'Вставить столбец справа'**
  String get editorInsertColumnRight;

  /// Действие редактора
  ///
  /// In ru, this message translates to:
  /// **'Удалить столбец {column}'**
  String editorDeleteColumn(int column);

  /// Подсказка, когда не выбрана ячейка для вставки или удаления
  ///
  /// In ru, this message translates to:
  /// **'Сначала коснись схемы, чтобы выбрать место.'**
  String get editorTouchFirst;

  /// Кнопка редактора
  ///
  /// In ru, this message translates to:
  /// **'Отменить'**
  String get editorUndo;

  /// Кнопка редактора: закончить правку и выйти
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get editorDone;

  /// Кнопка редактора
  ///
  /// In ru, this message translates to:
  /// **'Повторить'**
  String get editorRedo;

  /// Переключатель показа символов на схеме
  ///
  /// In ru, this message translates to:
  /// **'Символы'**
  String get editorSymbols;

  /// Подпись палитры схемы
  ///
  /// In ru, this message translates to:
  /// **'Палитра'**
  String get editorPalette;

  /// Кнопка добавления цвета в палитру
  ///
  /// In ru, this message translates to:
  /// **'Добавить цвет'**
  String get editorAddColor;

  /// Подпись цвета в палитре для VoiceOver
  ///
  /// In ru, this message translates to:
  /// **'Цвет {name}'**
  String editorColorSwatch(String name);

  /// Статус автосохранения
  ///
  /// In ru, this message translates to:
  /// **'Сохраняется…'**
  String get editorSaving;

  /// Статус автосохранения
  ///
  /// In ru, this message translates to:
  /// **'Сохранено'**
  String get editorSaved;

  /// Статус автосохранения: ошибка
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить. Нажми, чтобы повторить.'**
  String get editorSaveFailed;

  /// Ошибка загрузки схемы в редакторе
  ///
  /// In ru, this message translates to:
  /// **'Не удалось открыть схему.'**
  String get editorLoadFailed;

  /// Подсказка редактора
  ///
  /// In ru, this message translates to:
  /// **'Сначала добавь цвет в палитру.'**
  String get editorProblemNoColor;

  /// Подсказка редактора
  ///
  /// In ru, this message translates to:
  /// **'В палитре больше нет места.'**
  String get editorProblemPaletteFull;

  /// Подсказка редактора
  ///
  /// In ru, this message translates to:
  /// **'Схема уже самая большая.'**
  String get editorProblemLimit;

  /// Подсказка редактора
  ///
  /// In ru, this message translates to:
  /// **'Последний ряд или столбец удалить нельзя.'**
  String get editorProblemLast;

  /// Заголовок листа цвета
  ///
  /// In ru, this message translates to:
  /// **'Цвет'**
  String get colorSheetTitle;

  /// Кнопка листа цвета
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get colorSheetDone;

  /// Поле названия цвета
  ///
  /// In ru, this message translates to:
  /// **'Название'**
  String get colorSheetName;

  /// Ползунок цвета
  ///
  /// In ru, this message translates to:
  /// **'Красный'**
  String get colorSheetRed;

  /// Ползунок цвета
  ///
  /// In ru, this message translates to:
  /// **'Зелёный'**
  String get colorSheetGreen;

  /// Ползунок цвета
  ///
  /// In ru, this message translates to:
  /// **'Синий'**
  String get colorSheetBlue;

  /// Заголовок поиска по каталогу
  ///
  /// In ru, this message translates to:
  /// **'Из каталога'**
  String get colorSheetCatalog;

  /// Подсказка поля поиска по каталогу
  ///
  /// In ru, this message translates to:
  /// **'Артикул или название'**
  String get colorSheetSearch;

  /// Заголовок списка ближайших цветов каталога
  ///
  /// In ru, this message translates to:
  /// **'Ближайшие'**
  String get colorSheetNearest;

  /// Пустой результат поиска по каталогу
  ///
  /// In ru, this message translates to:
  /// **'Ничего не нашлось'**
  String get colorSheetNothing;

  /// Кнопка удаления цвета
  ///
  /// In ru, this message translates to:
  /// **'Удалить цвет из палитры'**
  String get colorSheetDelete;

  /// Пояснение к удалению цвета
  ///
  /// In ru, this message translates to:
  /// **'Бусины этого цвета на схеме станут пустыми.'**
  String get colorSheetDeleteHint;

  /// Название типа бисера: цилиндрический Miyuki Delica
  ///
  /// In ru, this message translates to:
  /// **'Delica'**
  String get newGridBeadDelica;

  /// Название типа бисера: круглый рокайль
  ///
  /// In ru, this message translates to:
  /// **'Рокайль'**
  String get newGridBeadRocaille;

  /// Подпись для VoiceOver у кнопки открытия каталога в шапке библиотеки
  ///
  /// In ru, this message translates to:
  /// **'Каталог цветов'**
  String get libraryCatalogSemantic;

  /// Действие над проектом: список бисера для схемы
  ///
  /// In ru, this message translates to:
  /// **'Материалы'**
  String get projectMaterials;

  /// Заголовок экрана каталога бисера
  ///
  /// In ru, this message translates to:
  /// **'Каталог бисера'**
  String get catalogTitleBead;

  /// Заголовок экрана каталога ниток
  ///
  /// In ru, this message translates to:
  /// **'Каталог ниток'**
  String get catalogTitleFloss;

  /// Заголовок правки запаса нитки в листе цвета каталога
  ///
  /// In ru, this message translates to:
  /// **'Мой запас'**
  String get catalogStockTitle;

  /// Подпись плитки нитки из запаса для VoiceOver
  ///
  /// In ru, this message translates to:
  /// **'в запасе {amount}'**
  String catalogStockBadgeSemantic(String amount);

  /// Подсказка в поле поиска по каталогу
  ///
  /// In ru, this message translates to:
  /// **'Артикул или название'**
  String get catalogSearchPlaceholder;

  /// Вкладка каталога без фильтра по бренду
  ///
  /// In ru, this message translates to:
  /// **'Все'**
  String get catalogAllBrands;

  /// Заголовок пустого результата поиска по каталогу
  ///
  /// In ru, this message translates to:
  /// **'Ничего не найдено'**
  String get catalogEmptyTitle;

  /// Подсказка при пустом результате поиска по каталогу
  ///
  /// In ru, this message translates to:
  /// **'Попробуйте другой артикул или название.'**
  String get catalogEmptyMessage;

  /// Заголовок ошибки загрузки каталога
  ///
  /// In ru, this message translates to:
  /// **'Не удалось открыть каталог'**
  String get catalogLoadFailedTitle;

  /// Подпись образца цвета в каталоге для VoiceOver
  ///
  /// In ru, this message translates to:
  /// **'{code}, {name}'**
  String catalogItemSemantic(String code, String name);

  /// Строка «бренд, серия, размер» под названием цвета
  ///
  /// In ru, this message translates to:
  /// **'{brand} {series} {size}'**
  String catalogSeriesAndSize(String brand, String series, String size);

  /// Заголовок списка похожих цветов в листе цвета
  ///
  /// In ru, this message translates to:
  /// **'Похожие цвета'**
  String get catalogSimilarTitle;

  /// Список похожих цветов пуст
  ///
  /// In ru, this message translates to:
  /// **'Похожих цветов не нашлось'**
  String get catalogSimilarNone;

  /// Ошибка подбора похожих цветов
  ///
  /// In ru, this message translates to:
  /// **'Не удалось подобрать похожие цвета'**
  String get catalogSimilarFailed;

  /// Мера похожести цвета в процентах
  ///
  /// In ru, this message translates to:
  /// **'{percent}%'**
  String catalogSimilarityPercent(int percent);

  /// Подпись похожего цвета для VoiceOver
  ///
  /// In ru, this message translates to:
  /// **'{code}, {name}, похожесть {percent} процентов, {level}'**
  String catalogSimilaritySemantic(String code, String name, int percent, String level);

  /// Уровень похожести цветов: ΔE меньше 1
  ///
  /// In ru, this message translates to:
  /// **'почти не отличить'**
  String get similarityNearlyIdentical;

  /// Уровень похожести цветов: ΔE меньше 3
  ///
  /// In ru, this message translates to:
  /// **'очень похож'**
  String get similarityVeryClose;

  /// Уровень похожести цветов: ΔE меньше 6
  ///
  /// In ru, this message translates to:
  /// **'похож'**
  String get similarityClose;

  /// Уровень похожести цветов: ΔE от 6
  ///
  /// In ru, this message translates to:
  /// **'заметно отличается'**
  String get similarityNoticeable;

  /// Пометка в листе цвета каталога
  ///
  /// In ru, this message translates to:
  /// **'Цвет на экране может чуть отличаться от настоящего бисера.'**
  String get catalogColorApproximate;

  /// Закрыть лист цвета
  ///
  /// In ru, this message translates to:
  /// **'Закрыть'**
  String get catalogClose;

  /// Заголовок экрана материалов проекта
  ///
  /// In ru, this message translates to:
  /// **'Материалы'**
  String get materialsTitle;

  /// Переключатель расчёта без запаса
  ///
  /// In ru, this message translates to:
  /// **'По схеме'**
  String get materialsReserveNone;

  /// Переключатель расчёта с запасом
  ///
  /// In ru, this message translates to:
  /// **'С запасом {percent}%'**
  String materialsReserveWith(int percent);

  /// Количество бусин в таблице материалов
  ///
  /// In ru, this message translates to:
  /// **'{count} шт'**
  String materialsPieces(String count);

  /// Вес меньше точности показа в таблице материалов
  ///
  /// In ru, this message translates to:
  /// **'< {grams} г'**
  String materialsGramsLess(String grams);

  /// Вес бусин в таблице материалов
  ///
  /// In ru, this message translates to:
  /// **'{grams} г'**
  String materialsGrams(String grams);

  /// Подпись строки итогов в таблице материалов
  ///
  /// In ru, this message translates to:
  /// **'Итого'**
  String get materialsTotal;

  /// Строка под заголовком материалов
  ///
  /// In ru, this message translates to:
  /// **'Размер бисера: {size}'**
  String materialsBeadSize(String size);

  /// Пояснение под итогом материалов
  ///
  /// In ru, this message translates to:
  /// **'Вес примерный: у разных отделок бисер весит по-разному.'**
  String get materialsWeightHint;

  /// Кнопка «Поделиться» на экране материалов
  ///
  /// In ru, this message translates to:
  /// **'Поделиться списком'**
  String get materialsShare;

  /// Заголовок пустого экрана материалов
  ///
  /// In ru, this message translates to:
  /// **'В схеме пока нет бусин'**
  String get materialsEmptyTitle;

  /// Подсказка пустого экрана материалов
  ///
  /// In ru, this message translates to:
  /// **'Когда в схеме появятся цвета, здесь будет список.'**
  String get materialsEmptyMessage;

  /// Ошибка экрана материалов: нет размера бусины
  ///
  /// In ru, this message translates to:
  /// **'Для этой схемы размер бусины не задан, поэтому материалы посчитать нельзя.'**
  String get materialsUnsupported;

  /// Заголовок ошибки экрана материалов
  ///
  /// In ru, this message translates to:
  /// **'Не удалось посчитать материалы'**
  String get materialsLoadFailedTitle;

  /// Тема сообщения при «Поделиться» списком материалов
  ///
  /// In ru, this message translates to:
  /// **'Материалы: {name}'**
  String materialsShareSubject(String name);

  /// Первая строка текста списка материалов
  ///
  /// In ru, this message translates to:
  /// **'Материалы: {name}'**
  String materialsShareHeader(String name);

  /// Строка о размере бисера в тексте списка
  ///
  /// In ru, this message translates to:
  /// **'Бисер {size}'**
  String materialsShareBeads(String size);

  /// Строка цвета в тексте списка
  ///
  /// In ru, this message translates to:
  /// **'{number}. {color} — {pieces}, {grams}'**
  String materialsShareLine(int number, String color, String pieces, String grams);

  /// Строка итога в тексте списка
  ///
  /// In ru, this message translates to:
  /// **'Итого: {pieces}, {grams}'**
  String materialsShareTotal(String pieces, String grams);

  /// Пояснение в тексте списка, если выбран запас
  ///
  /// In ru, this message translates to:
  /// **'Количество указано с запасом {percent}%.'**
  String materialsShareReserve(int percent);

  /// Пояснение в тексте списка
  ///
  /// In ru, this message translates to:
  /// **'Вес приблизительный.'**
  String get materialsShareApprox;

  /// Ошибка системного листа «Поделиться»
  ///
  /// In ru, this message translates to:
  /// **'Не удалось поделиться. Попробуйте ещё раз.'**
  String get shareFailed;

  /// Форма бусины: цилиндрическая, в названии размера бисера
  ///
  /// In ru, this message translates to:
  /// **'Delica'**
  String get beadShapeDelica;

  /// Форма бусины: круглая, в названии размера бисера
  ///
  /// In ru, this message translates to:
  /// **'рокайль'**
  String get beadShapeRocaille;

  /// Пункт листа «Новый проект»: генерация узора по шаблону
  ///
  /// In ru, this message translates to:
  /// **'Узор по шаблону'**
  String get templateEntryTitle;

  /// Заголовок экрана генерации по шаблону
  ///
  /// In ru, this message translates to:
  /// **'Узор по шаблону'**
  String get templateTitle;

  /// Закрыть экран генерации без сохранения
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get templateCancel;

  /// Сохранить узор новым проектом
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get templateSave;

  /// Подпись во время сохранения узора
  ///
  /// In ru, this message translates to:
  /// **'Сохраняем…'**
  String get templateSaving;

  /// Раздел экрана: галерея шаблонов
  ///
  /// In ru, this message translates to:
  /// **'Шаблон'**
  String get templateSectionKind;

  /// Раздел экрана: техника плетения
  ///
  /// In ru, this message translates to:
  /// **'Техника'**
  String get templateSectionTechnique;

  /// Раздел экрана: размер бисера
  ///
  /// In ru, this message translates to:
  /// **'Бисер'**
  String get templateSectionBead;

  /// Раздел экрана: размер узора
  ///
  /// In ru, this message translates to:
  /// **'Размер'**
  String get templateSectionSize;

  /// Раздел экрана: цвета узора
  ///
  /// In ru, this message translates to:
  /// **'Цвета'**
  String get templateSectionColors;

  /// Раздел экрана: числа выбранного шаблона
  ///
  /// In ru, this message translates to:
  /// **'Параметры'**
  String get templateSectionParams;

  /// Раздел экрана: зеркальное отражение
  ///
  /// In ru, this message translates to:
  /// **'Симметрия'**
  String get templateSectionSymmetry;

  /// Раздел экрана: название проекта
  ///
  /// In ru, this message translates to:
  /// **'Название'**
  String get templateSectionName;

  /// Шаблон узора
  ///
  /// In ru, this message translates to:
  /// **'Полосы'**
  String get templateKindStripes;

  /// Шаблон узора
  ///
  /// In ru, this message translates to:
  /// **'Зигзаг'**
  String get templateKindZigzag;

  /// Шаблон узора
  ///
  /// In ru, this message translates to:
  /// **'Ромбы'**
  String get templateKindDiamonds;

  /// Шаблон узора
  ///
  /// In ru, this message translates to:
  /// **'Шахматка'**
  String get templateKindChecker;

  /// Шаблон узора
  ///
  /// In ru, this message translates to:
  /// **'Градиент'**
  String get templateKindGradient;

  /// Шаблон узора
  ///
  /// In ru, this message translates to:
  /// **'Бордюр'**
  String get templateKindBorder;

  /// Параметр: число бусин в ряду
  ///
  /// In ru, this message translates to:
  /// **'Бусин в ряду'**
  String get templateWidth;

  /// Параметр: число рядов
  ///
  /// In ru, this message translates to:
  /// **'Рядов'**
  String get templateHeight;

  /// Параметр полос
  ///
  /// In ru, this message translates to:
  /// **'Ширина полосы'**
  String get templateStripeWidth;

  /// Параметр зигзага
  ///
  /// In ru, this message translates to:
  /// **'Размах зигзага'**
  String get templateAmplitude;

  /// Параметр зигзага
  ///
  /// In ru, this message translates to:
  /// **'Толщина линии'**
  String get templateZigzagThickness;

  /// Параметр зигзага
  ///
  /// In ru, this message translates to:
  /// **'Просвет между линиями'**
  String get templateGap;

  /// Параметр ромбов
  ///
  /// In ru, this message translates to:
  /// **'Размер ромба'**
  String get templateDiamondSize;

  /// Параметр шахматки
  ///
  /// In ru, this message translates to:
  /// **'Сторона клетки'**
  String get templateCellSize;

  /// Параметр градиента
  ///
  /// In ru, this message translates to:
  /// **'Ступеней градиента'**
  String get templateSteps;

  /// Параметр бордюра
  ///
  /// In ru, this message translates to:
  /// **'Толщина бордюра'**
  String get templateBorderThickness;

  /// Параметр: ось полос и градиента
  ///
  /// In ru, this message translates to:
  /// **'Направление'**
  String get templateAxis;

  /// Направление изменения цвета
  ///
  /// In ru, this message translates to:
  /// **'Слева направо'**
  String get templateAxisX;

  /// Направление изменения цвета
  ///
  /// In ru, this message translates to:
  /// **'Сверху вниз'**
  String get templateAxisY;

  /// Без симметрии
  ///
  /// In ru, this message translates to:
  /// **'Нет'**
  String get templateSymmetryNone;

  /// Зеркало по горизонтали
  ///
  /// In ru, this message translates to:
  /// **'Лево и право'**
  String get templateSymmetryHorizontal;

  /// Зеркало по вертикали
  ///
  /// In ru, this message translates to:
  /// **'Верх и низ'**
  String get templateSymmetryVertical;

  /// Зеркало по обеим осям
  ///
  /// In ru, this message translates to:
  /// **'Обе оси'**
  String get templateSymmetryBoth;

  /// Пояснение под выбором симметрии
  ///
  /// In ru, this message translates to:
  /// **'В этой технике ряды сдвинуты на полбусины, поэтому отражение получится с небольшим сдвигом.'**
  String get templateSymmetryApproximate;

  /// Кнопка добавления цвета в полосы
  ///
  /// In ru, this message translates to:
  /// **'Добавить цвет'**
  String get templateAddColor;

  /// Кнопка в листе выбора цвета
  ///
  /// In ru, this message translates to:
  /// **'Убрать этот цвет'**
  String get templateRemoveColor;

  /// Заголовок листа выбора цвета
  ///
  /// In ru, this message translates to:
  /// **'Выберите цвет'**
  String get templatePickColorTitle;

  /// Пустой результат поиска цвета
  ///
  /// In ru, this message translates to:
  /// **'Ничего не найдено'**
  String get templateColorEmpty;

  /// Подпись кнопки «−» у числового поля
  ///
  /// In ru, this message translates to:
  /// **'Меньше'**
  String get templateValueMinus;

  /// Подпись кнопки «+» у числового поля
  ///
  /// In ru, this message translates to:
  /// **'Больше'**
  String get templateValuePlus;

  /// Ошибка загрузки каталога
  ///
  /// In ru, this message translates to:
  /// **'Каталог цветов недоступен. Попробуйте ещё раз.'**
  String get templateProblemCatalog;

  /// Ошибка параметров
  ///
  /// In ru, this message translates to:
  /// **'Узор с такими параметрами не собрать. Попробуйте изменить размер или цвета.'**
  String get templateProblemParameters;

  /// Ошибка сохранения
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить узор. Попробуйте ещё раз.'**
  String get templateProblemSave;

  /// Кнопка повторной загрузки каталога
  ///
  /// In ru, this message translates to:
  /// **'Повторить'**
  String get templateRetry;

  /// Подпись образца цвета в узоре
  ///
  /// In ru, this message translates to:
  /// **'Цвет {number}'**
  String templateColorSlot(int number);

  /// Название проекта по умолчанию
  ///
  /// In ru, this message translates to:
  /// **'{kind} {width}×{height}'**
  String templateDefaultName(String kind, int width, int height);

  /// Подпись предпросмотра для VoiceOver
  ///
  /// In ru, this message translates to:
  /// **'Предпросмотр узора: {width} бусин в ряду, {height} рядов'**
  String templatePreviewLabel(int width, int height);

  /// Размер бисера в выборе
  ///
  /// In ru, this message translates to:
  /// **'{shape} {size}'**
  String templateBeadSize(String shape, String size);

  /// Закрыть колесо выбора значения
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get templateDone;

  /// Пункт листа «Новый проект»: схема по фотографии
  ///
  /// In ru, this message translates to:
  /// **'Схема из картинки'**
  String get libraryImageToGrid;

  /// Заголовок мастера схемы по картинке
  ///
  /// In ru, this message translates to:
  /// **'Схема из картинки'**
  String get imageWizardTitle;

  /// Кнопка выхода из мастера
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get imageWizardCancel;

  /// Подсказка на первом экране мастера
  ///
  /// In ru, this message translates to:
  /// **'Выберите картинку: по ней получится схема для плетения.'**
  String get imageWizardPickHint;

  /// Источник картинки: камера
  ///
  /// In ru, this message translates to:
  /// **'Сделать снимок'**
  String get imageWizardSourceCamera;

  /// Источник картинки: библиотека Фото
  ///
  /// In ru, this message translates to:
  /// **'Выбрать из Фото'**
  String get imageWizardSourcePhotos;

  /// Источник картинки: Файлы
  ///
  /// In ru, this message translates to:
  /// **'Выбрать из Файлов'**
  String get imageWizardSourceFiles;

  /// Индикатор открытия файла
  ///
  /// In ru, this message translates to:
  /// **'Открываю картинку…'**
  String get imageWizardOpening;

  /// Поворот картинки на 90° против часовой стрелки
  ///
  /// In ru, this message translates to:
  /// **'Повернуть влево'**
  String get imageWizardRotateLeft;

  /// Поворот картинки на 90° по часовой стрелке
  ///
  /// In ru, this message translates to:
  /// **'Повернуть вправо'**
  String get imageWizardRotateRight;

  /// Кнопка обрезки картинки
  ///
  /// In ru, this message translates to:
  /// **'Обрезка…'**
  String get imageWizardCrop;

  /// Подпись предпросмотра для VoiceOver
  ///
  /// In ru, this message translates to:
  /// **'Предпросмотр схемы'**
  String get imageWizardPreviewLabel;

  /// Подпись исходной картинки для VoiceOver
  ///
  /// In ru, this message translates to:
  /// **'Исходная картинка'**
  String get imageWizardOriginalLabel;

  /// Переключатель вида предпросмотра: плоская схема
  ///
  /// In ru, this message translates to:
  /// **'Схема'**
  String get imageWizardLookChart;

  /// Переключатель вида предпросмотра: реалистичный вид бусин
  ///
  /// In ru, this message translates to:
  /// **'Как будет'**
  String get imageWizardLookRealistic;

  /// Кнопка возврата из полноэкранного предпросмотра к параметрам мастера
  ///
  /// In ru, this message translates to:
  /// **'Параметры'**
  String get imageWizardFullPreviewBack;

  /// Подсказка в полноэкранном предпросмотре
  ///
  /// In ru, this message translates to:
  /// **'Щипком меняйте масштаб, пальцем двигайте схему'**
  String get imageWizardFullPreviewHint;

  /// No description provided for @threadCheckTitle.
  ///
  /// In ru, this message translates to:
  /// **'Проверка нитки'**
  String get threadCheckTitle;

  /// Подсказка в предпросмотре
  ///
  /// In ru, this message translates to:
  /// **'Нажмите на клетку, чтобы увидеть, какие нитки ближе всего к цвету фото'**
  String get threadCheckHint;

  /// Подпись образца цвета клетки на фото
  ///
  /// In ru, this message translates to:
  /// **'Цвет на фото'**
  String get threadCheckSource;

  /// Подпись образца выбранной нитки
  ///
  /// In ru, this message translates to:
  /// **'В схеме'**
  String get threadCheckChosen;

  /// Заголовок списка ближайших ниток
  ///
  /// In ru, this message translates to:
  /// **'Ближайшие нитки каталога'**
  String get threadCheckNearestTitle;

  /// Расстояние до цвета фото; {value} — число с одним знаком
  ///
  /// In ru, this message translates to:
  /// **'ΔE {value}'**
  String threadCheckDelta(String value);

  /// Метка выбранной нитки
  ///
  /// In ru, this message translates to:
  /// **'в схеме клетка'**
  String get threadCheckBadgeChosen;

  /// Метка нитки, которая есть в палитре схемы
  ///
  /// In ru, this message translates to:
  /// **'есть в палитре'**
  String get threadCheckBadgeInPalette;

  /// Метка нитки, которой нет в палитре схемы
  ///
  /// In ru, this message translates to:
  /// **'нет в палитре'**
  String get threadCheckBadgeMissing;

  /// Вердикт проверки
  ///
  /// In ru, this message translates to:
  /// **'Выбрана самая близкая нитка каталога.'**
  String get threadCheckVerdictNearest;

  /// Вердикт проверки: приоритет бренда
  ///
  /// In ru, this message translates to:
  /// **'Ближе нитка другого бренда, но основной бренд в приоритете: чужая нитка берётся, только если ближе заметно (ΔE от 3).'**
  String get threadCheckVerdictBrand;

  /// Вердикт проверки: нитки нет в палитре
  ///
  /// In ru, this message translates to:
  /// **'Ближайшей нитки нет в палитре схемы: цветов ограничено, она не набрала клеток или её уже заняли соседние оттенки. Можно добавить цветов.'**
  String get threadCheckVerdictMissing;

  /// Вердикт проверки: палитра ближе
  ///
  /// In ru, this message translates to:
  /// **'В палитре схемы есть нитка ближе, но клетка взяла другую: при раскладке учитываются пиксели клетки, соседи и очистка одиночных клеток.'**
  String get threadCheckVerdictPalette;

  /// Сообщение, если проверка клетки невозможна
  ///
  /// In ru, this message translates to:
  /// **'Для этой клетки проверить нечего: она пустая, на поле или палитра не из каталога.'**
  String get threadCheckNone;

  /// Заголовок полноэкранного предпросмотра схемы
  ///
  /// In ru, this message translates to:
  /// **'Предпросмотр'**
  String get imageWizardFullPreviewTitle;

  /// Кнопка под предпросмотром мастера: открыть схему на весь экран
  ///
  /// In ru, this message translates to:
  /// **'Во весь экран'**
  String get imageWizardFullPreviewOpen;

  /// Подсказка про сравнение до/после
  ///
  /// In ru, this message translates to:
  /// **'Удерживайте схему, чтобы увидеть исходную картинку'**
  String get imageWizardCompareHint;

  /// Индикатор расчёта предпросмотра
  ///
  /// In ru, this message translates to:
  /// **'Считаю схему…'**
  String get imageWizardCalculating;

  /// Размер получившейся схемы: ширина × высота и число цветов
  ///
  /// In ru, this message translates to:
  /// **'{columns} × {rows} бусин, {colors, plural, one{{colors} цвет} few{{colors} цвета} many{{colors} цветов} other{{colors} цветов}}'**
  String imageWizardSize(int columns, int rows, int colors);

  /// Заголовок выбора техники
  ///
  /// In ru, this message translates to:
  /// **'Техника'**
  String get imageWizardTechnique;

  /// Заголовок выбора размера бисера
  ///
  /// In ru, this message translates to:
  /// **'Бисер'**
  String get imageWizardBeadSize;

  /// Заголовок ползунка ширины
  ///
  /// In ru, this message translates to:
  /// **'Ширина схемы'**
  String get imageWizardWidth;

  /// Подпись кнопки «−» у ползунка
  ///
  /// In ru, this message translates to:
  /// **'Уменьшить: {title}'**
  String imageWizardDecrease(String title);

  /// Подпись кнопки «+» у ползунка
  ///
  /// In ru, this message translates to:
  /// **'Увеличить: {title}'**
  String imageWizardIncrease(String title);

  /// Кнопка подтверждения числа, введённого с клавиатуры
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get imageWizardApply;

  /// Заголовок ползунка числа цветов
  ///
  /// In ru, this message translates to:
  /// **'Цветов в схеме'**
  String get imageWizardColorCount;

  /// Заголовок выбора источника цветов
  ///
  /// In ru, this message translates to:
  /// **'Цвета бисера'**
  String get imageWizardPalette;

  /// Цвета берутся из каталога бисера
  ///
  /// In ru, this message translates to:
  /// **'Из каталога'**
  String get imageWizardPaletteCatalog;

  /// Цвета подбираются по картинке свободно
  ///
  /// In ru, this message translates to:
  /// **'Любые'**
  String get imageWizardPaletteFree;

  /// Пояснение, когда каталог пуст под выбранный размер
  ///
  /// In ru, this message translates to:
  /// **'В каталоге нет бисера такого размера, поэтому цвета подобраны свободно.'**
  String get imageWizardCatalogMissing;

  /// Подпись выбора серии бисера в палитре
  ///
  /// In ru, this message translates to:
  /// **'Серия бисера'**
  String get imageWizardBeadSeries;

  /// Серия Miyuki Delica
  ///
  /// In ru, this message translates to:
  /// **'Delica'**
  String get imageWizardSeriesDelica;

  /// Серия Toho Round
  ///
  /// In ru, this message translates to:
  /// **'Круглый Toho'**
  String get imageWizardSeriesRound;

  /// Группа отделок бисера: непрозрачный и матовый
  ///
  /// In ru, this message translates to:
  /// **'Непрозрачный и матовый'**
  String get imageWizardFinishSolid;

  /// Группа отделок бисера: блестящий
  ///
  /// In ru, this message translates to:
  /// **'Блестящий'**
  String get imageWizardFinishLuster;

  /// Группа отделок бисера: прозрачный и с линией
  ///
  /// In ru, this message translates to:
  /// **'Прозрачный и с линией'**
  String get imageWizardFinishTransparent;

  /// Пояснение, когда каталог после отбора беднее числа цветов
  ///
  /// In ru, this message translates to:
  /// **'В выбранной серии и отделках всего {available} цветов, а в схеме их до {wanted}: попробуй другую серию или отделки, либо выбери «Любые».'**
  String imageWizardCatalogFew(int available, int wanted);

  /// Подсказка размера для бисера
  ///
  /// In ru, this message translates to:
  /// **'Для этого фото лучше от {columns} бусин по ширине и {colors} цветов, около {cm} см.'**
  String imageWizardSizeHintBeads(int columns, int colors, String cm);

  /// Подсказка размера для вышивки в сантиметрах на текущей канве
  ///
  /// In ru, this message translates to:
  /// **'Для этого фото на канве {fabric} лучше от {cm} см ({columns} крестиков) и {colors} цветов.'**
  String imageWizardSizeHintStitch(String fabric, String cm, int columns, int colors);

  /// Пояснение к подсказке размера, когда порог качества не достигнут
  ///
  /// In ru, this message translates to:
  /// **'Мелкие детали этого фото не получатся даже на самом большом размере.'**
  String get imageWizardSizeHintLimit;

  /// Кнопка: применить подсказку размера
  ///
  /// In ru, this message translates to:
  /// **'Применить'**
  String get imageWizardSizeHintApply;

  /// Подсказка размера уже применена
  ///
  /// In ru, this message translates to:
  /// **'Размер подобран по фото'**
  String get imageWizardSizeHintApplied;

  /// Заголовок выбора размера по назначению
  ///
  /// In ru, this message translates to:
  /// **'Размер по назначению'**
  String get imageWizardPurpose;

  /// Размер по назначению: узкая полоса браслета
  ///
  /// In ru, this message translates to:
  /// **'Браслет'**
  String get imageWizardPurposeBracelet;

  /// Размер по назначению: панно
  ///
  /// In ru, this message translates to:
  /// **'Панно'**
  String get imageWizardPurposePanel;

  /// Размер по назначению: картина
  ///
  /// In ru, this message translates to:
  /// **'Картина'**
  String get imageWizardPurposePicture;

  /// Расшифровка размера по назначению в бисере
  ///
  /// In ru, this message translates to:
  /// **'{columns} бусин, около {cm} см'**
  String imageWizardPurposeBeads(int columns, String cm);

  /// Предупреждение: для фото с лицом схема из бисера слишком узкая
  ///
  /// In ru, this message translates to:
  /// **'Бисера на такое лицо не хватает: на {columns} столбцах глаза и губы не получатся. Возьми размер из подсказки или вышивку.'**
  String imageWizardBeadsFewForFace(int columns);

  /// Действие: перейти с бисера на вышивку
  ///
  /// In ru, this message translates to:
  /// **'Сделать вышивкой'**
  String get imageWizardToStitch;

  /// Заголовок выбора предустановки генератора
  ///
  /// In ru, this message translates to:
  /// **'Детальность'**
  String get imageWizardPreset;

  /// Предустановка: крупные чистые области
  ///
  /// In ru, this message translates to:
  /// **'Проще'**
  String get imageWizardPresetSimpler;

  /// Предустановка по умолчанию
  ///
  /// In ru, this message translates to:
  /// **'Средне'**
  String get imageWizardPresetBalanced;

  /// Детальность без предустановки: простой перенос фото в клетки, больше исходных деталей и одиночных клеток
  ///
  /// In ru, this message translates to:
  /// **'Как на фото'**
  String get imageWizardPresetAsIs;

  /// Предустановка: больше мелких деталей
  ///
  /// In ru, this message translates to:
  /// **'Детально'**
  String get imageWizardPresetDetailed;

  /// Строка мастера вышивки: открывает список ниток и канвы к покупке
  ///
  /// In ru, this message translates to:
  /// **'Список закупки'**
  String get imageWizardShopping;

  /// Строка параметров и заголовок режима кисти
  ///
  /// In ru, this message translates to:
  /// **'Выделить важное'**
  String get imageWizardBrushTitle;

  /// Подсказка под кнопками поворота и обрезки, когда есть мазки кисти «важное»
  ///
  /// In ru, this message translates to:
  /// **'Выделение сохранится при обрезке и повороте.'**
  String get imageWizardBrushCropHint;

  /// Бейдж строки, когда есть мазки
  ///
  /// In ru, this message translates to:
  /// **'Выделено вручную'**
  String get imageWizardBrushManual;

  /// Кнопка: убрать все мазки
  ///
  /// In ru, this message translates to:
  /// **'Сбросить выделение'**
  String get imageWizardBrushReset;

  /// Кнопка режима кисти
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get imageWizardBrushDone;

  /// Подсказка режима кисти
  ///
  /// In ru, this message translates to:
  /// **'Один палец рисует, два масштабируют.'**
  String get imageWizardBrushHint;

  /// Переключатель показа найденной маски
  ///
  /// In ru, this message translates to:
  /// **'Показать, что генератор считает важным'**
  String get imageWizardBrushShowAuto;

  /// Кнопка: добавлять важное
  ///
  /// In ru, this message translates to:
  /// **'Кисть'**
  String get imageWizardBrushBrush;

  /// Кнопка: стирать ваши мазки
  ///
  /// In ru, this message translates to:
  /// **'Ластик'**
  String get imageWizardBrushEraser;

  /// Размер кисти
  ///
  /// In ru, this message translates to:
  /// **'Малый'**
  String get imageWizardBrushSmall;

  /// Размер кисти
  ///
  /// In ru, this message translates to:
  /// **'Средний'**
  String get imageWizardBrushMedium;

  /// Размер кисти
  ///
  /// In ru, this message translates to:
  /// **'Крупный'**
  String get imageWizardBrushLarge;

  /// Кнопка: убрать все ваши мазки
  ///
  /// In ru, this message translates to:
  /// **'Очистить'**
  String get imageWizardBrushClear;

  /// Подтверждение очистки
  ///
  /// In ru, this message translates to:
  /// **'Убрать все ваши мазки? Найденное генератором останется. Это можно отменить.'**
  String get imageWizardBrushClearMessage;

  /// Кнопка: отменить последний мазок
  ///
  /// In ru, this message translates to:
  /// **'Отменить'**
  String get imageWizardBrushUndo;

  /// Пустое состояние: масок нет
  ///
  /// In ru, this message translates to:
  /// **'Генератор сам ничего не выделил. Проведите кистью по самому важному.'**
  String get imageWizardBrushEmpty;

  /// Легенда предпросмотра
  ///
  /// In ru, this message translates to:
  /// **'Нашёл генератор'**
  String get imageWizardBrushLegendFound;

  /// Легенда предпросмотра
  ///
  /// In ru, this message translates to:
  /// **'Ваши мазки'**
  String get imageWizardBrushLegendMine;

  /// Подпись области рисования для VoiceOver
  ///
  /// In ru, this message translates to:
  /// **'Картинка: проведите пальцем по важному'**
  String get imageWizardBrushCanvas;

  /// Кнопка размера кисти при крупном шрифте
  ///
  /// In ru, this message translates to:
  /// **'Размер: {name}'**
  String imageWizardBrushSizeMenu(String name);

  /// Переключатель: учитывать найденные на фото лица и объект
  ///
  /// In ru, this message translates to:
  /// **'Выделять главное'**
  String get imageWizardUseMasks;

  /// Пояснение к выделению главного
  ///
  /// In ru, this message translates to:
  /// **'Лица и главный предмет получают больше цветов и деталей, фон — меньше.'**
  String get imageWizardUseMasksHint;

  /// Предупреждение: лицо на схеме слишком мелкое
  ///
  /// In ru, this message translates to:
  /// **'{cells, plural, one{Лицо шириной всего {cells} бусина} few{Лицо шириной всего {cells} бусины} many{Лицо шириной всего {cells} бусин} other{Лицо шириной всего {cells} бусин}}: глаза и губы могут не получиться. Нужно хотя бы {min}.'**
  String imageWizardFaceSmall(int cells, int min);

  /// Действие: обрезать фото вокруг лица
  ///
  /// In ru, this message translates to:
  /// **'Обрезать по лицу'**
  String get imageWizardFaceCrop;

  /// Действие: увеличить ширину схемы, чтобы лицо стало крупнее
  ///
  /// In ru, this message translates to:
  /// **'Схема шире'**
  String get imageWizardFaceWider;

  /// Заголовок выбора, что делать с фоном фото
  ///
  /// In ru, this message translates to:
  /// **'Фон'**
  String get imageWizardBackground;

  /// Фон как на фото
  ///
  /// In ru, this message translates to:
  /// **'Оставить'**
  String get imageWizardBackgroundKeep;

  /// Фон в несколько спокойных цветов
  ///
  /// In ru, this message translates to:
  /// **'Упростить'**
  String get imageWizardBackgroundSimplify;

  /// Фон без бусин
  ///
  /// In ru, this message translates to:
  /// **'Убрать'**
  String get imageWizardBackgroundRemove;

  /// Переключатель обводки главного предмета
  ///
  /// In ru, this message translates to:
  /// **'Обводка'**
  String get imageWizardOutline;

  /// Пояснение к обводке
  ///
  /// In ru, this message translates to:
  /// **'Тёмная линия в одну бусину вокруг главного: силуэт виден сразу.'**
  String get imageWizardOutlineHint;

  /// Заголовок выбора ремесла в мастере схемы по картинке
  ///
  /// In ru, this message translates to:
  /// **'Что делаем'**
  String get imageWizardCraft;

  /// Ремесло в мастере: бисероплетение
  ///
  /// In ru, this message translates to:
  /// **'Бисер'**
  String get imageWizardCraftBeading;

  /// Ремесло в мастере: вышивка крестиком
  ///
  /// In ru, this message translates to:
  /// **'Вышивка'**
  String get imageWizardCraftStitch;

  /// Заголовок выбора производителя мулине в мастере схемы из фото
  ///
  /// In ru, this message translates to:
  /// **'Производитель мулине'**
  String get imageWizardFlossBrand;

  /// Заголовок выбора канвы для вышивки
  ///
  /// In ru, this message translates to:
  /// **'Канва'**
  String get imageWizardFabric;

  /// Канва Аида: плотность в клетках на дюйм
  ///
  /// In ru, this message translates to:
  /// **'Аида {count}'**
  String imageWizardFabricAida(int count);

  /// Канва равномерка: нитей на дюйм и через сколько нитей крестик
  ///
  /// In ru, this message translates to:
  /// **'Равномерка {count}, через {over}'**
  String imageWizardFabricEvenweave(int count, int over);

  /// Канва лён: нитей на дюйм и через сколько нитей крестик
  ///
  /// In ru, this message translates to:
  /// **'Лён {count}, через {over}'**
  String imageWizardFabricLinen(int count, int over);

  /// Заголовок выбора цвета канвы
  ///
  /// In ru, this message translates to:
  /// **'Цвет канвы'**
  String get imageWizardFabricColor;

  /// Цвет канвы
  ///
  /// In ru, this message translates to:
  /// **'Белая'**
  String get imageWizardCanvasWhite;

  /// Цвет канвы
  ///
  /// In ru, this message translates to:
  /// **'Молочная'**
  String get imageWizardCanvasCream;

  /// Цвет канвы
  ///
  /// In ru, this message translates to:
  /// **'Под лён'**
  String get imageWizardCanvasLinen;

  /// Цвет канвы
  ///
  /// In ru, this message translates to:
  /// **'Серая'**
  String get imageWizardCanvasGray;

  /// Цвет канвы
  ///
  /// In ru, this message translates to:
  /// **'Чёрная'**
  String get imageWizardCanvasBlack;

  /// Заголовок ползунка ширины вышивки в сантиметрах
  ///
  /// In ru, this message translates to:
  /// **'Ширина вышивки'**
  String get imageWizardWidthCm;

  /// Заголовок строки высоты схемы
  ///
  /// In ru, this message translates to:
  /// **'Высота'**
  String get imageWizardHeight;

  /// Высота схемы в рядах (подпись под ползунком высоты)
  ///
  /// In ru, this message translates to:
  /// **'{rows, plural, one{{rows} ряд} few{{rows} ряда} many{{rows} рядов} other{{rows} рядов}}'**
  String imageWizardHeightRows(int rows);

  /// Кнопка: высота снова считается по пропорциям фото
  ///
  /// In ru, this message translates to:
  /// **'По фото'**
  String get imageWizardHeightAuto;

  /// Сегмент: фото обрезается под заданную высоту
  ///
  /// In ru, this message translates to:
  /// **'Обрезать'**
  String get imageWizardFitCrop;

  /// Сегмент: фото остаётся целиком, схема получает пустые поля
  ///
  /// In ru, this message translates to:
  /// **'Оставить поля'**
  String get imageWizardFitMargins;

  /// Пояснение к приглушённому сегменту, пока высота автоматическая
  ///
  /// In ru, this message translates to:
  /// **'Высота считается по фото, обрезать и добавлять поля не нужно.'**
  String get imageWizardFitAutoNote;

  /// Пояснение к режиму «Обрезать»
  ///
  /// In ru, this message translates to:
  /// **'Фото обрежется по высоте: лишнее сверху и снизу уйдёт. Кадр виден в предпросмотре.'**
  String get imageWizardFitCropNote;

  /// Пояснение к режиму «Оставить поля» у вышивки
  ///
  /// In ru, this message translates to:
  /// **'Схема получит пустые поля сверху и снизу. На предпросмотре они заштрихованы.'**
  String get imageWizardFitMarginsNoteStitch;

  /// Пояснение к режиму «Оставить поля» у бисера
  ///
  /// In ru, this message translates to:
  /// **'Схема получит пустые ряды сверху и снизу. На предпросмотре они заштрихованы.'**
  String get imageWizardFitMarginsNoteBead;

  /// Причина, по которой «Оставить поля» недоступно на станке и в квадратном плетении
  ///
  /// In ru, this message translates to:
  /// **'На станке пустые ряды не оставить: можно только обрезать.'**
  String get imageWizardFitLoomNote;

  /// Строка «Обрезка…»: рамка не задана
  ///
  /// In ru, this message translates to:
  /// **'Рамка не задана'**
  String get imageWizardCropRowFree;

  /// Подпись под предпросмотром: размер кадра, который берётся из фото
  ///
  /// In ru, this message translates to:
  /// **'Рамка: {size}'**
  String imageWizardCropFrame(String size);

  /// Подпись под предпросмотром: часть фото вне кадра не попадёт в схему
  ///
  /// In ru, this message translates to:
  /// **'Лишнее уйдёт'**
  String get imageWizardCropExcess;

  /// Подпись под предпросмотром: пустые поля схемы показаны штриховкой
  ///
  /// In ru, this message translates to:
  /// **'Поля: штриховка'**
  String get imageWizardMarginsHatched;

  /// Размер кадра или вышивки в сантиметрах
  ///
  /// In ru, this message translates to:
  /// **'{width} × {height} см'**
  String imageWizardFrameSizeCm(String width, String height);

  /// Размер кадра бисерной схемы в клетках: ширина × высота рядов
  ///
  /// In ru, this message translates to:
  /// **'{width} × {height} рядов'**
  String imageWizardFrameSizeRows(int width, int height);

  /// Длина в сантиметрах
  ///
  /// In ru, this message translates to:
  /// **'{cm} см'**
  String imageWizardCm(String cm);

  /// Размер схемы вышивки: клетки и сантиметры
  ///
  /// In ru, this message translates to:
  /// **'{columns} × {rows} крестиков, {width} × {height} см, {colors, plural, one{{colors} цвет} few{{colors} цвета} many{{colors} цветов} other{{colors} цветов}}, {fabric}'**
  String imageWizardSizeStitch(int columns, int rows, String width, String height, int colors, String fabric);

  /// Пояснение под ползунком ширины вышивки: сколько крестиков и какая плотность канвы
  ///
  /// In ru, this message translates to:
  /// **'{columns} крестиков в ширину. На канве {fabric} их {perCm} на сантиметр.'**
  String imageWizardWidthCrosses(int columns, String fabric, String perCm);

  /// Пояснение под размером вышивки: канва и размер отреза ткани
  ///
  /// In ru, this message translates to:
  /// **'На канве {fabric}. Отрез берите с запасом по 5 см с каждой стороны: около {width} × {height} см.'**
  String imageWizardStitchOnFabric(String fabric, String width, String height);

  /// Заголовок выбора источника цветов для вышивки
  ///
  /// In ru, this message translates to:
  /// **'Цвета мулине'**
  String get imageWizardFlossPalette;

  /// Пояснение, когда каталог мулине пуст
  ///
  /// In ru, this message translates to:
  /// **'В каталоге нет мулине этого бренда, поэтому цвета подобраны свободно.'**
  String get imageWizardFlossMissing;

  /// Переключатель контуров-бэкстича
  ///
  /// In ru, this message translates to:
  /// **'Контуры'**
  String get imageWizardBackstitch;

  /// Пояснение к контурам
  ///
  /// In ru, this message translates to:
  /// **'Тёмная линия бэкстичем по краям предмета и резким границам: форма читается чётче.'**
  String get imageWizardBackstitchHint;

  /// Сколько стежков бэкстича получилось
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} стежок контура} few{{count} стежка контура} many{{count} стежков контура} other{{count} стежков контура}}'**
  String imageWizardBackstitchCount(int count);

  /// Переключатель: брать цвета только из запаса ниток или бисера
  ///
  /// In ru, this message translates to:
  /// **'Только из моего запаса'**
  String get imageWizardStash;

  /// Пояснение к переключателю «Только из моего запаса»
  ///
  /// In ru, this message translates to:
  /// **'Схема соберётся из тех ниток и бисера, что у тебя уже есть. Запас меняется в «Моём запасе».'**
  String get imageWizardStashHint;

  /// Пояснение, когда в запасе нет ни одного подходящего цвета
  ///
  /// In ru, this message translates to:
  /// **'В запасе нет подходящих цветов, поэтому схему не из чего собирать. Добавь нитки или бисер в «Мой запас» или выключи переключатель.'**
  String get imageWizardStashEmpty;

  /// Пояснение, когда в запасе меньше цветов, чем в схеме
  ///
  /// In ru, this message translates to:
  /// **'В запасе подходит всего {available, plural, one{{available} цвет} few{{available} цвета} many{{available} цветов} other{{available} цветов}}, а в схеме их до {wanted}: она получится из того, что есть.'**
  String imageWizardStashFew(int available, int wanted);

  /// Переключатель: добирать нитки других брендов мулине там, где у основного нет близкого цвета
  ///
  /// In ru, this message translates to:
  /// **'Нитки других производителей'**
  String get imageWizardOtherBrands;

  /// Пояснение к переключателю «Нитки других производителей»
  ///
  /// In ru, this message translates to:
  /// **'Если у {brand} нет близкого цвета, схема возьмёт нитку другого бренда. Основными останутся нитки {brand}.'**
  String imageWizardOtherBrandsHint(String brand);

  /// Режим выбора брендов добора: любой бренд каталога
  ///
  /// In ru, this message translates to:
  /// **'Авто'**
  String get imageWizardOtherBrandsAuto;

  /// Сводка по брендам ниток схемы, когда они не одного производителя
  ///
  /// In ru, this message translates to:
  /// **'Основная часть — {main}, {mainCount, plural, one{{mainCount} нитка} few{{mainCount} нитки} many{{mainCount} ниток} other{{mainCount} нитки}}; ещё {count}: {brands}'**
  String flossBrandMix(String main, int mainCount, int count, String brands);

  /// Переключатель смешанной техники: полукрест поверх креста
  ///
  /// In ru, this message translates to:
  /// **'Смешанные стежки'**
  String get imageWizardMixed;

  /// Пояснение к смешанным стежкам
  ///
  /// In ru, this message translates to:
  /// **'Сверху на полный крест кладётся полукрест другой нитки из этой же схемы: плавные переходы без новых цветов. Шьётся дольше.'**
  String get imageWizardMixedHint;

  /// Сколько полукрестов предложено
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{Один полукрест} few{{count} полукреста} many{{count} полукрестов} other{{count} полукрестов}} сверху крестов.'**
  String imageWizardMixedCount(int count);

  /// Заголовок ползунка силы подъёма глубоких теней фото (вышивка, нитки из каталога)
  ///
  /// In ru, this message translates to:
  /// **'Тени'**
  String get imageWizardShadows;

  /// Пояснение к ползунку «Тени»
  ///
  /// In ru, this message translates to:
  /// **'Светлее только глубокие тени: тёмные места лучше попадают в нитки'**
  String get imageWizardShadowsHint;

  /// Переключатель: сила подъёма теней подбирается по фото и ниткам
  ///
  /// In ru, this message translates to:
  /// **'Авто'**
  String get imageWizardShadowsAuto;

  /// Какую силу подъёма теней подобрал автоподбор
  ///
  /// In ru, this message translates to:
  /// **'Авто: {percent} %'**
  String imageWizardShadowsAutoValue(int percent);

  /// Сила подъёма теней, заданная вручную
  ///
  /// In ru, this message translates to:
  /// **'{percent} %'**
  String imageWizardShadowsValue(int percent);

  /// Переключатель бленда мулине
  ///
  /// In ru, this message translates to:
  /// **'Бленды из двух ниток'**
  String get imageWizardBlends;

  /// Пояснение к блендам: сколько предложений нашлось
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{Одно место} few{{count} места} many{{count} мест} other{{count} мест}} лучше выходит, если взять две нитки в иголку. Включите, и они заменят одиночные цвета.'**
  String imageWizardBlendsHint(int count);

  /// Подсказка в поле названия схемы
  ///
  /// In ru, this message translates to:
  /// **'Название'**
  String get imageWizardName;

  /// Кнопка «Сохранить» в панели навигации мастера
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get imageWizardSave;

  /// Группа параметров мастера: ремесло, техника, канва или бисер
  ///
  /// In ru, this message translates to:
  /// **'Основа'**
  String get imageWizardToolBase;

  /// Группа параметров мастера: ширина, высота, обрезка
  ///
  /// In ru, this message translates to:
  /// **'Размер'**
  String get imageWizardToolSize;

  /// Группа параметров мастера: число цветов и палитра
  ///
  /// In ru, this message translates to:
  /// **'Цвета'**
  String get imageWizardToolColors;

  /// Группа параметров мастера: детальность, фон, выделение главного
  ///
  /// In ru, this message translates to:
  /// **'Детали'**
  String get imageWizardToolDetails;

  /// Группа мастера: закупка и печать
  ///
  /// In ru, this message translates to:
  /// **'Итог'**
  String get imageWizardToolTotal;

  /// Заголовок мастера, когда в нём правят уже сохранённую схему
  ///
  /// In ru, this message translates to:
  /// **'Изменить схему'**
  String get imageWizardEditTitle;

  /// Подсказка на первом шаге правки схемы, созданной без сохранённого фото
  ///
  /// In ru, this message translates to:
  /// **'Исходного фото у этой схемы не сохранилось. Выберите его снова: размер, канва и техника останутся как были.'**
  String get imageWizardEditNoPhoto;

  /// Заголовок вопроса при сохранении изменений схемы, по которой уже работали
  ///
  /// In ru, this message translates to:
  /// **'У схемы есть отметки'**
  String get imageWizardProgressTitle;

  /// Пояснение к вопросу при сохранении изменений схемы с отметками
  ///
  /// In ru, this message translates to:
  /// **'Новая схема не совпадёт с прежней, и отметки к ней не подойдут. Сохранить изменения как новую схему? Прежняя останется как есть.'**
  String get imageWizardProgressMessage;

  /// Кнопка: сохранить изменённую схему отдельным проектом
  ///
  /// In ru, this message translates to:
  /// **'Сохранить как новую'**
  String get imageWizardSaveAsCopy;

  /// Индикатор сохранения
  ///
  /// In ru, this message translates to:
  /// **'Сохраняю…'**
  String get imageWizardSaving;

  /// Ошибка источника картинки
  ///
  /// In ru, this message translates to:
  /// **'Не удалось открыть выбранный источник. Проверьте доступ к Фото или камере.'**
  String get imageWizardProblemSourceUnavailable;

  /// Ошибка чтения картинки
  ///
  /// In ru, this message translates to:
  /// **'Не получилось прочитать картинку. Выберите другую.'**
  String get imageWizardProblemUnreadable;

  /// Ошибка расчёта схемы
  ///
  /// In ru, this message translates to:
  /// **'Не удалось посчитать схему. Измените параметры или выберите другую картинку.'**
  String get imageWizardProblemCalculation;

  /// Ошибка сохранения
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить схему. Попробуйте ещё раз.'**
  String get imageWizardProblemSave;

  /// Ошибка названия
  ///
  /// In ru, this message translates to:
  /// **'Дайте схеме название (до 120 символов).'**
  String get imageWizardProblemName;

  /// Заголовок экрана, если при запуске не открылась база данных
  ///
  /// In ru, this message translates to:
  /// **'Не удалось открыть данные'**
  String get startupFailedTitle;

  /// Пояснение на экране ошибки запуска
  ///
  /// In ru, this message translates to:
  /// **'Приложение не смогло открыть свои данные. Ничего не удалено: закройте приложение и откройте его снова. Если это повторяется, покажите разработчику текст ниже.'**
  String get startupFailedBody;

  /// Экран вышивания: схема не открылась
  ///
  /// In ru, this message translates to:
  /// **'Не получилось открыть вышивку. Попробуй ещё раз.'**
  String get stitchLoadFailed;

  /// Закрыть экран вышивания
  ///
  /// In ru, this message translates to:
  /// **'Закрыть'**
  String get stitchClose;

  /// Сколько процентов вышивки сделано
  ///
  /// In ru, this message translates to:
  /// **'{percent}%'**
  String stitchPercent(int percent);

  /// Переключатель способа отметки: по одной клетке
  ///
  /// In ru, this message translates to:
  /// **'Касание'**
  String get stitchToolTap;

  /// Переключатель способа отметки: проводить пальцем
  ///
  /// In ru, this message translates to:
  /// **'Мазок'**
  String get stitchToolStroke;

  /// Переключатель способа отметки: рамкой
  ///
  /// In ru, this message translates to:
  /// **'Область'**
  String get stitchToolArea;

  /// Сколько клеток вышивки сделано
  ///
  /// In ru, this message translates to:
  /// **'Сделано {done} из {total}'**
  String stitchCounter(int done, int total);

  /// Сколько клеток осталось
  ///
  /// In ru, this message translates to:
  /// **'Осталось {count}'**
  String stitchRemaining(int count);

  /// Кнопка: список цветов с остатком
  ///
  /// In ru, this message translates to:
  /// **'Цвета'**
  String get stitchColors;

  /// Заголовок списка цветов в режиме вышивания
  ///
  /// In ru, this message translates to:
  /// **'Что осталось по цветам'**
  String get stitchColorsTitle;

  /// Сколько клеток цвета сделано
  ///
  /// In ru, this message translates to:
  /// **'{done} из {total}'**
  String stitchColorProgress(int done, int total);

  /// Все клетки цвета сделаны
  ///
  /// In ru, this message translates to:
  /// **'Цвет готов'**
  String get stitchColorFinished;

  /// Действие: отметить все клетки цвета сделанными
  ///
  /// In ru, this message translates to:
  /// **'Отметить весь цвет'**
  String get stitchMarkColor;

  /// Действие: снять отметки со всех клеток цвета
  ///
  /// In ru, this message translates to:
  /// **'Снять отметки с цвета'**
  String get stitchUnmarkColor;

  /// Действие: подсветить цвет на схеме
  ///
  /// In ru, this message translates to:
  /// **'Подсветить на схеме'**
  String get stitchHighlightColor;

  /// Кнопка на плашке выбранного цвета: снять подсветку цвета
  ///
  /// In ru, this message translates to:
  /// **'Сбросить выбор цвета'**
  String get stitchResetHighlight;

  /// Кнопка: показать клетку, на которой остановились
  ///
  /// In ru, this message translates to:
  /// **'К месту остановки'**
  String get stitchGoToParked;

  /// Действие: снять метку места остановки
  ///
  /// In ru, this message translates to:
  /// **'Снять метку'**
  String get stitchClearParked;

  /// Подсказка про парковку
  ///
  /// In ru, this message translates to:
  /// **'Долгое касание запоминает место, где остановилась. Ещё одно долгое касание по метке снимает её.'**
  String get stitchParkHint;

  /// Переключатель: показывать прогресс по блокам 10×10
  ///
  /// In ru, this message translates to:
  /// **'Блоки 10×10'**
  String get stitchBlocks;

  /// Кнопка нижней панели вышивания: расход и запас ниток проекта
  ///
  /// In ru, this message translates to:
  /// **'Нитки'**
  String get stitchActionFloss;

  /// Кнопка нижней панели вышивания: блоки 10×10
  ///
  /// In ru, this message translates to:
  /// **'Блоки'**
  String get stitchActionBlocks;

  /// Кнопка нижней панели вышивания: знаки на клетках
  ///
  /// In ru, this message translates to:
  /// **'Символы'**
  String get stitchActionSymbols;

  /// Кнопка нижней панели вышивания, пока места остановки нет
  ///
  /// In ru, this message translates to:
  /// **'Парковка'**
  String get stitchActionParking;

  /// Кнопка панели вышивания при очень крупном шрифте: остальные действия
  ///
  /// In ru, this message translates to:
  /// **'Ещё'**
  String get stitchActionMore;

  /// Кнопка: откатить последнее действие в вышивании
  ///
  /// In ru, this message translates to:
  /// **'Отменить'**
  String get stitchActionUndo;

  /// Тост после мазка, области или цвета целиком
  ///
  /// In ru, this message translates to:
  /// **'Отмечено {count, plural, one{{count} крестик} few{{count} крестика} many{{count} крестиков} other{{count} крестика}}'**
  String stitchUndoMarked(int count);

  /// Тост после снятия отметок мазком, областью или цветом
  ///
  /// In ru, this message translates to:
  /// **'Снято {count, plural, one{{count} крестик} few{{count} крестика} many{{count} крестиков} other{{count} крестика}}'**
  String stitchUndoUnmarked(int count);

  /// Кнопка «−» панели масштаба схемы (VoiceOver)
  ///
  /// In ru, this message translates to:
  /// **'Уменьшить'**
  String get zoomOut;

  /// Кнопка «+» панели масштаба схемы (VoiceOver)
  ///
  /// In ru, this message translates to:
  /// **'Увеличить'**
  String get zoomIn;

  /// Ползунок масштаба схемы (VoiceOver)
  ///
  /// In ru, this message translates to:
  /// **'Масштаб'**
  String get zoomSliderLabel;

  /// Подсказка, когда касание по мелким клеткам вышивки ничего не отметило
  ///
  /// In ru, this message translates to:
  /// **'Приблизьте, чтобы отметить касанием'**
  String get stitchZoomHint;

  /// Переключатель символов на клетках (VoiceOver)
  ///
  /// In ru, this message translates to:
  /// **'Показать символы'**
  String get stitchSymbols;

  /// Вопрос, когда отмечена последняя клетка
  ///
  /// In ru, this message translates to:
  /// **'Вся вышивка сделана. Отметить работу законченной?'**
  String get stitchFinishTitle;

  /// Кнопка: отметить проект готовым
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get stitchFinishYes;

  /// Кнопка: не отмечать сейчас
  ///
  /// In ru, this message translates to:
  /// **'Позже'**
  String get stitchFinishLater;

  /// Предупреждение: прогресс не записался
  ///
  /// In ru, this message translates to:
  /// **'Не получилось сохранить прогресс. Попробую ещё раз.'**
  String get stitchSaveFailed;

  /// Подпись метки места остановки (VoiceOver)
  ///
  /// In ru, this message translates to:
  /// **'Место запомнено'**
  String get stitchParked;

  /// Заголовок экрана расхода мулине
  ///
  /// In ru, this message translates to:
  /// **'Мулине'**
  String get flossTitle;

  /// Строка с канвой под заголовком расхода мулине
  ///
  /// In ru, this message translates to:
  /// **'Канва: {fabric}'**
  String flossFabricLine(String fabric);

  /// Размер куска канвы под схему
  ///
  /// In ru, this message translates to:
  /// **'Кусок канвы: {width} × {height} см (вышивка {stitchedWidth} × {stitchedHeight} см и поля по {margin} см)'**
  String flossFabricNeed(String width, String height, String stitchedWidth, String stitchedHeight, String margin);

  /// Строка экрана мулине: собирает PDF схемы для печати
  ///
  /// In ru, this message translates to:
  /// **'Распечатать схему (PDF)'**
  String get flossPrint;

  /// Пояснение к печати схемы
  ///
  /// In ru, this message translates to:
  /// **'Масштаб 10 крестиков = 3 см, номера по краям через 10 клеток, легенда с номерами для игольницы отдельным листом.'**
  String get flossPrintHint;

  /// Ошибка сборки PDF схемы
  ///
  /// In ru, this message translates to:
  /// **'Не удалось собрать PDF. Попробуйте ещё раз.'**
  String get flossPrintFailed;

  /// Заголовок листа настроек печати
  ///
  /// In ru, this message translates to:
  /// **'Печать схемы'**
  String get printSheetTitle;

  /// Подпись выбора формата A4–A2
  ///
  /// In ru, this message translates to:
  /// **'Формат листа'**
  String get printPaper;

  /// Сколько страниц получится
  ///
  /// In ru, this message translates to:
  /// **'Страниц: {total} (схема {sheets} + легенда {legend})'**
  String printPages(int total, int sheets, int legend);

  /// Пояснение к масштабу
  ///
  /// In ru, this message translates to:
  /// **'Масштаб всегда 10 крестиков = 3 см, легенда всегда на листе A4.'**
  String get printScaleHint;

  /// Подпись настройки стойки
  ///
  /// In ru, this message translates to:
  /// **'Мест на стойке для игл'**
  String get printSlots;

  /// Пояснение к стойке игл
  ///
  /// In ru, this message translates to:
  /// **'В легенде каждый цвет получает номер места. Если цветов больше, нумерация продолжается на следующей стойке: «2-7» — вторая стойка, седьмое место.'**
  String get printSlotsHint;

  /// Цвета помещаются на одну стойку
  ///
  /// In ru, this message translates to:
  /// **'У вас {count} цветов: хватит одной стойки.'**
  String printSlotsOne(int count);

  /// Нужно несколько стоек
  ///
  /// In ru, this message translates to:
  /// **'Цветов больше мест: нужно стоек — {racks} по {slots} мест.'**
  String printSlotsMany(int racks, int slots);

  /// Заголовок просмотра PDF, пока страницы не открылись
  ///
  /// In ru, this message translates to:
  /// **'Просмотр PDF'**
  String get printPreviewTitle;

  /// Заголовок просмотра PDF
  ///
  /// In ru, this message translates to:
  /// **'Страница {page} из {count}'**
  String printPreviewPage(int page, int count);

  /// Кнопка сборки PDF
  ///
  /// In ru, this message translates to:
  /// **'Собрать PDF'**
  String get printBuild;

  /// Ожидание сборки PDF
  ///
  /// In ru, this message translates to:
  /// **'Собираю PDF…'**
  String get printBuilding;

  /// Заголовок списка покупок мулине
  ///
  /// In ru, this message translates to:
  /// **'Что купить'**
  String get flossShoppingTitle;

  /// Заголовок списка бусин слоя «бусины» в расходе мулине
  ///
  /// In ru, this message translates to:
  /// **'Бисер на вышивке'**
  String get flossBeadsTitle;

  /// Число бусин слоя вышивки
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} бусина} few{{count} бусины} many{{count} бусин} other{{count} бусины}}'**
  String flossBeadPieces(int count);

  /// Строка бусины в тексте списка мулине
  ///
  /// In ru, this message translates to:
  /// **'{bead} — {pieces}'**
  String flossShareBeadLine(String bead, String pieces);

  /// Заголовок таблицы цветов расхода мулине
  ///
  /// In ru, this message translates to:
  /// **'По цветам схемы'**
  String get flossColorsTitle;

  /// Число мотков мулине
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} моток} few{{count} мотка} many{{count} мотков} other{{count} мотка}}'**
  String flossSkeins(int count);

  /// Число полных крестиков цвета
  ///
  /// In ru, this message translates to:
  /// **'{count} крестиков'**
  String flossStitches(String count);

  /// Число неполных крестиков цвета
  ///
  /// In ru, this message translates to:
  /// **'неполных: {count}'**
  String flossPartials(String count);

  /// Длина бэкстича цвета в клетках
  ///
  /// In ru, this message translates to:
  /// **'бэкстич: {cells} кл.'**
  String flossBackstitch(String cells);

  /// Число узелков цвета
  ///
  /// In ru, this message translates to:
  /// **'узелков: {count}'**
  String flossKnots(String count);

  /// Пояснение к смешанной нити в расходе мулине
  ///
  /// In ru, this message translates to:
  /// **'Смешанная нить: в иголку идут обе нитки, мотки берут по каждой.'**
  String get flossBlendHint;

  /// Строка итога расхода мулине
  ///
  /// In ru, this message translates to:
  /// **'Итого: {skeins}'**
  String flossTotal(String skeins);

  /// Пояснение под итогом расхода мулине
  ///
  /// In ru, this message translates to:
  /// **'Расход примерный, до мотка. Моток — 8 м из 6 сложений; одинаковые нитки разных цветов схемы складываются.'**
  String get flossEstimateHint;

  /// Заголовок пустого экрана мулине
  ///
  /// In ru, this message translates to:
  /// **'В схеме пока нет крестиков'**
  String get flossEmptyTitle;

  /// Подсказка пустого экрана мулине
  ///
  /// In ru, this message translates to:
  /// **'Когда в схеме появятся цвета, здесь будет список ниток.'**
  String get flossEmptyMessage;

  /// Ошибка экрана мулине: схема не на канве
  ///
  /// In ru, this message translates to:
  /// **'Расход мулине считается только для схемы на канве.'**
  String get flossUnsupported;

  /// Первая строка текста списка мулине
  ///
  /// In ru, this message translates to:
  /// **'Мулине: {name}'**
  String flossShareHeader(String name);

  /// Строка нитки в тексте списка мулине
  ///
  /// In ru, this message translates to:
  /// **'{number}. {thread} — {skeins}'**
  String flossShareLine(int number, String thread, String skeins);

  /// Строка о канве в тексте списка мулине
  ///
  /// In ru, this message translates to:
  /// **'Канва {fabric}, кусок {width} × {height} см'**
  String flossShareFabric(String fabric, String width, String height);

  /// Пояснение в тексте списка мулине, если выбран запас
  ///
  /// In ru, this message translates to:
  /// **'Мотки указаны с запасом {percent}%.'**
  String flossShareReserve(int percent);

  /// Переключатель расхода мулине: на всю схему
  ///
  /// In ru, this message translates to:
  /// **'Вся схема'**
  String get flossScopeAll;

  /// Переключатель расхода мулине: только на невышитые клетки
  ///
  /// In ru, this message translates to:
  /// **'Осталось вышить'**
  String get flossScopeRemaining;

  /// Пояснение к расходу на оставшуюся работу
  ///
  /// In ru, this message translates to:
  /// **'Считаются невышитые крестики. Бэкстич, неполные крестики и узелки считаются целиком: их выполнение не отмечается.'**
  String get flossScopeRemainingHint;

  /// Заголовок пустого списка ниток, когда вся схема вышита
  ///
  /// In ru, this message translates to:
  /// **'Все крестики вышиты'**
  String get flossRemainingDone;

  /// Пояснение пустого списка ниток, когда вся схема вышита
  ///
  /// In ru, this message translates to:
  /// **'На оставшуюся работу ниток больше не нужно.'**
  String get flossRemainingDoneMessage;

  /// Итог сверки с запасом: всё есть
  ///
  /// In ru, this message translates to:
  /// **'Запаса ниток хватает на всю работу'**
  String get flossStockCovered;

  /// Итог сверки с запасом на оставшуюся работу: всё есть
  ///
  /// In ru, this message translates to:
  /// **'Запаса ниток хватает на оставшуюся работу'**
  String get flossStockCoveredRemaining;

  /// Итог сверки с запасом: что докупить
  ///
  /// In ru, this message translates to:
  /// **'Докупить: {skeins}'**
  String flossStockShort(String skeins);

  /// Сколько разных ниток не хватает
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{не хватает {count} нитки} few{не хватает {count} ниток} many{не хватает {count} ниток} other{не хватает {count} ниток}}'**
  String flossStockShortThreads(int count);

  /// Строка нитки: нужно и есть мотков
  ///
  /// In ru, this message translates to:
  /// **'Нужно {need} · есть {have}'**
  String flossStockNeedHave(String need, String have);

  /// Число мотков, в том числе дробное
  ///
  /// In ru, this message translates to:
  /// **'{amount} мот.'**
  String flossStockAmount(String amount);

  /// У нитки в запасе достаточно
  ///
  /// In ru, this message translates to:
  /// **'Хватает'**
  String get flossStockEnough;

  /// У нитки не хватает; сколько докупить
  ///
  /// In ru, this message translates to:
  /// **'Докупить: {skeins}'**
  String flossStockBuy(String skeins);

  /// Подпись действия: правка запаса нитки
  ///
  /// In ru, this message translates to:
  /// **'Изменить запас ниток'**
  String get flossStockEdit;

  /// Заголовок листа правки запаса нитки
  ///
  /// In ru, this message translates to:
  /// **'Запас: {thread}'**
  String flossStockSheetTitle(String thread);

  /// Подсказка листа правки запаса нитки
  ///
  /// In ru, this message translates to:
  /// **'Сколько мотков осталось. Начатый моток — доля: 0,5 — половина.'**
  String get flossStockSheetHint;

  /// Подпись кнопки «минус» запаса
  ///
  /// In ru, this message translates to:
  /// **'Меньше'**
  String get flossStockLess;

  /// Подпись кнопки «плюс» запаса
  ///
  /// In ru, this message translates to:
  /// **'Больше'**
  String get flossStockMore;

  /// Число граммов бисера в запасе
  ///
  /// In ru, this message translates to:
  /// **'{amount} г'**
  String beadStockAmount(String amount);

  /// Ошибка записи запаса бисера
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить запас бисера'**
  String get beadStockWriteFailed;

  /// Кнопка листа запаса: убрать нитку из запаса
  ///
  /// In ru, this message translates to:
  /// **'Нет в запасе'**
  String get flossStockClear;

  /// Ошибка записи запаса ниток
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить запас ниток'**
  String get flossStockWriteFailed;

  /// Заголовок блока «докупить» в тексте списка мулине
  ///
  /// In ru, this message translates to:
  /// **'Докупить:'**
  String get flossShareToBuy;

  /// В тексте списка мулине: запаса хватает
  ///
  /// In ru, this message translates to:
  /// **'Весь запас на месте: докупать ничего не нужно.'**
  String get flossShareAllCovered;

  /// Инструмент редактора вышивки: одна диагональ клетки
  ///
  /// In ru, this message translates to:
  /// **'Полукрестик'**
  String get editorToolHalfStitch;

  /// Инструмент редактора вышивки
  ///
  /// In ru, this message translates to:
  /// **'Четверть крестика'**
  String get editorToolQuarterStitch;

  /// Инструмент редактора вышивки
  ///
  /// In ru, this message translates to:
  /// **'¾ крестика'**
  String get editorToolThreeQuarterStitch;

  /// Инструмент редактора вышивки: маленький крестик в четверти клетки
  ///
  /// In ru, this message translates to:
  /// **'Петит'**
  String get editorToolPetit;

  /// Инструмент редактора вышивки: линия по узлам
  ///
  /// In ru, this message translates to:
  /// **'Бэкстич'**
  String get editorToolBackstitch;

  /// Инструмент редактора вышивки
  ///
  /// In ru, this message translates to:
  /// **'Французский узелок'**
  String get editorToolKnot;

  /// Подсказка под панелью инструментов вышивки
  ///
  /// In ru, this message translates to:
  /// **'Коснитесь клетки у нужного угла или диагонали. Повторное касание убирает стежок.'**
  String get editorHintPartial;

  /// Подсказка под панелью инструментов вышивки
  ///
  /// In ru, this message translates to:
  /// **'Коснитесь двух узлов подряд или проведите пальцем: между ними ляжет стежок. Узлы — углы, середины сторон и центры клеток.'**
  String get editorHintBackstitch;

  /// Подсказка бэкстича после первого касания
  ///
  /// In ru, this message translates to:
  /// **'Начало отмечено. Коснитесь следующего узла, повторное касание узла закончит линию.'**
  String get editorHintBackstitchStart;

  /// Подсказка под панелью инструментов вышивки
  ///
  /// In ru, this message translates to:
  /// **'Коснитесь узла: угла, середины стороны или центра клетки. Повторное касание убирает узелок.'**
  String get editorHintKnot;

  /// Подсказка ластика в редакторе вышивки
  ///
  /// In ru, this message translates to:
  /// **'Коснитесь линии или узелка, чтобы убрать их; клетку очищает касание внутри неё, мазок стирает несколько клеток.'**
  String get editorHintEraserStitch;

  /// Заголовок листа создания схемы вышивки
  ///
  /// In ru, this message translates to:
  /// **'Новая вышивка'**
  String get newStitchTitle;

  /// Название вышивки, если ничего не введено
  ///
  /// In ru, this message translates to:
  /// **'Новая вышивка'**
  String get newStitchDefaultName;

  /// Размер вышивки вводится в крестиках
  ///
  /// In ru, this message translates to:
  /// **'Крестики'**
  String get newStitchUnitCells;

  /// Размер вышивки вводится в сантиметрах
  ///
  /// In ru, this message translates to:
  /// **'Сантиметры'**
  String get newStitchUnitCm;

  /// Подпись ширины вышивки
  ///
  /// In ru, this message translates to:
  /// **'Ширина, крестиков'**
  String get newStitchWidthCells;

  /// Подпись высоты вышивки
  ///
  /// In ru, this message translates to:
  /// **'Высота, крестиков'**
  String get newStitchHeightCells;

  /// Подпись ширины вышивки в сантиметрах
  ///
  /// In ru, this message translates to:
  /// **'Ширина, см'**
  String get newStitchWidthCm;

  /// Подпись высоты вышивки в сантиметрах
  ///
  /// In ru, this message translates to:
  /// **'Высота, см'**
  String get newStitchHeightCm;

  /// Итог размера вышивки на канве
  ///
  /// In ru, this message translates to:
  /// **'{width} × {height} крестиков, на этой канве {widthCm} × {heightCm} см'**
  String newStitchSizeSummary(String width, String height, String widthCm, String heightCm);

  /// Подсказка о допустимом размере вышивки
  ///
  /// In ru, this message translates to:
  /// **'Размер: от 1 до {max} крестиков по каждой стороне'**
  String newStitchSizeInvalid(int max);

  /// Пункт «Новый проект»: редактор схемы вышивки
  ///
  /// In ru, this message translates to:
  /// **'Нарисовать схему вышивки'**
  String get libraryDrawStitchPattern;

  /// Фильтр производителей ниток: все
  ///
  /// In ru, this message translates to:
  /// **'Все'**
  String get colorSheetAllBrands;

  /// Переключатель смешанной нити в листе цвета
  ///
  /// In ru, this message translates to:
  /// **'Смесь двух ниток'**
  String get colorSheetBlend;

  /// Пояснение к смешанной нити
  ///
  /// In ru, this message translates to:
  /// **'В иголку идут две нитки. Выберите каждую из каталога, цвет на схеме будет средним.'**
  String get colorSheetBlendHint;

  /// Выбор слота смешанной нити
  ///
  /// In ru, this message translates to:
  /// **'Нитка {number}: {code}'**
  String colorSheetThread(int number, String code);

  /// Инструмент редактора вышивки: бусина поверх вышивки
  ///
  /// In ru, this message translates to:
  /// **'Бусина'**
  String get editorToolBead;

  /// Подсказка инструмента «Бусина»
  ///
  /// In ru, this message translates to:
  /// **'Коснитесь узла, чтобы поставить бусину. Повторное касание значка инструмента выбирает другую бусину из каталога.'**
  String get editorHintBead;

  /// Подсказка: у инструмента «Бусина» нет выбранной бусины
  ///
  /// In ru, this message translates to:
  /// **'Сначала выберите бусину из каталога.'**
  String get editorProblemNoBead;

  /// Заголовок экрана статистики
  ///
  /// In ru, this message translates to:
  /// **'Статистика'**
  String get statsTitle;

  /// Подпись кнопки статистики в библиотеке
  ///
  /// In ru, this message translates to:
  /// **'Статистика'**
  String get statsOpenSemantic;

  /// Сегмент периода
  ///
  /// In ru, this message translates to:
  /// **'Неделя'**
  String get statsPeriodWeek;

  /// Сегмент периода
  ///
  /// In ru, this message translates to:
  /// **'Месяц'**
  String get statsPeriodMonth;

  /// Сегмент периода
  ///
  /// In ru, this message translates to:
  /// **'Год'**
  String get statsPeriodYear;

  /// Сегмент периода
  ///
  /// In ru, this message translates to:
  /// **'Всё время'**
  String get statsPeriodAll;

  /// Подпись стрелки назад
  ///
  /// In ru, this message translates to:
  /// **'Предыдущий период'**
  String get statsPreviousPeriod;

  /// Подпись стрелки вперёд
  ///
  /// In ru, this message translates to:
  /// **'Следующий период'**
  String get statsNextPeriod;

  /// Заголовок текущей недели
  ///
  /// In ru, this message translates to:
  /// **'Эта неделя'**
  String get statsThisWeek;

  /// Заголовок прошлой недели
  ///
  /// In ru, this message translates to:
  /// **'Прошлая неделя'**
  String get statsLastWeek;

  /// Заголовок текущего месяца
  ///
  /// In ru, this message translates to:
  /// **'Этот месяц'**
  String get statsThisMonth;

  /// Подзаголовок года и всего времени
  ///
  /// In ru, this message translates to:
  /// **'по месяцам'**
  String get statsByMonths;

  /// Границы недели
  ///
  /// In ru, this message translates to:
  /// **'{start} – {end}'**
  String statsWeekRange(DateTime start, DateTime end);

  /// Название месяца
  ///
  /// In ru, this message translates to:
  /// **'{date}'**
  String statsMonthName(DateTime date);

  /// Месяц и год
  ///
  /// In ru, this message translates to:
  /// **'{date}'**
  String statsMonthYear(DateTime date);

  /// Год
  ///
  /// In ru, this message translates to:
  /// **'{year}'**
  String statsYearTitle(int year);

  /// Итог
  ///
  /// In ru, this message translates to:
  /// **'Всего времени'**
  String get statsTotalTime;

  /// Итог
  ///
  /// In ru, this message translates to:
  /// **'Дней с работой'**
  String get statsWorkDays;

  /// Итог
  ///
  /// In ru, this message translates to:
  /// **'Среднее за день с работой'**
  String get statsAveragePerDay;

  /// Итог: самая долгая непрерывная работа
  ///
  /// In ru, this message translates to:
  /// **'Самая долгая работа'**
  String get statsLongestSession;

  /// Заголовок графика
  ///
  /// In ru, this message translates to:
  /// **'Время по дням'**
  String get statsChartDays;

  /// Заголовок графика
  ///
  /// In ru, this message translates to:
  /// **'Время по месяцам'**
  String get statsChartMonths;

  /// Выноска над столбцом графика
  ///
  /// In ru, this message translates to:
  /// **'{time}, {date}'**
  String statsChartBarValue(String time, DateTime date);

  /// Заголовок списка работ
  ///
  /// In ru, this message translates to:
  /// **'По работам'**
  String get statsByProjects;

  /// Время работы за всё время
  ///
  /// In ru, this message translates to:
  /// **'всего {time}'**
  String statsRowTotal(String time);

  /// Прогресс вышивки
  ///
  /// In ru, this message translates to:
  /// **'Сделано {done} из {total} крестиков'**
  String statsStitchesDone(String done, String total);

  /// Прогресс бисера
  ///
  /// In ru, this message translates to:
  /// **'Ряд {done} из {total}'**
  String statsRowOf(int done, int total);

  /// Пустая статистика
  ///
  /// In ru, this message translates to:
  /// **'Работы пока не было'**
  String get statsEmptyTitle;

  /// Пустая статистика
  ///
  /// In ru, this message translates to:
  /// **'Здесь появится время за вышиванием и плетением.'**
  String get statsEmptyText;

  /// Пустая статистика
  ///
  /// In ru, this message translates to:
  /// **'Время считается, когда открыт экран вышивания или плетения.'**
  String get statsEmptyHint;

  /// Период без работы
  ///
  /// In ru, this message translates to:
  /// **'В этом периоде работы не было'**
  String get statsPeriodEmptyTitle;

  /// Период без работы
  ///
  /// In ru, this message translates to:
  /// **'Время за другие периоды можно посмотреть стрелками.'**
  String get statsPeriodEmptyText;

  /// Ошибка чтения
  ///
  /// In ru, this message translates to:
  /// **'Не удалось прочитать статистику.'**
  String get statsLoadFailed;

  /// Время
  ///
  /// In ru, this message translates to:
  /// **'{n} мин'**
  String statsMinutes(int n);

  /// Время
  ///
  /// In ru, this message translates to:
  /// **'{n} ч'**
  String statsHours(int n);

  /// Время
  ///
  /// In ru, this message translates to:
  /// **'{h} ч {m} мин'**
  String statsHoursMinutes(int h, String m);

  /// Время
  ///
  /// In ru, this message translates to:
  /// **'{d} д {h} ч'**
  String statsDaysHours(int d, int h);

  /// Заголовок листа
  ///
  /// In ru, this message translates to:
  /// **'Статистика проекта'**
  String get statsProjectTitle;

  /// Кнопка закрытия листа
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get statsProjectDone;

  /// Подпись кнопки времени в шапке
  ///
  /// In ru, this message translates to:
  /// **'Статистика проекта, открыть'**
  String get statsProjectOpenSemantic;

  /// Раздел листа
  ///
  /// In ru, this message translates to:
  /// **'Время'**
  String get statsSectionTime;

  /// Раздел листа
  ///
  /// In ru, this message translates to:
  /// **'Прогресс'**
  String get statsSectionProgress;

  /// Раздел листа
  ///
  /// In ru, this message translates to:
  /// **'Темп'**
  String get statsSectionPace;

  /// Раздел листа
  ///
  /// In ru, this message translates to:
  /// **'Последние дни'**
  String get statsSectionRecent;

  /// Строка листа
  ///
  /// In ru, this message translates to:
  /// **'Сессий'**
  String get statsSessions;

  /// Строка листа
  ///
  /// In ru, this message translates to:
  /// **'Среднее на сессию'**
  String get statsAverageSession;

  /// Строка листа
  ///
  /// In ru, this message translates to:
  /// **'Первый день работы'**
  String get statsFirstDay;

  /// Строка листа
  ///
  /// In ru, this message translates to:
  /// **'Последний день'**
  String get statsLastDay;

  /// Дата дня
  ///
  /// In ru, this message translates to:
  /// **'{date}'**
  String statsDay(DateTime date);

  /// Последний день работы — сегодня
  ///
  /// In ru, this message translates to:
  /// **'сегодня'**
  String get statsToday;

  /// День в списке
  ///
  /// In ru, this message translates to:
  /// **'Сегодня'**
  String get statsTodayCap;

  /// День в списке
  ///
  /// In ru, this message translates to:
  /// **'Вчера'**
  String get statsYesterdayCap;

  /// Строка прогресса
  ///
  /// In ru, this message translates to:
  /// **'Осталось'**
  String get statsRemaining;

  /// Строка прогресса
  ///
  /// In ru, this message translates to:
  /// **'Готовность'**
  String get statsReadiness;

  /// Процент
  ///
  /// In ru, this message translates to:
  /// **'{n}%'**
  String statsPercent(int n);

  /// Осталось рядов
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} ряд} few{{count} ряда} many{{count} рядов} other{{count} ряда}}'**
  String statsRowsLeft(int count);

  /// Нет прогресса
  ///
  /// In ru, this message translates to:
  /// **'Не начато'**
  String get statsNotStarted;

  /// Темп вышивки
  ///
  /// In ru, this message translates to:
  /// **'≈ {n} крестиков в час'**
  String statsPaceStitches(String n);

  /// Темп бисера
  ///
  /// In ru, this message translates to:
  /// **'≈ {n} бусин в час'**
  String statsPaceBeads(String n);

  /// Оценка остатка
  ///
  /// In ru, this message translates to:
  /// **'При таком темпе осталось'**
  String get statsPaceRemaining;

  /// Приблизительное время
  ///
  /// In ru, this message translates to:
  /// **'≈ {time}'**
  String statsApprox(String time);

  /// Пояснение к темпу
  ///
  /// In ru, this message translates to:
  /// **'Это оценка: темп бывает разным.'**
  String get statsPaceNote;

  /// Мало данных для темпа
  ///
  /// In ru, this message translates to:
  /// **'Пока рано считать'**
  String get statsPaceTooEarly;

  /// Мало данных для темпа
  ///
  /// In ru, this message translates to:
  /// **'нужно хотя бы 2 ч'**
  String get statsPaceNeedMore;

  /// Работа закончена
  ///
  /// In ru, this message translates to:
  /// **'Закончено: {time} за {days}'**
  String statsFinished(String time, String days);

  /// Дней
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} день} few{{count} дня} many{{count} дней} other{{count} дня}}'**
  String statsFinishedDays(int count);

  /// Проект без сессий
  ///
  /// In ru, this message translates to:
  /// **'Пока нет времени'**
  String get statsNoTimeTitle;

  /// Проект без сессий
  ///
  /// In ru, this message translates to:
  /// **'Время появится, когда откроешь экран вышивания или плетения.'**
  String get statsNoTimeText;

  /// Экран инструкции: не открылась
  ///
  /// In ru, this message translates to:
  /// **'Не получилось открыть инструкцию. Попробуй ещё раз.'**
  String get stepsLoadFailed;

  /// Экран инструкции: закрыть
  ///
  /// In ru, this message translates to:
  /// **'Закрыть'**
  String get stepsClose;

  /// Верхняя панель инструкции
  ///
  /// In ru, this message translates to:
  /// **'Секция {n} из {total}'**
  String stepsSectionOf(int n, int total);

  /// Верхняя панель инструкции, секция с названием
  ///
  /// In ru, this message translates to:
  /// **'Секция {n} из {total} · {title}'**
  String stepsSectionTitled(int n, int total, String title);

  /// Номер шага над текстом
  ///
  /// In ru, this message translates to:
  /// **'Шаг {n} из {total}'**
  String stepsStepOf(int n, int total);

  /// Повтор с известным числом
  ///
  /// In ru, this message translates to:
  /// **'повтор {n} из {total}'**
  String stepsRepeatOf(int n, int total);

  /// Повтор «до нужной длины»
  ///
  /// In ru, this message translates to:
  /// **'{n}-й повтор'**
  String stepsRepeatOpen(int n);

  /// Кнопка: шаг сделан
  ///
  /// In ru, this message translates to:
  /// **'Готово, дальше'**
  String get stepsNext;

  /// Кнопка: шаг назад
  ///
  /// In ru, this message translates to:
  /// **'Назад'**
  String get stepsBack;

  /// Кнопка: закончить повторы «до нужной длины»
  ///
  /// In ru, this message translates to:
  /// **'Достаточно'**
  String get stepsEnough;

  /// Кнопка на последнем шаге
  ///
  /// In ru, this message translates to:
  /// **'Готово: отметить работу законченной'**
  String get stepsFinishWork;

  /// Подпись, когда все шаги пройдены
  ///
  /// In ru, this message translates to:
  /// **'Работа закончена'**
  String get stepsWorkDone;

  /// Кнопка: открыть список шагов
  ///
  /// In ru, this message translates to:
  /// **'Список шагов'**
  String get stepsList;

  /// Пустая инструкция
  ///
  /// In ru, this message translates to:
  /// **'В инструкции пока нет шагов.'**
  String get stepsEmpty;

  /// Шаг без текста
  ///
  /// In ru, this message translates to:
  /// **'Только фото'**
  String get stepsNoText;

  /// Заглушка вместо фото шага
  ///
  /// In ru, this message translates to:
  /// **'Фото не загрузилось'**
  String get stepsImageFailed;

  /// Кнопка под заглушкой фото
  ///
  /// In ru, this message translates to:
  /// **'Повторить'**
  String get stepsRetry;

  /// Счётчик фото шага
  ///
  /// In ru, this message translates to:
  /// **'{n} из {total}'**
  String stepsImageCounter(int n, int total);

  /// Подпись для VoiceOver у чипа бусин
  ///
  /// In ru, this message translates to:
  /// **'{count} × {letter}, {name}'**
  String stepsBeadChip(int count, String letter, String name);

  /// Предупреждение: курсор не записался
  ///
  /// In ru, this message translates to:
  /// **'Не получилось записать, где ты остановилась. Попробую ещё раз.'**
  String get stepsSaveFailed;

  /// Список шагов: сколько шагов секции пройдено
  ///
  /// In ru, this message translates to:
  /// **'{done} из {total}'**
  String stepsSectionProgress(int done, int total);

  /// Список шагов: повтор секции или шага
  ///
  /// In ru, this message translates to:
  /// **'{n, plural, one{{n} раз} few{{n} раза} many{{n} раз} other{{n} раз}}'**
  String stepsRepeatTimes(int n);

  /// Список шагов: повтор без счёта
  ///
  /// In ru, this message translates to:
  /// **'до нужной длины'**
  String get stepsRepeatUntilDone;

  /// VoiceOver: шаг в списке уже пройден
  ///
  /// In ru, this message translates to:
  /// **'пройден'**
  String get stepsStepDone;

  /// VoiceOver: кнопка статистики
  ///
  /// In ru, this message translates to:
  /// **'Время работы'**
  String get stepsStatsSemantic;

  /// Лист «Новый проект»: пункт для маршрутных техник
  ///
  /// In ru, this message translates to:
  /// **'Пошаговая инструкция'**
  String get stepsNewEntry;

  /// Заголовок экрана создания
  ///
  /// In ru, this message translates to:
  /// **'Пошаговая инструкция'**
  String get stepsNewTitle;

  /// Поле названия
  ///
  /// In ru, this message translates to:
  /// **'Название'**
  String get stepsNewName;

  /// Название по умолчанию
  ///
  /// In ru, this message translates to:
  /// **'Новая инструкция'**
  String get stepsNewDefaultName;

  /// Способ создания: пустая
  ///
  /// In ru, this message translates to:
  /// **'Пустая'**
  String get stepsNewEmpty;

  /// Подпись способа «Пустая»
  ///
  /// In ru, this message translates to:
  /// **'Один пустой шаг, остальное допишешь сама'**
  String get stepsNewEmptyHint;

  /// Способ создания: из фото
  ///
  /// In ru, this message translates to:
  /// **'Из фото'**
  String get stepsNewFromPhotos;

  /// Подпись способа «Из фото»
  ///
  /// In ru, this message translates to:
  /// **'Один шаг на каждое фото'**
  String get stepsNewFromPhotosHint;

  /// Меню фото: камера
  ///
  /// In ru, this message translates to:
  /// **'Снять фото'**
  String get stepsNewTakePhoto;

  /// Меню фото: галерея
  ///
  /// In ru, this message translates to:
  /// **'Выбрать из галереи'**
  String get stepsNewPickPhotos;

  /// Заголовок списка шаблонов
  ///
  /// In ru, this message translates to:
  /// **'Шаблоны'**
  String get stepsNewTemplates;

  /// Ошибка создания
  ///
  /// In ru, this message translates to:
  /// **'Не получилось создать инструкцию. Попробуй ещё раз.'**
  String get stepsNewFailed;

  /// Ошибка выбора фото
  ///
  /// In ru, this message translates to:
  /// **'Не получилось открыть камеру или фото. Проверь доступ в настройках.'**
  String get stepsNewPhotosFailed;

  /// Редактор: запись прошла
  ///
  /// In ru, this message translates to:
  /// **'Сохранено'**
  String get stepsSaved;

  /// Редактор: идёт запись
  ///
  /// In ru, this message translates to:
  /// **'Сохраняю…'**
  String get stepsSaving;

  /// Редактор: запись не прошла
  ///
  /// In ru, this message translates to:
  /// **'Не сохранено'**
  String get stepsSaveError;

  /// Кнопка в секции
  ///
  /// In ru, this message translates to:
  /// **'Добавить шаг'**
  String get stepsAddStep;

  /// Кнопка под списком секций
  ///
  /// In ru, this message translates to:
  /// **'Добавить секцию'**
  String get stepsAddSection;

  /// Подсказка в поле названия секции
  ///
  /// In ru, this message translates to:
  /// **'Секция {n}'**
  String stepsSectionDefaultTitle(int n);

  /// VoiceOver: меню секции
  ///
  /// In ru, this message translates to:
  /// **'Действия с секцией'**
  String get stepsSectionMenu;

  /// Пустая секция
  ///
  /// In ru, this message translates to:
  /// **'В секции пока нет шагов.'**
  String get stepsEmptySection;

  /// Баннер после удаления шага
  ///
  /// In ru, this message translates to:
  /// **'Шаг удалён'**
  String get stepsStepDeleted;

  /// Баннер: вернуть шаг
  ///
  /// In ru, this message translates to:
  /// **'Отменить'**
  String get stepsUndo;

  /// Заголовок страницы шага
  ///
  /// In ru, this message translates to:
  /// **'Шаг'**
  String get stepsStepTitle;

  /// Подсказка в поле текста шага
  ///
  /// In ru, this message translates to:
  /// **'Что сделать на этом шаге'**
  String get stepsTextPlaceholder;

  /// Раздел шага
  ///
  /// In ru, this message translates to:
  /// **'Фото'**
  String get stepsPhotos;

  /// Плитка добавления фото
  ///
  /// In ru, this message translates to:
  /// **'Добавить'**
  String get stepsAddPhoto;

  /// VoiceOver: крестик на плитке
  ///
  /// In ru, this message translates to:
  /// **'Убрать фото'**
  String get stepsRemovePhoto;

  /// Ошибка добавления фото
  ///
  /// In ru, this message translates to:
  /// **'Не получилось добавить фото.'**
  String get stepsPhotoFailed;

  /// Раздел шага
  ///
  /// In ru, this message translates to:
  /// **'Бусины'**
  String get stepsBeads;

  /// Кнопка выбора цвета
  ///
  /// In ru, this message translates to:
  /// **'Добавить бусины из каталога'**
  String get stepsAddBeads;

  /// Раздел шага и меню секции
  ///
  /// In ru, this message translates to:
  /// **'Повтор'**
  String get stepsRepeat;

  /// Сегмент повтора
  ///
  /// In ru, this message translates to:
  /// **'Один раз'**
  String get stepsRepeatOnce;

  /// Сегмент повтора
  ///
  /// In ru, this message translates to:
  /// **'Несколько раз'**
  String get stepsRepeatSeveral;

  /// Меню секции
  ///
  /// In ru, this message translates to:
  /// **'Выше'**
  String get stepsMoveUp;

  /// Меню секции
  ///
  /// In ru, this message translates to:
  /// **'Ниже'**
  String get stepsMoveDown;

  /// Меню секции
  ///
  /// In ru, this message translates to:
  /// **'Дублировать'**
  String get stepsDuplicate;

  /// Меню секции и шага
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get stepsDelete;

  /// Закрыть выбор повтора
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get stepsDone;

  /// VoiceOver: рукоятка
  ///
  /// In ru, this message translates to:
  /// **'Перетащить шаг'**
  String get stepsDragHandle;

  /// Строка шага в редакторе
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} фото} few{{count} фото} many{{count} фото} other{{count} фото}}'**
  String stepsPhotoCount(int count);

  /// Строка шага в редакторе
  ///
  /// In ru, this message translates to:
  /// **'{count, plural, one{{count} цвет} few{{count} цвета} many{{count} цветов} other{{count} цвета}}'**
  String stepsBeadsCount(int count);

  /// VoiceOver: кнопка редактора на экране работы
  ///
  /// In ru, this message translates to:
  /// **'Править инструкцию'**
  String get stepsEditSemantic;

  /// VoiceOver: кнопка «−»
  ///
  /// In ru, this message translates to:
  /// **'Меньше'**
  String get stepsLess;

  /// VoiceOver: кнопка «+»
  ///
  /// In ru, this message translates to:
  /// **'Больше'**
  String get stepsMore;

  /// VoiceOver: плитка фото
  ///
  /// In ru, this message translates to:
  /// **'Фото {n} из {total}'**
  String stepsPhotoOf(int n, int total);

  /// Чип редактора обрезки: рамка без фиксированных пропорций
  ///
  /// In ru, this message translates to:
  /// **'Свободно'**
  String get cropFree;

  /// Кнопка переворота ориентации рамки (3:4 и 4:3)
  ///
  /// In ru, this message translates to:
  /// **'Повернуть рамку'**
  String get cropRotateFrame;

  /// Причина, по которой рамку 1:1 не повернуть
  ///
  /// In ru, this message translates to:
  /// **'Квадрат не поворачивается'**
  String get cropRotateSquareReason;

  /// Причина, по которой рамку размера вышивки не повернуть
  ///
  /// In ru, this message translates to:
  /// **'Размер вышивки не поворачивается'**
  String get cropRotateSizeReason;

  /// Подсказка редактора обрезки при выбранных пропорциях (iPhone)
  ///
  /// In ru, this message translates to:
  /// **'Двигайте и масштабируйте фото'**
  String get cropHintTouch;

  /// Подсказка редактора обрезки при выбранных пропорциях (Mac)
  ///
  /// In ru, this message translates to:
  /// **'Колесо мыши или щипок трекпада масштабирует фото'**
  String get cropHintDesktop;

  /// VoiceOver: чип пропорций рамки
  ///
  /// In ru, this message translates to:
  /// **'Пропорции {ratio}'**
  String cropRatioSemantics(String ratio);

  /// Строка в панели «Детали» мастера: открывает экран выбора набора калибровок генератора
  ///
  /// In ru, this message translates to:
  /// **'Набор калибровок'**
  String get generatorProfileRow;

  /// Пояснение к строке набора калибровок
  ///
  /// In ru, this message translates to:
  /// **'Числа, по которым генератор выбирает нитки и бленды'**
  String get generatorProfileRowHint;

  /// Заголовок экрана калибровки
  ///
  /// In ru, this message translates to:
  /// **'Калибровка генератора'**
  String get generatorProfileTitle;

  /// Кнопка возврата с экрана калибровки
  ///
  /// In ru, this message translates to:
  /// **'Параметры'**
  String get generatorProfileBack;

  /// Заголовок списка готовых наборов
  ///
  /// In ru, this message translates to:
  /// **'Набор'**
  String get generatorProfileSetHeader;

  /// Название набора калибровок: как считает приложение сейчас
  ///
  /// In ru, this message translates to:
  /// **'Текущий'**
  String get generatorProfileCurrent;

  /// Название набора калибровок: бленды как 13 ноября
  ///
  /// In ru, this message translates to:
  /// **'13 ноября'**
  String get generatorProfileNovember13;

  /// Название набора калибровок с числами, изменёнными руками
  ///
  /// In ru, this message translates to:
  /// **'Свой'**
  String get generatorProfileCustom;

  /// Пояснение под списком наборов
  ///
  /// In ru, this message translates to:
  /// **'Набор хранится в схеме. Старые схемы считаются как раньше. Любое число ниже меняет набор на «Свой»; вернуть готовый можно выбором выше.'**
  String get generatorProfileSetFooter;

  /// Заголовок группы чисел блендов
  ///
  /// In ru, this message translates to:
  /// **'Бленды'**
  String get generatorProfileBlendsHeader;

  /// Заголовок группы чисел выбора ниток
  ///
  /// In ru, this message translates to:
  /// **'Выбор ниток'**
  String get generatorProfileSnapHeader;

  /// Заголовок группы чисел надбавки за потерю насыщенности
  ///
  /// In ru, this message translates to:
  /// **'Насыщенность'**
  String get generatorProfileChromaHeader;

  /// Заголовок группы чисел подъёма теней
  ///
  /// In ru, this message translates to:
  /// **'Тени'**
  String get generatorProfileShadowsHeader;

  /// Число ближайших ниток, которые смотрит центр кластера, если лучшая занята
  ///
  /// In ru, this message translates to:
  /// **'Ниток на центр кластера'**
  String get generatorProfileSnapCandidates;

  /// На сколько запасная нитка может быть дальше лучшей
  ///
  /// In ru, this message translates to:
  /// **'Запас, ΔE'**
  String get generatorProfileSnapSlack;

  /// Штраф нитки не основного бренда при выборе палитры
  ///
  /// In ru, this message translates to:
  /// **'Штраф чужого бренда, ΔE'**
  String get generatorProfileForeignPenalty;

  /// Потеря насыщенности, с которой нитка получает надбавку
  ///
  /// In ru, this message translates to:
  /// **'Порог насыщенности, C*'**
  String get generatorProfileChromaSlack;

  /// Вес надбавки за потерю насыщенности
  ///
  /// In ru, this message translates to:
  /// **'Вес надбавки'**
  String get generatorProfileChromaPenalty;

  /// Переключатель: бленд-пары по расстоянию ниток ΔE76, а не по оттенку и светлоте
  ///
  /// In ru, this message translates to:
  /// **'Правила «13 ноября»'**
  String get generatorProfileBlendLegacy;

  /// Не дальше этого числа друг от друга должны быть нитки пары
  ///
  /// In ru, this message translates to:
  /// **'Расстояние ниток, ΔE76'**
  String get generatorProfileBlendLegacyPair;

  /// Не больше этого числа между нитками пары на плоскости цвета
  ///
  /// In ru, this message translates to:
  /// **'Разница оттенка пары, Δab'**
  String get generatorProfileBlendPairChroma;

  /// Не больше этого числа между нитками пары по светлоте
  ///
  /// In ru, this message translates to:
  /// **'Разница светлоты пары, ΔL'**
  String get generatorProfileBlendPairLightness;

  /// Сколько предложений блендов самое большее; 0 — по размеру палитры
  ///
  /// In ru, this message translates to:
  /// **'Блендов не больше'**
  String get generatorProfileBlendMax;

  /// Значение «по размеру палитры» у числа блендов
  ///
  /// In ru, this message translates to:
  /// **'Авто'**
  String get generatorProfileAuto;

  /// На сколько бленд должен быть ближе к клетке, чем лучшая нитка
  ///
  /// In ru, this message translates to:
  /// **'Выигрыш клетки, ΔE'**
  String get generatorProfileBlendMargin;

  /// Минимум клеток в предложении бленда
  ///
  /// In ru, this message translates to:
  /// **'Клеток в бленде не меньше'**
  String get generatorProfileBlendMinCells;

  /// Минимальный средний выигрыш предложения бленда
  ///
  /// In ru, this message translates to:
  /// **'Средний выигрыш не меньше, ΔE'**
  String get generatorProfileBlendMinGain;

  /// Светлота, выше которой подъём теней ничего не меняет
  ///
  /// In ru, this message translates to:
  /// **'Тени до светлоты, L'**
  String get generatorProfileShadowFade;

  /// Цена силы подъёма в автоподборе теней
  ///
  /// In ru, this message translates to:
  /// **'Цена подъёма в «Авто»'**
  String get generatorProfileShadowPenalty;

  /// Подпись кнопки уменьшения числа калибровки
  ///
  /// In ru, this message translates to:
  /// **'Меньше'**
  String get generatorProfileDecrease;

  /// Подпись кнопки увеличения числа калибровки
  ///
  /// In ru, this message translates to:
  /// **'Больше'**
  String get generatorProfileIncrease;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
