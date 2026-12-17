import '../domain/recipe.dart';
import '../domain/recipe_repository.dart';

class InMemoryRecipeRepository implements RecipeRepository {
  static const _recipes = [
    Recipe(
      id: '1',
      title: 'Masala Omelette',
      ingredients: ['2 eggs', '1 onion', '1 green chilli', 'salt', 'oil'],
      steps: ['Chop the onion and chilli', 'Beat the eggs with salt', 'Fry until set'],
    ),
    Recipe(
      id: '2',
      title: 'Tomato Rasam',
      ingredients: ['3 tomatoes', 'tamarind', 'rasam powder', 'curry leaves'],
      steps: ['Boil tomatoes with tamarind', 'Add rasam powder', 'Temper with curry leaves'],
    ),
  ];

  @override
  Future<List<Recipe>> getRecipes() async {
    await Future.delayed(const Duration(milliseconds: 500)); // fake network
    return _recipes;
  }

  @override
  Future<Recipe?> getRecipe(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    for (final recipe in _recipes) {
      if (recipe.id == id) return recipe;
    }
    return null;
  }
}