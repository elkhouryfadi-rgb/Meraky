import 'package:flutter/material.dart';
import '../models/recipe_model.dart';

class DetailsView extends StatelessWidget {
  final Recipe recipe;

  const DetailsView({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(recipe.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Text(recipe.imageEmoji,
                style: const TextStyle(fontSize: 90)),
          ),
          const SizedBox(height: 8),
          Text(recipe.description,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 4),
          Text('⏱ ${recipe.timeMinutes} minutes',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey)),
          const Divider(height: 32),
          const Text('Ingredients',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...recipe.ingredients.map(
            (item) => ListTile(
              dense: true,
              leading: const Icon(Icons.check_circle_outline),
              title: Text(item),
            ),
          ),
          const Divider(height: 32),
          const Text('Steps',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...recipe.steps.asMap().entries.map(
                (entry) => ListTile(
                  leading: CircleAvatar(child: Text('${entry.key + 1}')),
                  title: Text(entry.value),
                ),
              ),
        ],
      ),
    );
  }
}