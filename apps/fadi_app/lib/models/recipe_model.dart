class Recipe {
  final String name;
  final String description;
  final String imageEmoji;
  final int timeMinutes;
  final List<String> ingredients;
  final List<String> steps;

  const Recipe({
    required this.name,
    required this.description,
    required this.imageEmoji,
    required this.timeMinutes,
    required this.ingredients,
    required this.steps,
  });
}