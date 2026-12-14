
enum FilterNameEnum {
  today,
  tomorrow,
  week
}

extension TaskFilterDescription on FilterNameEnum{
  String get description{
    switch(this) {
      case FilterNameEnum.today:
        return 'DE HOJE';
      case FilterNameEnum.tomorrow:
        return 'DE AMANHÃ';
      case FilterNameEnum.week:
        return 'DA SEMANA';
    }
  }
}