import 'package:material_ui/material_ui.dart';

import '../constants.dart';

class DetailRow extends StatelessWidget {
  const DetailRow({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(label, style: kLabelTextStyle),
        subtitle: Text(value, style: kValueTextStyle),
      ),
    );
  }
}
