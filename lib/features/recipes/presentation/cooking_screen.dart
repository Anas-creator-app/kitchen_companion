import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'cooking_providers.dart';
import 'recipe_providers.dart';

class CookingScreen extends ConsumerWidget {
  const CookingScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipe = ref.watch(recipeProvider(id));
    final stepIndex = ref.watch(currentStepProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Cooking')),
      body: recipe.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Something went wrong: $error')),
        data: (recipe) {
          if (recipe == null || recipe.steps.isEmpty) {
            return const Center(child: Text('No steps available'));
          }
          final total = recipe.steps.length;
          final isLast = stepIndex == total - 1;

          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LinearProgressIndicator(value: (stepIndex + 1) / total),
                const SizedBox(height: 24),
                Text(
                  'Step ${stepIndex + 1} of $total',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: Text(
                    recipe.steps[stepIndex],
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                Row(
                  children: [
                    OutlinedButton(
                      onPressed: stepIndex == 0
                          ? null
                          : () => ref.read(currentStepProvider.notifier).previous(),
                      child: const Text('Back'),
                    ),
                    const Spacer(),
                    FilledButton(
                      onPressed: () {
                        if (isLast) {
                          context.go('/');
                        } else {
                          ref.read(currentStepProvider.notifier).next(total);
                        }
                      },
                      child: Text(isLast ? 'Done' : 'Next'),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}