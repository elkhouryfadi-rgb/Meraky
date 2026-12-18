import 'package:flutter/material.dart';
import '../controllers/home_controller.dart';
import 'DetailsView.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final HomeController controller = HomeController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Recipe Book')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: controller.recipes.length,
        itemBuilder: (context, index) {
          final recipe = controller.recipes[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: Text(recipe.imageEmoji,
                  style: const TextStyle(fontSize: 36)),
              title: Text(recipe.name,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle:
                  Text('${recipe.description}\n⏱ ${recipe.timeMinutes} min'),
              isThreeLine: true,
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // Send the tapped recipe to the details page
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailsView(recipe: recipe),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}