import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

/// All calls to TheMealDB live here, so widgets never talk to the network
/// directly.
class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  /// Sends a GET request to [path] and returns the decoded JSON.
  /// Any network problem becomes an Exception with a readable message,
  /// which the screens show to the user together with a Retry button.
  Future<Map<String, dynamic>> _getJson(String path) async {
    final http.Response response;
    try {
      response = await http
          .get(Uri.parse('$baseUrl$path'))
          .timeout(const Duration(seconds: 15));
    } catch (e) {
      throw Exception('Could not connect. Please check your internet connection.');
    }

    if (response.statusCode != 200) {
      throw Exception('The server returned an error (${response.statusCode}).');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  /// Turns the "meals" list of a response into Meal objects.
  /// When nothing is found the API sends {"meals": null}, not an empty list,
  /// so we return an empty list in that case instead of crashing.
  List<Meal> _parseMeals(Map<String, dynamic> data) {
    final List? list = data['meals'];
    if (list == null) return [];
    return list.map((json) => Meal.fromJson(json)).toList();
  }

  Future<List<Category>> fetchCategories() async {
    final data = await _getJson('/categories.php');
    final List list = data['categories'] ?? [];
    return list.map((json) => Category.fromJson(json)).toList();
  }

  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final data = await _getJson('/filter.php?c=${Uri.encodeQueryComponent(category)}');
    return _parseMeals(data);
  }

  Future<List<Meal>> fetchMealsByArea(String area) async {
    final data = await _getJson('/filter.php?a=${Uri.encodeQueryComponent(area)}');
    return _parseMeals(data);
  }

  /// Returns the names of all areas (countries), e.g. "Italian", "Japanese".
  Future<List<String>> fetchAreas() async {
    final data = await _getJson('/list.php?a=list');
    final List? list = data['meals'];
    if (list == null) return [];
    return list.map((json) => json['strArea'].toString()).toList();
  }

  Future<List<Meal>> searchMeals(String query) async {
    final data = await _getJson('/search.php?s=${Uri.encodeQueryComponent(query)}');
    return _parseMeals(data);
  }

  Future<Meal> fetchMealDetail(String id) async {
    final data = await _getJson('/lookup.php?i=${Uri.encodeQueryComponent(id)}');
    final meals = _parseMeals(data);
    if (meals.isEmpty) {
      throw Exception('This recipe could not be found.');
    }
    return meals.first;
  }

  Future<Meal> fetchRandomMeal() async {
    final data = await _getJson('/random.php');
    final meals = _parseMeals(data);
    if (meals.isEmpty) {
      throw Exception('No random recipe was returned.');
    }
    return meals.first;
  }
}
