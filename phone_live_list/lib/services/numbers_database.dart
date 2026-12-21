import 'package:firebase_database/firebase_database.dart';

import '../constants.dart';

class NumbersDatabase {
  final DatabaseReference numbersRef = FirebaseDatabase.instance.ref(kNumbersPath);

  Future<void> saveNumber(String phoneNumber) {
    return numbersRef.child(phoneNumber).set(DateTime.now().millisecondsSinceEpoch);
  }

  Stream<DatabaseEvent> getNumbersStream() {
    return numbersRef.orderByValue().onValue;
  }
}
