import 'package:go_router/go_router.dart';

import '../features/recipes/presentation/recipe_detail_screen.dart';
import '../features/recipes/presentation/recipe_list_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const RecipeListScreen(),
      routes: [
        GoRoute(
          path: 'recipe/:id',
          builder: (context, state) =>
              RecipeDetailScreen(id: state.pathParameters['id']!),
        ),
      ],
    ),
  ],
);