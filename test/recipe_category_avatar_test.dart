import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recipetools/database/recipe_category.dart';
import 'package:recipetools/l10n/app_localizations.dart';
import 'package:recipetools/widgets/recipe_category_avatar.dart';
import 'package:recipetools/widgets/recipe_category_badge.dart';
import 'package:recipetools/widgets/recipe_category_filter_chips_row.dart';

Widget _wrap(Widget child, {Brightness brightness = Brightness.light}) {
  return MaterialApp(
    theme: ThemeData(brightness: brightness, useMaterial3: true),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('en'),
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  group('RecipeCategoryAvatar & RecipeCategoryIcon (Material 3)', () {
    testWidgets('renders distinct Material rounded icons for kitchen, pastry, cocktail, and fallback', (tester) async {
      for (final entry in <(String?, RecipeCategory, IconData)>[
        ('cocina', RecipeCategory.cocina, Icons.restaurant_rounded),
        ('pasteleria', RecipeCategory.pasteleria, Icons.cake_rounded),
        ('cocteleria', RecipeCategory.cocteleria, Icons.local_bar_rounded),
        (null, RecipeCategory.cocina, Icons.restaurant_rounded),
        ('unknown_value', RecipeCategory.cocina, Icons.restaurant_rounded),
      ]) {
        await tester.pumpWidget(
          _wrap(RecipeCategoryAvatar(categoryString: entry.$1)),
        );

        expect(
          find.byKey(ValueKey('recipe_category_avatar_${entry.$2.name}')),
          findsOneWidget,
        );
        expect(find.byIcon(entry.$3), findsOneWidget);
      }
    });

    testWidgets('renders cleanly in dark mode for all categories', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              RecipeCategoryAvatar(categoryString: 'cocina'),
              RecipeCategoryAvatar(categoryString: 'pasteleria'),
              RecipeCategoryAvatar(categoryString: 'cocteleria'),
            ],
          ),
          brightness: Brightness.dark,
        ),
      );

      expect(find.byIcon(Icons.restaurant_rounded), findsOneWidget);
      expect(find.byIcon(Icons.cake_rounded), findsOneWidget);
      expect(find.byIcon(Icons.local_bar_rounded), findsOneWidget);
    });

    testWidgets('RecipeCategoryBadge renders Material rounded icon for each category', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RecipeCategoryBadge(categoryString: 'cocina', isCompact: true),
              RecipeCategoryBadge(categoryString: 'pasteleria', isCompact: true),
              RecipeCategoryBadge(categoryString: 'cocteleria', isCompact: true),
            ],
          ),
        ),
      );

      expect(find.byIcon(Icons.restaurant_rounded), findsOneWidget);
      expect(find.byIcon(Icons.cake_rounded), findsOneWidget);
      expect(find.byIcon(Icons.local_bar_rounded), findsOneWidget);
    });

    testWidgets('RecipeCategoryFilterChipsRow renders Material rounded icons for categories', (tester) async {
      RecipeCategory? picked;
      await tester.pumpWidget(
        _wrap(
          RecipeCategoryFilterChipsRow(
            selectedCategory: null,
            onCategorySelected: (c) => picked = c,
          ),
        ),
      );

      expect(find.byIcon(Icons.restaurant_rounded), findsOneWidget);
      expect(find.byIcon(Icons.cake_rounded), findsOneWidget);
      expect(find.byIcon(Icons.local_bar_rounded), findsOneWidget);

      await tester.tap(find.byIcon(Icons.local_bar_rounded));
      expect(picked, RecipeCategory.cocteleria);
    });
  });
}
