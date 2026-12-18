import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:age_calculator/age_calculator.dart';
import 'package:age_calculator/components/bottom_button.dart';
import 'package:age_calculator/components/label_field.dart';
import 'package:age_calculator/screens/result_page.dart';

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  // One controller per box, so we can read (and clear) what is in it.
  final nameController = TextEditingController();
  final fatherNameController = TextEditingController();
  final motherNameController = TextEditingController();
  final dobController = TextEditingController();

  DateTime? selectedDate; // null until the user picks a date

  // Opens the calendar. "async/await" waits for the user to pick a date.
  void pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
        dobController.text = DateFormat('yyyy-MM-dd').format(pickedDate);
      });
    }
  }

  void calculate() {
    String name = nameController.text.trim();

    if (name.isEmpty || selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your name and date of birth.')),
      );
      return;
    }

    AgeCalculator calc = AgeCalculator(
      dateOfBirth: selectedDate!,
      today: DateTime.now(),
    );
    int age = calc.calculateAge();

    // Hide the "Please enter..." message if it is still showing,
    // otherwise it covers the RE-CALCULATE button on the next screen.
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultPage(message: 'Hi $name, your age is $age!'),
      ),
    );
  }

  void reset() {
    setState(() {
      nameController.clear();
      fatherNameController.clear();
      motherNameController.clear();
      dobController.clear();
      selectedDate = null;
    });
  }

  @override
  void dispose() {
    // Free the controllers when the screen closes.
    nameController.dispose();
    fatherNameController.dispose();
    motherNameController.dispose();
    dobController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AGE CALCULATOR'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            // Scrolls when the keyboard takes up part of the screen.
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 60.0),
              child: Column(
                children: [
                  LabelField(label: 'Name', controller: nameController),
                  LabelField(label: "Father's Name", controller: fatherNameController),
                  LabelField(label: "Mother's Name", controller: motherNameController),
                  LabelField(label: 'DOB', controller: dobController, onTap: pickDate),
                ],
              ),
            ),
          ),
          BottomButton(buttonTitle: 'CALCULATE', onTap: calculate),
          BottomButton(buttonTitle: 'RESET', onTap: reset),
        ],
      ),
    );
  }
}
