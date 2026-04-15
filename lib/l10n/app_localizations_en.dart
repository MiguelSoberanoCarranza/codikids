// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'CodiKids';

  @override
  String get appTagline => 'Learn to Code!';

  @override
  String get learnToCode => 'Learn to Code!';

  @override
  String get loading => 'Loading...';

  @override
  String get levels => 'Levels';

  @override
  String get stars => 'Stars';

  @override
  String get commands => 'Commands';

  @override
  String get oopsError => 'Oops! Something went wrong.';

  @override
  String get level => 'Level';

  @override
  String get levelComplete => 'Level Complete!';

  @override
  String get greatJob => 'Great Job!';

  @override
  String get youCompletedLevel => 'You completed the level!';

  @override
  String get nextLevel => 'Next Level';

  @override
  String get replay => 'Replay';

  @override
  String get home => 'Home';

  @override
  String get perfectStars => 'Perfect! You used the minimum commands needed!';

  @override
  String get greatWorkStars =>
      'Great work! Try to use fewer commands next time!';

  @override
  String get goodJobStars =>
      'Good job! See if you can find a shorter solution!';

  @override
  String get run => 'Run';

  @override
  String get running => 'Running...';

  @override
  String get reset => 'Reset';

  @override
  String get skipTutorial => 'Skip Tutorial';

  @override
  String get next => 'Next';

  @override
  String get gotIt => 'Got It!';

  @override
  String get meetRobotTitle => 'Meet Your Robot!';

  @override
  String get meetRobotDesc =>
      'This is your robot friend! Help them reach the flag by giving them instructions.';

  @override
  String get addCommandsTitle => 'Add Commands!';

  @override
  String get addCommandsDesc =>
      'Tap the command buttons to build a program. Your robot will follow each step!';

  @override
  String get pressPlayTitle => 'Press Play!';

  @override
  String get pressPlayDesc =>
      'When you\'re ready, press the green Run button to see your robot in action!';

  @override
  String get cmdMove => 'Move';

  @override
  String get cmdLeft => 'Left';

  @override
  String get cmdRight => 'Right';

  @override
  String get cmdRepeat => 'Repeat';

  @override
  String get cmdEnd => 'End';

  @override
  String get loopsTitle => 'Use Repeat!';

  @override
  String get loopsDesc =>
      'The Repeat command lets you do something many times! Save commands.';

  @override
  String get loopHowToTitle => 'How to Use Loops';

  @override
  String get loopHowToDesc =>
      'Tap \"Repeat\" to start a loop, add commands, then tap \"End\" to close it.';
}
