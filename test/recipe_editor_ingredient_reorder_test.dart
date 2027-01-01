import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recipetools/database/database.dart';
import 'package:recipetools/l10n/app_localizations.dart';
import 'package:recipetools/provider/database_provider.dart';
import 'package:recipetools/provider/settings_provider.dart';
import 'package:recipetools/screens/recipe_editor_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockDatabaseNotifier extends DatabaseNotifier {
  final AppDatabase _db;
  _MockDatabaseNotifier(this._db);

  @override
  AppDatabase build() => _db;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const unitG = Unit(
    unitPk: 'u_g',
    name: 'Grams',
    symbol: 'g',
    category: 'mass',
    factorToBase: 1.0,
    isMutable: false,
  );

  test('getRecipeDetail returns ingredients ordered by sortOrder', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(() async => db.close());

    await db.into(db.units).insert(
          const UnitsCompanion(
            unitPk: Value('u_g'),
            name: Value('Grams'),
            symbol: Value('g'),
            category: Value('mass'),
            factorToBase: Value(1.0),
          ),
        );

    final now = DateTime.now();
    for (final (pk, name) in [('ing_a', 'Alpha'), ('ing_b', 'Beta'), ('ing_c', 'Gamma')]) {
      await db.into(db.ingredients).insert(
            IngredientsCompanion.insert(
              ingredientPk: Value(pk),
              name: name,
              cost: 10.0,
              quantityForCost: 100.0,
              unitFk: 'u_g',
              dateCreated: Value(now),
            ),
          );
    }

    await db.into(db.recipes).insert(
          RecipesCompanion.insert(
            recipePk: const Value('rec_1'),
            name: 'Order Test',
            defaultYield: 4.0,
            yieldName: 'portions',
          ),
        );

    // Insert out of alphabetical order using explicit sortOrder
    await db.into(db.recipeIngredients).insert(
          RecipeIngredientsCompanion.insert(
            recipeIngredientPk: const Value('ri_1'),
            recipeFk: 'rec_1',
            ingredientFk: 'ing_a',
            amountNeeded: 10.0,
            sortOrder: const Value(2),
          ),
        );
    await db.into(db.recipeIngredients).insert(
          RecipeIngredientsCompanion.insert(
            recipeIngredientPk: const Value('ri_2'),
            recipeFk: 'rec_1',
            ingredientFk: 'ing_c',
            amountNeeded: 20.0,
            sortOrder: const Value(0),
          ),
        );
    await db.into(db.recipeIngredients).insert(
          RecipeIngredientsCompanion.insert(
            recipeIngredientPk: const Value('ri_3'),
            recipeFk: 'rec_1',
            ingredientFk: 'ing_b',
            amountNeeded: 30.0,
            sortOrder: const Value(1),
          ),
        );

    final detail = await db.getRecipeDetail('rec_1');
    expect(
      detail.ingredients.map((e) => e.ingredient.ingredientPk).toList(),
      ['ing_c', 'ing_b', 'ing_a'],
    );
  });

  testWidgets(
    'Drag handles appear only in Default sort mode and hide in Type/Alphabetical',
    (tester) async {
      SharedPreferences.setMockInitialValues({'decimal_separator': '.'});
      final prefs = await SharedPreferences.getInstance();

      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(() async => db.close());

      final flour = Ingredient(
        ingredientPk: 'ing_1',
        name: 'Flour',
        cost: 20.0,
        quantityForCost: 100.0,
        unitFk: 'u_g',
        dateCreated: DateTime.now(),
        isDeleted: false,
      );
      final sugar = Ingredient(
        ingredientPk: 'ing_2',
        name: 'Sugar',
        cost: 15.0,
        quantityForCost: 100.0,
        unitFk: 'u_g',
        dateCreated: DateTime.now(),
        isDeleted: false,
      );

      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            databaseProvider.overrideWith(() => _MockDatabaseNotifier(db)),
            unitsProvider.overrideWith((ref) => Future.value([unitG])),
            unitsStreamProvider.overrideWith((ref) => Stream.value([unitG])),
            ingredientsStreamProvider.overrideWith(
              (ref) => Stream.value([flour, sugar]),
            ),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: RecipeEditorScreen(
              isTemporary: true,
              initialName: 'Reorder Recipe',
              initialYield: '4',
              initialPrice: '10.00',
              initialProfitMargin: '50',
              initialIngredients: [
                InitialIngredientInput(ingredient: flour, amount: 100.0),
                InitialIngredientInput(ingredient: sugar, amount: 50.0),
              ],
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      final toggleChip =
          find.byKey(const ValueKey('toggle_ingredient_reorder_mode'));

      // Default sort with reorder mode OFF: toggle visible, drag handles hidden
      expect(toggleChip, findsOneWidget);
      expect(
        find.byKey(const ValueKey('ingredient_drag_handle_0')),
        findsNothing,
      );

      // Enable reorder mode: drag handles visible
      await tester.ensureVisible(toggleChip);
      await tester.pumpAndSettle();
      await tester.tap(toggleChip);
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('ingredient_drag_handle_0')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('ingredient_drag_handle_1')),
        findsOneWidget,
      );

      // Disable reorder mode: drag handles hidden
      await tester.tap(toggleChip);
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('ingredient_drag_handle_0')),
        findsNothing,
      );

      // Re-enable reorder mode, then switch to Alphabetical: resets mode and hides handles & toggle
      await tester.tap(toggleChip);
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('ingredient_drag_handle_0')),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const ValueKey('sort_ingredient_alphabetical')));
      await tester.pumpAndSettle();
      expect(toggleChip, findsNothing);
      expect(
        find.byKey(const ValueKey('ingredient_drag_handle_0')),
        findsNothing,
      );

      // Switch to Type: toggle and handles hidden
      await tester.tap(find.byKey(const ValueKey('sort_ingredient_type')));
      await tester.pumpAndSettle();
      expect(toggleChip, findsNothing);
      expect(
        find.byKey(const ValueKey('ingredient_drag_handle_0')),
        findsNothing,
      );

      // Switch back to Default: toggle visible, reorder mode stays OFF (handles hidden)
      await tester.tap(find.byKey(const ValueKey('sort_ingredient_default')));
      await tester.pumpAndSettle();
      expect(toggleChip, findsOneWidget);
      expect(
        find.byKey(const ValueKey('ingredient_drag_handle_0')),
        findsNothing,
      );
    },
  );
}
