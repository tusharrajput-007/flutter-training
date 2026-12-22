import 'package:material_ui/material_ui.dart';

import '../components/show_message.dart';
import '../constants.dart';
import '../models/user.dart';
import '../services/database_helper.dart';
import '../services/login_storage.dart';
import '../validators.dart';
import 'home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void login() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    User? user = await DatabaseHelper().findUser(
      emailController.text.trim().toLowerCase(),
      passwordController.text,
    );
    if (!mounted) return;

    if (user == null) {
      showMessage(context, 'Wrong email or password');
      return;
    }

    await LoginStorage().saveUserId(user.id!);
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: kInputDecoration.copyWith(labelText: 'Email'),
                validator: validateEmail,
              ),
              kFieldGap,
              TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: kInputDecoration.copyWith(labelText: 'Password'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  return null;
                },
              ),
              kFieldGap,
              ElevatedButton(onPressed: login, child: const Text('Login')),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegisterScreen(),
                    ),
                  );
                },
                child: const Text("Don't have an account? Register"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
