import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recipetools/database/database.dart';
import 'package:recipetools/provider/database_provider.dart';
import 'package:recipetools/provider/settings_provider.dart';
import 'package:recipetools/utils/recipe_utils.dart';
import 'package:recipetools/utils/unit_utils.dart';

void main() {
  group('RecipeUtils.parseColor', () {
    test('parses hex colors with leading hash', () {
      final color = RecipeUtils.parseColor('#FF112233');
      expect(color.toARGB32(), 0xFF112233);
    });

    test('parses 6-digit hex color by defaulting alpha', () {
      final color = RecipeUtils.parseColor('#112233');
      expect(color.toARGB32(), 0xFF112233);
    });

    test('returns fallback for null or empty string', () {
      const fallback = Colors.red;
      expect(RecipeUtils.parseColor(null, fallback: fallback), fallback);
      expect(RecipeUtils.parseColor('', fallback: fallback), fallback);
    });

    test('returns fallback for invalid string', () {
      const fallback = Colors.blue;
      expect(RecipeUtils.parseColor('not-a-color', fallback: fallback), fallback);
    });
  });

  group('UnitUtils', () {
    test('category checks', () {
      expect(UnitUtils.isMass('mass'), isTrue);
      expect(UnitUtils.isMass('volume'), isFalse);
      expect(UnitUtils.isVolume('volume'), isTrue);
      expect(UnitUtils.isVolume('mass'), isFalse);
      expect(UnitUtils.isCount('count'), isTrue);
      expect(UnitUtils.isCount(null), isFalse);
    });

    test('getCategoryIcon returns appropriate icons', () {
      expect(UnitUtils.getCategoryIcon('volume'), Icons.water_drop_outlined);
      expect(UnitUtils.getCategoryIcon('mass'), Icons.grain_rounded);
      expect(UnitUtils.getCategoryIcon('count'), Icons.widgets_outlined);
      expect(UnitUtils.getCategoryIcon('other'), Icons.inventory_2_outlined);
    });

    test('filterIngredients correctly filters by category and search query', () {
      const unitG = Unit(
        unitPk: 'u_g',
        name: 'Gramos',
        symbol: 'g',
        category: 'mass',
        factorToBase: 1.0,
        isMutable: false,
      );
      const unitMl = Unit(
        unitPk: 'u_ml',
        name: 'Mililitros',
        symbol: 'ml',
        category: 'volume',
        factorToBase: 1.0,
        isMutable: false,
      );
      const unitPcs = Unit(
        unitPk: 'u_pcs',
        name: 'Piezas',
        symbol: 'pcs',
        category: 'count',
        factorToBase: 1.0,
        isMutable: false,
      );

      final unitMap = {
        'u_g': unitG,
        'u_ml': unitMl,
        'u_pcs': unitPcs,
      };

      final ing1 = Ingredient(
        ingredientPk: '1',
        name: 'Harina de trigo',
        cost: 10,
        quantityForCost: 1000,
        unitFk: 'u_g',
        dateCreated: DateTime.now(),
        isDeleted: false,
      );
      final ing2 = Ingredient(
        ingredientPk: '2',
        name: 'Leche entera',
        cost: 5,
        quantityForCost: 1000,
        unitFk: 'u_ml',
        dateCreated: DateTime.now(),
        isDeleted: false,
      );
      final ing3 = Ingredient(
        ingredientPk: '3',
        name: 'Huevos',
        cost: 3,
        quantityForCost: 6,
        unitFk: 'u_pcs',
        dateCreated: DateTime.now(),
        isDeleted: false,
      );

      final ingredients = [ing1, ing2, ing3];

      // All filter
      expect(
        UnitUtils.filterIngredients(
          ingredients: ingredients,
          unitMap: unitMap,
          filter: IngredientFilterType.all,
        ).length,
        3,
      );

      // Solids filter
      final solids = UnitUtils.filterIngredients(
        ingredients: ingredients,
        unitMap: unitMap,
        filter: IngredientFilterType.solids,
      );
      expect(solids.length, 1);
      expect(solids.first.name, 'Harina de trigo');

      // Liquids filter
      final liquids = UnitUtils.filterIngredients(
        ingredients: ingredients,
        unitMap: unitMap,
        filter: IngredientFilterType.liquids,
      );
      expect(liquids.length, 1);
      expect(liquids.first.name, 'Leche entera');

      // Pieces filter
      final pieces = UnitUtils.filterIngredients(
        ingredients: ingredients,
        unitMap: unitMap,
        filter: IngredientFilterType.pieces,
      );
      expect(pieces.length, 1);
      expect(pieces.first.name, 'Huevos');

      // Search query filtering
      final searched = UnitUtils.filterIngredients(
        ingredients: ingredients,
        unitMap: unitMap,
        filter: IngredientFilterType.all,
        searchQuery: 'harina',
      );
      expect(searched.length, 1);
      expect(searched.first.name, 'Harina de trigo');
    });

    test('getTargetUnit matches user preferences', () {
      const unitG = Unit(
        unitPk: 'u_g',
        name: 'Gramos',
        symbol: 'g',
        category: 'mass',
        factorToBase: 1.0,
        isMutable: false,
      );
      const unitKg = Unit(
        unitPk: 'u_kg',
        name: 'Kilogramos',
        symbol: 'kg',
        category: 'mass',
        factorToBase: 1000.0,
        isMutable: false,
      );

      final units = [unitG, unitKg];
      final settings = SettingsState.initial().copyWith(
        defaultMassUnit: 'kg',
      );

      final target = UnitUtils.getTargetUnit(unitG, units, settings);
      expect(target, isNotNull);
      expect(target!.symbol, 'kg');
    });

    test('getTargetUnit resolves US Customary mass and volume defaults', () {
      const unitG = Unit(
        unitPk: 'u_g',
        name: 'unit_grams',
        symbol: 'g',
        category: 'mass',
        factorToBase: 1.0,
        isMutable: false,
      );
      const unitOz = Unit(
        unitPk: 'u_oz',
        name: 'unit_ounces',
        symbol: 'oz',
        category: 'mass',
        factorToBase: 28.349523125,
        isMutable: false,
      );
      const unitLb = Unit(
        unitPk: 'u_lb',
        name: 'unit_pounds',
        symbol: 'lb',
        category: 'mass',
        factorToBase: 453.59237,
        isMutable: false,
      );
      const unitMl = Unit(
        unitPk: 'u_ml',
        name: 'unit_milliliters',
        symbol: 'ml',
        category: 'volume',
        factorToBase: 1.0,
        isMutable: false,
      );
      const unitFlOz = Unit(
        unitPk: 'u_fl_oz',
        name: 'unit_fluid_ounces',
        symbol: 'fl oz',
        category: 'volume',
        factorToBase: 29.57353,
        isMutable: false,
      );
      const unitCup = Unit(
        unitPk: 'u_cup',
        name: 'unit_cups',
        symbol: 'cup',
        category: 'volume',
        factorToBase: 236.58824,
        isMutable: false,
      );
      const unitPt = Unit(
        unitPk: 'u_pt',
        name: 'unit_pints',
        symbol: 'pt',
        category: 'volume',
        factorToBase: 473.17647,
        isMutable: false,
      );
      const unitQt = Unit(
        unitPk: 'u_qt',
        name: 'unit_quarts',
        symbol: 'qt',
        category: 'volume',
        factorToBase: 946.35295,
        isMutable: false,
      );
      const unitGal = Unit(
        unitPk: 'u_gal',
        name: 'unit_gallons',
        symbol: 'gal',
        category: 'volume',
        factorToBase: 3785.41178,
        isMutable: false,
      );

      final units = [
        unitG,
        unitOz,
        unitLb,
        unitMl,
        unitFlOz,
        unitCup,
        unitPt,
        unitQt,
        unitGal,
      ];

      for (final symbol in ['oz', 'lb']) {
        final settings = SettingsState.initial().copyWith(
          defaultMassUnit: symbol,
        );
        expect(UnitUtils.getTargetUnit(unitG, units, settings)?.symbol, symbol);
      }

      for (final symbol in ['fl oz', 'cup', 'pt', 'qt', 'gal']) {
        final settings = SettingsState.initial().copyWith(
          defaultVolumeUnit: symbol,
        );
        expect(
          UnitUtils.getTargetUnit(unitMl, units, settings)?.symbol,
          symbol,
        );
      }
    });

    test('formatQuantity and RecipeIngredientData respect defaultDecimalDigits', () {
      final previous = RecipeUtils.defaultDecimalDigits;
      addTearDown(() => RecipeUtils.defaultDecimalDigits = previous);

      RecipeUtils.defaultDecimalDigits = 1;
      expect(RecipeUtils.formatQuantity(1.2345), '1.2');

      RecipeUtils.defaultDecimalDigits = 3;
      expect(RecipeUtils.formatQuantity(1.2346), '1.235');

      RecipeUtils.defaultDecimalDigits = 4;
      expect(RecipeUtils.formatQuantity(1.23456), '1.2346');

      const unitMl = Unit(
        unitPk: 'u_ml',
        name: 'unit_milliliters',
        symbol: 'ml',
        category: 'volume',
        factorToBase: 1.0,
        isMutable: false,
      );
      const unitFlOz = Unit(
        unitPk: 'u_fl_oz',
        name: 'unit_fluid_ounces',
        symbol: 'fl oz',
        category: 'volume',
        factorToBase: 29.5735295625,
        isMutable: false,
      );
      final ing = Ingredient(
        ingredientPk: 'ing_1',
        name: 'Water',
        cost: 1.0,
        quantityForCost: 100.0,
        unitFk: 'u_ml',
        dateCreated: DateTime(2026),
        isDeleted: false,
      );

      RecipeUtils.defaultDecimalDigits = 3;
      final data = RecipeIngredientData(
        ingredient: ing,
        initialAmount: '50',
        sourceUnit: unitMl,
        targetUnit: unitFlOz,
      );
      // 50 / 29.5735295625 = 1.690701... -> 1.691 with 3 decimal digits
      expect(data.amountController.text, '1.691');
      data.amountController.dispose();
    });

    test('getTargetUnit falls back to ml/g below threshold and avoids zero-rounding', () {
      const unitG = Unit(
        unitPk: 'u_g',
        name: 'unit_grams',
        symbol: 'g',
        category: 'mass',
        factorToBase: 1.0,
        isMutable: false,
      );
      const unitKg = Unit(
        unitPk: 'u_kg',
        name: 'unit_kilograms',
        symbol: 'kg',
        category: 'mass',
        factorToBase: 1000.0,
        isMutable: false,
      );
      const unitMl = Unit(
        unitPk: 'u_ml',
        name: 'unit_milliliters',
        symbol: 'ml',
        category: 'volume',
        factorToBase: 1.0,
        isMutable: false,
      );
      const unitGal = Unit(
        unitPk: 'u_gal',
        name: 'unit_gallons',
        symbol: 'gal',
        category: 'volume',
        factorToBase: 3785.41178,
        isMutable: false,
      );

      final units = [unitG, unitKg, unitMl, unitGal];
      final settings = SettingsState.initial().copyWith(
        defaultMassUnit: 'kg',
        defaultVolumeUnit: 'gal',
      );

      // 5 ml in gal = 0.00132 < 0.1 -> falls back to ml
      expect(
        UnitUtils.getTargetUnit(unitMl, units, settings, amountInSource: 5.0)
            ?.symbol,
        'ml',
      );
      // 4000 ml in gal = 1.0567 >= 0.1 -> uses gal
      expect(
        UnitUtils.getTargetUnit(unitMl, units, settings, amountInSource: 4000.0)
            ?.symbol,
        'gal',
      );
      // 5 g in kg = 0.005 < 0.1 -> falls back to g
      expect(
        UnitUtils.getTargetUnit(unitG, units, settings, amountInSource: 5.0)
            ?.symbol,
        'g',
      );
      // 1500 g in kg = 1.5 >= 0.1 -> uses kg
      expect(
        UnitUtils.getTargetUnit(unitG, units, settings, amountInSource: 1500.0)
            ?.symbol,
        'kg',
      );

      // Non-zero small amount never formats to "0"
      expect(RecipeUtils.formatQuantity(0.00132, maxDecimalDigits: 2), '0.00132');
    });
  });
}
