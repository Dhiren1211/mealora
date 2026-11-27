import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/error_view.dart';

/// Full recipe: image, name, category, area, ingredients and instructions,
/// plus a heart button to add or remove the meal from favorites.
class MealDetailScreen extends StatefulWidget {
  final String mealId;
  final String mealName; // shown in the app bar while the recipe loads

  const MealDetailScreen({super.key, required this.mealId, required this.mealName});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi _api = MealApi();
  final FavoritesStorage _favorites = FavoritesStorage();

  Meal? _meal;
  bool _isLoading = true;
  String? _errorMessage;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _loadMeal();
  }

  Future<void> _loadMeal() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final meal = await _api.fetchMealDetail(widget.mealId);
      final isFavorite = await _favorites.isFavorite(widget.mealId);
      if (!mounted) return;
      setState(() {
        _meal = meal;
        _isFavorite = isFavorite;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = readableError(e);
        _isLoading = false;
      });
    }
  }

  Future<void> _toggleFavorite() async {
    final meal = _meal;
    if (meal == null) return;

    if (_isFavorite) {
      await _favorites.removeFavorite(meal.id);
    } else {
      await _favorites.addFavorite(meal);
    }
    if (!mounted) return;
    setState(() {
      _isFavorite = !_isFavorite;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isFavorite ? 'Added to favorites' : 'Removed from favorites'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  /// Bonus: open the recipe video in YouTube or the browser.
  Future<void> _openVideo(String url) async {
    final ok = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the video.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_meal?.name ?? widget.mealName),
        actions: [
          if (_meal != null)
            IconButton(
              tooltip: _isFavorite ? 'Remove from favorites' : 'Add to favorites',
              icon: Icon(
                _isFavorite ? Icons.favorite : Icons.favorite_border,
                color: _isFavorite ? Colors.red : null,
              ),
              onPressed: _toggleFavorite,
            ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_errorMessage != null) {
      return ErrorView(message: _errorMessage!, onRetry: _loadMeal);
    }

    final meal = _meal!;
    final textTheme = Theme.of(context).textTheme;
    final hasVideo = meal.youtubeUrl != null && meal.youtubeUrl!.isNotEmpty;

    return ListView(
      children: [
        AspectRatio(
          aspectRatio: 16 / 11,
          child: Image.network(
            meal.thumbnail,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stack) =>
                const Center(child: Icon(Icons.restaurant, size: 64)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(meal.name, style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (meal.category != null)
                    Chip(avatar: const Icon(Icons.category, size: 18), label: Text(meal.category!)),
                  if (meal.area != null)
                    Chip(avatar: const Icon(Icons.public, size: 18), label: Text(meal.area!)),
                ],
              ),
              if (hasVideo) ...[
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => _openVideo(meal.youtubeUrl!),
                  icon: const Icon(Icons.play_circle_outline),
                  label: const Text('Watch on YouTube'),
                ),
              ],
              const SizedBox(height: 24),
              Text('Ingredients', style: textTheme.titleLarge),
              const SizedBox(height: 8),
              Card(
                child: Column(
                  children: [
                    for (final ingredient in meal.ingredients)
                      ListTile(
                        dense: true,
                        leading: const Icon(Icons.check_circle_outline, size: 20),
                        title: Text(ingredient.name),
                        trailing: Text(ingredient.measure),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text('Instructions', style: textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(
                meal.instructions ?? 'No instructions available.',
                style: textTheme.bodyLarge?.copyWith(height: 1.5),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }
}
