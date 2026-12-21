import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:material_ui/material_ui.dart';

import '../components/number_tile.dart';
import '../constants.dart';
import '../services/numbers_database.dart';

class PhonePage extends StatefulWidget {
  const PhonePage({super.key});

  @override
  State<PhonePage> createState() => _PhonePageState();
}

class _PhonePageState extends State<PhonePage> {
  final phoneController = TextEditingController();
  final otpController = TextEditingController();
  final numbersDatabase = NumbersDatabase();

  String? verificationId;
  bool isLoading = false;

  void showMessage(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  void sendOtp() async {
    String phone = phoneController.text.trim();
    if (phone.length != 10) {
      showMessage('Please enter a 10 digit phone number');
      return;
    }

    setState(() {
      isLoading = true;
    });

    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: '$kCountryCode$phone',
      verificationCompleted: (PhoneAuthCredential credential) {
        signIn(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        setState(() {
          isLoading = false;
        });
        showMessage(e.message ?? 'Could not send OTP');
      },
      codeSent: (String id, int? resendToken) {
        setState(() {
          verificationId = id;
          isLoading = false;
        });
        showMessage('OTP sent');
      },
      codeAutoRetrievalTimeout: (String id) {},
    );
  }

  void verifyOtp() {
    PhoneAuthCredential credential = PhoneAuthProvider.credential(
      verificationId: verificationId!,
      smsCode: otpController.text.trim(),
    );
    signIn(credential);
  }

  void signIn(PhoneAuthCredential credential) async {
    setState(() {
      isLoading = true;
    });

    try {
      await FirebaseAuth.instance.signInWithCredential(credential);
      await numbersDatabase.saveNumber('$kCountryCode${phoneController.text.trim()}');
      phoneController.clear();
      otpController.clear();
      verificationId = null;
      showMessage('Phone number verified and saved');
    } on FirebaseAuthException {
      showMessage('Wrong OTP, please try again');
    } catch (e) {
      showMessage('Could not save the number, please try again');
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void dispose() {
    phoneController.dispose();
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Phone Numbers')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              enabled: verificationId == null,
              decoration: kInputDecoration.copyWith(
                labelText: 'Phone number',
                prefixText: '$kCountryCode ',
              ),
            ),
            if (verificationId != null) ...[
              const SizedBox(height: 12.0),
              TextField(
                controller: otpController,
                keyboardType: TextInputType.number,
                decoration: kInputDecoration.copyWith(labelText: 'OTP'),
              ),
            ],
            const SizedBox(height: 12.0),
            ElevatedButton(
              onPressed: isLoading ? null : (verificationId == null ? sendOtp : verifyOtp),
              child: Text(verificationId == null ? 'Send OTP' : 'Verify OTP'),
            ),
            const SizedBox(height: 24.0),
            const Text('Registered numbers', style: kHeadingTextStyle),
            const SizedBox(height: 8.0),
            Expanded(
              child: StreamBuilder<DatabaseEvent>(
                stream: numbersDatabase.getNumbersStream(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  List<String> numbers = [];
                  for (DataSnapshot child in snapshot.data!.snapshot.children) {
                    numbers.insert(0, child.key!);
                  }

                  return ListView(
                    children: [
                      for (String number in numbers)
                        NumberTile(key: ValueKey(number), number: number),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
