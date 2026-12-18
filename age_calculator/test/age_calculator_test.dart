import 'package:flutter_test/flutter_test.dart';
import 'package:age_calculator/age_calculator.dart';

int ageOn(DateTime dob, DateTime today) =>
    AgeCalculator(dateOfBirth: dob, today: today).calculateAge();

void main() {
  test('age goes up only on or after the birthday', () {
    final dob = DateTime(2000, 6, 15);
    expect(ageOn(dob, DateTime(2026, 6, 14)), 25); // day before birthday
    expect(ageOn(dob, DateTime(2026, 6, 15)), 26); // birthday
    expect(ageOn(dob, DateTime(2026, 5, 20)), 25); // earlier month
    expect(ageOn(dob, DateTime(2026, 12, 18)), 26); // later month
    expect(ageOn(DateTime(2026, 1, 1), DateTime(2026, 12, 18)), 0); // born this year
  });
}
