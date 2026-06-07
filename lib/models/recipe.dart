class Recipe {
  final int id;
  final String name;
  final String image;
  final String cuisine;
  final String difficulty;
  final double rating;
  final int caloriesPerServing;
  final int servings;

  Recipe({
    required this.id,
    required this.name,
    required this.image,
    required this.cuisine,
    required this.difficulty,
    required this.rating,
    required this.caloriesPerServing,
    required this.servings,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json["id"],
      name: json["name"],
      image: json["image"],
      cuisine: json["cuisine"],
      difficulty: json["difficulty"],
      rating: json["rating"].toDouble(),
      caloriesPerServing: json["caloriesPerServing"],
      servings: json["servings"],
    );
  }
}