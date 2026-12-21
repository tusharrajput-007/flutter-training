import 'package:material_ui/material_ui.dart';

import '../constants.dart';

class NumberTile extends StatelessWidget {
  const NumberTile({super.key, required this.number});

  final String number;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 800),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset((1 - value) * 100, 0),
            child: child,
          ),
        );
      },
      child: Card(
        child: ListTile(
          leading: const Icon(Icons.phone),
          title: Text(number, style: kNumberTextStyle),
        ),
      ),
    );
  }
}
