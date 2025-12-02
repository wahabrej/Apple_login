import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'calculator.dart';
import '../view_model/auth_view_model.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthViewModel>(context);

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Login Screen",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            authProvider.loading
                ? const CircularProgressIndicator()
                : ElevatedButton.icon(
              onPressed: () async {
                bool success = await authProvider.signInWithApple();

                if (success) {
                  // Show success message in console
                  debugPrint("Apple Sign-In succeeded for user: ${authProvider.user?.uid}");

                  // Show success message in UI
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text("Apple Sign-In succeeded!")),
                  );

                  // Navigate to Calculator screen
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const Calculator(),
                    ),
                  );
                } else {
                  // Show failure message in console
                  debugPrint("Apple Sign-In failed");

                  // Show failure message in UI
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text("Apple Sign-In failed")),
                  );
                }
              },
              icon: const Icon(Icons.apple),
              label: const Text("Sign In With Apple"),
              style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 12)),
            ),
          ],
        ),
      ),
    );
  }
}
