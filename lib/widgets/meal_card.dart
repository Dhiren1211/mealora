import 'package:flutter/material.dart';

import '../models/meal.dart';

/// One row in a meal list: thumbnail on the left, meal name on the right.
/// Used by the meal list, search and favorites screens.
class MealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback onTap;

  const MealCard({super.key, required this.meal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Image.network(
              meal.thumbnail,
              width: 96,
              height: 96,
              fit: BoxFit.cover,
              // If an image fails to load, show an icon instead of crashing.
              errorBuilder: (context, error, stack) => const SizedBox(
                width: 96,
                height: 96,
                child: Icon(Icons.restaurant, size: 40),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                meal.name,
                style: Theme.of(context).textTheme.titleMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: 12),
              child: Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
    );
  }
}
