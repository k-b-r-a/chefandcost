import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:recipetools/database/database.dart';
import 'package:recipetools/database/recipe_category.dart';
import 'package:recipetools/l10n/app_localizations_en.dart';
import 'package:recipetools/services/recipe_share_service.dart';
import 'package:recipetools/utils/recipe_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('RecipeUtils.truncateToDecimals', () {
    test('truncates positive numbers without rounding', () {
      expect(RecipeUtils.truncateToDecimals(1.999, 2), 1.99);
      expect(RecipeUtils.truncateToDecimals(0.129, 2), 0.12);
      expect(RecipeUtils.truncateToDecimals(2.005, 2), 2.0);
      expect(RecipeUtils.truncateToDecimals(1.15, 2), 1.15);
      expect(RecipeUtils.truncateToDecimals(0.009, 2), 0.0);
    });

    test('truncates negative numbers toward zero', () {
      expect(RecipeUtils.truncateToDecimals(-1.999, 2), -1.99);
    });
  });

  group('RecipeUtils.cocktailOzToMl', () {
    test('rounds cocktail oz to whole ml (no 22.5 ml)', () {
      expect(RecipeUtils.cocktailOzToMl(1.0), 30.0);
      expect(RecipeUtils.cocktailOzToMl(0.5), 15.0);
      expect(RecipeUtils.cocktailOzToMl(0.25), 8.0);
      expect(RecipeUtils.cocktailOzToMl(0.75), 23.0);
    });
  });

  group('RecipeShareService export formatting', () {
    final l10n = AppLocalizationsEn();
    final flOzUnit = Unit(
      unitPk: 'u1',
      name: 'unit_fluid_ounces',
      symbol: 'fl oz',
      category: 'volume',
      factorToBase: 29.5735,
      isMutable: false,
    );

    RecipeDetail buildDetail({required String category}) {
      final recipe = Recipe(
        recipePk: 'r1',
        name: 'Test Recipe',
        description: null,
        category: category,
        defaultYield: 1.999,
        yieldName: 'servings',
        targetProfitMargin: 0.359,
        targetPricePerPortion: 12.999,
        fixedOverheadCost: 0.0,
        archived: false,
        dateCreated: DateTime(2026),
      );
      final ingredient = Ingredient(
        ingredientPk: 'i1',
        name: 'Gin',
        cost: 19.999,
        quantityForCost: 1.0,
        unitFk: 'u1',
        isDeleted: false,
        dateCreated: DateTime(2026),
      );
      final entry = RecipeIngredient(
        recipeIngredientPk: 'ri1',
        recipeFk: 'r1',
        ingredientFk: 'i1',
        amountNeeded: 1.259,
      );
      return RecipeDetail(
        recipe: recipe,
        ingredients: [
          RecipeIngredientWithData(
            entry: entry,
            ingredient: ingredient,
          ),
        ],
        steps: const [],
      );
    }

    test('CSV keeps fl oz for cocktails and truncates to 2 decimals', () {
      final bytes = RecipeShareService.exportAsCsv(
        detail: buildDetail(category: RecipeCategory.cocteleria.name),
        allUnits: [flOzUnit],
        currency: '\$',
        l10n: l10n,
      );
      final csv = utf8.decode(bytes);
      expect(csv, contains('fl oz'));
      expect(csv, contains('1.25'));
      expect(csv, isNot(contains('1.26')));
      expect(csv, contains('19,99'));
      expect(csv, isNot(contains('20,00')));
    });

    test('CSV exports oz instead of fl oz for non-cocktail recipes', () {
      final bytes = RecipeShareService.exportAsCsv(
        detail: buildDetail(category: 'general'),
        allUnits: [flOzUnit],
        currency: '\$',
        l10n: l10n,
      );
      final csv = utf8.decode(bytes);
      expect(csv, isNot(contains('fl oz')));
      expect(csv, contains(',oz,'));
    });

  });
}
