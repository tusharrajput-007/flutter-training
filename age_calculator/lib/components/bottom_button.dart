import 'package:material_ui/material_ui.dart';
import 'package:age_calculator/constants.dart';

// The full-width pink button at the bottom of the screens.
// CALCULATE, RESET and RE-CALCULATE all use this one widget,
// so they always look the same.
class BottomButton extends StatelessWidget {
  const BottomButton({
    super.key,
    required this.buttonTitle,
    required this.onTap,
  });

  final String buttonTitle;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: kBottomButtonColour,
        margin: const EdgeInsets.only(top: 10.0),
        width: double.infinity,
        height: kBottomButtonHeight,
        child: Center(
          child: Text(
            buttonTitle,
            style: kBottomButtonTextStyle,
          ),
        ),
      ),
    );
  }
}
