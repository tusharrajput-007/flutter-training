import 'package:material_ui/material_ui.dart';
import 'package:age_calculator/constants.dart';

// Our custom widget: a label on the left and a white text box on the right.
// Used for Name, Father's Name, Mother's Name and DOB on the first screen,
// and (disabled) for the result on the second screen.
class LabelField extends StatelessWidget {
  const LabelField({
    super.key,
    required this.label,
    required this.controller,
    this.enabled = true,
    this.onTap,
  });

  final String label;
  final TextEditingController controller; // holds the text in the box
  final bool enabled; // false = the user can't type in it
  final void Function()? onTap; // optional: what to do when the box is tapped

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15.0),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: kLabelTextStyle,
            ),
          ),
          Expanded(
            flex: 3,
            child: TextField(
              controller: controller,
              enabled: enabled,
              onTap: onTap,
              // For the DOB box: don't open the keyboard, the date picker fills it.
              readOnly: onTap != null,
              maxLines: null, // long text wraps onto the next line
              textAlign: TextAlign.center,
              style: kFieldTextStyle,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15.0),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
