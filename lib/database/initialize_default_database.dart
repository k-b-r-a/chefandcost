import 'dart:ui' as ui;
import 'package:drift/drift.dart';
import 'package:flutter/widgets.dart';

import '../l10n/app_localizations.dart';
import 'database.dart';

/// Resolves the default group name according to the target [locale] or phone/device language.
String resolveDefaultGroupName([Locale? targetLocale]) {
  try {
    final locale = targetLocale ??
        WidgetsBinding.instance.platformDispatcher.locale;
    return lookupAppLocalizations(locale).group_default_name;
  } catch (_) {
    try {
      final lang = (targetLocale ?? ui.PlatformDispatcher.instance.locale)
          .languageCode
          .toLowerCase();
      if (lang == 'es') return 'Principal';
      return lookupAppLocalizations(Locale(lang)).group_default_name;
    } catch (_) {
      return 'Principal';
    }
  }
}

/// Initializes the database with default values and updates existing unit equivalences.
/// Called during the launch of the application.
Future<void> initializeDefaultDatabase(AppDatabase db, [Locale? locale]) async {
  // 1. Deduplicate any duplicate units currently in the database (e.g. from cloud sync)
  final rawUnits = await db.getAllUnits();
  final unitsByName = <String, List<Unit>>{};
  for (final u in rawUnits) {
    unitsByName.putIfAbsent(u.name, () => []).add(u);
  }

  for (final entry in unitsByName.entries) {
    final list = entry.value;
    if (list.length > 1) {
      // Pick canonical: prefer immutable unit
      final canonical = list.firstWhere(
        (u) => !u.isMutable,
        orElse: () => list.first,
      );
      for (final dup in list) {
        if (dup.unitPk == canonical.unitPk) continue;
        // Re-point any ingredients using duplicate unit to canonical unit
        await (db.update(db.ingredients)
              ..where((t) => t.unitFk.equals(dup.unitPk)))
            .write(IngredientsCompanion(unitFk: Value(canonical.unitPk)));
        // Delete the duplicate unit
        await (db.delete(
          db.units,
        )..where((t) => t.unitPk.equals(dup.unitPk))).go();
      }
    }
  }

  // 2. Merge legacy unit_spoonfuls (cuch, 15ml) into standard unit_tablespoons (tbsp, 15ml)
  final cleanUnits = await db.getAllUnits();
  final tbspUnit = cleanUnits
      .where((u) => u.name == 'unit_tablespoons')
      .firstOrNull;
  final spoonfulsUnit = cleanUnits
      .where((u) => u.name == 'unit_spoonfuls')
      .firstOrNull;
  if (tbspUnit != null && spoonfulsUnit != null) {
    await (db.update(db.ingredients)
          ..where((t) => t.unitFk.equals(spoonfulsUnit.unitPk)))
        .write(IngredientsCompanion(unitFk: Value(tbspUnit.unitPk)));
    await (db.delete(
      db.units,
    )..where((t) => t.unitPk.equals(spoonfulsUnit.unitPk))).go();
  }

  final existingUnits = await db.getAllUnits();
  final existingMap = {for (var u in existingUnits) u.name: u};

  // Categories: 'mass', 'volume', 'count'
  // Base Mass: Grams (g) -> 1.0
  // Base Volume: Milliliters (ml) -> 1.0
  // Base Count: Pieces (pcs) -> 1.0
  //
  // Real Culinary Equivalences:
  // 1 Tablespoon (tbsp / cucharada) = 15.0 ml = 15.0 g (water)
  // 1 Teaspoon (tsp / cucharadita) = 5.0 ml = 5.0 g (water)
  // 1 Cup (cup / taza) = 236.58824 ml
  // 1 Ounce (oz weight) = 28.349523125 g
  // 1 Pound (lb) = 453.59237 g
  // 1 Kilogram (kg) = 1000.0 g
  // 1 Liter (l) = 1000.0 ml
  // 1 Fluid Ounce (fl oz) = 29.57353 ml
  // 1 Pint (pt) = 473.17647 ml
  // 1 Quart (qt) = 946.35295 ml
  // 1 Gallon (gal) = 3785.41178 ml

  final defaultUnits = [
    // --- MASS ---
    UnitsCompanion(
      unitPk: const Value('unit_def_grams'),
      name: const Value('unit_grams'),
      symbol: const Value('g'),
      category: const Value('mass'),
      factorToBase: const Value(1.0),
      isMutable: const Value(false),
    ),
    UnitsCompanion(
      unitPk: const Value('unit_def_kilograms'),
      name: const Value('unit_kilograms'),
      symbol: const Value('kg'),
      category: const Value('mass'),
      factorToBase: const Value(1000.0),
      isMutable: const Value(false),
    ),
    UnitsCompanion(
      unitPk: const Value('unit_def_ounces'),
      name: const Value('unit_ounces'),
      symbol: const Value('oz'),
      category: const Value('mass'),
      factorToBase: const Value(28.349523125),
      isMutable: const Value(false),
    ),
    UnitsCompanion(
      unitPk: const Value('unit_def_pounds'),
      name: const Value('unit_pounds'),
      symbol: const Value('lb'),
      category: const Value('mass'),
      factorToBase: const Value(453.59237),
      isMutable: const Value(false),
    ),

    // --- VOLUME ---
    UnitsCompanion(
      unitPk: const Value('unit_def_fluid_ounces'),
      name: const Value('unit_fluid_ounces'),
      symbol: const Value('fl oz'),
      category: const Value('volume'),
      factorToBase: const Value(29.5735295625),
      isMutable: const Value(false),
    ),
    UnitsCompanion(
      unitPk: const Value('unit_def_milliliters'),
      name: const Value('unit_milliliters'),
      symbol: const Value('ml'),
      category: const Value('volume'),
      factorToBase: const Value(1.0),
      isMutable: const Value(false),
    ),
    UnitsCompanion(
      unitPk: const Value('unit_def_liters'),
      name: const Value('unit_liters'),
      symbol: const Value('l'),
      category: const Value('volume'),
      factorToBase: const Value(1000.0),
      isMutable: const Value(false),
    ),
    UnitsCompanion(
      unitPk: const Value('unit_def_cups'),
      name: const Value('unit_cups'),
      symbol: const Value('cup'),
      category: const Value('volume'),
      factorToBase: const Value(236.58824), // Standard US Cup
      isMutable: const Value(false),
    ),
    UnitsCompanion(
      unitPk: const Value('unit_def_pints'),
      name: const Value('unit_pints'),
      symbol: const Value('pt'),
      category: const Value('volume'),
      factorToBase: const Value(473.17647),
      isMutable: const Value(false),
    ),
    UnitsCompanion(
      unitPk: const Value('unit_def_quarts'),
      name: const Value('unit_quarts'),
      symbol: const Value('qt'),
      category: const Value('volume'),
      factorToBase: const Value(946.35295),
      isMutable: const Value(false),
    ),
    UnitsCompanion(
      unitPk: const Value('unit_def_gallons'),
      name: const Value('unit_gallons'),
      symbol: const Value('gal'),
      category: const Value('volume'),
      factorToBase: const Value(3785.41178),
      isMutable: const Value(false),
    ),
    UnitsCompanion(
      unitPk: const Value('unit_def_tablespoons'),
      name: const Value('unit_tablespoons'),
      symbol: const Value('tbsp'),
      category: const Value('volume'),
      factorToBase: const Value(15.0), // 1 tbsp = 15 ml = 15 g
      isMutable: const Value(false),
    ),
    UnitsCompanion(
      unitPk: const Value('unit_def_teaspoons'),
      name: const Value('unit_teaspoons'),
      symbol: const Value('tsp'),
      category: const Value('volume'),
      factorToBase: const Value(5.0), // 1 tsp = 5 ml = 5 g
      isMutable: const Value(false),
    ),

    // --- COUNT ---
    UnitsCompanion(
      unitPk: const Value('unit_def_pieces'),
      name: const Value('unit_pieces'),
      symbol: const Value('pcs'),
      category: const Value('count'),
      factorToBase: const Value(1.0),
      isMutable: const Value(false),
    ),
  ];

  for (final unit in defaultUnits) {
    final existing = existingMap[unit.name.value];
    if (existing == null) {
      await db.insertUnit(unit);
    } else if (existing.category != unit.category.value ||
        existing.factorToBase != unit.factorToBase.value ||
        existing.symbol != unit.symbol.value) {
      await db.updateUnit(
        existing.copyWith(
          category: Value(unit.category.value),
          factorToBase: unit.factorToBase.value,
          symbol: unit.symbol.value,
        ),
      );
    }
  }

  // 3. Seed Preset Categories if not present ('cocina', 'pasteleria', 'cocteleria')
  final existingCats = await db.getAllCategories();
  final catIds = existingCats.map((c) => c.id).toSet();
  if (!catIds.contains('cocina')) {
    await db.insertCategory(
      const CategoriesCompanion(
        id: Value('cocina'),
        name: Value('Cocina'),
        iconName: Value('restaurant'),
      ),
    );
  }
  if (!catIds.contains('pasteleria')) {
    await db.insertCategory(
      const CategoriesCompanion(
        id: Value('pasteleria'),
        name: Value('Pastelería'),
        iconName: Value('cake'),
      ),
    );
  }
  if (!catIds.contains('cocteleria')) {
    await db.insertCategory(
      const CategoriesCompanion(
        id: Value('cocteleria'),
        name: Value('Coctelería'),
        iconName: Value('local_bar'),
      ),
    );
  }

  // 4. Ensure default fallback group ("Principal" / "Main") exists
  final existingGroups = await db.getAllGroups(includeDeleted: true);
  String defaultGroupId;
  final defaultName = resolveDefaultGroupName(locale);

  if (existingGroups.isEmpty) {
    defaultGroupId = 'group_default_principal';
    await db.insertGroup(
      GroupsCompanion(
        id: Value(defaultGroupId),
        name: Value(defaultName),
        iconName: const Value('storefront'),
        colorHex: const Value('FF4CAF50'),
        isActive: const Value(true),
        createdAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
        isDeleted: const Value(false),
      ),
    );
  } else {
    // If the default group exists and still has a default name ('Principal' or 'Main'),
    // synchronize its name with the current language.
    final principalGroup = existingGroups
        .where((g) => g.id == 'group_default_principal' && !g.isDeleted)
        .firstOrNull;
    if (principalGroup != null &&
        (principalGroup.name == 'Principal' || principalGroup.name == 'Main') &&
        principalGroup.name != defaultName) {
      await (db.update(db.groups)
            ..where((t) => t.id.equals('group_default_principal')))
          .write(
        GroupsCompanion(
          name: Value(defaultName),
          updatedAt: Value(DateTime.now()),
        ),
      );
    }

    final activeGroup = existingGroups.firstWhere(
      (g) => !g.isDeleted,
      orElse: () => existingGroups.first,
    );
    defaultGroupId = activeGroup.id;
  }

  // 5. Populate defaults for existing recipe & ingredient records
  await (db.update(db.ingredients)..where((t) => t.groupId.isNull())).write(
    IngredientsCompanion(groupId: Value(defaultGroupId)),
  );

  await (db.update(db.recipes)..where((t) => t.category.isNull())).write(
    const RecipesCompanion(category: Value('cocina')),
  );

  await (db.update(db.ingredients)..where((t) => t.currentStock.isNull()))
      .write(const IngredientsCompanion(currentStock: Value(0.0)));
}
