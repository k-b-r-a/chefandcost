import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recipetools/database/database.dart';
import 'package:recipetools/l10n/app_localizations.dart';
import 'package:recipetools/provider/database_provider.dart';
import 'package:recipetools/provider/settings_provider.dart';
import 'package:recipetools/screens/recipe_editor_screen.dart';
import 'package:recipetools/utils/recipe_utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockDatabaseNotifier extends DatabaseNotifier {
  final AppDatabase _db;
  _MockDatabaseNotifier(this._db);

  @override
  AppDatabase build() => _db;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('RecipeUtils.calculateBatchPortionScale', () {
    test('calculates total portions and multiplier for integer inputs', () {
      final res = RecipeUtils.calculateBatchPortionScale(
        baseServings: 10,
        batchCount: 3,
        portionsPerBatch: 12,
      );
      expect(res.totalPortions, 36.0);
      expect(res.multiplier, closeTo(3.6, 1e-9));
    });

    test('calculates total portions and multiplier for decimal inputs', () {
      final res = RecipeUtils.calculateBatchPortionScale(
        baseServings: 8,
        batchCount: 1.5,
        portionsPerBatch: 4,
      );
      expect(res.totalPortions, 6.0);
      expect(res.multiplier, closeTo(0.75, 1e-9));
    });

    test('returns zeros when batchCount or portionsPerBatch is <= 0', () {
      expect(
        RecipeUtils.calculateBatchPortionScale(
          baseServings: 10,
          batchCount: 0,
          portionsPerBatch: 12,
        ),
        (totalPortions: 0.0, multiplier: 0.0),
      );
      expect(
        RecipeUtils.calculateBatchPortionScale(
          baseServings: 10,
          batchCount: -2,
          portionsPerBatch: 12,
        ),
        (totalPortions: 0.0, multiplier: 0.0),
      );
      expect(
        RecipeUtils.calculateBatchPortionScale(
          baseServings: 10,
          batchCount: 2,
          portionsPerBatch: 0,
        ),
        (totalPortions: 0.0, multiplier: 0.0),
      );
    });
  });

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
    'Batch portions chip is rendered in scale selector bar and opens dialog',
    (tester) async {
      await pumpEditor(tester);

      final bar = find.byKey(const ValueKey('recipe_scale_selector_bar'));
      final batchChip =
          find.byKey(const ValueKey('scale_chip_batch_portions'));

      expect(bar, findsOneWidget);
      expect(find.descendant(of: bar, matching: batchChip), findsOneWidget);

      await tester.tap(batchChip);
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('scale_by_batch_dialog')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('batch_count_input')), findsOneWidget);
      expect(
        find.byKey(const ValueKey('portions_per_batch_input')),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Entering 3 batches of 12 portions updates preview, yield, and chip label',
    (tester) async {
      await pumpEditor(tester);

      final batchChip =
          find.byKey(const ValueKey('scale_chip_batch_portions'));
      await tester.tap(batchChip);
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const ValueKey('batch_count_input')),
        '3',
      );
      await tester.enterText(
        find.byKey(const ValueKey('portions_per_batch_input')),
        '12',
      );
      await tester.pumpAndSettle();

      expect(find.textContaining('36'), findsWidgets);
      expect(find.text('3.6x'), findsOneWidget);

      final applyButton =
          find.byKey(const ValueKey('apply_scale_by_batch_button'));
      expect(tester.widget<FilledButton>(applyButton).onPressed, isNotNull);

      await tester.tap(applyButton);
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('scale_by_batch_dialog')),
        findsNothing,
      );
      expect(
        find.descendant(of: batchChip, matching: find.text('3×12 (36)')),
        findsOneWidget,
      );
      expect(find.widgetWithText(TextField, '36'), findsWidgets);
    },
  );

  testWidgets(
    'Invalid values in either batch field keep Apply disabled',
    (tester) async {
      await pumpEditor(tester);

      await tester.tap(
        find.byKey(const ValueKey('scale_chip_batch_portions')),
      );
      await tester.pumpAndSettle();

      final batchInput = find.byKey(const ValueKey('batch_count_input'));
      final portionsInput =
          find.byKey(const ValueKey('portions_per_batch_input'));
      final applyButton =
          find.byKey(const ValueKey('apply_scale_by_batch_button'));

      for (final invalid in ['0', '-1', '']) {
        await tester.enterText(batchInput, invalid);
        await tester.enterText(portionsInput, '12');
        await tester.pumpAndSettle();
        expect(
          tester.widget<FilledButton>(applyButton).onPressed,
          isNull,
          reason: 'Expected Apply disabled for batchCount="$invalid"',
        );

        await tester.enterText(batchInput, '2');
        await tester.enterText(portionsInput, invalid);
        await tester.pumpAndSettle();
        expect(
          tester.widget<FilledButton>(applyButton).onPressed,
          isNull,
          reason: 'Expected Apply disabled for portionsPerBatch="$invalid"',
        );
      }
    },
  );
}
