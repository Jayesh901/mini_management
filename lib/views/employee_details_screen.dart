import 'package:flutter/material.dart';
import '../models/user_model.dart';

class EmployeeDetailsScreen extends StatelessWidget {
  final UserModel user;

  const EmployeeDetailsScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(user.fullName),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(user.image),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              user.fullName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              '@${user.username}',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 24),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.email_outlined, color: Colors.deepPurple),
                      title: const Text('Email'),
                      subtitle: Text(user.email),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.phone_outlined, color: Colors.deepPurple),
                      title: const Text('Phone'),
                      subtitle: Text(user.phone),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.business_outlined, color: Colors.deepPurple),
                      title: const Text('Department'),
                      subtitle: Text(user.department),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
