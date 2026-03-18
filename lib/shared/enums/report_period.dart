enum ReportPeriod {
  monthly,
  quarterly,
  yearly;

  String get label {
    switch (this) {
      case ReportPeriod.monthly:
        return 'Mensal';
      case ReportPeriod.quarterly:
        return 'Trimestral';
      case ReportPeriod.yearly:
        return 'Anual';
    }
  }

  int get months {
    switch (this) {
      case ReportPeriod.monthly:
        return 1;
      case ReportPeriod.quarterly:
        return 3;
      case ReportPeriod.yearly:
        return 12;
    }
  }
}
