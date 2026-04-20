enum NewsCategoryEnum {
  health,
  business,
  entertainment,
  general,
  science,
  sports,
  technology,
}

extension NewsCategoryEnumX on NewsCategoryEnum {
  String get apiValue => name;
}
