class AgeCalculator {
  AgeCalculator({required this.dateOfBirth, required this.today});

  final DateTime dateOfBirth;
  final DateTime today;

  int calculateAge() {
    int age = today.year - dateOfBirth.year;

    bool birthdayNotYetThisYear =
        today.month < dateOfBirth.month ||
        (today.month == dateOfBirth.month && today.day < dateOfBirth.day);
    if (birthdayNotYetThisYear) {
      age--;
    }

    return age;
  }
}
