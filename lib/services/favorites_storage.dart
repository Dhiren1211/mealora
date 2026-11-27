import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

/// Saves favorite meals on the device with shared_preferences, so they are
/// still there after the app is closed and opened again.
///
/// Each favorite is stored as a JSON string inside one `List<String>`.
class FavoritesStorage {
  static const String _key = 'favorite_meals';

  Future<List<Meal>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList(_key) ?? [];
    return saved.map((text) => Meal.fromJson(jsonDecode(text))).toList();
  }

  Future<void> _saveFavorites(List<Meal> meals) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> list = meals.map((m) => jsonEncode(m.toJson())).toList();
    await prefs.setStringList(_key, list);
  }

  Future<bool> isFavorite(String mealId) async {
    final favorites = await loadFavorites();
    return favorites.any((m) => m.id == mealId);
  }

  Future<void> addFavorite(Meal meal) async {
    final favorites = await loadFavorites();
    if (!favorites.any((m) => m.id == meal.id)) {
      favorites.add(meal);
      await _saveFavorites(favorites);
    }
  }

  Future<void> removeFavorite(String mealId) async {
    final favorites = await loadFavorites();
    favorites.removeWhere((m) => m.id == mealId);
    await _saveFavorites(favorites);
  }
}
