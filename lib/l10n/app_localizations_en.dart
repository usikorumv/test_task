// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'News App';

  @override
  String get searchHint => 'Search';

  @override
  String get genericError => 'Something went wrong';

  @override
  String get offlineError => 'No internet connection';

  @override
  String get noFavorites => 'No favorite news';

  @override
  String get nothingFound => 'Nothing found';

  @override
  String get categoryHealth => 'Health';

  @override
  String get categoryBusiness => 'Business';

  @override
  String get categoryEntertainment => 'Entertainment';

  @override
  String get categoryGeneral => 'General';

  @override
  String get categoryScience => 'Science';

  @override
  String get categorySports => 'Sports';

  @override
  String get categoryTechnology => 'Technology';
}
