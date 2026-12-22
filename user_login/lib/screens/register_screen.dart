import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../age_calculator.dart';
import '../components/show_message.dart';
import '../constants.dart';
import '../models/user.dart';
import '../services/database_helper.dart';
import '../validators.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final dobController = TextEditingController();
  final ageController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  DateTime? dateOfBirth;
  String? gender;

  void pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: dateOfBirth ?? DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() {
        dateOfBirth = pickedDate;
        dobController.text = DateFormat(kDateFormat).format(pickedDate);
        int age = AgeCalculator(
          dateOfBirth: pickedDate,
          today: DateTime.now(),
        ).calculateAge();
        ageController.text = age.toString();
      });
    }
  }

  String? validateDob(String? value) {
    if (dateOfBirth == null) {
      return 'Please select your date of birth';
    }
    if (int.parse(ageController.text) <= 0) {
      return 'Age should be more than 0';
    }
    return null;
  }

  void register() async {
    if (!formKey.currentState!.validate()) {
      return;
    }
    if (gender == null) {
      showMessage(context, 'Please select your gender');
      return;
    }

    String email = emailController.text.trim().toLowerCase();
    DatabaseHelper databaseHelper = DatabaseHelper();

    if (await databaseHelper.emailExists(email)) {
      if (!mounted) return;
      showMessage(context, 'This email is already registered');
      return;
    }

    await databaseHelper.insertUser(
      User(
        name: nameController.text.trim(),
        age: int.parse(ageController.text),
        dob: dobController.text,
        gender: gender!,
        email: email,
        password: passwordController.text,
      ),
    );
    if (!mounted) return;

    showMessage(context, 'Registered successfully, please login');
    Navigator.pop(context);
  }

  @override
  void dispose() {
    nameController.dispose();
    dobController.dispose();
    ageController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: nameController,
                decoration: kInputDecoration.copyWith(labelText: 'Name'),
                validator: validateName,
              ),
              kFieldGap,
              TextFormField(
                controller: dobController,
                readOnly: true,
                onTap: pickDate,
                decoration: kInputDecoration.copyWith(
                  labelText: 'Date of birth',
                ),
                validator: validateDob,
              ),
              kFieldGap,
              TextFormField(
                controller: ageController,
                enabled: false,
                decoration: kInputDecoration.copyWith(labelText: 'Age'),
              ),
              kFieldGap,
              const Text('Gender'),
              RadioGroup<String>(
                groupValue: gender,
                onChanged: (value) {
                  setState(() {
                    gender = value;
                  });
                },
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    for (String option in kGenders) ...[
                      Radio<String>(value: option),
                      Text(option),
                    ],
                  ],
                ),
              ),
              kFieldGap,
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
                validator: validatePassword,
              ),
              kFieldGap,
              ElevatedButton(onPressed: register, child: const Text('Submit')),
            ],
          ),
        ),
      ),
    );
  }
}
