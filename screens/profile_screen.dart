import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Name: ${auth.name}', style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 8),
          Text('Email: ${auth.email}', style: const TextStyle(fontSize: 18)),
          const Spacer(),
          Center(
            child: ElevatedButton(
              onPressed: () {
                context.read<AuthProvider>().logout();
                Navigator.of(
                  context,
                ).pushNamedAndRemoveUntil('/login', (route) => false);
              },
              child: const Text('Logout'),
            ),
          ),
        ],
      ),
    );
  }
}
