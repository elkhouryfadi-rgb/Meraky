import '../models/recipe_model.dart';

class HomeController {
  // Hard-coded data
  final List<Recipe> recipes = const [
    Recipe(
      name: 'Spaghetti Bolognese',
      description: 'Classic Italian pasta with a rich meat sauce.',
      imageEmoji: '🍝',
      timeMinutes: 40,
      ingredients: [
        '200g spaghetti',
        '250g minced beef',
        '1 onion, chopped',
        '2 garlic cloves',
        '400g tomato sauce',
        'Salt & pepper',
      ],
      steps: [
        'Boil the spaghetti in salted water.',
        'Fry onion and garlic until soft.',
        'Add the beef and cook until brown.',
        'Pour in tomato sauce and simmer 20 minutes.',
        'Serve sauce over the pasta.',
      ],
    ),
    Recipe(
      name: 'Tabbouleh',
      description: 'Fresh Lebanese parsley and bulgur salad.',
      imageEmoji: '🥗',
      timeMinutes: 20,
      ingredients: [
        '2 bunches parsley',
        '3 tbsp fine bulgur',
        '3 tomatoes',
        '1 small onion',
        'Juice of 2 lemons',
        '4 tbsp olive oil',
      ],
      steps: [
        'Soak the bulgur in lemon juice for 10 minutes.',
        'Finely chop parsley, tomatoes and onion.',
        'Mix everything together.',
        'Add olive oil and salt, then serve.',
      ],
    ),
    Recipe(
      name: 'Pancakes',
      description: 'Fluffy breakfast pancakes.',
      imageEmoji: '🥞',
      timeMinutes: 25,
      ingredients: [
        '1 cup flour',
        '1 egg',
        '1 cup milk',
        '1 tbsp sugar',
        '1 tsp baking powder',
        'Butter for the pan',
      ],
      steps: [
        'Whisk flour, sugar and baking powder.',
        'Add egg and milk, mix until smooth.',
        'Heat a buttered pan on medium heat.',
        'Pour batter and flip when bubbles appear.',
      ],
    ),
    Recipe(
      name: 'Chicken Shawarma Wrap',
      description: 'Marinated chicken in a warm wrap with garlic sauce.',
      imageEmoji: '🌯',
      timeMinutes: 35,
      ingredients: [
        '300g chicken breast',
        '2 tbsp shawarma spices',
        '2 tbsp yogurt',
        'Pita bread',
        'Garlic sauce (toum)',
        'Pickles',
      ],
      steps: [
        'Marinate chicken in yogurt and spices.',
        'Cook the chicken in a hot pan, then slice.',
        'Spread garlic sauce on the pita.',
        'Add chicken and pickles, then roll.',
      ],
    ),
  ];
}