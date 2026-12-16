import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../widgets/company_app_bar.dart';

class EmployeeDetailsScreen extends StatelessWidget {
  final UserModel user;

  const EmployeeDetailsScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final isFemale = user.gender.toLowerCase() == 'female';

    return Scaffold(
      appBar: buildCompanyAppBar(
        context,
        title: user.fullName,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(user.image),
                onBackgroundImageError: (_, _) {},
                child: user.image.isEmpty
                    ? Icon(isFemale ? Icons.woman : Icons.man, size: 50, color: Colors.white)
                    : null,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              user.fullName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              '@${user.username} • Gender: ${user.gender.toUpperCase()}',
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
                      leading: const Icon(Icons.email_outlined, color: Color(0xFF6750A4)),
                      title: const Text('Email'),
                      subtitle: Text(user.email),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.phone_outlined, color: Color(0xFF6750A4)),
                      title: const Text('Contact / Phone'),
                      subtitle: Text(user.phone),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.business_outlined, color: Color(0xFF6750A4)),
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
