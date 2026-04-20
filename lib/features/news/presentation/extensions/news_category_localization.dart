import 'package:test_task/l10n/app_localizations.dart';
import 'package:test_task/features/news/data/models/news_category_enum.dart';

extension NewsCategoryLocalizationX on NewsCategoryEnum {
  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case NewsCategoryEnum.health:
        return l10n.categoryHealth;
      case NewsCategoryEnum.business:
        return l10n.categoryBusiness;
      case NewsCategoryEnum.entertainment:
        return l10n.categoryEntertainment;
      case NewsCategoryEnum.general:
        return l10n.categoryGeneral;
      case NewsCategoryEnum.science:
        return l10n.categoryScience;
      case NewsCategoryEnum.sports:
        return l10n.categorySports;
      case NewsCategoryEnum.technology:
        return l10n.categoryTechnology;
    }
  }
}
