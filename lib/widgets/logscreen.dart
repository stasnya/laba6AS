import 'package:flutter/material.dart';
import 'regscreen.dart';
import 'forgotscreen.dart';

class logScreen extends StatelessWidget {
  const logScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loginController = TextEditingController();
    final passwordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Авторизація")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: loginController,
              decoration: const InputDecoration(labelText: "Логін"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Пароль"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (ctx) => const AlertDialog(
                    title: Text("Сповіщення"),
                    content: Text("Відсутня функція"),
                  ),
                );
              },
              child: const Text("Увійти"),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const regScreen()),
                );
              },
              child: const Text("Створити акаунт"),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const forgotScreen()),
                );
              },
              child: const Text("Забули пароль?"),
            ),
          ],
        ),
      ),
    );
  }
}