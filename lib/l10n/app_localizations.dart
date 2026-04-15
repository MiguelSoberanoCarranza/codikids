import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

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
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('es'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In es, this message translates to:
  /// **'CodiKids'**
  String get appName;

  /// No description provided for @appTagline.
  ///
  /// In es, this message translates to:
  /// **'¡Aprende a Programar!'**
  String get appTagline;

  /// No description provided for @learnToCode.
  ///
  /// In es, this message translates to:
  /// **'¡Aprende a Programar!'**
  String get learnToCode;

  /// No description provided for @loading.
  ///
  /// In es, this message translates to:
  /// **'Cargando...'**
  String get loading;

  /// No description provided for @levels.
  ///
  /// In es, this message translates to:
  /// **'Niveles'**
  String get levels;

  /// No description provided for @stars.
  ///
  /// In es, this message translates to:
  /// **'Estrellas'**
  String get stars;

  /// No description provided for @commands.
  ///
  /// In es, this message translates to:
  /// **'Comandos'**
  String get commands;

  /// No description provided for @oopsError.
  ///
  /// In es, this message translates to:
  /// **'¡Ups! Algo salió mal.'**
  String get oopsError;

  /// No description provided for @level.
  ///
  /// In es, this message translates to:
  /// **'Nivel'**
  String get level;

  /// No description provided for @levelComplete.
  ///
  /// In es, this message translates to:
  /// **'¡Nivel Completado!'**
  String get levelComplete;

  /// No description provided for @greatJob.
  ///
  /// In es, this message translates to:
  /// **'¡Gran Trabajo!'**
  String get greatJob;

  /// No description provided for @youCompletedLevel.
  ///
  /// In es, this message translates to:
  /// **'¡Completaste el nivel!'**
  String get youCompletedLevel;

  /// No description provided for @nextLevel.
  ///
  /// In es, this message translates to:
  /// **'Siguiente Nivel'**
  String get nextLevel;

  /// No description provided for @replay.
  ///
  /// In es, this message translates to:
  /// **'Repetir'**
  String get replay;

  /// No description provided for @home.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get home;

  /// No description provided for @perfectStars.
  ///
  /// In es, this message translates to:
  /// **'¡Perfecto! ¡Usaste el mínimo de comandos necesarios!'**
  String get perfectStars;

  /// No description provided for @greatWorkStars.
  ///
  /// In es, this message translates to:
  /// **'¡Gran trabajo! ¡Intenta usar menos comandos la próxima vez!'**
  String get greatWorkStars;

  /// No description provided for @goodJobStars.
  ///
  /// In es, this message translates to:
  /// **'¡Buen trabajo! ¡Intenta encontrar una solución más corta!'**
  String get goodJobStars;

  /// No description provided for @run.
  ///
  /// In es, this message translates to:
  /// **'Ejecutar'**
  String get run;

  /// No description provided for @running.
  ///
  /// In es, this message translates to:
  /// **'Ejecutando...'**
  String get running;

  /// No description provided for @reset.
  ///
  /// In es, this message translates to:
  /// **'Reiniciar'**
  String get reset;

  /// No description provided for @skipTutorial.
  ///
  /// In es, this message translates to:
  /// **'Saltar Tutorial'**
  String get skipTutorial;

  /// No description provided for @next.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get next;

  /// No description provided for @gotIt.
  ///
  /// In es, this message translates to:
  /// **'¡Entendido!'**
  String get gotIt;

  /// No description provided for @meetRobotTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Conoce a tu Robot!'**
  String get meetRobotTitle;

  /// No description provided for @meetRobotDesc.
  ///
  /// In es, this message translates to:
  /// **'¡Este es tu amigo robot! Ayúdalo a llegar a la bandera dándole instrucciones.'**
  String get meetRobotDesc;

  /// No description provided for @addCommandsTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Agrega Comandos!'**
  String get addCommandsTitle;

  /// No description provided for @addCommandsDesc.
  ///
  /// In es, this message translates to:
  /// **'¡Toca los botones de comando para crear un programa. ¡Tu robot seguirá cada paso!'**
  String get addCommandsDesc;

  /// No description provided for @pressPlayTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Presiona Play!'**
  String get pressPlayTitle;

  /// No description provided for @pressPlayDesc.
  ///
  /// In es, this message translates to:
  /// **'¡Cuando estés listo, presiona el botón verde Ejecutar para ver a tu robot en acción!'**
  String get pressPlayDesc;

  /// No description provided for @cmdMove.
  ///
  /// In es, this message translates to:
  /// **'Mover'**
  String get cmdMove;

  /// No description provided for @cmdLeft.
  ///
  /// In es, this message translates to:
  /// **'Izquierda'**
  String get cmdLeft;

  /// No description provided for @cmdRight.
  ///
  /// In es, this message translates to:
  /// **'Derecha'**
  String get cmdRight;

  /// No description provided for @cmdRepeat.
  ///
  /// In es, this message translates to:
  /// **'Repetir'**
  String get cmdRepeat;

  /// No description provided for @cmdEnd.
  ///
  /// In es, this message translates to:
  /// **'Fin'**
  String get cmdEnd;

  /// No description provided for @loopsTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Usa Repetir!'**
  String get loopsTitle;

  /// No description provided for @loopsDesc.
  ///
  /// In es, this message translates to:
  /// **'¡El comando Repetir te permite hacer algo muchas veces! Ahórra comandos.'**
  String get loopsDesc;

  /// No description provided for @loopHowToTitle.
  ///
  /// In es, this message translates to:
  /// **'Cómo Usar Loops'**
  String get loopHowToTitle;

  /// No description provided for @loopHowToDesc.
  ///
  /// In es, this message translates to:
  /// **'Toca \"Repetir\" para iniciar un loop, agrega comandos, luego toca \"Fin\" para cerrarlo.'**
  String get loopHowToDesc;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
