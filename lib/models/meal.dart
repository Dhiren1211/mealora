/// One ingredient line of a recipe, for example "3/4 cup" of "soy sauce".
class Ingredient {
  final String name;
  final String measure;

  Ingredient({required this.name, required this.measure});
}

/// One meal from TheMealDB.
///
/// filter.php only returns id, name and thumbnail, so the other fields are
/// nullable. lookup.php, search.php and random.php return all fields.
class Meal {
  final String id;
  final String name;
  final String thumbnail;
  final String? category;
  final String? area;
  final String? instructions;
  final String? youtubeUrl;
  final List<Ingredient> ingredients;

  Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.category,
    this.area,
    this.instructions,
    this.youtubeUrl,
    this.ingredients = const [],
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    // Ingredients are NOT a list in the API. They come as 20 separate fields:
    // strIngredient1..strIngredient20 and strMeasure1..strMeasure20.
    // Unused ones are "" or null, so we only keep the non-empty ones.
    final ingredients = <Ingredient>[];
    for (int i = 1; i <= 20; i++) {
      final name = json['strIngredient$i'];
      final measure = json['strMeasure$i'];
      if (name != null && name.toString().trim().isNotEmpty) {
        ingredients.add(Ingredient(
          name: name.toString().trim(),
          measure: (measure ?? '').toString().trim(),
        ));
      }
    }

    return Meal(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      thumbnail: json['strMealThumb'] ?? '',
      category: json['strCategory'],
      area: json['strArea'],
      instructions: json['strInstructions'],
      youtubeUrl: json['strYoutube'],
      ingredients: ingredients,
    );
  }

  /// Used to save a favorite on the device. We only save the fields needed to
  /// show it in a list; the detail screen loads the full recipe again by id.
  /// The keys match the API so Meal.fromJson can read it back.
  Map<String, dynamic> toJson() {
    return {
      'idMeal': id,
      'strMeal': name,
      'strMealThumb': thumbnail,
    };
  }
}
