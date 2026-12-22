import 'package:material_ui/material_ui.dart';

import 'constants.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'services/login_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  int? userId = await LoginStorage().getUserId();
  runApp(UserLoginApp(isLoggedIn: userId != null));
}

class UserLoginApp extends StatelessWidget {
  const UserLoginApp({super.key, required this.isLoggedIn});

  final bool isLoggedIn;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: kAppColour),
      ),
      home: isLoggedIn ? const HomeScreen() : const LoginScreen(),
    );
  }
}
