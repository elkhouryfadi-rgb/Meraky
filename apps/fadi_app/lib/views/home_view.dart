import 'package:flutter/material.dart';
import '../controllers/home_controller.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final HomeController controller = HomeController();

  @override
  Widget build(BuildContext context) {
    final user = controller.getUser();

    return Scaffold(
      backgroundColor: Colors.teal,
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                user.name,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(user.jobTitle, style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}