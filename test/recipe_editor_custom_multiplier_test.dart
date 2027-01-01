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

  Future<void> pumpEditor(WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({'decimal_separator': '.'});
    final prefs = await SharedPreferences.getInstance();

    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(() async => db.close());

    final ingredient = Ingredient(
      ingredientPk: 'ing_1',
      name: 'Test Flour',
      cost: 50.0,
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
            (ref) => Stream.value([ingredient]),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: RecipeEditorScreen(
            isTemporary: true,
            initialName: 'Test Recipe',
            initialYield: '10',
            initialPrice: '10.00',
            initialProfitMargin: '100',
            initialIngredients: [
              InitialIngredientInput(
                ingredient: ingredient,
                amount: 100.0,
              ),
            ],
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
  }

  testWidgets(
    'Custom multiplier chip is rendered at the end of scale selector bar and opens dialog',
    (tester) async {
      await pumpEditor(tester);

      final bar = find.byKey(const ValueKey('recipe_scale_selector_bar'));
      final moldChip = find.byKey(const ValueKey('scale_chip_mold_calculator'));
      final customChip =
          find.byKey(const ValueKey('scale_chip_custom_multiplier'));

      expect(bar, findsOneWidget);
      expect(moldChip, findsOneWidget);
      expect(
        find.descendant(of: bar, matching: customChip),
        findsOneWidget,
      );

      // Rendered after the mold calculator chip
      expect(
        tester.getTopLeft(customChip).dx > tester.getTopLeft(moldChip).dx,
        isTrue,
      );

      await tester.tap(customChip);
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('scale_custom_multiplier_dialog')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('custom_multiplier_input')),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Entering valid custom multiplier updates scale and chip label',
    (tester) async {
      await pumpEditor(tester);

      final customChip =
          find.byKey(const ValueKey('scale_chip_custom_multiplier'));
      await tester.tap(customChip);
      await tester.pumpAndSettle();

      final input = find.byKey(const ValueKey('custom_multiplier_input'));
      final applyButton =
          find.byKey(const ValueKey('apply_custom_multiplier_button'));

      await tester.enterText(input, '1.5');
      await tester.pumpAndSettle();

      final buttonWidget = tester.widget<FilledButton>(applyButton);
      expect(buttonWidget.onPressed, isNotNull);

      await tester.tap(applyButton);
      await tester.pumpAndSettle();

      // Dialog closes and custom chip displays formatted multiplier
      expect(
        find.byKey(const ValueKey('scale_custom_multiplier_dialog')),
        findsNothing,
      );
      expect(
        find.descendant(of: customChip, matching: find.text('1.5x')),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Invalid multiplier values (0, negative, empty) keep Apply disabled',
    (tester) async {
      await pumpEditor(tester);

      await tester.tap(
        find.byKey(const ValueKey('scale_chip_custom_multiplier')),
      );
      await tester.pumpAndSettle();

      final input = find.byKey(const ValueKey('custom_multiplier_input'));
      final applyButton =
          find.byKey(const ValueKey('apply_custom_multiplier_button'));

      for (final invalid in ['0', '-2', '', 'abc']) {
        await tester.enterText(input, invalid);
        await tester.pumpAndSettle();

        final buttonWidget = tester.widget<FilledButton>(applyButton);
        expect(
          buttonWidget.onPressed,
          isNull,
          reason: 'Expected Apply to be disabled for "$invalid"',
        );
      }
    },
  );
}
