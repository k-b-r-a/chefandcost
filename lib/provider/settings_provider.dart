import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:drift/drift.dart' show Value;
import '../utils/recipe_utils.dart';
import '../theme/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../database/database.dart';
import 'database_provider.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError();
});

class SettingsState {
  final ThemeMode themeMode;
  final Color seedColor;
  final Locale locale;
  final int decimalDigits;
  final double fontSizeScale;
  final bool hapticFeedbackEnabled;
  final bool useMaterial3;
  final String iconStyle;
  final bool numberColorsEnabled;
  final bool animationsEnabled;
  final String scrollBehavior;
  final bool leftHandedMode;
  final bool highContrastText;
  final String fontFamily;
  final bool showNavBarLabels;
  final String navBarSize;
  final String defaultMassUnit;
  final String defaultVolumeUnit;
  final String currencySymbol;

  SettingsState({
    required this.themeMode,
    required this.seedColor,
    required this.locale,
    required this.decimalDigits,
    required this.fontSizeScale,
    required this.hapticFeedbackEnabled,
    required this.useMaterial3,
    required this.iconStyle,
    required this.numberColorsEnabled,
    required this.animationsEnabled,
    required this.scrollBehavior,
    required this.leftHandedMode,
    required this.highContrastText,
    required this.fontFamily,
    required this.showNavBarLabels,
    this.navBarSize = 'normal',
    required this.defaultMassUnit,
    required this.defaultVolumeUnit,
    required this.currencySymbol,
  });

  factory SettingsState.initial() {
    return SettingsState(
      themeMode: ThemeMode.system,
      seedColor: AppColors.primary,
      locale: const Locale('es'),
      decimalDigits: 2,
      fontSizeScale: 1.0,
      hapticFeedbackEnabled: true,
      useMaterial3: true,
      iconStyle: 'outlined',
      numberColorsEnabled: true,
      animationsEnabled: true,
      scrollBehavior: 'default',
      leftHandedMode: false,
      highContrastText: false,
      fontFamily: 'system',
      showNavBarLabels: true,
      navBarSize: 'normal',
      defaultMassUnit: 'g',
      defaultVolumeUnit: 'ml',
      currencySymbol: r'$',
    );
  }

  SettingsState copyWith({
    ThemeMode? themeMode,
    Color? seedColor,
    Locale? locale,
    int? decimalDigits,
    double? fontSizeScale,
    bool? hapticFeedbackEnabled,
    bool? useMaterial3,
    String? iconStyle,
    bool? numberColorsEnabled,
    bool? animationsEnabled,
    String? scrollBehavior,
    bool? leftHandedMode,
    bool? highContrastText,
    String? fontFamily,
    bool? showNavBarLabels,
    String? navBarSize,
    String? defaultMassUnit,
    String? defaultVolumeUnit,
    String? currencySymbol,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      seedColor: seedColor ?? this.seedColor,
      locale: locale ?? this.locale,
      decimalDigits: decimalDigits ?? this.decimalDigits,
      fontSizeScale: fontSizeScale ?? this.fontSizeScale,
      hapticFeedbackEnabled: hapticFeedbackEnabled ?? this.hapticFeedbackEnabled,
      useMaterial3: useMaterial3 ?? this.useMaterial3,
      iconStyle: iconStyle ?? this.iconStyle,
      numberColorsEnabled: numberColorsEnabled ?? this.numberColorsEnabled,
      animationsEnabled: animationsEnabled ?? this.animationsEnabled,
      scrollBehavior: scrollBehavior ?? this.scrollBehavior,
      leftHandedMode: leftHandedMode ?? this.leftHandedMode,
      highContrastText: highContrastText ?? this.highContrastText,
      fontFamily: fontFamily ?? this.fontFamily,
      showNavBarLabels: showNavBarLabels ?? this.showNavBarLabels,
      navBarSize: navBarSize ?? this.navBarSize,
      defaultMassUnit: defaultMassUnit ?? this.defaultMassUnit,
      defaultVolumeUnit: defaultVolumeUnit ?? this.defaultVolumeUnit,
      currencySymbol: currencySymbol ?? this.currencySymbol,
    );
  }
}

class SettingsNotifier extends Notifier<SettingsState> {
  late SharedPreferences _prefs;

  @override
  SettingsState build() {
    _prefs = ref.watch(sharedPreferencesProvider);

    final themeIndex = _prefs.getInt('themeMode') ?? 0;
    final themeMode = ThemeMode.values[themeIndex];

    final seedColorValue = _prefs.getInt('seedColor');
    final seedColor = seedColorValue != null ? Color(seedColorValue) : AppColors.primary;

    final savedLang = _prefs.getString('locale');
    final String lang;
    if (savedLang != null) {
      lang = savedLang;
    } else {
      String detected = 'es';
      try {
        final isTesting = !kIsWeb && Platform.environment['FLUTTER_TEST'] == 'true';
        if (!isTesting) {
          final deviceLocale = WidgetsBinding.instance.platformDispatcher.locale;
          final deviceLang = deviceLocale.languageCode.toLowerCase();
          final isSupported = AppLocalizations.supportedLocales.any(
            (l) => l.languageCode.toLowerCase() == deviceLang,
          );
          if (isSupported) {
            detected = deviceLang;
          }
        }
      } catch (_) {}
      lang = detected;
    }
    final locale = Locale(lang);

    final decimalDigits = _prefs.getInt('decimalDigits') ?? 2;
    RecipeUtils.defaultDecimalDigits = decimalDigits;

    final fontSizeScale = _prefs.getDouble('fontSizeScale') ?? 1.0;
    final hapticFeedbackEnabled = _prefs.getBool('hapticFeedbackEnabled') ?? true;
    final useMaterial3 = _prefs.getBool('useMaterial3') ?? true;
    final iconStyle = _prefs.getString('iconStyle') ?? 'outlined';
    final numberColorsEnabled = _prefs.getBool('numberColorsEnabled') ?? true;
    final animationsEnabled = _prefs.getBool('animationsEnabled') ?? true;
    final scrollBehavior = _prefs.getString('scrollBehavior') ?? 'default';
    final leftHandedMode = _prefs.getBool('leftHandedMode') ?? false;
    final highContrastText = _prefs.getBool('highContrastText') ?? false;
    final fontFamily = _prefs.getString('fontFamily') ?? 'system';
    final showNavBarLabels = _prefs.getBool('showNavBarLabels') ?? true;
    final navBarSize = _prefs.getString('navBarSize') ?? 'normal';
    const validMassUnits = {'g', 'kg', 'oz', 'lb'};
    const validVolumeUnits = {'ml', 'l', 'fl oz', 'cup', 'pt', 'qt', 'gal'};
    final rawMassUnit = _prefs.getString('defaultMassUnit') ?? 'g';
    final rawVolumeUnit = _prefs.getString('defaultVolumeUnit') ?? 'ml';
    final defaultMassUnit =
        validMassUnits.contains(rawMassUnit) ? rawMassUnit : 'g';
    final defaultVolumeUnit =
        validVolumeUnits.contains(rawVolumeUnit) ? rawVolumeUnit : 'ml';
    final currencySymbol = _prefs.getString('currencySymbol') ?? r'$';

    return SettingsState(
      themeMode: themeMode,
      seedColor: seedColor,
      locale: locale,
      decimalDigits: decimalDigits,
      fontSizeScale: fontSizeScale,
      hapticFeedbackEnabled: hapticFeedbackEnabled,
      useMaterial3: useMaterial3,
      iconStyle: iconStyle,
      numberColorsEnabled: numberColorsEnabled,
      animationsEnabled: animationsEnabled,
      scrollBehavior: scrollBehavior,
      leftHandedMode: leftHandedMode,
      highContrastText: highContrastText,
      fontFamily: fontFamily,
      showNavBarLabels: showNavBarLabels,
      navBarSize: navBarSize,
      defaultMassUnit: defaultMassUnit,
      defaultVolumeUnit: defaultVolumeUnit,
      currencySymbol: currencySymbol,
    );
  }

  void setThemeMode(ThemeMode mode) {
    _prefs.setInt('themeMode', mode.index);
    state = state.copyWith(themeMode: mode);
  }

  void setSeedColor(Color color) {
    _prefs.setInt('seedColor', color.toARGB32());
    state = state.copyWith(seedColor: color);
  }

  void setLocale(Locale newLocale) {
    _prefs.setString('locale', newLocale.languageCode);
    state = state.copyWith(locale: newLocale);
    _updateDefaultGroupName(newLocale);
  }

  Future<void> _updateDefaultGroupName(Locale locale) async {
    try {
      final db = ref.read(databaseProvider);
      final newName = lookupAppLocalizations(locale).group_default_name;
      final principal = await (db.select(db.groups)
            ..where((t) => t.id.equals('group_default_principal')))
          .getSingleOrNull();
      if (principal != null &&
          (principal.name == 'Principal' || principal.name == 'Main') &&
          principal.name != newName) {
        await (db.update(db.groups)
              ..where((t) => t.id.equals('group_default_principal')))
            .write(
          GroupsCompanion(
            name: Value(newName),
            updatedAt: Value(DateTime.now()),
          ),
        );
      }
    } catch (_) {}
  }

  void setDecimalDigits(int digits) {
    RecipeUtils.defaultDecimalDigits = digits;
    _prefs.setInt('decimalDigits', digits);
    state = state.copyWith(decimalDigits: digits);
  }

  void setFontSizeScale(double scale) {
    _prefs.setDouble('fontSizeScale', scale);
    state = state.copyWith(fontSizeScale: scale);
  }

  void setHapticFeedbackEnabled(bool enabled) {
    _prefs.setBool('hapticFeedbackEnabled', enabled);
    state = state.copyWith(hapticFeedbackEnabled: enabled);
  }

  void setUseMaterial3(bool enabled) {
    _prefs.setBool('useMaterial3', enabled);
    state = state.copyWith(useMaterial3: enabled);
  }

  void setIconStyle(String style) {
    _prefs.setString('iconStyle', style);
    state = state.copyWith(iconStyle: style);
  }

  void setNumberColorsEnabled(bool enabled) {
    _prefs.setBool('numberColorsEnabled', enabled);
    state = state.copyWith(numberColorsEnabled: enabled);
  }

  void setAnimationsEnabled(bool enabled) {
    _prefs.setBool('animationsEnabled', enabled);
    state = state.copyWith(animationsEnabled: enabled);
  }

  void setScrollBehavior(String behavior) {
    _prefs.setString('scrollBehavior', behavior);
    state = state.copyWith(scrollBehavior: behavior);
  }

  void setLeftHandedMode(bool enabled) {
    _prefs.setBool('leftHandedMode', enabled);
    state = state.copyWith(leftHandedMode: enabled);
  }

  void setHighContrastText(bool enabled) {
    _prefs.setBool('highContrastText', enabled);
    state = state.copyWith(highContrastText: enabled);
  }

  void setFontFamily(String family) {
    _prefs.setString('fontFamily', family);
    state = state.copyWith(fontFamily: family);
  }

  void setShowNavBarLabels(bool enabled) {
    _prefs.setBool('showNavBarLabels', enabled);
    state = state.copyWith(showNavBarLabels: enabled);
  }

  void setNavBarSize(String size) {
    _prefs.setString('navBarSize', size);
    state = state.copyWith(navBarSize: size);
  }

  void setDefaultMassUnit(String unit) {
    _prefs.setString('defaultMassUnit', unit);
    state = state.copyWith(defaultMassUnit: unit);
  }

  void setDefaultVolumeUnit(String unit) {
    _prefs.setString('defaultVolumeUnit', unit);
    state = state.copyWith(defaultVolumeUnit: unit);
  }

  void setCurrencySymbol(String symbol) {
    _prefs.setString('currencySymbol', symbol);
    state = state.copyWith(currencySymbol: symbol);
  }
}

final settingsProvider = NotifierProvider<SettingsNotifier, SettingsState>(SettingsNotifier.new);
