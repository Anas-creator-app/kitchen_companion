import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'recipe_providers.dart';

class RecipeDetailScreen extends ConsumerWidget {
  const RecipeDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipe = ref.watch(recipeProvider(id));

    return Scaffold(
      appBar: AppBar(title: const Text('Recipe')),
      body: recipe.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Something went wrong: $error')),
        data: (recipe) {
          if (recipe == null) {
            return const Center(child: Text('Recipe not found'));
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(recipe.title, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 16),
              Text('Ingredients', style: Theme.of(context).textTheme.titleMedium),
              for (final item in recipe.ingredients) Text('• $item'),
              const SizedBox(height: 16),
              Text('Steps', style: Theme.of(context).textTheme.titleMedium),
              for (var i = 0; i < recipe.steps.length; i++)
                Text('${i + 1}. ${recipe.steps[i]}'),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => context.go('/recipe/$id/cook'),
                child: const Text('Start cooking'),
              ),
            ],
          );
        },
      ),
    );
  }
}