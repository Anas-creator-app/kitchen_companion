import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/in_memory_recipe_repository.dart';
import '../domain/recipe.dart';
import '../domain/recipe_repository.dart';

final recipeRepositoryProvider = Provider<RecipeRepository>(
  (ref) => InMemoryRecipeRepository(),
);

final recipesProvider = FutureProvider<List<Recipe>>(
  (ref) => ref.watch(recipeRepositoryProvider).getRecipes(),
);

final recipeProvider = FutureProvider.family<Recipe?, String>(
  (ref, id) => ref.watch(recipeRepositoryProvider).getRecipe(id),
);