import 'package:flutter_test/flutter_test.dart';

import 'package:mealora/models/meal.dart';

void main() {
  test('Meal.fromJson keeps only non-empty ingredients', () {
    final meal = Meal.fromJson({
      'idMeal': '52772',
      'strMeal': 'Teriyaki Chicken Casserole',
      'strMealThumb': 'https://example.com/a.jpg',
      'strCategory': 'Chicken',
      'strArea': 'Japanese',
      'strIngredient1': 'soy sauce',
      'strMeasure1': '3/4 cup',
      'strIngredient2': 'water',
      'strMeasure2': '1/2 cup',
      'strIngredient3': '',
      'strMeasure3': '',
      'strIngredient4': null,
      'strMeasure4': null,
    });

    expect(meal.name, 'Teriyaki Chicken Casserole');
    expect(meal.area, 'Japanese');
    expect(meal.ingredients.length, 2);
    expect(meal.ingredients.first.name, 'soy sauce');
    expect(meal.ingredients.first.measure, '3/4 cup');
  });

  test('Meal.toJson can be read back by Meal.fromJson', () {
    final original = Meal(id: '1', name: 'Pie', thumbnail: 'x.jpg');
    final copy = Meal.fromJson(original.toJson());
    expect(copy.id, '1');
    expect(copy.name, 'Pie');
  });
}
