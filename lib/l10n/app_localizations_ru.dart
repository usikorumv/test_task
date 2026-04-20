// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Новости';

  @override
  String get searchHint => 'Поиск';

  @override
  String get genericError => 'Что-то пошло не так';

  @override
  String get offlineError => 'Отсутствует интернет';

  @override
  String get noFavorites => 'Нет избранных новостей';

  @override
  String get nothingFound => 'Ничего не найдено';

  @override
  String get categoryHealth => 'Здоровье';

  @override
  String get categoryBusiness => 'Бизнес';

  @override
  String get categoryEntertainment => 'Развлечения';

  @override
  String get categoryGeneral => 'Общее';

  @override
  String get categoryScience => 'Наука';

  @override
  String get categorySports => 'Спорт';

  @override
  String get categoryTechnology => 'Технологии';
}
