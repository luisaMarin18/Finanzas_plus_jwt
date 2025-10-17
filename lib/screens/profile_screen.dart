import "package:flutter/material.dart";
import "package:finanzas_plus_jwt/services/auth_service.dart";
import "package:finanzas_plus_jwt/screens/welcome_screen.dart";

class ProfileScreen extends StatelessWidget {
  final String username;
  const ProfileScreen({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    final AuthService _auth = AuthService();

    return Scaffold(
      appBar: AppBar(title: Text("Perfil - $username")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Sesión activa como: $username"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await _auth.logout();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                  (route) => false,
                );
              },
              child: const Text("Cerrar sesión"),
            ),
          ],
        ),
      ),
    );
  }
}
