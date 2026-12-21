import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';

import 'constants.dart';
import 'firebase_options.dart';
import 'screens/phone_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const PhoneLiveListApp());
}

class PhoneLiveListApp extends StatelessWidget {
  const PhoneLiveListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: kAppColour)),
      home: const PhonePage(),
    );
  }
}
