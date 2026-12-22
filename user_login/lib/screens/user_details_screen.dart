import 'package:material_ui/material_ui.dart';

import '../components/detail_row.dart';
import '../components/user_avatar.dart';
import '../models/user.dart';

class UserDetailsScreen extends StatelessWidget {
  const UserDetailsScreen({super.key, required this.user});

  final User user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Details')),
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          Center(child: UserAvatar(name: user.name, radius: 50.0)),
          const SizedBox(height: 20.0),
          DetailRow(label: 'Name', value: user.name),
          DetailRow(label: 'Email', value: user.email),
          DetailRow(label: 'Age', value: user.age.toString()),
          DetailRow(label: 'Date of birth', value: user.dob),
          DetailRow(label: 'Gender', value: user.gender),
        ],
      ),
    );
  }
}
