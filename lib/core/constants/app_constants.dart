class AppConstants {
  const AppConstants._();

  static const String appName = 'Study Planner';
  static const String branch = 'Computer Engineering';
  static const int minSemester = 1;
  static const int maxSemester = 8;

  static List<int> get semesters =>
      List<int>.generate(maxSemester, (index) => index + minSemester);
}
