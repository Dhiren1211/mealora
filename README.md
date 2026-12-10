# MealOra

A Flutter recipe app built on [TheMealDB](https://www.themealdb.com). You can browse recipes by category, search for meals by name, read the full recipe, and save favorites on your device.

- **Student:** Kathayat Dhirendra
- **Student ID:** 2025991110
- **Flutter version:** Flutter 3.47.2 • channel stable

## How to run

```bash
git clone https://github.com/Dhiren1211/mealora.git
cd mealora
flutter pub get
flutter run
```

Start an Android or iOS emulator before you run the app. The emulator needs internet access, because the app loads its recipes from the API.

## Features

1. **Home:** all meal categories shown in a grid.
2. **Meal list:** the meals in the category you tapped, each with a thumbnail.
3. **Meal detail:** the meal's image, name, category, area, ingredients with measures, and instructions.
4. **Search:** look up a meal by name. A clear message appears when nothing matches.
5. **Favorites:** tap the heart to save a meal. Favorites are stored with `shared_preferences`, so they are still there after you restart the app.
6. **Bottom navigation:** Home, Search, and Favorites tabs.
7. **Loading and error states:** a spinner while data loads. If loading fails, a readable message and a Retry button appear.

## Optional extensions implemented

- Random Meal button (dice icon on Home)
- Filtering meals by area/country (globe icon on Home)
- Dark mode switch (moon/sun icon on Home)
- Open the recipe video on YouTube (`url_launcher`)
- Pull-to-refresh on the category grid, meal list, and favorites

## Project structure

```
lib/
  main.dart                  App, theme, bottom navigation
  models/                    Category, Meal (with fromJson)
  services/meal_api.dart     All TheMealDB API calls
  services/favorites_storage.dart  Favorites saved with shared_preferences
  screens/                   Home, meal list, detail, search, favorites, area, about
  widgets/                   MealCard, ErrorView
```

## Screenshots

| Home | Detail | Favorites |
|------|--------|-----------|
| ![Home](assets/images/image.png) | ![Detail](assets/images/details.png) | ![Favorites](assets/images/fav.png) |
