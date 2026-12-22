import 'package:flutter_test/flutter_test.dart';
import 'package:user_login/validators.dart';

void main() {
  test('validators', () {
    expect(validateName('Tushar Rajput'), isNull);
    expect(validateName('Tushar1'), isNotNull);
    expect(validateEmail('a.b@mail.com'), isNull);
    expect(validateEmail('abc@'), isNotNull);
    expect(validatePassword('12345'), isNotNull);
    expect(validatePassword('123456'), isNull);
  });
}
