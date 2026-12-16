import 'package:flutter/material.dart';
import '../viewmodels/auth_viewmodel.dart';
import '../services/theme_service.dart';
import '../widgets/company_app_bar.dart';

class ProfileScreen extends StatelessWidget {
  final AuthViewModel authViewModel;
  final ThemeService themeService;

  const ProfileScreen({
    super.key,
    required this.authViewModel,
    required this.themeService,
  });

  @override
  Widget build(BuildContext context) {
    final user = authViewModel.currentUser;
    final gender = user?.gender ?? 'male';
    final isFemale = gender.toLowerCase() == 'female';
    final avatarImg = user?.image ??
        (isFemale
            ? 'https://avatar.iran.liara.run/public/girl'
            : 'https://avatar.iran.liara.run/public/boy');

    return Scaffold(
      appBar: buildCompanyAppBar(
        context,
        title: 'Profile & Settings',
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xFF6750A4), Color(0xFFFF6600)],
                  ),
                ),
                child: CircleAvatar(
                  radius: 56,
                  backgroundImage: NetworkImage(avatarImg),
                  onBackgroundImageError: (_, _) {},
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              user?.fullName ?? 'Authenticated User',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              '@${user?.username ?? 'username'} • ${gender.toUpperCase()}',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 24),

            // Theme Mode Selector Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'App Theme Mode',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    SegmentedButton<ThemeMode>(
                      segments: const [
                        ButtonSegment(
                          value: ThemeMode.light,
                          label: Text('Light'),
                          icon: Icon(Icons.wb_sunny_outlined),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          label: Text('Dark'),
                          icon: Icon(Icons.nightlight_outlined),
                        ),
                        ButtonSegment(
                          value: ThemeMode.system,
                          label: Text('System'),
                          icon: Icon(Icons.brightness_auto_outlined),
                        ),
                      ],
                      selected: {themeService.themeMode},
                      onSelectionChanged: (Set<ThemeMode> newSelection) {
                        themeService.setThemeMode(newSelection.first);
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.email_outlined, color: Color(0xFF6750A4)),
                      title: const Text('Email'),
                      subtitle: Text(user?.email ?? 'N/A'),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.phone_outlined, color: Color(0xFF6750A4)),
                      title: const Text('Contact / Phone'),
                      subtitle: Text(user?.phone ?? 'N/A'),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.business_outlined, color: Color(0xFF6750A4)),
                      title: const Text('Department'),
                      subtitle: Text(user?.department ?? 'Engineering'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                authViewModel.logout();
              },
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade600,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
