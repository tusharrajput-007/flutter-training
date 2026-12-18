// Works out the age, like the BMI app's calculator_brain.dart.
class AgeCalculator {
  AgeCalculator({required this.dateOfBirth, required this.today});

  final DateTime dateOfBirth;
  final DateTime today;

  int calculateAge() {
    int age = today.year - dateOfBirth.year;

    // If the birthday hasn't come yet this year, they are one year younger.
    bool birthdayNotYetThisYear = today.month < dateOfBirth.month ||
        (today.month == dateOfBirth.month && today.day < dateOfBirth.day);
    if (birthdayNotYetThisYear) {
      age--;
    }

    return age;
  }
}
