import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final AuthService _auth = AuthService();
  final _newPassword = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Signed in as:", style: Theme.of(context).textTheme.titleMedium),
            Text(user?.email ?? "No email"),
            const SizedBox(height: 20),

            TextField(
              controller: _newPassword,
              decoration: const InputDecoration(
                labelText: "New Password",
              ),
              obscureText: true,
            ),
            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () async {
                if (_newPassword.text.length < 6) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Password must be 6+ chars")),
                  );
                  return;
                }

                final error = await _auth.changePassword(_newPassword.text);
                if (error != null) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(error)));
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Password updated")),
                  );
                }
              },
              child: const Text("Update Password"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                await _auth.signOut();
              },
              child: const Text("Sign Out"),
            ),
          ],
        ),
      ),
    );
  }
}
