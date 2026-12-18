import 'package:material_ui/material_ui.dart';
import 'package:age_calculator/constants.dart';
import 'package:age_calculator/components/bottom_button.dart';
import 'package:age_calculator/components/label_field.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key, required this.message});

  final String message; // e.g. "Hi John, your age is 24!"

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
            child: Container(
              padding: const EdgeInsets.all(15.0),
              alignment: Alignment.bottomLeft,
              child: const Text(
                'Your Result',
                style: kTitleTextStyle,
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Center(
              // Same custom widget as the first screen, but disabled.
              child: LabelField(
                label: 'AGE',
                // shortcut: a new controller on every build; fine for this read-only screen.
                controller: TextEditingController(text: message),
                enabled: false,
              ),
            ),
          ),
          BottomButton(
            buttonTitle: 'RE-CALCULATE',
            onTap: () {
              Navigator.pop(context); // back to the first screen
            },
          ),
        ],
      ),
    );
  }
}
