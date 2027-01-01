import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_af.dart';
import 'app_localizations_am.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_az.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_eo.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_ht.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_km.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_kxd.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_mk.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_si.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_sw.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tl.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_uz.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('af'),
    Locale('am'),
    Locale('ar'),
    Locale('az'),
    Locale('bg'),
    Locale('bn'),
    Locale('ca'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('eo'),
    Locale('es'),
    Locale('fa'),
    Locale('fi'),
    Locale('fr'),
    Locale('gu'),
    Locale('he'),
    Locale('hi'),
    Locale('hr'),
    Locale('ht'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('km'),
    Locale('ko'),
    Locale('kxd'),
    Locale('lt'),
    Locale('mk'),
    Locale('ml'),
    Locale('mr'),
    Locale('ms'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'PT'),
    Locale('ro'),
    Locale('ru'),
    Locale('si'),
    Locale('sk'),
    Locale('sr'),
    Locale('sv'),
    Locale('sw'),
    Locale('ta'),
    Locale('te'),
    Locale('th'),
    Locale('tl'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('uz'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// No description provided for @unit_fluid_ounces.
  ///
  /// In en, this message translates to:
  /// **'Fluid ounces (US)'**
  String get unit_fluid_ounces;

  /// No description provided for @ingredient_deleted_label.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get ingredient_deleted_label;

  /// No description provided for @home_title.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home_title;

  /// No description provided for @home_greeting_morning.
  ///
  /// In en, this message translates to:
  /// **'Good morning, Chef'**
  String get home_greeting_morning;

  /// No description provided for @home_greeting_afternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon, Chef'**
  String get home_greeting_afternoon;

  /// No description provided for @home_greeting_evening.
  ///
  /// In en, this message translates to:
  /// **'Good evening, Chef'**
  String get home_greeting_evening;

  /// No description provided for @home_quick_actions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get home_quick_actions;

  /// No description provided for @home_recent_recipes.
  ///
  /// In en, this message translates to:
  /// **'Recent Recipes'**
  String get home_recent_recipes;

  /// No description provided for @home_view_all.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get home_view_all;

  /// No description provided for @home_active_timers.
  ///
  /// In en, this message translates to:
  /// **'Active Timers'**
  String get home_active_timers;

  /// No description provided for @home_kitchen_tools.
  ///
  /// In en, this message translates to:
  /// **'Kitchen Tools'**
  String get home_kitchen_tools;

  /// No description provided for @home_stats_recipes.
  ///
  /// In en, this message translates to:
  /// **'Recipes'**
  String get home_stats_recipes;

  /// No description provided for @home_stats_ingredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get home_stats_ingredients;

  /// No description provided for @home_stats_avg_margin.
  ///
  /// In en, this message translates to:
  /// **'Avg. Margin'**
  String get home_stats_avg_margin;

  /// No description provided for @recipes_title.
  ///
  /// In en, this message translates to:
  /// **'Recipes'**
  String get recipes_title;

  /// No description provided for @new_recipe_title.
  ///
  /// In en, this message translates to:
  /// **'New Recipe'**
  String get new_recipe_title;

  /// No description provided for @recipe_title.
  ///
  /// In en, this message translates to:
  /// **'Recipe'**
  String get recipe_title;

  /// No description provided for @ingredients_title.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get ingredients_title;

  /// No description provided for @units_title.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get units_title;

  /// No description provided for @recipe_name.
  ///
  /// In en, this message translates to:
  /// **'Recipe Name'**
  String get recipe_name;

  /// No description provided for @recipe_description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get recipe_description;

  /// No description provided for @recipe_description_hint.
  ///
  /// In en, this message translates to:
  /// **'Short description of the recipe...'**
  String get recipe_description_hint;

  /// No description provided for @recipe_yield.
  ///
  /// In en, this message translates to:
  /// **'Default Yield'**
  String get recipe_yield;

  /// No description provided for @recipe_yield_name.
  ///
  /// In en, this message translates to:
  /// **'Yield Unit (e.g. cookies)'**
  String get recipe_yield_name;

  /// No description provided for @target_profit_margin.
  ///
  /// In en, this message translates to:
  /// **'Target Profit Margin'**
  String get target_profit_margin;

  /// No description provided for @target_price_portion.
  ///
  /// In en, this message translates to:
  /// **'Target Price per Portion'**
  String get target_price_portion;

  /// No description provided for @fixed_overhead.
  ///
  /// In en, this message translates to:
  /// **'Fixed Overhead Cost'**
  String get fixed_overhead;

  /// No description provided for @total_cost.
  ///
  /// In en, this message translates to:
  /// **'Total Cost'**
  String get total_cost;

  /// No description provided for @profit_per_recipe.
  ///
  /// In en, this message translates to:
  /// **'Profit per Recipe'**
  String get profit_per_recipe;

  /// No description provided for @ingredient_name.
  ///
  /// In en, this message translates to:
  /// **'Ingredient Name'**
  String get ingredient_name;

  /// No description provided for @ingredient_cost.
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get ingredient_cost;

  /// No description provided for @ingredient_quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get ingredient_quantity;

  /// No description provided for @unit_grams.
  ///
  /// In en, this message translates to:
  /// **'Grams'**
  String get unit_grams;

  /// No description provided for @unit_kilograms.
  ///
  /// In en, this message translates to:
  /// **'Kilograms'**
  String get unit_kilograms;

  /// No description provided for @unit_milliliters.
  ///
  /// In en, this message translates to:
  /// **'Milliliters'**
  String get unit_milliliters;

  /// No description provided for @unit_liters.
  ///
  /// In en, this message translates to:
  /// **'Liters'**
  String get unit_liters;

  /// No description provided for @unit_pieces.
  ///
  /// In en, this message translates to:
  /// **'Pieces'**
  String get unit_pieces;

  /// No description provided for @unit_spoonfuls.
  ///
  /// In en, this message translates to:
  /// **'Spoonfuls'**
  String get unit_spoonfuls;

  /// No description provided for @unit_tablespoons.
  ///
  /// In en, this message translates to:
  /// **'Tablespoons'**
  String get unit_tablespoons;

  /// No description provided for @unit_teaspoons.
  ///
  /// In en, this message translates to:
  /// **'Teaspoons'**
  String get unit_teaspoons;

  /// No description provided for @unit_cups.
  ///
  /// In en, this message translates to:
  /// **'Cups'**
  String get unit_cups;

  /// No description provided for @unit_ounces.
  ///
  /// In en, this message translates to:
  /// **'Ounces'**
  String get unit_ounces;

  /// No description provided for @unit_pounds.
  ///
  /// In en, this message translates to:
  /// **'Pounds'**
  String get unit_pounds;

  /// No description provided for @unit_pints.
  ///
  /// In en, this message translates to:
  /// **'Pints'**
  String get unit_pints;

  /// No description provided for @unit_quarts.
  ///
  /// In en, this message translates to:
  /// **'Quarts'**
  String get unit_quarts;

  /// No description provided for @unit_gallons.
  ///
  /// In en, this message translates to:
  /// **'Gallons'**
  String get unit_gallons;

  /// No description provided for @step_instruction.
  ///
  /// In en, this message translates to:
  /// **'Instruction'**
  String get step_instruction;

  /// No description provided for @step_instruction_hint.
  ///
  /// In en, this message translates to:
  /// **'Describe the step...'**
  String get step_instruction_hint;

  /// No description provided for @save_button.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save_button;

  /// No description provided for @add_button.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add_button;

  /// No description provided for @edit_button.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit_button;

  /// No description provided for @delete_button.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete_button;

  /// No description provided for @duplicate_button.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get duplicate_button;

  /// No description provided for @delete_recipe_title.
  ///
  /// In en, this message translates to:
  /// **'Delete Recipe'**
  String get delete_recipe_title;

  /// No description provided for @delete_recipe_message.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this recipe? This cannot be undone.'**
  String get delete_recipe_message;

  /// No description provided for @discard_button.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard_button;

  /// No description provided for @cancel_button.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel_button;

  /// No description provided for @unsaved_changes_title.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get unsaved_changes_title;

  /// No description provided for @unsaved_changes_body.
  ///
  /// In en, this message translates to:
  /// **'Do you want to save or discard this recipe?'**
  String get unsaved_changes_body;

  /// No description provided for @new_ingredient_button.
  ///
  /// In en, this message translates to:
  /// **'New Ingredient'**
  String get new_ingredient_button;

  /// No description provided for @config_button.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get config_button;

  /// No description provided for @recipe_steps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get recipe_steps;

  /// No description provided for @tools_title.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get tools_title;

  /// No description provided for @no_steps.
  ///
  /// In en, this message translates to:
  /// **'No steps added yet.'**
  String get no_steps;

  /// No description provided for @est_revenue.
  ///
  /// In en, this message translates to:
  /// **'Est. Revenue'**
  String get est_revenue;

  /// No description provided for @financial_targets.
  ///
  /// In en, this message translates to:
  /// **'Financial Targets'**
  String get financial_targets;

  /// No description provided for @financial_margin.
  ///
  /// In en, this message translates to:
  /// **'Total Margin'**
  String get financial_margin;

  /// No description provided for @financial_price.
  ///
  /// In en, this message translates to:
  /// **'Price per Portion'**
  String get financial_price;

  /// No description provided for @no_ingredients.
  ///
  /// In en, this message translates to:
  /// **'No ingredients added yet.'**
  String get no_ingredients;

  /// No description provided for @unit_portions.
  ///
  /// In en, this message translates to:
  /// **'Portions'**
  String get unit_portions;

  /// No description provided for @cost_per_portion.
  ///
  /// In en, this message translates to:
  /// **'Cost per Portion'**
  String get cost_per_portion;

  /// No description provided for @profit_per_portion.
  ///
  /// In en, this message translates to:
  /// **'Profit per Portion'**
  String get profit_per_portion;

  /// No description provided for @total_profit.
  ///
  /// In en, this message translates to:
  /// **'Total Profit'**
  String get total_profit;

  /// No description provided for @total_sale.
  ///
  /// In en, this message translates to:
  /// **'Total Sale'**
  String get total_sale;

  /// No description provided for @sale_per_portion.
  ///
  /// In en, this message translates to:
  /// **'Sale per Portion'**
  String get sale_per_portion;

  /// No description provided for @validation_required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get validation_required;

  /// No description provided for @profit_margin_helper.
  ///
  /// In en, this message translates to:
  /// **'Enter whole numbers (e.g., 35 for 35%)'**
  String get profit_margin_helper;

  /// No description provided for @assign_ingredients_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Assign ingredients to this step'**
  String get assign_ingredients_tooltip;

  /// No description provided for @select_ingredient_recipe_title.
  ///
  /// In en, this message translates to:
  /// **'Select Ingredient'**
  String get select_ingredient_recipe_title;

  /// No description provided for @assign_to_step_title.
  ///
  /// In en, this message translates to:
  /// **'Assign to Step {number}'**
  String assign_to_step_title(int number);

  /// No description provided for @mention_ingredient_title.
  ///
  /// In en, this message translates to:
  /// **'Mention Ingredient'**
  String get mention_ingredient_title;

  /// No description provided for @add_ingredients_first_error.
  ///
  /// In en, this message translates to:
  /// **'Add ingredients to the recipe first'**
  String get add_ingredients_first_error;

  /// No description provided for @assign_step_ingredients_first_error.
  ///
  /// In en, this message translates to:
  /// **'Assign ingredients to the step header (+)'**
  String get assign_step_ingredients_first_error;

  /// No description provided for @done_button.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done_button;

  /// No description provided for @add_ingredient_title.
  ///
  /// In en, this message translates to:
  /// **'Add Ingredient'**
  String get add_ingredient_title;

  /// No description provided for @edit_ingredient_title.
  ///
  /// In en, this message translates to:
  /// **'Edit Ingredient'**
  String get edit_ingredient_title;

  /// No description provided for @select_unit.
  ///
  /// In en, this message translates to:
  /// **'Select Unit'**
  String get select_unit;

  /// No description provided for @ingredient_price_per_quantity.
  ///
  /// In en, this message translates to:
  /// **'{price} per {quantity} {unit}'**
  String ingredient_price_per_quantity(
    String price,
    String quantity,
    String unit,
  );

  /// No description provided for @search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get search_hint;

  /// No description provided for @search_ingredients_hint.
  ///
  /// In en, this message translates to:
  /// **'Search ingredients...'**
  String get search_ingredients_hint;

  /// No description provided for @no_ingredients_found.
  ///
  /// In en, this message translates to:
  /// **'No ingredients found.'**
  String get no_ingredients_found;

  /// No description provided for @no_recipes_found.
  ///
  /// In en, this message translates to:
  /// **'No recipes found.'**
  String get no_recipes_found;

  /// No description provided for @no_recipes_in_space.
  ///
  /// In en, this message translates to:
  /// **'No recipes assigned to this space yet. Tap + to create one, or edit an existing recipe to add it here.'**
  String get no_recipes_in_space;

  /// No description provided for @related_ingredients.
  ///
  /// In en, this message translates to:
  /// **'Related'**
  String get related_ingredients;

  /// No description provided for @no_similar_ingredients.
  ///
  /// In en, this message translates to:
  /// **'No similar ingredients'**
  String get no_similar_ingredients;

  /// No description provided for @merge_button.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get merge_button;

  /// No description provided for @compare_button.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get compare_button;

  /// No description provided for @merge_confirm_title.
  ///
  /// In en, this message translates to:
  /// **'Merge Ingredients?'**
  String get merge_confirm_title;

  /// No description provided for @merge_confirm_message.
  ///
  /// In en, this message translates to:
  /// **'This will replace all references to {oldName} with {newName} in your recipes. This action cannot be undone.'**
  String merge_confirm_message(String oldName, String newName);

  /// No description provided for @price_comparison.
  ///
  /// In en, this message translates to:
  /// **'Price Comparison'**
  String get price_comparison;

  /// No description provided for @error_select_unit.
  ///
  /// In en, this message translates to:
  /// **'Please select a unit'**
  String get error_select_unit;

  /// No description provided for @error_prefix.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String error_prefix(String error);

  /// No description provided for @short_cost.
  ///
  /// In en, this message translates to:
  /// **'COST'**
  String get short_cost;

  /// No description provided for @short_profit.
  ///
  /// In en, this message translates to:
  /// **'PROFIT'**
  String get short_profit;

  /// No description provided for @short_price_portion.
  ///
  /// In en, this message translates to:
  /// **'P/PORTION'**
  String get short_price_portion;

  /// No description provided for @per_unit.
  ///
  /// In en, this message translates to:
  /// **'per'**
  String get per_unit;

  /// No description provided for @error_text.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error_text;

  /// No description provided for @scale_recipe_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Scale recipe (temporary view)'**
  String get scale_recipe_tooltip;

  /// No description provided for @temporary_view_title.
  ///
  /// In en, this message translates to:
  /// **'Temporary View'**
  String get temporary_view_title;

  /// No description provided for @temporary_view_banner.
  ///
  /// In en, this message translates to:
  /// **'This is a temporary view scaled by {multiplier}x. Changes will not be saved.'**
  String temporary_view_banner(String multiplier);

  /// No description provided for @scale_button.
  ///
  /// In en, this message translates to:
  /// **'Scale'**
  String get scale_button;

  /// No description provided for @rule_of_three_title.
  ///
  /// In en, this message translates to:
  /// **'Rule of Three'**
  String get rule_of_three_title;

  /// No description provided for @rule_of_three_desc.
  ///
  /// In en, this message translates to:
  /// **'Calculate proportions easily for ingredient quantities and recipe yields.'**
  String get rule_of_three_desc;

  /// No description provided for @rule_of_three_if.
  ///
  /// In en, this message translates to:
  /// **'If'**
  String get rule_of_three_if;

  /// No description provided for @rule_of_three_corresponds.
  ///
  /// In en, this message translates to:
  /// **'corresponds to'**
  String get rule_of_three_corresponds;

  /// No description provided for @rule_of_three_then.
  ///
  /// In en, this message translates to:
  /// **'Then'**
  String get rule_of_three_then;

  /// No description provided for @rule_of_three_will_be.
  ///
  /// In en, this message translates to:
  /// **'will be'**
  String get rule_of_three_will_be;

  /// No description provided for @rule_of_three_result.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get rule_of_three_result;

  /// No description provided for @rule_of_three_clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get rule_of_three_clear;

  /// No description provided for @rule_of_three_example.
  ///
  /// In en, this message translates to:
  /// **'Example: If 100g of flour makes 10 portions, then to make 25 portions you need 250g of flour.'**
  String get rule_of_three_example;

  /// No description provided for @unit_converter_title.
  ///
  /// In en, this message translates to:
  /// **'Unit Converter'**
  String get unit_converter_title;

  /// No description provided for @unit_converter_desc.
  ///
  /// In en, this message translates to:
  /// **'Convert cooking units for mass, volume, and quantities easily.'**
  String get unit_converter_desc;

  /// No description provided for @unit_converter_category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get unit_converter_category;

  /// No description provided for @unit_converter_from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get unit_converter_from;

  /// No description provided for @unit_converter_to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get unit_converter_to;

  /// No description provided for @unit_converter_value.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get unit_converter_value;

  /// No description provided for @unit_converter_result.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get unit_converter_result;

  /// No description provided for @unit_category_mass.
  ///
  /// In en, this message translates to:
  /// **'Weight / Mass'**
  String get unit_category_mass;

  /// No description provided for @unit_category_volume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get unit_category_volume;

  /// No description provided for @unit_category_count.
  ///
  /// In en, this message translates to:
  /// **'Count / Quantity'**
  String get unit_category_count;

  /// No description provided for @settings_general.
  ///
  /// In en, this message translates to:
  /// **'General Settings'**
  String get settings_general;

  /// No description provided for @settings_reset_db.
  ///
  /// In en, this message translates to:
  /// **'Reset Database'**
  String get settings_reset_db;

  /// No description provided for @settings_reset_db_desc.
  ///
  /// In en, this message translates to:
  /// **'Delete all recipes and ingredients. This cannot be undone.'**
  String get settings_reset_db_desc;

  /// No description provided for @settings_reset_db_confirm.
  ///
  /// In en, this message translates to:
  /// **'Reset Database?'**
  String get settings_reset_db_confirm;

  /// No description provided for @settings_reset_db_warning.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete all recipes, ingredients, and steps? This action is permanent.'**
  String get settings_reset_db_warning;

  /// No description provided for @settings_reset_db_success.
  ///
  /// In en, this message translates to:
  /// **'Database reset successfully.'**
  String get settings_reset_db_success;

  /// No description provided for @settings_theme_title.
  ///
  /// In en, this message translates to:
  /// **'Theme & Style'**
  String get settings_theme_title;

  /// No description provided for @settings_theme_mode.
  ///
  /// In en, this message translates to:
  /// **'Theme Mode'**
  String get settings_theme_mode;

  /// No description provided for @settings_theme_color.
  ///
  /// In en, this message translates to:
  /// **'Accent Color'**
  String get settings_theme_color;

  /// No description provided for @settings_theme_system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settings_theme_system;

  /// No description provided for @settings_theme_light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settings_theme_light;

  /// No description provided for @settings_theme_dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settings_theme_dark;

  /// No description provided for @settings_locale_title.
  ///
  /// In en, this message translates to:
  /// **'Localization & Formatting'**
  String get settings_locale_title;

  /// No description provided for @settings_locale_lang.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settings_locale_lang;

  /// No description provided for @settings_locale_es.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get settings_locale_es;

  /// No description provided for @settings_locale_en.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settings_locale_en;

  /// No description provided for @settings_format_decimals.
  ///
  /// In en, this message translates to:
  /// **'Decimal Places'**
  String get settings_format_decimals;

  /// No description provided for @settings_about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settings_about;

  /// No description provided for @settings_version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get settings_version;

  /// No description provided for @settings_font_size.
  ///
  /// In en, this message translates to:
  /// **'Font Size'**
  String get settings_font_size;

  /// No description provided for @settings_font_size_small.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get settings_font_size_small;

  /// No description provided for @settings_font_size_medium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get settings_font_size_medium;

  /// No description provided for @settings_font_size_large.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get settings_font_size_large;

  /// No description provided for @settings_font_size_xlarge.
  ///
  /// In en, this message translates to:
  /// **'X-Large'**
  String get settings_font_size_xlarge;

  /// No description provided for @settings_styles_title.
  ///
  /// In en, this message translates to:
  /// **'Styles'**
  String get settings_styles_title;

  /// No description provided for @settings_about_app_title.
  ///
  /// In en, this message translates to:
  /// **'About App'**
  String get settings_about_app_title;

  /// No description provided for @settings_haptic_feedback.
  ///
  /// In en, this message translates to:
  /// **'Haptic Feedback'**
  String get settings_haptic_feedback;

  /// No description provided for @settings_haptic_feedback_desc.
  ///
  /// In en, this message translates to:
  /// **'Enable system vibrations on buttons and interactions'**
  String get settings_haptic_feedback_desc;

  /// No description provided for @settings_styles_m3.
  ///
  /// In en, this message translates to:
  /// **'Use Material 3'**
  String get settings_styles_m3;

  /// No description provided for @settings_styles_m3_desc.
  ///
  /// In en, this message translates to:
  /// **'Enable modern Material 3 styling and components'**
  String get settings_styles_m3_desc;

  /// No description provided for @settings_styles_icon_style.
  ///
  /// In en, this message translates to:
  /// **'Icon Style'**
  String get settings_styles_icon_style;

  /// No description provided for @settings_styles_icon_style_outlined.
  ///
  /// In en, this message translates to:
  /// **'Outlined'**
  String get settings_styles_icon_style_outlined;

  /// No description provided for @settings_styles_icon_style_rounded.
  ///
  /// In en, this message translates to:
  /// **'Rounded'**
  String get settings_styles_icon_style_rounded;

  /// No description provided for @settings_styles_icon_style_sharp.
  ///
  /// In en, this message translates to:
  /// **'Sharp'**
  String get settings_styles_icon_style_sharp;

  /// No description provided for @settings_styles_number_colors.
  ///
  /// In en, this message translates to:
  /// **'Colorize Numbers'**
  String get settings_styles_number_colors;

  /// No description provided for @settings_styles_number_colors_desc.
  ///
  /// In en, this message translates to:
  /// **'Use semantic colors for financial metrics'**
  String get settings_styles_number_colors_desc;

  /// No description provided for @settings_styles_animations.
  ///
  /// In en, this message translates to:
  /// **'Animations'**
  String get settings_styles_animations;

  /// No description provided for @settings_styles_animations_desc.
  ///
  /// In en, this message translates to:
  /// **'Enable screen transitions and micro-animations'**
  String get settings_styles_animations_desc;

  /// No description provided for @settings_styles_scroll.
  ///
  /// In en, this message translates to:
  /// **'Scroll Behavior'**
  String get settings_styles_scroll;

  /// No description provided for @settings_styles_scroll_default.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get settings_styles_scroll_default;

  /// No description provided for @settings_styles_scroll_simple.
  ///
  /// In en, this message translates to:
  /// **'Simple (Clamp)'**
  String get settings_styles_scroll_simple;

  /// No description provided for @settings_styles_scroll_stretch.
  ///
  /// In en, this message translates to:
  /// **'Stretch'**
  String get settings_styles_scroll_stretch;

  /// No description provided for @settings_styles_scroll_bounce.
  ///
  /// In en, this message translates to:
  /// **'Bounce'**
  String get settings_styles_scroll_bounce;

  /// No description provided for @settings_styles_left_hand.
  ///
  /// In en, this message translates to:
  /// **'Left-Handed Mode'**
  String get settings_styles_left_hand;

  /// No description provided for @settings_styles_left_hand_desc.
  ///
  /// In en, this message translates to:
  /// **'Mirror controls for easier left-hand use'**
  String get settings_styles_left_hand_desc;

  /// No description provided for @settings_styles_high_contrast.
  ///
  /// In en, this message translates to:
  /// **'High Contrast Text'**
  String get settings_styles_high_contrast;

  /// No description provided for @settings_styles_high_contrast_desc.
  ///
  /// In en, this message translates to:
  /// **'Force pure black/white text for readability'**
  String get settings_styles_high_contrast_desc;

  /// No description provided for @settings_styles_font.
  ///
  /// In en, this message translates to:
  /// **'Font Family'**
  String get settings_styles_font;

  /// No description provided for @settings_styles_font_system.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get settings_styles_font_system;

  /// No description provided for @settings_styles_font_sans.
  ///
  /// In en, this message translates to:
  /// **'Metropolis'**
  String get settings_styles_font_sans;

  /// No description provided for @settings_styles_font_serif.
  ///
  /// In en, this message translates to:
  /// **'Nunito'**
  String get settings_styles_font_serif;

  /// No description provided for @settings_styles_font_mono.
  ///
  /// In en, this message translates to:
  /// **'Inconsolata Monospace'**
  String get settings_styles_font_mono;

  /// No description provided for @settings_styles_font_amatic.
  ///
  /// In en, this message translates to:
  /// **'Amatic SC'**
  String get settings_styles_font_amatic;

  /// No description provided for @settings_styles_font_butler.
  ///
  /// In en, this message translates to:
  /// **'Butler'**
  String get settings_styles_font_butler;

  /// No description provided for @settings_styles_font_caveat.
  ///
  /// In en, this message translates to:
  /// **'Caveat'**
  String get settings_styles_font_caveat;

  /// No description provided for @settings_styles_show_nav_labels.
  ///
  /// In en, this message translates to:
  /// **'Show Navigation Labels'**
  String get settings_styles_show_nav_labels;

  /// No description provided for @settings_styles_show_nav_labels_desc.
  ///
  /// In en, this message translates to:
  /// **'Display text labels below the navigation bar icons'**
  String get settings_styles_show_nav_labels_desc;

  /// No description provided for @settings_styles_navbar_size.
  ///
  /// In en, this message translates to:
  /// **'Navigation Bar Size'**
  String get settings_styles_navbar_size;

  /// No description provided for @settings_styles_navbar_size_desc.
  ///
  /// In en, this message translates to:
  /// **'Adjust the height and icon scale of the navigation bar'**
  String get settings_styles_navbar_size_desc;

  /// No description provided for @settings_styles_navbar_size_compact.
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get settings_styles_navbar_size_compact;

  /// No description provided for @settings_styles_navbar_size_normal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get settings_styles_navbar_size_normal;

  /// No description provided for @settings_styles_navbar_size_large.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get settings_styles_navbar_size_large;

  /// No description provided for @settings_format_mass_unit.
  ///
  /// In en, this message translates to:
  /// **'Default Mass Unit'**
  String get settings_format_mass_unit;

  /// No description provided for @settings_format_volume_unit.
  ///
  /// In en, this message translates to:
  /// **'Default Volume Unit'**
  String get settings_format_volume_unit;

  /// No description provided for @settings_format_decimals_1.
  ///
  /// In en, this message translates to:
  /// **'1 Place'**
  String get settings_format_decimals_1;

  /// No description provided for @settings_format_decimals_2.
  ///
  /// In en, this message translates to:
  /// **'2 Places'**
  String get settings_format_decimals_2;

  /// No description provided for @settings_format_decimals_3.
  ///
  /// In en, this message translates to:
  /// **'3 Places'**
  String get settings_format_decimals_3;

  /// No description provided for @settings_format_decimals_4.
  ///
  /// In en, this message translates to:
  /// **'4 Places'**
  String get settings_format_decimals_4;

  /// No description provided for @settings_format_mass_g.
  ///
  /// In en, this message translates to:
  /// **'Grams (g)'**
  String get settings_format_mass_g;

  /// No description provided for @settings_format_mass_kg.
  ///
  /// In en, this message translates to:
  /// **'Kilograms (kg)'**
  String get settings_format_mass_kg;

  /// No description provided for @settings_format_mass_oz.
  ///
  /// In en, this message translates to:
  /// **'Ounces (oz)'**
  String get settings_format_mass_oz;

  /// No description provided for @settings_format_mass_lb.
  ///
  /// In en, this message translates to:
  /// **'Pounds (lb)'**
  String get settings_format_mass_lb;

  /// No description provided for @settings_format_volume_ml.
  ///
  /// In en, this message translates to:
  /// **'Milliliters (ml)'**
  String get settings_format_volume_ml;

  /// No description provided for @settings_format_volume_l.
  ///
  /// In en, this message translates to:
  /// **'Liters (l)'**
  String get settings_format_volume_l;

  /// No description provided for @settings_format_volume_fl_oz.
  ///
  /// In en, this message translates to:
  /// **'Fluid Ounces (fl oz)'**
  String get settings_format_volume_fl_oz;

  /// No description provided for @settings_format_volume_cup.
  ///
  /// In en, this message translates to:
  /// **'Cups (cup)'**
  String get settings_format_volume_cup;

  /// No description provided for @settings_format_volume_pt.
  ///
  /// In en, this message translates to:
  /// **'Pints (pt)'**
  String get settings_format_volume_pt;

  /// No description provided for @settings_format_volume_qt.
  ///
  /// In en, this message translates to:
  /// **'Quarts (qt)'**
  String get settings_format_volume_qt;

  /// No description provided for @settings_format_volume_gal.
  ///
  /// In en, this message translates to:
  /// **'Gallons (gal)'**
  String get settings_format_volume_gal;

  /// No description provided for @settings_format_currency.
  ///
  /// In en, this message translates to:
  /// **'Currency Symbol'**
  String get settings_format_currency;

  /// No description provided for @cloud_sync_title.
  ///
  /// In en, this message translates to:
  /// **'Cloud Sync'**
  String get cloud_sync_title;

  /// No description provided for @cloud_sync_desc.
  ///
  /// In en, this message translates to:
  /// **'Back up and restore your recipes and ingredients securely using your Google Drive AppData folder.'**
  String get cloud_sync_desc;

  /// No description provided for @cloud_sync_connected.
  ///
  /// In en, this message translates to:
  /// **'Connected to Google Drive'**
  String get cloud_sync_connected;

  /// No description provided for @cloud_sync_disconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get cloud_sync_disconnected;

  /// No description provided for @cloud_sync_connect_btn.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get cloud_sync_connect_btn;

  /// No description provided for @cloud_sync_disconnect_btn.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get cloud_sync_disconnect_btn;

  /// No description provided for @cloud_sync_backup_btn.
  ///
  /// In en, this message translates to:
  /// **'Back Up Now'**
  String get cloud_sync_backup_btn;

  /// No description provided for @cloud_sync_backups_header.
  ///
  /// In en, this message translates to:
  /// **'Backups History'**
  String get cloud_sync_backups_header;

  /// No description provided for @cloud_sync_no_backups.
  ///
  /// In en, this message translates to:
  /// **'No backups found.'**
  String get cloud_sync_no_backups;

  /// No description provided for @cloud_sync_backup_confirm_title.
  ///
  /// In en, this message translates to:
  /// **'Create Backup'**
  String get cloud_sync_backup_confirm_title;

  /// No description provided for @cloud_sync_backup_confirm_desc.
  ///
  /// In en, this message translates to:
  /// **'This will upload a copy of your current database to Google Drive.'**
  String get cloud_sync_backup_confirm_desc;

  /// No description provided for @cloud_sync_restore_confirm_title.
  ///
  /// In en, this message translates to:
  /// **'Restore Backup'**
  String get cloud_sync_restore_confirm_title;

  /// No description provided for @cloud_sync_restore_confirm_desc.
  ///
  /// In en, this message translates to:
  /// **'This will overwrite all current recipes, steps, and ingredients with the selected backup. This action cannot be undone.'**
  String get cloud_sync_restore_confirm_desc;

  /// No description provided for @cloud_sync_delete_confirm_title.
  ///
  /// In en, this message translates to:
  /// **'Delete Backup'**
  String get cloud_sync_delete_confirm_title;

  /// No description provided for @cloud_sync_delete_confirm_desc.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to permanently delete this backup from Google Drive?'**
  String get cloud_sync_delete_confirm_desc;

  /// No description provided for @cloud_sync_sandbox_badge.
  ///
  /// In en, this message translates to:
  /// **'Local Backup'**
  String get cloud_sync_sandbox_badge;

  /// No description provided for @cloud_sync_sandbox_desc.
  ///
  /// In en, this message translates to:
  /// **'Data is backed up to a local directory on your device.'**
  String get cloud_sync_sandbox_desc;

  /// No description provided for @cloud_sync_sync_btn.
  ///
  /// In en, this message translates to:
  /// **'Two-Way Cloud Sync'**
  String get cloud_sync_sync_btn;

  /// No description provided for @cloud_sync_sync_confirm_title.
  ///
  /// In en, this message translates to:
  /// **'Two-Way Cloud Sync'**
  String get cloud_sync_sync_confirm_title;

  /// No description provided for @cloud_sync_sync_confirm_desc.
  ///
  /// In en, this message translates to:
  /// **'This will merge your local recipes and ingredients with your cloud backup. Conflicts are resolved using last-write-wins based on modification timestamps. Local records and newer edits will not be wiped.'**
  String get cloud_sync_sync_confirm_desc;

  /// No description provided for @cloud_sync_sync_with_backup_confirm_desc.
  ///
  /// In en, this message translates to:
  /// **'This will merge your local recipes and ingredients with this backup. Conflicts are resolved using last-write-wins based on modification timestamps. Local records and newer edits will not be wiped.'**
  String get cloud_sync_sync_with_backup_confirm_desc;

  /// No description provided for @cloud_sync_merge_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Merge with local database'**
  String get cloud_sync_merge_tooltip;

  /// No description provided for @timers_title.
  ///
  /// In en, this message translates to:
  /// **'Kitchen Timers'**
  String get timers_title;

  /// No description provided for @timers_desc.
  ///
  /// In en, this message translates to:
  /// **'Run multiple cooking and baking timers simultaneously in the background.'**
  String get timers_desc;

  /// No description provided for @timers_add_title.
  ///
  /// In en, this message translates to:
  /// **'New Timer'**
  String get timers_add_title;

  /// No description provided for @timers_timer_name.
  ///
  /// In en, this message translates to:
  /// **'Timer Name'**
  String get timers_timer_name;

  /// No description provided for @timers_duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get timers_duration;

  /// No description provided for @timers_no_timers.
  ///
  /// In en, this message translates to:
  /// **'No active timers.'**
  String get timers_no_timers;

  /// No description provided for @timers_no_timers_desc.
  ///
  /// In en, this message translates to:
  /// **'Create a new timer to start cooking!'**
  String get timers_no_timers_desc;

  /// No description provided for @timers_finished.
  ///
  /// In en, this message translates to:
  /// **'Timer Finished!'**
  String get timers_finished;

  /// No description provided for @filter_all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filter_all;

  /// No description provided for @filter_solids.
  ///
  /// In en, this message translates to:
  /// **'Dry'**
  String get filter_solids;

  /// No description provided for @filter_liquids.
  ///
  /// In en, this message translates to:
  /// **'Liquids'**
  String get filter_liquids;

  /// No description provided for @filter_pieces.
  ///
  /// In en, this message translates to:
  /// **'Pieces'**
  String get filter_pieces;

  /// No description provided for @filter_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter ingredients'**
  String get filter_tooltip;

  /// No description provided for @sort_by.
  ///
  /// In en, this message translates to:
  /// **'Sort:'**
  String get sort_by;

  /// No description provided for @sort_default.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get sort_default;

  /// No description provided for @sort_type.
  ///
  /// In en, this message translates to:
  /// **'Type (Solid / Liquid / Pieces)'**
  String get sort_type;

  /// No description provided for @sort_alphabetical.
  ///
  /// In en, this message translates to:
  /// **'Alphabetical'**
  String get sort_alphabetical;

  /// No description provided for @sort_solids.
  ///
  /// In en, this message translates to:
  /// **'Solids'**
  String get sort_solids;

  /// No description provided for @sort_liquids.
  ///
  /// In en, this message translates to:
  /// **'Liquids'**
  String get sort_liquids;

  /// No description provided for @sort_pieces.
  ///
  /// In en, this message translates to:
  /// **'Pieces'**
  String get sort_pieces;

  /// No description provided for @staged_ingredients_title.
  ///
  /// In en, this message translates to:
  /// **'Save selected ingredients?'**
  String get staged_ingredients_title;

  /// No description provided for @staged_ingredients_body.
  ///
  /// In en, this message translates to:
  /// **'You have staged ingredients. Do you want to add them to the recipe or discard changes?'**
  String get staged_ingredients_body;

  /// No description provided for @add_custom_ingredient.
  ///
  /// In en, this message translates to:
  /// **'Add \'{name}\''**
  String add_custom_ingredient(String name);

  /// No description provided for @total_weight.
  ///
  /// In en, this message translates to:
  /// **'Total Weight'**
  String get total_weight;

  /// No description provided for @total_volume.
  ///
  /// In en, this message translates to:
  /// **'Total Volume'**
  String get total_volume;

  /// No description provided for @scale_by_ingredient.
  ///
  /// In en, this message translates to:
  /// **'Scale by Ingredient'**
  String get scale_by_ingredient;

  /// No description provided for @scale_by_ingredient_desc.
  ///
  /// In en, this message translates to:
  /// **'Adjust recipe quantities based on target amount of an ingredient'**
  String get scale_by_ingredient_desc;

  /// No description provided for @target_quantity.
  ///
  /// In en, this message translates to:
  /// **'Target Quantity'**
  String get target_quantity;

  /// No description provided for @current_quantity.
  ///
  /// In en, this message translates to:
  /// **'Current Quantity'**
  String get current_quantity;

  /// No description provided for @scale_factor_label.
  ///
  /// In en, this message translates to:
  /// **'Scale Factor: {factor}x'**
  String scale_factor_label(String factor);

  /// No description provided for @scale_preview_button.
  ///
  /// In en, this message translates to:
  /// **'Preview Scaling'**
  String get scale_preview_button;

  /// No description provided for @select_ingredient.
  ///
  /// In en, this message translates to:
  /// **'Select Ingredient'**
  String get select_ingredient;

  /// No description provided for @scale_temporary_title.
  ///
  /// In en, this message translates to:
  /// **'Temporary Scaled View ({multiplier}x)'**
  String scale_temporary_title(String multiplier);

  /// No description provided for @scale_temporary_notice.
  ///
  /// In en, this message translates to:
  /// **'This scaling is temporary and does not change your real recipe in the database.'**
  String get scale_temporary_notice;

  /// No description provided for @scale_revert_button.
  ///
  /// In en, this message translates to:
  /// **'Revert to Original'**
  String get scale_revert_button;

  /// No description provided for @scale_save_as_real_button.
  ///
  /// In en, this message translates to:
  /// **'Save as Real Recipe'**
  String get scale_save_as_real_button;

  /// No description provided for @scale_reverted_toast.
  ///
  /// In en, this message translates to:
  /// **'Recipe reverted to original quantities'**
  String get scale_reverted_toast;

  /// No description provided for @scale_saved_toast.
  ///
  /// In en, this message translates to:
  /// **'Scaled quantities saved to the real recipe'**
  String get scale_saved_toast;

  /// No description provided for @brand_home_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Chef&Cost - Home'**
  String get brand_home_tooltip;

  /// No description provided for @back_to_home_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get back_to_home_tooltip;

  /// No description provided for @back_button.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back_button;

  /// No description provided for @close_button.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close_button;

  /// No description provided for @apply_button.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply_button;

  /// No description provided for @save_changes_button.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get save_changes_button;

  /// No description provided for @view_button.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view_button;

  /// No description provided for @sign_in_button.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get sign_in_button;

  /// No description provided for @toggle_theme_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Toggle Theme'**
  String get toggle_theme_tooltip;

  /// No description provided for @search_recipes_hint.
  ///
  /// In en, this message translates to:
  /// **'Search recipes...'**
  String get search_recipes_hint;

  /// No description provided for @sample_data_loaded_snackbar.
  ///
  /// In en, this message translates to:
  /// **'Sample data loaded: {recipes} recipes and {ingredients} ingredients'**
  String sample_data_loaded_snackbar(int recipes, int ingredients);

  /// No description provided for @load_sample_data.
  ///
  /// In en, this message translates to:
  /// **'Load sample data'**
  String get load_sample_data;

  /// No description provided for @timer_finished_banner.
  ///
  /// In en, this message translates to:
  /// **'Timer Finished!'**
  String get timer_finished_banner;

  /// No description provided for @timer_finished_at.
  ///
  /// In en, this message translates to:
  /// **'Finished at {time}'**
  String timer_finished_at(String time);

  /// No description provided for @delete_ingredient_title.
  ///
  /// In en, this message translates to:
  /// **'Delete Ingredient?'**
  String get delete_ingredient_title;

  /// No description provided for @delete_ingredient_confirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\" from the database?'**
  String delete_ingredient_confirm(String name);

  /// No description provided for @unsaved_changes_ingredient_body.
  ///
  /// In en, this message translates to:
  /// **'Do you want to save or discard changes to this ingredient?'**
  String get unsaved_changes_ingredient_body;

  /// No description provided for @recipe_editor_add_ingredients_to_scale.
  ///
  /// In en, this message translates to:
  /// **'Add ingredients to recipe before scaling'**
  String get recipe_editor_add_ingredients_to_scale;

  /// No description provided for @recipe_editor_please_enter_name.
  ///
  /// In en, this message translates to:
  /// **'Please enter a recipe name'**
  String get recipe_editor_please_enter_name;

  /// No description provided for @recipe_duplicated_success.
  ///
  /// In en, this message translates to:
  /// **'Recipe duplicated successfully'**
  String get recipe_duplicated_success;

  /// No description provided for @apply_to_recipe_button.
  ///
  /// In en, this message translates to:
  /// **'Apply to Recipe'**
  String get apply_to_recipe_button;

  /// No description provided for @recipe_duplicate_name.
  ///
  /// In en, this message translates to:
  /// **'{name} ({copyLabel})'**
  String recipe_duplicate_name(String name, String copyLabel);

  /// No description provided for @financial_summary_title.
  ///
  /// In en, this message translates to:
  /// **'Financial Summary'**
  String get financial_summary_title;

  /// No description provided for @financial_costs_section.
  ///
  /// In en, this message translates to:
  /// **'Costs'**
  String get financial_costs_section;

  /// No description provided for @financial_margin_pricing_section.
  ///
  /// In en, this message translates to:
  /// **'Margin & Pricing'**
  String get financial_margin_pricing_section;

  /// No description provided for @financial_results_section.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get financial_results_section;

  /// No description provided for @financial_total_revenue.
  ///
  /// In en, this message translates to:
  /// **'Total Gross Revenue'**
  String get financial_total_revenue;

  /// No description provided for @recipe_stats_section.
  ///
  /// In en, this message translates to:
  /// **'Recipe Stats'**
  String get recipe_stats_section;

  /// No description provided for @hide_financial_summary.
  ///
  /// In en, this message translates to:
  /// **'Hide Financial Summary'**
  String get hide_financial_summary;

  /// No description provided for @show_financial_summary.
  ///
  /// In en, this message translates to:
  /// **'Show Financial Summary'**
  String get show_financial_summary;

  /// No description provided for @recipe_editor_live.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get recipe_editor_live;

  /// No description provided for @recipe_editor_other_category.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get recipe_editor_other_category;

  /// No description provided for @recipe_timers_section.
  ///
  /// In en, this message translates to:
  /// **'Recipe Timers'**
  String get recipe_timers_section;

  /// No description provided for @recipe_timer_single.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get recipe_timer_single;

  /// No description provided for @recipe_timers_title.
  ///
  /// In en, this message translates to:
  /// **'Timers'**
  String get recipe_timers_title;

  /// No description provided for @recipe_timer_add_badge.
  ///
  /// In en, this message translates to:
  /// **'+ Timer'**
  String get recipe_timer_add_badge;

  /// No description provided for @start_timer_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Start timer'**
  String get start_timer_tooltip;

  /// No description provided for @timer_started_snackbar.
  ///
  /// In en, this message translates to:
  /// **'Timer started: {name} ({duration})'**
  String timer_started_snackbar(String name, String duration);

  /// No description provided for @recipe_timer_edit_title.
  ///
  /// In en, this message translates to:
  /// **'Edit Recipe Timer'**
  String get recipe_timer_edit_title;

  /// No description provided for @recipe_timer_add_title.
  ///
  /// In en, this message translates to:
  /// **'Add Recipe Timer'**
  String get recipe_timer_add_title;

  /// No description provided for @recipe_timer_name_label.
  ///
  /// In en, this message translates to:
  /// **'Timer label'**
  String get recipe_timer_name_label;

  /// No description provided for @recipe_timer_name_hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Boil Noodles, Bake'**
  String get recipe_timer_name_hint;

  /// No description provided for @add_timer_preset_button.
  ///
  /// In en, this message translates to:
  /// **'Add Timer Preset'**
  String get add_timer_preset_button;

  /// No description provided for @edit_ingredient_action.
  ///
  /// In en, this message translates to:
  /// **'Edit ingredient'**
  String get edit_ingredient_action;

  /// No description provided for @edit_ingredient_action_desc.
  ///
  /// In en, this message translates to:
  /// **'Modify name, cost, quantity or unit in the database'**
  String get edit_ingredient_action_desc;

  /// No description provided for @merge_ingredient_action.
  ///
  /// In en, this message translates to:
  /// **'Merge ingredient'**
  String get merge_ingredient_action;

  /// No description provided for @merge_ingredient_action_desc.
  ///
  /// In en, this message translates to:
  /// **'Add amount into another ingredient in this recipe'**
  String get merge_ingredient_action_desc;

  /// No description provided for @delete_ingredient_action.
  ///
  /// In en, this message translates to:
  /// **'Delete ingredient'**
  String get delete_ingredient_action;

  /// No description provided for @delete_ingredient_action_desc.
  ///
  /// In en, this message translates to:
  /// **'Remove ingredient from this recipe'**
  String get delete_ingredient_action_desc;

  /// No description provided for @merge_ingredient_title.
  ///
  /// In en, this message translates to:
  /// **'Merge Ingredient'**
  String get merge_ingredient_title;

  /// No description provided for @merge_ingredient_into_prompt.
  ///
  /// In en, this message translates to:
  /// **'Merge \"{name}\" into:'**
  String merge_ingredient_into_prompt(String name);

  /// No description provided for @compare_merged_success.
  ///
  /// In en, this message translates to:
  /// **'Merged successfully'**
  String get compare_merged_success;

  /// No description provided for @compare_no_units_error.
  ///
  /// In en, this message translates to:
  /// **'DATABASE ERROR: No units loaded. Please restart the app.'**
  String get compare_no_units_error;

  /// No description provided for @compare_more_costly.
  ///
  /// In en, this message translates to:
  /// **'+{amount} MORE'**
  String compare_more_costly(String amount);

  /// No description provided for @compare_less_costly.
  ///
  /// In en, this message translates to:
  /// **'-{amount} LESS'**
  String compare_less_costly(String amount);

  /// No description provided for @compare_loading.
  ///
  /// In en, this message translates to:
  /// **'Loading comparison data...'**
  String get compare_loading;

  /// No description provided for @timers_running.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get timers_running;

  /// No description provided for @timers_paused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get timers_paused;

  /// No description provided for @timers_stop_alarm.
  ///
  /// In en, this message translates to:
  /// **'STOP ALARM'**
  String get timers_stop_alarm;

  /// No description provided for @timers_reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get timers_reset;

  /// No description provided for @timers_pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get timers_pause;

  /// No description provided for @timers_start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get timers_start;

  /// No description provided for @timers_start_timer.
  ///
  /// In en, this message translates to:
  /// **'Start Timer'**
  String get timers_start_timer;

  /// No description provided for @timers_edit_title.
  ///
  /// In en, this message translates to:
  /// **'Edit Timer'**
  String get timers_edit_title;

  /// No description provided for @timers_hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Boil Potatoes'**
  String get timers_hint;

  /// No description provided for @timers_min.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get timers_min;

  /// No description provided for @timers_sec.
  ///
  /// In en, this message translates to:
  /// **'Sec'**
  String get timers_sec;

  /// No description provided for @timers_add_minutes.
  ///
  /// In en, this message translates to:
  /// **'+{minutes}m'**
  String timers_add_minutes(int minutes);

  /// No description provided for @rule_of_three_error_zero.
  ///
  /// In en, this message translates to:
  /// **'Initial value cannot be zero'**
  String get rule_of_three_error_zero;

  /// No description provided for @rule_of_three_explanation.
  ///
  /// In en, this message translates to:
  /// **'If {a} corresponds to {b}, then {c} will correspond to {result}.'**
  String rule_of_three_explanation(String a, String b, String c, String result);

  /// No description provided for @cloud_sync_sync_target.
  ///
  /// In en, this message translates to:
  /// **'Sync Target'**
  String get cloud_sync_sync_target;

  /// No description provided for @cloud_sync_target_firestore.
  ///
  /// In en, this message translates to:
  /// **'Firestore'**
  String get cloud_sync_target_firestore;

  /// No description provided for @cloud_sync_target_drive.
  ///
  /// In en, this message translates to:
  /// **'Google Drive'**
  String get cloud_sync_target_drive;

  /// No description provided for @cloud_sync_target_local.
  ///
  /// In en, this message translates to:
  /// **'Local Directory'**
  String get cloud_sync_target_local;

  /// No description provided for @cloud_sync_desc_web.
  ///
  /// In en, this message translates to:
  /// **'On Web, sync is powered by Cloud Firestore to synchronize data in real-time between your browser and mobile app. Google Drive file backups are available on mobile and desktop devices.'**
  String get cloud_sync_desc_web;

  /// No description provided for @cloud_sync_desc_firestore.
  ///
  /// In en, this message translates to:
  /// **'Real-time cross-platform sync between Web and Mobile via Cloud Firestore.'**
  String get cloud_sync_desc_firestore;

  /// No description provided for @cloud_sync_desc_local.
  ///
  /// In en, this message translates to:
  /// **'Local Directory mode stores your backups in the device\'s local storage. It does not require internet connection or a Google Account.'**
  String get cloud_sync_desc_local;

  /// No description provided for @cloud_sync_switch_account.
  ///
  /// In en, this message translates to:
  /// **'Switch account'**
  String get cloud_sync_switch_account;

  /// No description provided for @cloud_sync_sync_now.
  ///
  /// In en, this message translates to:
  /// **'Sync Now'**
  String get cloud_sync_sync_now;

  /// No description provided for @cloud_sync_save_copy_dialog_title.
  ///
  /// In en, this message translates to:
  /// **'Select folder to save backup'**
  String get cloud_sync_save_copy_dialog_title;

  /// No description provided for @cloud_sync_save_copy_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Save backup to...'**
  String get cloud_sync_save_copy_tooltip;

  /// No description provided for @cloud_sync_restore_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get cloud_sync_restore_tooltip;

  /// No description provided for @cloud_sync_delete_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get cloud_sync_delete_tooltip;

  /// No description provided for @cloud_sync_connect_account_title.
  ///
  /// In en, this message translates to:
  /// **'Connect Your Account'**
  String get cloud_sync_connect_account_title;

  /// No description provided for @cloud_sync_connect_account_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Sync your recipes in real-time across Web and Mobile'**
  String get cloud_sync_connect_account_subtitle;

  /// No description provided for @cloud_sync_continue_google.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get cloud_sync_continue_google;

  /// No description provided for @cloud_sync_or_email.
  ///
  /// In en, this message translates to:
  /// **'or with email'**
  String get cloud_sync_or_email;

  /// No description provided for @cloud_sync_create_account.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get cloud_sync_create_account;

  /// No description provided for @cloud_sync_email_label.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get cloud_sync_email_label;

  /// No description provided for @cloud_sync_email_hint.
  ///
  /// In en, this message translates to:
  /// **'example@mail.com'**
  String get cloud_sync_email_hint;

  /// No description provided for @cloud_sync_password_label.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get cloud_sync_password_label;

  /// No description provided for @cloud_sync_password_hint.
  ///
  /// In en, this message translates to:
  /// **'At least 6 characters'**
  String get cloud_sync_password_hint;

  /// No description provided for @cloud_sync_forgot_password.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get cloud_sync_forgot_password;

  /// No description provided for @cloud_sync_connected_to_firestore.
  ///
  /// In en, this message translates to:
  /// **'Connected to Firestore'**
  String get cloud_sync_connected_to_firestore;

  /// No description provided for @cloud_sync_authenticated_user.
  ///
  /// In en, this message translates to:
  /// **'Authenticated user'**
  String get cloud_sync_authenticated_user;

  /// No description provided for @cloud_sync_sign_out_confirm_title.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get cloud_sync_sign_out_confirm_title;

  /// No description provided for @cloud_sync_sign_out_confirm_message.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to sign out from Firestore sync?'**
  String get cloud_sync_sign_out_confirm_message;

  /// No description provided for @cloud_sync_error_invalid_email.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address.'**
  String get cloud_sync_error_invalid_email;

  /// No description provided for @cloud_sync_error_short_password.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get cloud_sync_error_short_password;

  /// No description provided for @cloud_sync_reset_email_sent.
  ///
  /// In en, this message translates to:
  /// **'Password reset email sent! Check your inbox.'**
  String get cloud_sync_reset_email_sent;

  /// No description provided for @cloud_sync_connected_account.
  ///
  /// In en, this message translates to:
  /// **'Connected account'**
  String get cloud_sync_connected_account;

  /// No description provided for @settings_category_data_subtitle.
  ///
  /// In en, this message translates to:
  /// **'App data management'**
  String get settings_category_data_subtitle;

  /// No description provided for @settings_category_backup_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Back up and restore on Google Drive'**
  String get settings_category_backup_subtitle;

  /// No description provided for @settings_category_themes_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Themes, colors and font size'**
  String get settings_category_themes_subtitle;

  /// No description provided for @settings_category_locale_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Language and number formatting'**
  String get settings_category_locale_subtitle;

  /// No description provided for @settings_category_info_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Version and information'**
  String get settings_category_info_subtitle;

  /// No description provided for @settings_sample_data_dialog_message.
  ///
  /// In en, this message translates to:
  /// **'Do you want to add the sample recipes to your existing list, or replace all current database contents?'**
  String get settings_sample_data_dialog_message;

  /// No description provided for @settings_sample_data_add_button.
  ///
  /// In en, this message translates to:
  /// **'Add to current'**
  String get settings_sample_data_add_button;

  /// No description provided for @settings_sample_data_replace_button.
  ///
  /// In en, this message translates to:
  /// **'Replace all'**
  String get settings_sample_data_replace_button;

  /// No description provided for @settings_sample_data_replaced_snackbar.
  ///
  /// In en, this message translates to:
  /// **'Database replaced with sample data ({recipes} recipes, {ingredients} ingredients)'**
  String settings_sample_data_replaced_snackbar(int recipes, int ingredients);

  /// No description provided for @settings_sample_data_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Load test ingredients and recipes to evaluate the app'**
  String get settings_sample_data_subtitle;

  /// No description provided for @settings_brand_theme_adapt_notice.
  ///
  /// In en, this message translates to:
  /// **'The icon and branding adapt to your selected theme'**
  String get settings_brand_theme_adapt_notice;

  /// No description provided for @scale_multiplier_button.
  ///
  /// In en, this message translates to:
  /// **'x{multiplier}'**
  String scale_multiplier_button(String multiplier);

  /// No description provided for @scale_custom_multiplier_hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 1.5'**
  String get scale_custom_multiplier_hint;

  /// No description provided for @scale_custom_multiplier_chip.
  ///
  /// In en, this message translates to:
  /// **'Custom...'**
  String get scale_custom_multiplier_chip;

  /// No description provided for @scale_custom_multiplier_title.
  ///
  /// In en, this message translates to:
  /// **'Custom multiplier'**
  String get scale_custom_multiplier_title;

  /// No description provided for @scale_custom_multiplier_label.
  ///
  /// In en, this message translates to:
  /// **'Multiplier (e.g. 1.5, 4)'**
  String get scale_custom_multiplier_label;

  /// No description provided for @scale_custom_multiplier_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Scale by a custom multiplier'**
  String get scale_custom_multiplier_tooltip;

  /// No description provided for @scale_batch_chip.
  ///
  /// In en, this message translates to:
  /// **'Batches...'**
  String get scale_batch_chip;

  /// No description provided for @scale_batch_title.
  ///
  /// In en, this message translates to:
  /// **'Scale by batch of portions'**
  String get scale_batch_title;

  /// No description provided for @scale_batch_count_label.
  ///
  /// In en, this message translates to:
  /// **'Number of batches'**
  String get scale_batch_count_label;

  /// No description provided for @scale_batch_portions_label.
  ///
  /// In en, this message translates to:
  /// **'Portions per batch'**
  String get scale_batch_portions_label;

  /// No description provided for @scale_batch_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Scale by batches of portions'**
  String get scale_batch_tooltip;

  /// No description provided for @reorder_ingredient_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Reorder ingredient'**
  String get reorder_ingredient_tooltip;

  /// No description provided for @reorder_mode_label.
  ///
  /// In en, this message translates to:
  /// **'Reorder'**
  String get reorder_mode_label;

  /// No description provided for @scaled_recipe_name.
  ///
  /// In en, this message translates to:
  /// **'{name} (x{multiplier})'**
  String scaled_recipe_name(String name, String multiplier);

  /// No description provided for @merge_no_other_ingredients.
  ///
  /// In en, this message translates to:
  /// **'No other ingredients in this recipe to merge into.'**
  String get merge_no_other_ingredients;

  /// No description provided for @merge_no_other_database_ingredients.
  ///
  /// In en, this message translates to:
  /// **'No other ingredients in the database to merge into.'**
  String get merge_no_other_database_ingredients;

  /// No description provided for @merge_ingredient_action_db_desc.
  ///
  /// In en, this message translates to:
  /// **'Merge into another ingredient in the database'**
  String get merge_ingredient_action_db_desc;

  /// No description provided for @delete_ingredient_permanent_desc.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete from database'**
  String get delete_ingredient_permanent_desc;

  /// No description provided for @ingredient_deleted_snackbar.
  ///
  /// In en, this message translates to:
  /// **'Ingredient \"{name}\" deleted.'**
  String ingredient_deleted_snackbar(String name);

  /// No description provided for @no_timers_in_recipe.
  ///
  /// In en, this message translates to:
  /// **'No timer presets added to this recipe.'**
  String get no_timers_in_recipe;

  /// No description provided for @recipe_timer_min.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get recipe_timer_min;

  /// No description provided for @recipe_timer_sec.
  ///
  /// In en, this message translates to:
  /// **'Sec'**
  String get recipe_timer_sec;

  /// No description provided for @gain_per_portion.
  ///
  /// In en, this message translates to:
  /// **'Gain/Portion'**
  String get gain_per_portion;

  /// No description provided for @price_per_portion.
  ///
  /// In en, this message translates to:
  /// **'Price/Portion'**
  String get price_per_portion;

  /// No description provided for @force_overwrite_danger_zone.
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get force_overwrite_danger_zone;

  /// No description provided for @force_overwrite_cloud_btn.
  ///
  /// In en, this message translates to:
  /// **'Force Overwrite Cloud'**
  String get force_overwrite_cloud_btn;

  /// No description provided for @force_overwrite_first_confirm_title.
  ///
  /// In en, this message translates to:
  /// **'Force Overwrite Cloud'**
  String get force_overwrite_first_confirm_title;

  /// No description provided for @force_overwrite_first_confirm_desc.
  ///
  /// In en, this message translates to:
  /// **'This will permanently OVERWRITE all cloud data with your local copy. This action is irreversible.'**
  String get force_overwrite_first_confirm_desc;

  /// No description provided for @force_overwrite_understand_risk.
  ///
  /// In en, this message translates to:
  /// **'Yes, I understand the risk'**
  String get force_overwrite_understand_risk;

  /// No description provided for @force_overwrite_challenge_title.
  ///
  /// In en, this message translates to:
  /// **'Type OVERWRITE to Confirm'**
  String get force_overwrite_challenge_title;

  /// No description provided for @force_overwrite_challenge_desc.
  ///
  /// In en, this message translates to:
  /// **'To prevent accidental loss, please type OVERWRITE below to proceed.'**
  String get force_overwrite_challenge_desc;

  /// No description provided for @force_overwrite_challenge_placeholder.
  ///
  /// In en, this message translates to:
  /// **'OVERWRITE'**
  String get force_overwrite_challenge_placeholder;

  /// No description provided for @force_overwrite_confirm_final_btn.
  ///
  /// In en, this message translates to:
  /// **'Confirm Overwrite'**
  String get force_overwrite_confirm_final_btn;

  /// No description provided for @force_overwrite_success_toast.
  ///
  /// In en, this message translates to:
  /// **'Cloud data successfully overwritten with local copy.'**
  String get force_overwrite_success_toast;

  /// No description provided for @force_overwrite_failure_toast.
  ///
  /// In en, this message translates to:
  /// **'Failed to overwrite cloud data.'**
  String get force_overwrite_failure_toast;

  /// No description provided for @settings_about_developer.
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get settings_about_developer;

  /// No description provided for @settings_about_developer_name.
  ///
  /// In en, this message translates to:
  /// **'Esteban Z.'**
  String get settings_about_developer_name;

  /// No description provided for @settings_about_developer_role.
  ///
  /// In en, this message translates to:
  /// **'Lead Creator & Developer'**
  String get settings_about_developer_role;

  /// No description provided for @settings_about_developer_email.
  ///
  /// In en, this message translates to:
  /// **'kbradevp@gmail.com'**
  String get settings_about_developer_email;

  /// No description provided for @settings_about_email_copied.
  ///
  /// In en, this message translates to:
  /// **'Email copied to clipboard'**
  String get settings_about_email_copied;

  /// No description provided for @settings_about_copy_email.
  ///
  /// In en, this message translates to:
  /// **'Copy Email'**
  String get settings_about_copy_email;

  /// No description provided for @settings_about_db_schema.
  ///
  /// In en, this message translates to:
  /// **'DB Schema'**
  String get settings_about_db_schema;

  /// No description provided for @settings_about_channel_beta.
  ///
  /// In en, this message translates to:
  /// **'Beta Channel'**
  String get settings_about_channel_beta;

  /// No description provided for @settings_about_channel_stable.
  ///
  /// In en, this message translates to:
  /// **'Stable Channel'**
  String get settings_about_channel_stable;

  /// No description provided for @settings_about_changelog.
  ///
  /// In en, this message translates to:
  /// **'Changelog'**
  String get settings_about_changelog;

  /// No description provided for @settings_about_changelog_desc.
  ///
  /// In en, this message translates to:
  /// **'View release notes and version history'**
  String get settings_about_changelog_desc;

  /// No description provided for @settings_about_privacy_terms.
  ///
  /// In en, this message translates to:
  /// **'Terms & Privacy Policy'**
  String get settings_about_privacy_terms;

  /// No description provided for @settings_about_privacy_terms_desc.
  ///
  /// In en, this message translates to:
  /// **'Read data ownership and privacy commitments'**
  String get settings_about_privacy_terms_desc;

  /// No description provided for @settings_about_licenses.
  ///
  /// In en, this message translates to:
  /// **'Open Source Licenses'**
  String get settings_about_licenses;

  /// No description provided for @settings_about_licenses_desc.
  ///
  /// In en, this message translates to:
  /// **'View software licenses and third-party libraries'**
  String get settings_about_licenses_desc;

  /// No description provided for @settings_about_debug_logs.
  ///
  /// In en, this message translates to:
  /// **'Debug Diagnostics (Beta)'**
  String get settings_about_debug_logs;

  /// No description provided for @settings_about_debug_logs_desc.
  ///
  /// In en, this message translates to:
  /// **'Inspect system logs, memory buffer and events'**
  String get settings_about_debug_logs_desc;

  /// No description provided for @settings_about_logs_copied.
  ///
  /// In en, this message translates to:
  /// **'Diagnostics copied to clipboard'**
  String get settings_about_logs_copied;

  /// No description provided for @settings_about_logs_clear.
  ///
  /// In en, this message translates to:
  /// **'Clear Logs'**
  String get settings_about_logs_clear;

  /// No description provided for @settings_about_logs_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy All'**
  String get settings_about_logs_copy;

  /// No description provided for @settings_about_logs_empty.
  ///
  /// In en, this message translates to:
  /// **'No logs recorded yet'**
  String get settings_about_logs_empty;

  /// No description provided for @settings_about_version_current.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get settings_about_version_current;

  /// No description provided for @settings_about_logs_test.
  ///
  /// In en, this message translates to:
  /// **'Test Log'**
  String get settings_about_logs_test;

  /// No description provided for @settings_about_badge_beta.
  ///
  /// In en, this message translates to:
  /// **'BETA'**
  String get settings_about_badge_beta;

  /// No description provided for @settings_about_privacy_storage_title.
  ///
  /// In en, this message translates to:
  /// **'Offline-First Local Storage'**
  String get settings_about_privacy_storage_title;

  /// No description provided for @settings_about_privacy_storage_desc.
  ///
  /// In en, this message translates to:
  /// **'Your ingredients, recipes, and cost data are stored securely on your device using SQLite (Drift). Your data stays strictly under your control.'**
  String get settings_about_privacy_storage_desc;

  /// No description provided for @settings_about_privacy_sync_title.
  ///
  /// In en, this message translates to:
  /// **'Opt-in Cloud Synchronization'**
  String get settings_about_privacy_sync_title;

  /// No description provided for @settings_about_privacy_sync_desc.
  ///
  /// In en, this message translates to:
  /// **'Synchronization with Firebase Firestore and Google Drive is 100% optional and only occurs if you explicitly log in.'**
  String get settings_about_privacy_sync_desc;

  /// No description provided for @settings_about_privacy_ownership_title.
  ///
  /// In en, this message translates to:
  /// **'Full Data Ownership'**
  String get settings_about_privacy_ownership_title;

  /// No description provided for @settings_about_privacy_ownership_desc.
  ///
  /// In en, this message translates to:
  /// **'Your recipes and calculations belong exclusively to you. Chef&Cost does not claim ownership or distribute your culinary creations.'**
  String get settings_about_privacy_ownership_desc;

  /// No description provided for @settings_about_privacy_ads_title.
  ///
  /// In en, this message translates to:
  /// **'Zero Advertising Trackers'**
  String get settings_about_privacy_ads_title;

  /// No description provided for @settings_about_privacy_ads_desc.
  ///
  /// In en, this message translates to:
  /// **'We do not embed third-party advertising SDKs or monetize your personal culinary metrics.'**
  String get settings_about_privacy_ads_desc;

  /// No description provided for @settings_about_privacy_permissions_title.
  ///
  /// In en, this message translates to:
  /// **'System Permissions'**
  String get settings_about_privacy_permissions_title;

  /// No description provided for @settings_about_privacy_permissions_desc.
  ///
  /// In en, this message translates to:
  /// **'The application only requests notification and audio permissions to alert you when recipe cooking timers complete.'**
  String get settings_about_privacy_permissions_desc;

  /// No description provided for @cloud_sync_load_local_backup_btn.
  ///
  /// In en, this message translates to:
  /// **'Load Local Backup'**
  String get cloud_sync_load_local_backup_btn;

  /// No description provided for @cloud_sync_load_local_backup_desc.
  ///
  /// In en, this message translates to:
  /// **'Select a .sqlite backup file from your device to restore recipes and costs.'**
  String get cloud_sync_load_local_backup_desc;

  /// No description provided for @cloud_sync_load_local_backup_confirm_title.
  ///
  /// In en, this message translates to:
  /// **'Load Local Backup?'**
  String get cloud_sync_load_local_backup_confirm_title;

  /// No description provided for @cloud_sync_load_local_backup_confirm_desc.
  ///
  /// In en, this message translates to:
  /// **'All current recipes and ingredients will be replaced with the selected file ({fileName}). This action cannot be undone. Do you wish to continue?'**
  String cloud_sync_load_local_backup_confirm_desc(String fileName);

  /// No description provided for @cloud_sync_load_local_backup_success.
  ///
  /// In en, this message translates to:
  /// **'Local backup loaded successfully.'**
  String get cloud_sync_load_local_backup_success;

  /// No description provided for @cloud_sync_load_local_backup_invalid.
  ///
  /// In en, this message translates to:
  /// **'The selected file is not a valid SQLite database.'**
  String get cloud_sync_load_local_backup_invalid;

  /// No description provided for @cloud_sync_local_backup_title.
  ///
  /// In en, this message translates to:
  /// **'Local Backup & Restore'**
  String get cloud_sync_local_backup_title;

  /// No description provided for @cloud_sync_local_backup_desc.
  ///
  /// In en, this message translates to:
  /// **'Manage offline backups directly on your device storage without requiring cloud services.'**
  String get cloud_sync_local_backup_desc;

  /// No description provided for @cloud_sync_export_local_backup_btn.
  ///
  /// In en, this message translates to:
  /// **'Export Backup to Device'**
  String get cloud_sync_export_local_backup_btn;

  /// No description provided for @cloud_sync_export_local_backup_success.
  ///
  /// In en, this message translates to:
  /// **'Backup saved successfully to device.'**
  String get cloud_sync_export_local_backup_success;

  /// No description provided for @settings_about_changelog_loading.
  ///
  /// In en, this message translates to:
  /// **'Loading release notes...'**
  String get settings_about_changelog_loading;

  /// No description provided for @settings_about_changelog_empty.
  ///
  /// In en, this message translates to:
  /// **'No release notes found.'**
  String get settings_about_changelog_empty;

  /// No description provided for @settings_about_changelog_error.
  ///
  /// In en, this message translates to:
  /// **'Could not load release notes.'**
  String get settings_about_changelog_error;

  /// No description provided for @settings_about_changelog_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get settings_about_changelog_retry;

  /// No description provided for @settings_about_changelog_refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get settings_about_changelog_refresh;

  /// No description provided for @tutorial_replay_title.
  ///
  /// In en, this message translates to:
  /// **'App Walkthrough Tutorial'**
  String get tutorial_replay_title;

  /// No description provided for @tutorial_replay_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Replay step-by-step guide of gestures, shortcuts, and key features'**
  String get tutorial_replay_subtitle;

  /// No description provided for @tutorial_replay_button.
  ///
  /// In en, this message translates to:
  /// **'Repeat Walkthrough'**
  String get tutorial_replay_button;

  /// No description provided for @tutorial_replay_reset_toast.
  ///
  /// In en, this message translates to:
  /// **'Tutorial reset. Launching walkthrough...'**
  String get tutorial_replay_reset_toast;

  /// No description provided for @tutorial_step_counter.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String tutorial_step_counter(int current, int total);

  /// No description provided for @tutorial_action_next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get tutorial_action_next;

  /// No description provided for @tutorial_action_prev.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get tutorial_action_prev;

  /// No description provided for @tutorial_action_skip.
  ///
  /// In en, this message translates to:
  /// **'Skip Tutorial'**
  String get tutorial_action_skip;

  /// No description provided for @tutorial_action_finish.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get tutorial_action_finish;

  /// No description provided for @tutorial_target_nav_title.
  ///
  /// In en, this message translates to:
  /// **'Adaptive Navigation & Gestures'**
  String get tutorial_target_nav_title;

  /// No description provided for @tutorial_target_nav_desc.
  ///
  /// In en, this message translates to:
  /// **'Switch smoothly between Recipes, Ingredients, Tools, and Settings.'**
  String get tutorial_target_nav_desc;

  /// No description provided for @tutorial_target_nav_hint.
  ///
  /// In en, this message translates to:
  /// **'Gesture tip: Swipe horizontally anywhere to switch between tabs instantly!'**
  String get tutorial_target_nav_hint;

  /// No description provided for @tutorial_target_quick_actions_title.
  ///
  /// In en, this message translates to:
  /// **'Quick Action Shortcuts'**
  String get tutorial_target_quick_actions_title;

  /// No description provided for @tutorial_target_quick_actions_desc.
  ///
  /// In en, this message translates to:
  /// **'Create new recipes, calculate costs, or add ingredients on the fly.'**
  String get tutorial_target_quick_actions_desc;

  /// No description provided for @tutorial_target_quick_actions_hint.
  ///
  /// In en, this message translates to:
  /// **'Tip: Tap \'New Recipe\' or \'New Ingredient\' to jump directly into editing.'**
  String get tutorial_target_quick_actions_hint;

  /// No description provided for @tutorial_target_recipes_title.
  ///
  /// In en, this message translates to:
  /// **'Recipes & Long-Press Preview'**
  String get tutorial_target_recipes_title;

  /// No description provided for @tutorial_target_recipes_desc.
  ///
  /// In en, this message translates to:
  /// **'Browse and manage your recipe catalog with live cost metrics.'**
  String get tutorial_target_recipes_desc;

  /// No description provided for @tutorial_target_recipes_hint.
  ///
  /// In en, this message translates to:
  /// **'Hidden gesture: Long-press any recipe card to expand quick financial breakdown without leaving!'**
  String get tutorial_target_recipes_hint;

  /// No description provided for @tutorial_target_tools_title.
  ///
  /// In en, this message translates to:
  /// **'Kitchen Utilities & Multi-Timers'**
  String get tutorial_target_tools_title;

  /// No description provided for @tutorial_target_tools_desc.
  ///
  /// In en, this message translates to:
  /// **'Use Unit Converters, Rule of Three, and multi-alarm Kitchen Timers.'**
  String get tutorial_target_tools_desc;

  /// No description provided for @tutorial_target_tools_hint.
  ///
  /// In en, this message translates to:
  /// **'Feature tip: Timers keep running in the background with audio alarms and auto-dismiss.'**
  String get tutorial_target_tools_hint;

  /// No description provided for @tutorial_target_settings_title.
  ///
  /// In en, this message translates to:
  /// **'Cloud Sync & Preferences'**
  String get tutorial_target_settings_title;

  /// No description provided for @tutorial_target_settings_desc.
  ///
  /// In en, this message translates to:
  /// **'Customize styles, connect Firebase sync, and manage database backups.'**
  String get tutorial_target_settings_desc;

  /// No description provided for @tutorial_target_settings_hint.
  ///
  /// In en, this message translates to:
  /// **'You can replay this interactive walkthrough anytime from Settings.'**
  String get tutorial_target_settings_hint;

  /// No description provided for @tutorial_help_tooltip.
  ///
  /// In en, this message translates to:
  /// **'View guided walkthrough'**
  String get tutorial_help_tooltip;

  /// No description provided for @tutorial_recipe_list_hold_title.
  ///
  /// In en, this message translates to:
  /// **'Recipe Quick Actions'**
  String get tutorial_recipe_list_hold_title;

  /// No description provided for @tutorial_recipe_list_hold_desc.
  ///
  /// In en, this message translates to:
  /// **'Tap any recipe to open and edit it. But there is a powerful shortcut hidden here!'**
  String get tutorial_recipe_list_hold_desc;

  /// No description provided for @tutorial_recipe_list_hold_hint.
  ///
  /// In en, this message translates to:
  /// **'Hold / Long-press this recipe card to reveal more options: Scale portions, Duplicate, Edit, or Delete directly from the list.'**
  String get tutorial_recipe_list_hold_hint;

  /// No description provided for @tutorial_recipe_list_finance_title.
  ///
  /// In en, this message translates to:
  /// **'Recipe Financial Breakdown'**
  String get tutorial_recipe_list_finance_title;

  /// No description provided for @tutorial_recipe_list_finance_desc.
  ///
  /// In en, this message translates to:
  /// **'Every recipe card displays its live Total Cost, Estimated Profit, and Target Sale Price per portion.'**
  String get tutorial_recipe_list_finance_desc;

  /// No description provided for @tutorial_recipe_list_finance_hint.
  ///
  /// In en, this message translates to:
  /// **'Tip: These numbers recalculate automatically when ingredient costs or portions change.'**
  String get tutorial_recipe_list_finance_hint;

  /// No description provided for @tutorial_editor_finance_title.
  ///
  /// In en, this message translates to:
  /// **'Recipe Finance & Margins'**
  String get tutorial_editor_finance_title;

  /// No description provided for @tutorial_editor_finance_desc.
  ///
  /// In en, this message translates to:
  /// **'Calculate total cost, cost per portion, desired profit margin, overhead expenses, and target sale price.'**
  String get tutorial_editor_finance_desc;

  /// No description provided for @tutorial_editor_finance_hint.
  ///
  /// In en, this message translates to:
  /// **'Key action: Tap the bottom finance bar to expand the full profit calculator and price simulator.'**
  String get tutorial_editor_finance_hint;

  /// No description provided for @tutorial_editor_scale_bar_title.
  ///
  /// In en, this message translates to:
  /// **'Portion Scaling & Multipliers'**
  String get tutorial_editor_scale_bar_title;

  /// No description provided for @tutorial_editor_scale_bar_desc.
  ///
  /// In en, this message translates to:
  /// **'Quickly scale recipe quantities using custom portions or 1/4x, 1/2x, 1x, 2x, 3x presets without modifying base recipe data.'**
  String get tutorial_editor_scale_bar_desc;

  /// No description provided for @tutorial_editor_scale_bar_hint.
  ///
  /// In en, this message translates to:
  /// **'Tip: Scroll horizontally to view all scaling options. Tap any option to recalculate all ingredient amounts on the fly.'**
  String get tutorial_editor_scale_bar_hint;

  /// No description provided for @tutorial_editor_gestures_title.
  ///
  /// In en, this message translates to:
  /// **'Counters & Step Organization'**
  String get tutorial_editor_gestures_title;

  /// No description provided for @tutorial_editor_gestures_desc.
  ///
  /// In en, this message translates to:
  /// **'Track recipe scale with header counter badges and item index numbers for ingredients and steps.'**
  String get tutorial_editor_gestures_desc;

  /// No description provided for @tutorial_editor_gestures_hint.
  ///
  /// In en, this message translates to:
  /// **'Gestures: Drag to reorder steps or ingredients. Badges reflect dynamic item totals in real time.'**
  String get tutorial_editor_gestures_hint;

  /// No description provided for @tutorial_editor_ingredient_hold_title.
  ///
  /// In en, this message translates to:
  /// **'Ingredient Inline Actions'**
  String get tutorial_editor_ingredient_hold_title;

  /// No description provided for @tutorial_editor_ingredient_hold_desc.
  ///
  /// In en, this message translates to:
  /// **'Tap the quantity to edit directly, or hold any ingredient to reveal its inline actions dropdown.'**
  String get tutorial_editor_ingredient_hold_desc;

  /// No description provided for @tutorial_editor_ingredient_hold_hint.
  ///
  /// In en, this message translates to:
  /// **'Inline dropdown: Scale by ingredient, Edit details, Merge/Swap, or Delete directly in the list.'**
  String get tutorial_editor_ingredient_hold_hint;

  /// No description provided for @sample_manufacturing_recipe_title.
  ///
  /// In en, this message translates to:
  /// **'Butter Cookies (Manufacturing Batch)'**
  String get sample_manufacturing_recipe_title;

  /// No description provided for @sample_manufacturing_recipe_desc.
  ///
  /// In en, this message translates to:
  /// **'Standard 3:2:1 manufacturing batch for production costing, yield tracking, and industrial margin calculation.'**
  String get sample_manufacturing_recipe_desc;

  /// No description provided for @sample_manufacturing_yield_name.
  ///
  /// In en, this message translates to:
  /// **'pieces'**
  String get sample_manufacturing_yield_name;

  /// No description provided for @sample_manufacturing_flour_name.
  ///
  /// In en, this message translates to:
  /// **'All-Purpose Wheat Flour'**
  String get sample_manufacturing_flour_name;

  /// No description provided for @sample_manufacturing_butter_name.
  ///
  /// In en, this message translates to:
  /// **'Unsalted Butter'**
  String get sample_manufacturing_butter_name;

  /// No description provided for @sample_manufacturing_sugar_name.
  ///
  /// In en, this message translates to:
  /// **'Refined White Sugar'**
  String get sample_manufacturing_sugar_name;

  /// No description provided for @sample_manufacturing_step1.
  ///
  /// In en, this message translates to:
  /// **'[timer:Industrial Creaming|240] Beat butter at medium-high speed until creamy and pale.'**
  String get sample_manufacturing_step1;

  /// No description provided for @sample_manufacturing_step2.
  ///
  /// In en, this message translates to:
  /// **'Sift flour with sugar and incorporate at low speed in 2 parts until combined without overworking.'**
  String get sample_manufacturing_step2;

  /// No description provided for @sample_manufacturing_step3.
  ///
  /// In en, this message translates to:
  /// **'[timer:Batch Baking|900] Portion 24 pieces of dough, arrange on baking sheet lined with parchment paper, and bake at 180°C.'**
  String get sample_manufacturing_step3;

  /// No description provided for @sample_manufacturing_badge.
  ///
  /// In en, this message translates to:
  /// **'Temporary Sample'**
  String get sample_manufacturing_badge;

  /// No description provided for @sample_manufacturing_banner_desc.
  ///
  /// In en, this message translates to:
  /// **'Temporary sample recipe for manufacturing & cost simulation (3 ingredients). It will not be saved permanently unless you choose to save it.'**
  String get sample_manufacturing_banner_desc;

  /// No description provided for @sample_manufacturing_save_btn.
  ///
  /// In en, this message translates to:
  /// **'Save as Real Recipe'**
  String get sample_manufacturing_save_btn;

  /// No description provided for @sample_manufacturing_dismiss_btn.
  ///
  /// In en, this message translates to:
  /// **'Dismiss Sample'**
  String get sample_manufacturing_dismiss_btn;

  /// No description provided for @sample_manufacturing_auto_removed.
  ///
  /// In en, this message translates to:
  /// **'Tutorial completed. Temporary sample recipe removed.'**
  String get sample_manufacturing_auto_removed;

  /// No description provided for @share_recipe_menu_title.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share_recipe_menu_title;

  /// No description provided for @share_recipe_bottom_sheet_title.
  ///
  /// In en, this message translates to:
  /// **'Share Recipe'**
  String get share_recipe_bottom_sheet_title;

  /// No description provided for @share_recipe_format_chefy_title.
  ///
  /// In en, this message translates to:
  /// **'Chef&Cost Recipe (.chefy)'**
  String get share_recipe_format_chefy_title;

  /// No description provided for @share_recipe_format_chefy_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Exchange file to open and import in Chef&Cost on another device'**
  String get share_recipe_format_chefy_subtitle;

  /// No description provided for @share_recipe_format_pdf_title.
  ///
  /// In en, this message translates to:
  /// **'PDF Recipe Sheet (.pdf)'**
  String get share_recipe_format_pdf_title;

  /// No description provided for @share_recipe_format_pdf_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Printable document with ingredients, costs and instructions'**
  String get share_recipe_format_pdf_subtitle;

  /// No description provided for @share_recipe_format_csv_title.
  ///
  /// In en, this message translates to:
  /// **'CSV Spreadsheet (.csv)'**
  String get share_recipe_format_csv_title;

  /// No description provided for @share_recipe_format_csv_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Spreadsheet for Excel or Google Sheets with ingredients and costs'**
  String get share_recipe_format_csv_subtitle;

  /// No description provided for @share_recipe_generating.
  ///
  /// In en, this message translates to:
  /// **'Generating file...'**
  String get share_recipe_generating;

  /// No description provided for @share_recipe_success.
  ///
  /// In en, this message translates to:
  /// **'Recipe shared successfully'**
  String get share_recipe_success;

  /// No description provided for @share_recipe_pdf_instructions_title.
  ///
  /// In en, this message translates to:
  /// **'Preparation Steps'**
  String get share_recipe_pdf_instructions_title;

  /// No description provided for @share_recipe_pdf_ingredients_title.
  ///
  /// In en, this message translates to:
  /// **'Ingredients & Cost'**
  String get share_recipe_pdf_ingredients_title;

  /// No description provided for @share_recipe_pdf_summary_title.
  ///
  /// In en, this message translates to:
  /// **'Financial Summary'**
  String get share_recipe_pdf_summary_title;

  /// No description provided for @share_recipe_pdf_cost_per_unit.
  ///
  /// In en, this message translates to:
  /// **'Cost/Unit'**
  String get share_recipe_pdf_cost_per_unit;

  /// No description provided for @share_recipe_pdf_amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get share_recipe_pdf_amount;

  /// No description provided for @share_recipe_pdf_unit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get share_recipe_pdf_unit;

  /// No description provided for @share_recipe_pdf_subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get share_recipe_pdf_subtotal;

  /// No description provided for @share_recipe_pdf_timers_title.
  ///
  /// In en, this message translates to:
  /// **'Kitchen Timers'**
  String get share_recipe_pdf_timers_title;

  /// No description provided for @share_recipe_pdf_footer.
  ///
  /// In en, this message translates to:
  /// **'Generated with Chef&Cost'**
  String get share_recipe_pdf_footer;

  /// No description provided for @share_recipe_with_cost.
  ///
  /// In en, this message translates to:
  /// **'With costs'**
  String get share_recipe_with_cost;

  /// No description provided for @share_recipe_without_cost.
  ///
  /// In en, this message translates to:
  /// **'Without costs (Kitchen)'**
  String get share_recipe_without_cost;

  /// No description provided for @share_recipe_cost_options_title.
  ///
  /// In en, this message translates to:
  /// **'Cost Options'**
  String get share_recipe_cost_options_title;

  /// No description provided for @share_recipe_format_pdf_subtitle_no_cost.
  ///
  /// In en, this message translates to:
  /// **'Kitchen sheet with ingredients, quantities and steps (no prices)'**
  String get share_recipe_format_pdf_subtitle_no_cost;

  /// No description provided for @share_recipe_format_csv_subtitle_no_cost.
  ///
  /// In en, this message translates to:
  /// **'Spreadsheet with ingredients, quantities and steps (no prices)'**
  String get share_recipe_format_csv_subtitle_no_cost;

  /// No description provided for @import_recipe_button.
  ///
  /// In en, this message translates to:
  /// **'Import Recipe'**
  String get import_recipe_button;

  /// No description provided for @import_recipe_dialog_title.
  ///
  /// In en, this message translates to:
  /// **'Import Recipe'**
  String get import_recipe_dialog_title;

  /// No description provided for @import_recipe_dialog_desc.
  ///
  /// In en, this message translates to:
  /// **'Do you want to import this recipe into your collection?'**
  String get import_recipe_dialog_desc;

  /// No description provided for @import_recipe_name_conflict_warning.
  ///
  /// In en, this message translates to:
  /// **'A recipe with this name already exists. It will be imported as \"{name}\".'**
  String import_recipe_name_conflict_warning(String name);

  /// No description provided for @import_recipe_success.
  ///
  /// In en, this message translates to:
  /// **'Recipe \"{name}\" imported successfully'**
  String import_recipe_success(String name);

  /// No description provided for @import_recipe_invalid_file.
  ///
  /// In en, this message translates to:
  /// **'The selected file is not a valid Chef&Cost recipe file'**
  String get import_recipe_invalid_file;

  /// No description provided for @import_recipe_ingredients_count.
  ///
  /// In en, this message translates to:
  /// **'{count} ingredients'**
  String import_recipe_ingredients_count(int count);

  /// No description provided for @import_recipe_steps_count.
  ///
  /// In en, this message translates to:
  /// **'{count} steps'**
  String import_recipe_steps_count(int count);

  /// No description provided for @import_recipe_portions.
  ///
  /// In en, this message translates to:
  /// **'Yield: {yield} {yieldName}'**
  String import_recipe_portions(String yield, String yieldName);

  /// No description provided for @import_recipe_confirm_btn.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get import_recipe_confirm_btn;

  /// No description provided for @import_recipe_open_now_action.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get import_recipe_open_now_action;

  /// No description provided for @category_all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get category_all;

  /// No description provided for @category_cocina.
  ///
  /// In en, this message translates to:
  /// **'Kitchen'**
  String get category_cocina;

  /// No description provided for @category_pasteleria.
  ///
  /// In en, this message translates to:
  /// **'Pastry'**
  String get category_pasteleria;

  /// No description provided for @category_cocteleria.
  ///
  /// In en, this message translates to:
  /// **'Cocktails'**
  String get category_cocteleria;

  /// No description provided for @category_label.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category_label;

  /// No description provided for @category_filter_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter by category'**
  String get category_filter_tooltip;

  /// No description provided for @groups_title.
  ///
  /// In en, this message translates to:
  /// **'Workspaces & Groups'**
  String get groups_title;

  /// No description provided for @group_default_name.
  ///
  /// In en, this message translates to:
  /// **'Main'**
  String get group_default_name;

  /// No description provided for @group_switcher_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Switch workspace'**
  String get group_switcher_tooltip;

  /// No description provided for @group_active_label.
  ///
  /// In en, this message translates to:
  /// **'Active Workspace'**
  String get group_active_label;

  /// No description provided for @group_add_new.
  ///
  /// In en, this message translates to:
  /// **'New Workspace'**
  String get group_add_new;

  /// No description provided for @group_edit.
  ///
  /// In en, this message translates to:
  /// **'Edit Workspace'**
  String get group_edit;

  /// No description provided for @group_name_label.
  ///
  /// In en, this message translates to:
  /// **'Workspace Name'**
  String get group_name_label;

  /// No description provided for @group_name_hint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Main Kitchen, Barú...'**
  String get group_name_hint;

  /// No description provided for @group_color_label.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get group_color_label;

  /// No description provided for @group_icon_label.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get group_icon_label;

  /// No description provided for @group_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete Workspace'**
  String get group_delete;

  /// No description provided for @group_delete_confirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this workspace?'**
  String get group_delete_confirm;

  /// No description provided for @group_delete_cannot_last.
  ///
  /// In en, this message translates to:
  /// **'You cannot delete the only remaining workspace.'**
  String get group_delete_cannot_last;

  /// No description provided for @group_switch_success.
  ///
  /// In en, this message translates to:
  /// **'Switched to {name}'**
  String group_switch_success(String name);

  /// No description provided for @group_all_workspaces.
  ///
  /// In en, this message translates to:
  /// **'All Workspaces'**
  String get group_all_workspaces;

  /// No description provided for @group_select_prompt.
  ///
  /// In en, this message translates to:
  /// **'Select a workspace to manage its recipes'**
  String get group_select_prompt;

  /// No description provided for @group_management_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage venues, kitchens and operational workspaces'**
  String get group_management_subtitle;

  /// No description provided for @group_toggle_visibility_hide.
  ///
  /// In en, this message translates to:
  /// **'Hide workspace'**
  String get group_toggle_visibility_hide;

  /// No description provided for @group_toggle_visibility_show.
  ///
  /// In en, this message translates to:
  /// **'Show workspace'**
  String get group_toggle_visibility_show;

  /// No description provided for @group_visible_count.
  ///
  /// In en, this message translates to:
  /// **'{visible}/{total} visible'**
  String group_visible_count(int visible, int total);

  /// No description provided for @settings_about_privacy_view_online.
  ///
  /// In en, this message translates to:
  /// **'View Online Privacy Policy'**
  String get settings_about_privacy_view_online;

  /// No description provided for @settings_about_privacy_delete_portal.
  ///
  /// In en, this message translates to:
  /// **'Web Account & Data Deletion Portal'**
  String get settings_about_privacy_delete_portal;

  /// No description provided for @cloud_sync_delete_account_btn.
  ///
  /// In en, this message translates to:
  /// **'Delete account & cloud data'**
  String get cloud_sync_delete_account_btn;

  /// No description provided for @cloud_sync_delete_account_title.
  ///
  /// In en, this message translates to:
  /// **'Delete account & data'**
  String get cloud_sync_delete_account_title;

  /// No description provided for @cloud_sync_delete_account_confirm_desc.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to permanently delete your account and all data synced to the cloud? This action will remove your recipes, ingredients, and backups from Firestore and cannot be undone. Recipes stored locally on this device will not be deleted.'**
  String get cloud_sync_delete_account_confirm_desc;

  /// No description provided for @cloud_sync_delete_account_password_prompt.
  ///
  /// In en, this message translates to:
  /// **'Enter your password to confirm deletion:'**
  String get cloud_sync_delete_account_password_prompt;

  /// No description provided for @cloud_sync_delete_account_confirm_btn.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete'**
  String get cloud_sync_delete_account_confirm_btn;

  /// No description provided for @cloud_sync_delete_account_deleting.
  ///
  /// In en, this message translates to:
  /// **'Deleting account and cloud data...'**
  String get cloud_sync_delete_account_deleting;

  /// No description provided for @cloud_sync_delete_account_success.
  ///
  /// In en, this message translates to:
  /// **'Account and cloud data successfully deleted.'**
  String get cloud_sync_delete_account_success;

  /// No description provided for @cloud_sync_delete_account_reauth_required.
  ///
  /// In en, this message translates to:
  /// **'Recent authentication required. Please sign in again and retry.'**
  String get cloud_sync_delete_account_reauth_required;

  /// No description provided for @cloud_sync_sign_in_canceled.
  ///
  /// In en, this message translates to:
  /// **'Sign-in was canceled.'**
  String get cloud_sync_sign_in_canceled;

  /// No description provided for @cloud_sync_error_network.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Please check your network and try again.'**
  String get cloud_sync_error_network;

  /// No description provided for @cloud_sync_error_drive_permission_denied.
  ///
  /// In en, this message translates to:
  /// **'Google Drive permission was denied. Please grant permission to back up your data.'**
  String get cloud_sync_error_drive_permission_denied;

  /// No description provided for @cloud_sync_revoke_google_btn.
  ///
  /// In en, this message translates to:
  /// **'Disconnect & Revoke Google Access'**
  String get cloud_sync_revoke_google_btn;

  /// No description provided for @cloud_sync_delete_cloud_data_btn.
  ///
  /// In en, this message translates to:
  /// **'Delete Cloud Data'**
  String get cloud_sync_delete_cloud_data_btn;

  /// No description provided for @cloud_sync_delete_cloud_data_confirm_title.
  ///
  /// In en, this message translates to:
  /// **'Delete All Cloud Data?'**
  String get cloud_sync_delete_cloud_data_confirm_title;

  /// No description provided for @cloud_sync_delete_cloud_data_confirm_desc.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete all recipes, ingredients, and units stored in Firestore. Local data on this device will not be deleted.'**
  String get cloud_sync_delete_cloud_data_confirm_desc;

  /// No description provided for @cloud_sync_delete_cloud_data_success.
  ///
  /// In en, this message translates to:
  /// **'Cloud data deleted successfully.'**
  String get cloud_sync_delete_cloud_data_success;

  /// No description provided for @cloud_sync_delete_all_backups_btn.
  ///
  /// In en, this message translates to:
  /// **'Delete All Backups'**
  String get cloud_sync_delete_all_backups_btn;

  /// No description provided for @cloud_sync_delete_all_backups_confirm_title.
  ///
  /// In en, this message translates to:
  /// **'Delete All Cloud Backups?'**
  String get cloud_sync_delete_all_backups_confirm_title;

  /// No description provided for @cloud_sync_delete_all_backups_confirm_desc.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete all backups from Google Drive? This action cannot be undone.'**
  String get cloud_sync_delete_all_backups_confirm_desc;

  /// No description provided for @cloud_sync_delete_all_backups_success.
  ///
  /// In en, this message translates to:
  /// **'All cloud backups have been deleted.'**
  String get cloud_sync_delete_all_backups_success;

  /// No description provided for @cloud_sync_account_management_title.
  ///
  /// In en, this message translates to:
  /// **'Account & Data Management'**
  String get cloud_sync_account_management_title;

  /// No description provided for @cloud_sync_terms_dialog_title.
  ///
  /// In en, this message translates to:
  /// **'Cloud Sync Terms & Privacy'**
  String get cloud_sync_terms_dialog_title;

  /// No description provided for @cloud_sync_terms_dialog_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Please review and accept how Chef&Cost syncs your data with Firebase and Google Drive before proceeding.'**
  String get cloud_sync_terms_dialog_subtitle;

  /// No description provided for @cloud_sync_terms_firestore_title.
  ///
  /// In en, this message translates to:
  /// **'Google Firebase Firestore'**
  String get cloud_sync_terms_firestore_title;

  /// No description provided for @cloud_sync_terms_firestore_desc.
  ///
  /// In en, this message translates to:
  /// **'Synchronizes your recipes, ingredient costs, and settings in real-time across your authorized devices.'**
  String get cloud_sync_terms_firestore_desc;

  /// No description provided for @cloud_sync_terms_drive_title.
  ///
  /// In en, this message translates to:
  /// **'Google Drive (AppData)'**
  String get cloud_sync_terms_drive_title;

  /// No description provided for @cloud_sync_terms_drive_desc.
  ///
  /// In en, this message translates to:
  /// **'Uploads database backups strictly to Chef&Cost\'s hidden application folder. We cannot access or see any of your personal Google Drive files.'**
  String get cloud_sync_terms_drive_desc;

  /// No description provided for @cloud_sync_terms_privacy_title.
  ///
  /// In en, this message translates to:
  /// **'100% Data Ownership & Privacy'**
  String get cloud_sync_terms_privacy_title;

  /// No description provided for @cloud_sync_terms_privacy_desc.
  ///
  /// In en, this message translates to:
  /// **'Your recipes, yields, and business financial figures belong exclusively to you. Your data is never sold, shared, or mined for third parties.'**
  String get cloud_sync_terms_privacy_desc;

  /// No description provided for @cloud_sync_terms_control_title.
  ///
  /// In en, this message translates to:
  /// **'Full Revocation & Deletion Rights'**
  String get cloud_sync_terms_control_title;

  /// No description provided for @cloud_sync_terms_control_desc.
  ///
  /// In en, this message translates to:
  /// **'You can disconnect your account, revoke Google authorization, or delete all cloud-stored data permanently at any time.'**
  String get cloud_sync_terms_control_desc;

  /// No description provided for @cloud_sync_terms_view_privacy.
  ///
  /// In en, this message translates to:
  /// **'Read Full Privacy Policy online'**
  String get cloud_sync_terms_view_privacy;

  /// No description provided for @cloud_sync_terms_accept_btn.
  ///
  /// In en, this message translates to:
  /// **'Accept & Continue'**
  String get cloud_sync_terms_accept_btn;

  /// No description provided for @cloud_sync_terms_decline_btn.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get cloud_sync_terms_decline_btn;

  /// No description provided for @cloud_sync_terms_banner_unaccepted.
  ///
  /// In en, this message translates to:
  /// **'Cloud Terms & Privacy must be accepted before syncing with Firebase or Google Drive.'**
  String get cloud_sync_terms_banner_unaccepted;

  /// No description provided for @cloud_sync_terms_accepted_badge.
  ///
  /// In en, this message translates to:
  /// **'Cloud Terms & Privacy Policy Accepted'**
  String get cloud_sync_terms_accepted_badge;

  /// No description provided for @cloud_sync_terms_review_btn.
  ///
  /// In en, this message translates to:
  /// **'Review Terms'**
  String get cloud_sync_terms_review_btn;

  /// No description provided for @cloud_sync_terms_required_warning.
  ///
  /// In en, this message translates to:
  /// **'You must accept the terms of service and privacy policy to connect to cloud services.'**
  String get cloud_sync_terms_required_warning;

  /// No description provided for @cloud_sync_in_progress.
  ///
  /// In en, this message translates to:
  /// **'Syncing in background...'**
  String get cloud_sync_in_progress;

  /// No description provided for @cloud_sync_error_prefix.
  ///
  /// In en, this message translates to:
  /// **'Sync error:'**
  String get cloud_sync_error_prefix;

  /// No description provided for @ad_free_pass_btn_label.
  ///
  /// In en, this message translates to:
  /// **'Ad-Free Pass'**
  String get ad_free_pass_btn_label;

  /// No description provided for @ad_free_pass_btn_label_8h.
  ///
  /// In en, this message translates to:
  /// **'Ad-Free (8h)'**
  String get ad_free_pass_btn_label_8h;

  /// Label for active ad-free pass remaining time badge
  ///
  /// In en, this message translates to:
  /// **'{time} ad-free'**
  String ad_free_pass_active_badge(String time);

  /// No description provided for @ad_free_pass_unlocked_success.
  ///
  /// In en, this message translates to:
  /// **'8-hour ad-free pass activated! Enjoy uninterrupted cooking.'**
  String get ad_free_pass_unlocked_success;

  /// No description provided for @ad_free_pass_load_error.
  ///
  /// In en, this message translates to:
  /// **'Unable to load rewarded ad. Please try again later.'**
  String get ad_free_pass_load_error;

  /// No description provided for @ad_free_pass_loading.
  ///
  /// In en, this message translates to:
  /// **'Loading ad...'**
  String get ad_free_pass_loading;

  /// No description provided for @cloud_sync_subscription_required.
  ///
  /// In en, this message translates to:
  /// **'Cloud synchronization and backups require an active Cloud Sync subscription.'**
  String get cloud_sync_subscription_required;

  /// No description provided for @cloud_sync_subscription_monthly.
  ///
  /// In en, this message translates to:
  /// **'Cloud Sync Monthly (\$1.99/mo)'**
  String get cloud_sync_subscription_monthly;

  /// No description provided for @cloud_sync_subscription_annual.
  ///
  /// In en, this message translates to:
  /// **'Cloud Sync Annual (\$14.99/yr)'**
  String get cloud_sync_subscription_annual;

  /// No description provided for @ad_sponsored_recipe.
  ///
  /// In en, this message translates to:
  /// **'Sponsored Recipe'**
  String get ad_sponsored_recipe;

  /// No description provided for @ad_sponsored_ingredient.
  ///
  /// In en, this message translates to:
  /// **'Sponsored Ingredient'**
  String get ad_sponsored_ingredient;

  /// No description provided for @ad_badge_label.
  ///
  /// In en, this message translates to:
  /// **'AD'**
  String get ad_badge_label;

  /// No description provided for @ad_card_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Chef&Cost • Watch pass to remove'**
  String get ad_card_subtitle;

  /// No description provided for @ad_free_pass_button.
  ///
  /// In en, this message translates to:
  /// **'8h Ad-Free'**
  String get ad_free_pass_button;

  /// No description provided for @ad_free_pass_watch_prompt.
  ///
  /// In en, this message translates to:
  /// **'Watch a short video to disable ads for 8 hours'**
  String get ad_free_pass_watch_prompt;

  /// Label for active ad-free pass remaining time badge
  ///
  /// In en, this message translates to:
  /// **'Ad-free: {time} left'**
  String ad_free_pass_active(String time);

  /// No description provided for @ad_free_pass_unlocked_snackbar.
  ///
  /// In en, this message translates to:
  /// **'Ads disabled for the next 8 hours!'**
  String get ad_free_pass_unlocked_snackbar;

  /// No description provided for @ad_free_pass_error_snackbar.
  ///
  /// In en, this message translates to:
  /// **'Could not load video ad. Please try again later.'**
  String get ad_free_pass_error_snackbar;

  /// No description provided for @ad_sponsored_label.
  ///
  /// In en, this message translates to:
  /// **'Sponsored'**
  String get ad_sponsored_label;

  /// No description provided for @subscription_card_title.
  ///
  /// In en, this message translates to:
  /// **'Cloud Sync & Ad-Free Plan'**
  String get subscription_card_title;

  /// No description provided for @subscription_card_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock automatic multi-device cloud backup and remove all ads permanently.'**
  String get subscription_card_subtitle;

  /// No description provided for @subscription_benefit_cloud.
  ///
  /// In en, this message translates to:
  /// **'Real-time Cloud Backup & Multi-Device Sync'**
  String get subscription_benefit_cloud;

  /// No description provided for @subscription_benefit_ad_free.
  ///
  /// In en, this message translates to:
  /// **'100% Permanent Ad Removal'**
  String get subscription_benefit_ad_free;

  /// No description provided for @subscription_monthly_title.
  ///
  /// In en, this message translates to:
  /// **'Monthly Plan'**
  String get subscription_monthly_title;

  /// No description provided for @subscription_monthly_price.
  ///
  /// In en, this message translates to:
  /// **'\$1.99 / month'**
  String get subscription_monthly_price;

  /// No description provided for @subscription_monthly_btn.
  ///
  /// In en, this message translates to:
  /// **'Subscribe \$1.99/mo'**
  String get subscription_monthly_btn;

  /// No description provided for @subscription_annual_title.
  ///
  /// In en, this message translates to:
  /// **'Annual Plan'**
  String get subscription_annual_title;

  /// No description provided for @subscription_annual_price.
  ///
  /// In en, this message translates to:
  /// **'\$14.99 / year'**
  String get subscription_annual_price;

  /// No description provided for @subscription_annual_btn.
  ///
  /// In en, this message translates to:
  /// **'Subscribe \$14.99/yr'**
  String get subscription_annual_btn;

  /// No description provided for @subscription_annual_savings_badge.
  ///
  /// In en, this message translates to:
  /// **'Save 37% • Best Value'**
  String get subscription_annual_savings_badge;

  /// No description provided for @subscription_restore_btn.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get subscription_restore_btn;

  /// No description provided for @subscription_active_badge.
  ///
  /// In en, this message translates to:
  /// **'Premium Active'**
  String get subscription_active_badge;

  /// No description provided for @subscription_active_plan_monthly.
  ///
  /// In en, this message translates to:
  /// **'Active Plan: Monthly (\$1.99/mo) • Cloud Sync & Ad-Free'**
  String get subscription_active_plan_monthly;

  /// No description provided for @subscription_active_plan_annual.
  ///
  /// In en, this message translates to:
  /// **'Active Plan: Annual (\$14.99/yr) • Cloud Sync & Ad-Free'**
  String get subscription_active_plan_annual;

  /// No description provided for @subscription_active_plan_lifetime.
  ///
  /// In en, this message translates to:
  /// **'Active Plan: Lifetime Pass (VIP) • Cloud Sync & Ad-Free'**
  String get subscription_active_plan_lifetime;

  /// No description provided for @cloud_sync_copy_uid.
  ///
  /// In en, this message translates to:
  /// **'Copy UID'**
  String get cloud_sync_copy_uid;

  /// No description provided for @cloud_sync_uid_copied.
  ///
  /// In en, this message translates to:
  /// **'User UID copied to clipboard!'**
  String get cloud_sync_uid_copied;

  /// No description provided for @subscription_activated_success.
  ///
  /// In en, this message translates to:
  /// **'Subscription activated! Cloud Sync and permanent ad removal unlocked.'**
  String get subscription_activated_success;

  /// No description provided for @subscription_restored_success.
  ///
  /// In en, this message translates to:
  /// **'Purchases restored successfully.'**
  String get subscription_restored_success;

  /// No description provided for @subscription_restore_none_found.
  ///
  /// In en, this message translates to:
  /// **'No previous active purchases found to restore.'**
  String get subscription_restore_none_found;

  /// No description provided for @subscription_purchase_canceled.
  ///
  /// In en, this message translates to:
  /// **'Purchase was canceled.'**
  String get subscription_purchase_canceled;

  /// No description provided for @subscription_store_unavailable.
  ///
  /// In en, this message translates to:
  /// **'Store is currently unavailable. Please try again later.'**
  String get subscription_store_unavailable;

  /// No description provided for @ad_free_popup_title.
  ///
  /// In en, this message translates to:
  /// **'8-Hour Ad-Free Pass'**
  String get ad_free_popup_title;

  /// No description provided for @ad_free_popup_description.
  ///
  /// In en, this message translates to:
  /// **'Watch a short rewarded video to disable all banners and inline ads across Chef&Cost for the next 8 hours.'**
  String get ad_free_popup_description;

  /// No description provided for @ad_free_popup_watch_btn.
  ///
  /// In en, this message translates to:
  /// **'Watch Ad to Disable Ads for 8 Hours'**
  String get ad_free_popup_watch_btn;

  /// No description provided for @ad_free_popup_active_title.
  ///
  /// In en, this message translates to:
  /// **'Ad-Free Pass Active'**
  String get ad_free_popup_active_title;

  /// No description provided for @ad_free_popup_active_subtitle.
  ///
  /// In en, this message translates to:
  /// **'All ads are currently hidden across the app.'**
  String get ad_free_popup_active_subtitle;

  /// No description provided for @ad_free_popup_remaining_time.
  ///
  /// In en, this message translates to:
  /// **'Remaining time: {time}'**
  String ad_free_popup_remaining_time(String time);

  /// No description provided for @ad_free_popup_extend_btn.
  ///
  /// In en, this message translates to:
  /// **'Watch Another Ad (Reset to 8h)'**
  String get ad_free_popup_extend_btn;

  /// No description provided for @ad_free_popup_upgrade_divider.
  ///
  /// In en, this message translates to:
  /// **'Want permanent ad removal + Cloud Sync?'**
  String get ad_free_popup_upgrade_divider;

  /// No description provided for @tutorial_ingredients_filter_title.
  ///
  /// In en, this message translates to:
  /// **'Category Filters & Quick Search'**
  String get tutorial_ingredients_filter_title;

  /// No description provided for @tutorial_ingredients_filter_desc.
  ///
  /// In en, this message translates to:
  /// **'Filter your ingredient catalog between Solids, Liquids, and Pieces to find supplies in seconds.'**
  String get tutorial_ingredients_filter_desc;

  /// No description provided for @tutorial_ingredients_filter_hint.
  ///
  /// In en, this message translates to:
  /// **'Tip: Searching for an ingredient that doesn\'t exist yet lets you create it directly from the search results!'**
  String get tutorial_ingredients_filter_hint;

  /// No description provided for @tutorial_ingredients_item_title.
  ///
  /// In en, this message translates to:
  /// **'Unit Cost & Global Updates'**
  String get tutorial_ingredients_item_title;

  /// No description provided for @tutorial_ingredients_item_desc.
  ///
  /// In en, this message translates to:
  /// **'Each ingredient shows its purchase price, base quantity, and unit. Tap any item to edit its details or compare and merge duplicates.'**
  String get tutorial_ingredients_item_desc;

  /// No description provided for @tutorial_ingredients_item_hint.
  ///
  /// In en, this message translates to:
  /// **'Smart costing: Updating an ingredient\'s cost here automatically recalculates the cost and profit of every recipe that uses it.'**
  String get tutorial_ingredients_item_hint;

  /// No description provided for @tutorial_ingredient_editor_form_title.
  ///
  /// In en, this message translates to:
  /// **'Purchase Cost & Base Unit'**
  String get tutorial_ingredient_editor_form_title;

  /// No description provided for @tutorial_ingredient_editor_form_desc.
  ///
  /// In en, this message translates to:
  /// **'Enter how much you pay for a specific quantity and measurement unit. Saving updates every recipe that uses this ingredient.'**
  String get tutorial_ingredient_editor_form_desc;

  /// No description provided for @tutorial_ingredient_editor_form_hint.
  ///
  /// In en, this message translates to:
  /// **'Tip: If you switch between compatible units (like grams to kilograms), linked recipes convert their amounts automatically.'**
  String get tutorial_ingredient_editor_form_hint;

  /// No description provided for @tutorial_ingredient_editor_compare_title.
  ///
  /// In en, this message translates to:
  /// **'Compare Prices & Merge Duplicates'**
  String get tutorial_ingredient_editor_compare_title;

  /// No description provided for @tutorial_ingredient_editor_compare_desc.
  ///
  /// In en, this message translates to:
  /// **'Similar ingredients in your catalog appear here automatically. Tap Compare to see normalized unit prices side-by-side and find which option is cheaper.'**
  String get tutorial_ingredient_editor_compare_desc;

  /// No description provided for @tutorial_ingredient_editor_compare_hint.
  ///
  /// In en, this message translates to:
  /// **'Clean catalog: In the comparison screen, select the best ingredient and tap Merge to unify duplicates across all your recipes.'**
  String get tutorial_ingredient_editor_compare_hint;

  /// No description provided for @offline_ad_pro_title.
  ///
  /// In en, this message translates to:
  /// **'Chef&Cost Cloud Sync & Pro'**
  String get offline_ad_pro_title;

  /// No description provided for @offline_ad_pro_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Sync recipes across devices & remove all ads permanently'**
  String get offline_ad_pro_subtitle;

  /// No description provided for @offline_ad_costing_title.
  ///
  /// In en, this message translates to:
  /// **'Protect Your Kitchen Margins'**
  String get offline_ad_costing_title;

  /// No description provided for @offline_ad_costing_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Pro for real-time cloud backup & zero ads'**
  String get offline_ad_costing_subtitle;

  /// No description provided for @offline_ad_pass_title.
  ///
  /// In en, this message translates to:
  /// **'Want 8 Hours Without Ads?'**
  String get offline_ad_pass_title;

  /// No description provided for @offline_ad_pass_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Connect to the internet to watch 1 short video or upgrade to Pro'**
  String get offline_ad_pass_subtitle;

  /// No description provided for @offline_ad_cta.
  ///
  /// In en, this message translates to:
  /// **'Go Ad-Free'**
  String get offline_ad_cta;

  /// No description provided for @timer_finished_notification_title.
  ///
  /// In en, this message translates to:
  /// **'Timer Finished!'**
  String get timer_finished_notification_title;

  /// No description provided for @timer_finished_notification_body.
  ///
  /// In en, this message translates to:
  /// **'{name} finished at {time}.'**
  String timer_finished_notification_body(String name, String time);

  /// No description provided for @delete_account_send_email.
  ///
  /// In en, this message translates to:
  /// **'Send Deletion Request Email'**
  String get delete_account_send_email;

  /// No description provided for @delete_account_back_to_home.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get delete_account_back_to_home;

  /// No description provided for @privacy_policy_email_button.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get privacy_policy_email_button;

  /// No description provided for @recipe_list_error_scaling.
  ///
  /// In en, this message translates to:
  /// **'Error scaling recipe: {error}'**
  String recipe_list_error_scaling(String error);

  /// No description provided for @common_error_with_details.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String common_error_with_details(String error);

  /// No description provided for @privacy_policy_compliance_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Google Play Store Compliance • Package: com.chefandcost.app'**
  String get privacy_policy_compliance_subtitle;

  /// No description provided for @privacy_policy_delete_desc.
  ///
  /// In en, this message translates to:
  /// **'You have full control over your data. You can delete your account and all associated cloud backups directly from the app or via our web portal.'**
  String get privacy_policy_delete_desc;

  /// No description provided for @delete_account_policy_title.
  ///
  /// In en, this message translates to:
  /// **'Data Deletion Policy'**
  String get delete_account_policy_title;

  /// No description provided for @delete_account_current_account.
  ///
  /// In en, this message translates to:
  /// **'Current Account: {account}'**
  String delete_account_current_account(String account);

  /// No description provided for @delete_account_signed_in_fallback.
  ///
  /// In en, this message translates to:
  /// **'Signed In'**
  String get delete_account_signed_in_fallback;

  /// No description provided for @delete_account_email_request_title.
  ///
  /// In en, this message translates to:
  /// **'Request Account & Data Deletion via Email'**
  String get delete_account_email_request_title;

  /// No description provided for @delete_account_email_request_desc.
  ///
  /// In en, this message translates to:
  /// **'If you uninstalled the application or cannot access your device, you can send an automated email request to our support team. We will permanently delete your authentication record and all synced cloud Firestore documents within 48 hours.'**
  String get delete_account_email_request_desc;

  /// No description provided for @compare_per_quantity.
  ///
  /// In en, this message translates to:
  /// **'per {quantity} {unit}'**
  String compare_per_quantity(String quantity, String unit);

  /// No description provided for @settings_about_channel_alpha.
  ///
  /// In en, this message translates to:
  /// **'Alpha Channel'**
  String get settings_about_channel_alpha;

  /// No description provided for @mold_calc_title.
  ///
  /// In en, this message translates to:
  /// **'Mold & Pan Calculator'**
  String get mold_calc_title;

  /// No description provided for @mold_calc_short_title.
  ///
  /// In en, this message translates to:
  /// **'Mold'**
  String get mold_calc_short_title;

  /// No description provided for @mold_calc_desc.
  ///
  /// In en, this message translates to:
  /// **'Scale recipes across pans, solve equivalent dimensions, and optimize portion yields.'**
  String get mold_calc_desc;

  /// No description provided for @mold_calc_tab_scale.
  ///
  /// In en, this message translates to:
  /// **'Scale & Convert'**
  String get mold_calc_tab_scale;

  /// No description provided for @mold_calc_tab_portion.
  ///
  /// In en, this message translates to:
  /// **'Portion & Yield'**
  String get mold_calc_tab_portion;

  /// No description provided for @mold_calc_source_mold.
  ///
  /// In en, this message translates to:
  /// **'Source Mold'**
  String get mold_calc_source_mold;

  /// No description provided for @mold_calc_target_mold.
  ///
  /// In en, this message translates to:
  /// **'Target Mold'**
  String get mold_calc_target_mold;

  /// No description provided for @mold_calc_swap_molds.
  ///
  /// In en, this message translates to:
  /// **'Swap source and target'**
  String get mold_calc_swap_molds;

  /// No description provided for @mold_calc_reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get mold_calc_reset;

  /// No description provided for @mold_calc_presets.
  ///
  /// In en, this message translates to:
  /// **'Presets'**
  String get mold_calc_presets;

  /// No description provided for @mold_calc_save_custom.
  ///
  /// In en, this message translates to:
  /// **'Save custom mold'**
  String get mold_calc_save_custom;

  /// No description provided for @mold_calc_delete_custom.
  ///
  /// In en, this message translates to:
  /// **'Delete custom mold'**
  String get mold_calc_delete_custom;

  /// No description provided for @mold_calc_custom_name_hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Grandma\'s Bundt 23 cm'**
  String get mold_calc_custom_name_hint;

  /// No description provided for @mold_calc_custom_saved_toast.
  ///
  /// In en, this message translates to:
  /// **'Custom mold saved'**
  String get mold_calc_custom_saved_toast;

  /// No description provided for @mold_calc_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get mold_calc_cancel;

  /// No description provided for @mold_calc_save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get mold_calc_save;

  /// No description provided for @mold_calc_select_preset.
  ///
  /// In en, this message translates to:
  /// **'Select Mold Preset'**
  String get mold_calc_select_preset;

  /// No description provided for @mold_calc_shape_cylinder.
  ///
  /// In en, this message translates to:
  /// **'Round / Cylinder'**
  String get mold_calc_shape_cylinder;

  /// No description provided for @mold_calc_shape_square.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get mold_calc_shape_square;

  /// No description provided for @mold_calc_shape_rectangular.
  ///
  /// In en, this message translates to:
  /// **'Rectangular / Sheet'**
  String get mold_calc_shape_rectangular;

  /// No description provided for @mold_calc_shape_frustum.
  ///
  /// In en, this message translates to:
  /// **'Round Tapered / Cone'**
  String get mold_calc_shape_frustum;

  /// No description provided for @mold_calc_shape_rect_frustum.
  ///
  /// In en, this message translates to:
  /// **'Tapered Loaf / Budinera'**
  String get mold_calc_shape_rect_frustum;

  /// No description provided for @mold_calc_shape_v_channel.
  ///
  /// In en, this message translates to:
  /// **'V-Channel Trough'**
  String get mold_calc_shape_v_channel;

  /// No description provided for @mold_calc_shape_annular.
  ///
  /// In en, this message translates to:
  /// **'Tube / Savarin / Bundt'**
  String get mold_calc_shape_annular;

  /// No description provided for @mold_calc_shape_spherical_cap.
  ///
  /// In en, this message translates to:
  /// **'Dome / Hemisphere'**
  String get mold_calc_shape_spherical_cap;

  /// No description provided for @mold_calc_shape_u_channel.
  ///
  /// In en, this message translates to:
  /// **'U-Channel / Half-Cylinder'**
  String get mold_calc_shape_u_channel;

  /// No description provided for @mold_calc_shape_polygon.
  ///
  /// In en, this message translates to:
  /// **'Regular Polygon'**
  String get mold_calc_shape_polygon;

  /// No description provided for @mold_calc_shape_heart.
  ///
  /// In en, this message translates to:
  /// **'Heart / Petal'**
  String get mold_calc_shape_heart;

  /// No description provided for @mold_calc_shape_water_displacement.
  ///
  /// In en, this message translates to:
  /// **'Water Displacement (Custom)'**
  String get mold_calc_shape_water_displacement;

  /// No description provided for @mold_calc_shape_multi_cavity.
  ///
  /// In en, this message translates to:
  /// **'Multi-Cavity Tray'**
  String get mold_calc_shape_multi_cavity;

  /// No description provided for @mold_calc_dim_diameter.
  ///
  /// In en, this message translates to:
  /// **'Diameter (cm)'**
  String get mold_calc_dim_diameter;

  /// No description provided for @mold_calc_dim_bottom_diameter.
  ///
  /// In en, this message translates to:
  /// **'Bottom Ø (cm)'**
  String get mold_calc_dim_bottom_diameter;

  /// No description provided for @mold_calc_dim_top_diameter.
  ///
  /// In en, this message translates to:
  /// **'Top Ø (cm)'**
  String get mold_calc_dim_top_diameter;

  /// No description provided for @mold_calc_dim_side.
  ///
  /// In en, this message translates to:
  /// **'Side (cm)'**
  String get mold_calc_dim_side;

  /// No description provided for @mold_calc_dim_length.
  ///
  /// In en, this message translates to:
  /// **'Length (cm)'**
  String get mold_calc_dim_length;

  /// No description provided for @mold_calc_dim_width.
  ///
  /// In en, this message translates to:
  /// **'Width (cm)'**
  String get mold_calc_dim_width;

  /// No description provided for @mold_calc_dim_bottom_length.
  ///
  /// In en, this message translates to:
  /// **'Bottom Length (cm)'**
  String get mold_calc_dim_bottom_length;

  /// No description provided for @mold_calc_dim_bottom_width.
  ///
  /// In en, this message translates to:
  /// **'Bottom Width (cm)'**
  String get mold_calc_dim_bottom_width;

  /// No description provided for @mold_calc_dim_top_length.
  ///
  /// In en, this message translates to:
  /// **'Top Length (cm)'**
  String get mold_calc_dim_top_length;

  /// No description provided for @mold_calc_dim_top_width.
  ///
  /// In en, this message translates to:
  /// **'Top Width (cm)'**
  String get mold_calc_dim_top_width;

  /// No description provided for @mold_calc_dim_height.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get mold_calc_dim_height;

  /// No description provided for @mold_calc_dim_slant_height.
  ///
  /// In en, this message translates to:
  /// **'Slant Height (cm)'**
  String get mold_calc_dim_slant_height;

  /// No description provided for @mold_calc_use_slant_height.
  ///
  /// In en, this message translates to:
  /// **'Enter slant height'**
  String get mold_calc_use_slant_height;

  /// No description provided for @mold_calc_dim_tube_bottom.
  ///
  /// In en, this message translates to:
  /// **'Tube Bottom Ø (cm)'**
  String get mold_calc_dim_tube_bottom;

  /// No description provided for @mold_calc_dim_tube_top.
  ///
  /// In en, this message translates to:
  /// **'Tube Top Ø (cm)'**
  String get mold_calc_dim_tube_top;

  /// No description provided for @mold_calc_dim_tube_height.
  ///
  /// In en, this message translates to:
  /// **'Tube Height (cm)'**
  String get mold_calc_dim_tube_height;

  /// No description provided for @mold_calc_dim_fluting.
  ///
  /// In en, this message translates to:
  /// **'Fluting Relief (η)'**
  String get mold_calc_dim_fluting;

  /// No description provided for @mold_calc_dim_sides_n.
  ///
  /// In en, this message translates to:
  /// **'Sides (n)'**
  String get mold_calc_dim_sides_n;

  /// No description provided for @mold_calc_dim_shape_factor.
  ///
  /// In en, this message translates to:
  /// **'Shape Factor'**
  String get mold_calc_dim_shape_factor;

  /// No description provided for @mold_calc_dim_measured_ml.
  ///
  /// In en, this message translates to:
  /// **'Measured Volume (ml)'**
  String get mold_calc_dim_measured_ml;

  /// No description provided for @mold_calc_dim_fill_curve.
  ///
  /// In en, this message translates to:
  /// **'Fill Curve Exponent'**
  String get mold_calc_dim_fill_curve;

  /// No description provided for @mold_calc_dim_cavities.
  ///
  /// In en, this message translates to:
  /// **'Cavities (N)'**
  String get mold_calc_dim_cavities;

  /// No description provided for @mold_calc_multi_cavity_toggle.
  ///
  /// In en, this message translates to:
  /// **'Multi-cavity tray'**
  String get mold_calc_multi_cavity_toggle;

  /// No description provided for @mold_calc_cavity_shape.
  ///
  /// In en, this message translates to:
  /// **'Cavity Shape'**
  String get mold_calc_cavity_shape;

  /// No description provided for @mold_calc_cat_round.
  ///
  /// In en, this message translates to:
  /// **'Round Cake Pans'**
  String get mold_calc_cat_round;

  /// No description provided for @mold_calc_cat_square.
  ///
  /// In en, this message translates to:
  /// **'Square Pans'**
  String get mold_calc_cat_square;

  /// No description provided for @mold_calc_cat_gn_sheet.
  ///
  /// In en, this message translates to:
  /// **'Gastronorm & Sheet Pans'**
  String get mold_calc_cat_gn_sheet;

  /// No description provided for @mold_calc_cat_loaf.
  ///
  /// In en, this message translates to:
  /// **'Loaf & Budineras'**
  String get mold_calc_cat_loaf;

  /// No description provided for @mold_calc_cat_tube_bundt.
  ///
  /// In en, this message translates to:
  /// **'Tube, Savarin & Bundt'**
  String get mold_calc_cat_tube_bundt;

  /// No description provided for @mold_calc_cat_tart.
  ///
  /// In en, this message translates to:
  /// **'Tart Rings'**
  String get mold_calc_cat_tart;

  /// No description provided for @mold_calc_cat_custom.
  ///
  /// In en, this message translates to:
  /// **'Custom Molds'**
  String get mold_calc_cat_custom;

  /// No description provided for @mold_calc_fill_profile_label.
  ///
  /// In en, this message translates to:
  /// **'Batter / Fill Type'**
  String get mold_calc_fill_profile_label;

  /// No description provided for @mold_calc_fill_ratio_label.
  ///
  /// In en, this message translates to:
  /// **'Fill Level: {percent}%'**
  String mold_calc_fill_ratio_label(String percent);

  /// No description provided for @mold_calc_link_fill_profiles.
  ///
  /// In en, this message translates to:
  /// **'Sync fill profile'**
  String get mold_calc_link_fill_profiles;

  /// No description provided for @mold_calc_fill_chiffon.
  ///
  /// In en, this message translates to:
  /// **'Chiffon / Sponge (62%)'**
  String get mold_calc_fill_chiffon;

  /// No description provided for @mold_calc_fill_butter.
  ///
  /// In en, this message translates to:
  /// **'Butter / Pound Cake (72%)'**
  String get mold_calc_fill_butter;

  /// No description provided for @mold_calc_fill_brownie.
  ///
  /// In en, this message translates to:
  /// **'Brownie / Cheesecake / Tart (88%)'**
  String get mold_calc_fill_brownie;

  /// No description provided for @mold_calc_fill_mousse.
  ///
  /// In en, this message translates to:
  /// **'Mousse / Entremet / Gelatin (98%)'**
  String get mold_calc_fill_mousse;

  /// No description provided for @mold_calc_fill_custom.
  ///
  /// In en, this message translates to:
  /// **'Custom Fill %'**
  String get mold_calc_fill_custom;

  /// No description provided for @mold_calc_equiv_toggle.
  ///
  /// In en, this message translates to:
  /// **'Find Equivalent Dimension'**
  String get mold_calc_equiv_toggle;

  /// No description provided for @mold_calc_equiv_solve_primary.
  ///
  /// In en, this message translates to:
  /// **'Solve Width / Ø'**
  String get mold_calc_equiv_solve_primary;

  /// No description provided for @mold_calc_equiv_solve_height.
  ///
  /// In en, this message translates to:
  /// **'Solve Height'**
  String get mold_calc_equiv_solve_height;

  /// No description provided for @mold_calc_equiv_result_title.
  ///
  /// In en, this message translates to:
  /// **'Equivalent Dimension Found'**
  String get mold_calc_equiv_result_title;

  /// No description provided for @mold_calc_equiv_result_desc.
  ///
  /// In en, this message translates to:
  /// **'Solved dimension: {value} cm → achieves {volume} ml (1.00×)'**
  String mold_calc_equiv_result_desc(String value, String volume);

  /// No description provided for @mold_calc_equiv_apply_btn.
  ///
  /// In en, this message translates to:
  /// **'Apply to Target'**
  String get mold_calc_equiv_apply_btn;

  /// No description provided for @mold_calc_equiv_no_solution.
  ///
  /// In en, this message translates to:
  /// **'Target volume cannot be matched with the current constraints.'**
  String get mold_calc_equiv_no_solution;

  /// No description provided for @mold_calc_summary_title.
  ///
  /// In en, this message translates to:
  /// **'Scaling Summary'**
  String get mold_calc_summary_title;

  /// No description provided for @mold_calc_factor_kv.
  ///
  /// In en, this message translates to:
  /// **'Volume Factor (k_V)'**
  String get mold_calc_factor_kv;

  /// No description provided for @mold_calc_factor_ka.
  ///
  /// In en, this message translates to:
  /// **'Area Factor (k_A)'**
  String get mold_calc_factor_ka;

  /// No description provided for @mold_calc_effective_volume.
  ///
  /// In en, this message translates to:
  /// **'Effective Volume'**
  String get mold_calc_effective_volume;

  /// No description provided for @mold_calc_fill_height.
  ///
  /// In en, this message translates to:
  /// **'Fill Height'**
  String get mold_calc_fill_height;

  /// No description provided for @mold_calc_depth_ratio.
  ///
  /// In en, this message translates to:
  /// **'Depth Ratio'**
  String get mold_calc_depth_ratio;

  /// No description provided for @mold_calc_leftover_batter.
  ///
  /// In en, this message translates to:
  /// **'Leftover Batter (1× recipe)'**
  String get mold_calc_leftover_batter;

  /// No description provided for @mold_calc_extra_batter_needed.
  ///
  /// In en, this message translates to:
  /// **'Extra Batter Needed (1× recipe)'**
  String get mold_calc_extra_batter_needed;

  /// No description provided for @mold_calc_exact_match.
  ///
  /// In en, this message translates to:
  /// **'Exact volume match'**
  String get mold_calc_exact_match;

  /// No description provided for @mold_calc_unscaled_fill.
  ///
  /// In en, this message translates to:
  /// **'Unscaled 1× fill in target: {height} cm ({percent}%)'**
  String mold_calc_unscaled_fill(String height, String percent);

  /// No description provided for @mold_calc_overflows_target.
  ///
  /// In en, this message translates to:
  /// **'1× recipe overflows the target mold!'**
  String get mold_calc_overflows_target;

  /// No description provided for @mold_calc_apply_to_recipe.
  ///
  /// In en, this message translates to:
  /// **'Apply to Recipe'**
  String get mold_calc_apply_to_recipe;

  /// No description provided for @mold_calc_select_recipe_title.
  ///
  /// In en, this message translates to:
  /// **'Select Recipe to Scale'**
  String get mold_calc_select_recipe_title;

  /// No description provided for @mold_calc_no_recipes_copy_msg.
  ///
  /// In en, this message translates to:
  /// **'No saved recipes found. Copy the scale factor to use it anywhere.'**
  String get mold_calc_no_recipes_copy_msg;

  /// No description provided for @mold_calc_copy_factor.
  ///
  /// In en, this message translates to:
  /// **'Copy Factor'**
  String get mold_calc_copy_factor;

  /// No description provided for @mold_calc_copied_factor_toast.
  ///
  /// In en, this message translates to:
  /// **'Copied scale factor: {factor}×'**
  String mold_calc_copied_factor_toast(String factor);

  /// No description provided for @mold_calc_applied_factor_toast.
  ///
  /// In en, this message translates to:
  /// **'Applied mold scale factor: {factor}×'**
  String mold_calc_applied_factor_toast(String factor);

  /// No description provided for @mold_calc_thermal_title.
  ///
  /// In en, this message translates to:
  /// **'Thermal & Baking Advisories'**
  String get mold_calc_thermal_title;

  /// No description provided for @mold_calc_thermal_shallow_title.
  ///
  /// In en, this message translates to:
  /// **'Shallow / Fast-Bake Warning'**
  String get mold_calc_thermal_shallow_title;

  /// No description provided for @mold_calc_thermal_shallow_desc.
  ///
  /// In en, this message translates to:
  /// **'Target batter is thinner or has higher surface-to-volume exposure. Shorten bake time and watch edges to avoid drying.'**
  String get mold_calc_thermal_shallow_desc;

  /// No description provided for @mold_calc_thermal_deep_title.
  ///
  /// In en, this message translates to:
  /// **'Deep / Slow-Bake Warning'**
  String get mold_calc_thermal_deep_title;

  /// No description provided for @mold_calc_thermal_deep_desc.
  ///
  /// In en, this message translates to:
  /// **'Target batter is deeper with lower surface exposure. Lower oven temperature slightly, extend bake time, or use a heating core.'**
  String get mold_calc_thermal_deep_desc;

  /// No description provided for @mold_calc_thermal_overflow_title.
  ///
  /// In en, this message translates to:
  /// **'High Fill / Overflow Risk'**
  String get mold_calc_thermal_overflow_title;

  /// No description provided for @mold_calc_thermal_overflow_desc.
  ///
  /// In en, this message translates to:
  /// **'Fill percentage exceeds the recommended ceiling for this batter type and may dome or overflow during baking.'**
  String get mold_calc_thermal_overflow_desc;

  /// No description provided for @mold_calc_thermal_optimal_title.
  ///
  /// In en, this message translates to:
  /// **'Balanced Thermal Profile'**
  String get mold_calc_thermal_optimal_title;

  /// No description provided for @mold_calc_thermal_optimal_desc.
  ///
  /// In en, this message translates to:
  /// **'Depth and surface-to-volume ratios are well matched; baking time and temperature should remain similar.'**
  String get mold_calc_thermal_optimal_desc;

  /// No description provided for @mold_calc_preview_cross_section.
  ///
  /// In en, this message translates to:
  /// **'Side Cross-Section & Fill Level'**
  String get mold_calc_preview_cross_section;

  /// No description provided for @mold_calc_preview_top_down.
  ///
  /// In en, this message translates to:
  /// **'Top-Down Cut Layout'**
  String get mold_calc_preview_top_down;

  /// No description provided for @mold_calc_preview_source_short.
  ///
  /// In en, this message translates to:
  /// **'Src'**
  String get mold_calc_preview_source_short;

  /// No description provided for @mold_calc_preview_target_short.
  ///
  /// In en, this message translates to:
  /// **'Tgt'**
  String get mold_calc_preview_target_short;

  /// No description provided for @mold_calc_portion_mold_select.
  ///
  /// In en, this message translates to:
  /// **'Active Mold for Slicing'**
  String get mold_calc_portion_mold_select;

  /// No description provided for @mold_calc_portion_strategy.
  ///
  /// In en, this message translates to:
  /// **'Cutting Strategy'**
  String get mold_calc_portion_strategy;

  /// No description provided for @mold_calc_portion_presets.
  ///
  /// In en, this message translates to:
  /// **'Portion Presets'**
  String get mold_calc_portion_presets;

  /// No description provided for @mold_calc_cut_radial.
  ///
  /// In en, this message translates to:
  /// **'Radial Wedges'**
  String get mold_calc_cut_radial;

  /// No description provided for @mold_calc_cut_concentric.
  ///
  /// In en, this message translates to:
  /// **'Concentric Rings'**
  String get mold_calc_cut_concentric;

  /// No description provided for @mold_calc_cut_grid.
  ///
  /// In en, this message translates to:
  /// **'Cartesian Grid'**
  String get mold_calc_cut_grid;

  /// No description provided for @mold_calc_cut_linear.
  ///
  /// In en, this message translates to:
  /// **'Linear Loaf Slices'**
  String get mold_calc_cut_linear;

  /// No description provided for @mold_calc_portion_full_count.
  ///
  /// In en, this message translates to:
  /// **'Full Portions'**
  String get mold_calc_portion_full_count;

  /// No description provided for @mold_calc_portion_vol_each.
  ///
  /// In en, this message translates to:
  /// **'Volume / Portion'**
  String get mold_calc_portion_vol_each;

  /// No description provided for @mold_calc_portion_area_each.
  ///
  /// In en, this message translates to:
  /// **'Area / Portion'**
  String get mold_calc_portion_area_each;

  /// No description provided for @mold_calc_portion_waste_merma.
  ///
  /// In en, this message translates to:
  /// **'Trim Waste (Merma)'**
  String get mold_calc_portion_waste_merma;

  /// No description provided for @mold_calc_portion_arc_width.
  ///
  /// In en, this message translates to:
  /// **'Target Outer Arc (cm)'**
  String get mold_calc_portion_arc_width;

  /// No description provided for @mold_calc_portion_fixed_slices.
  ///
  /// In en, this message translates to:
  /// **'Fixed Slice Count'**
  String get mold_calc_portion_fixed_slices;

  /// No description provided for @mold_calc_portion_use_fixed_slices.
  ///
  /// In en, this message translates to:
  /// **'Specify exact slices'**
  String get mold_calc_portion_use_fixed_slices;

  /// No description provided for @mold_calc_portion_inner_diameter.
  ///
  /// In en, this message translates to:
  /// **'Inner Ring Ø (cm)'**
  String get mold_calc_portion_inner_diameter;

  /// No description provided for @mold_calc_portion_piece_length.
  ///
  /// In en, this message translates to:
  /// **'Piece Length (cm)'**
  String get mold_calc_portion_piece_length;

  /// No description provided for @mold_calc_portion_piece_width.
  ///
  /// In en, this message translates to:
  /// **'Piece Width (cm)'**
  String get mold_calc_portion_piece_width;

  /// No description provided for @mold_calc_portion_edge_trim.
  ///
  /// In en, this message translates to:
  /// **'Edge Trim Margin (cm)'**
  String get mold_calc_portion_edge_trim;

  /// No description provided for @mold_calc_portion_slice_thickness.
  ///
  /// In en, this message translates to:
  /// **'Slice Thickness (cm)'**
  String get mold_calc_portion_slice_thickness;

  /// No description provided for @mold_calc_portion_end_trim.
  ///
  /// In en, this message translates to:
  /// **'End Crust Trim (cm)'**
  String get mold_calc_portion_end_trim;

  /// No description provided for @mold_calc_portion_rotated_badge.
  ///
  /// In en, this message translates to:
  /// **'90° rotated grid maximized yield'**
  String get mold_calc_portion_rotated_badge;

  /// No description provided for @mold_calc_portion_ring_breakdown.
  ///
  /// In en, this message translates to:
  /// **'Inner ring: {inner} • Outer ring: {outer}'**
  String mold_calc_portion_ring_breakdown(int inner, int outer);

  /// No description provided for @mold_calc_err_non_positive.
  ///
  /// In en, this message translates to:
  /// **'All dimensions must be greater than 0.'**
  String get mold_calc_err_non_positive;

  /// No description provided for @mold_calc_err_negative_bottom.
  ///
  /// In en, this message translates to:
  /// **'Bottom dimension cannot be negative.'**
  String get mold_calc_err_negative_bottom;

  /// No description provided for @mold_calc_err_both_zero.
  ///
  /// In en, this message translates to:
  /// **'Top and bottom dimensions cannot both be 0.'**
  String get mold_calc_err_both_zero;

  /// No description provided for @mold_calc_err_fill_ratio.
  ///
  /// In en, this message translates to:
  /// **'Fill percentage must be between 1% and 100%.'**
  String get mold_calc_err_fill_ratio;

  /// No description provided for @mold_calc_err_fill_height.
  ///
  /// In en, this message translates to:
  /// **'Fill height cannot exceed mold height.'**
  String get mold_calc_err_fill_height;

  /// No description provided for @mold_calc_err_slant_height.
  ///
  /// In en, this message translates to:
  /// **'Slant height must exceed the radius difference |r_top − r_bottom|.'**
  String get mold_calc_err_slant_height;

  /// No description provided for @mold_calc_err_tube_exceeds_outer.
  ///
  /// In en, this message translates to:
  /// **'Central tube diameter must be smaller than outer diameter.'**
  String get mold_calc_err_tube_exceeds_outer;

  /// No description provided for @mold_calc_err_tube_height.
  ///
  /// In en, this message translates to:
  /// **'Tube height must be positive and not exceed mold height.'**
  String get mold_calc_err_tube_height;

  /// No description provided for @mold_calc_err_fluting.
  ///
  /// In en, this message translates to:
  /// **'Fluting relief factor (η) must be between 0.80 and 1.00.'**
  String get mold_calc_err_fluting;

  /// No description provided for @mold_calc_err_spherical_cap.
  ///
  /// In en, this message translates to:
  /// **'Dome height cannot exceed the sphere radius (diameter / 2).'**
  String get mold_calc_err_spherical_cap;

  /// No description provided for @mold_calc_err_polygon_sides.
  ///
  /// In en, this message translates to:
  /// **'A regular polygon requires at least 3 sides.'**
  String get mold_calc_err_polygon_sides;

  /// No description provided for @mold_calc_err_shape_factor.
  ///
  /// In en, this message translates to:
  /// **'Shape factor must be between 0 and 1.'**
  String get mold_calc_err_shape_factor;

  /// No description provided for @mold_calc_err_cavity_count.
  ///
  /// In en, this message translates to:
  /// **'Cavity count must be at least 1.'**
  String get mold_calc_err_cavity_count;

  /// No description provided for @mold_calc_err_nested_cavity.
  ///
  /// In en, this message translates to:
  /// **'Nested multi-cavity molds are not allowed.'**
  String get mold_calc_err_nested_cavity;

  /// No description provided for @mold_calc_err_portion_dim.
  ///
  /// In en, this message translates to:
  /// **'Portion dimensions must be greater than 0.'**
  String get mold_calc_err_portion_dim;

  /// No description provided for @mold_calc_err_edge_trim.
  ///
  /// In en, this message translates to:
  /// **'Trim margin exceeds usable mold size.'**
  String get mold_calc_err_edge_trim;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'af',
    'am',
    'ar',
    'az',
    'bg',
    'bn',
    'ca',
    'cs',
    'da',
    'de',
    'el',
    'en',
    'eo',
    'es',
    'fa',
    'fi',
    'fr',
    'gu',
    'he',
    'hi',
    'hr',
    'ht',
    'hu',
    'id',
    'it',
    'ja',
    'km',
    'ko',
    'kxd',
    'lt',
    'mk',
    'ml',
    'mr',
    'ms',
    'nb',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'si',
    'sk',
    'sr',
    'sv',
    'sw',
    'ta',
    'te',
    'th',
    'tl',
    'tr',
    'uk',
    'ur',
    'uz',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'PT':
            return AppLocalizationsPtPt();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'af':
      return AppLocalizationsAf();
    case 'am':
      return AppLocalizationsAm();
    case 'ar':
      return AppLocalizationsAr();
    case 'az':
      return AppLocalizationsAz();
    case 'bg':
      return AppLocalizationsBg();
    case 'bn':
      return AppLocalizationsBn();
    case 'ca':
      return AppLocalizationsCa();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'eo':
      return AppLocalizationsEo();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fi':
      return AppLocalizationsFi();
    case 'fr':
      return AppLocalizationsFr();
    case 'gu':
      return AppLocalizationsGu();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'ht':
      return AppLocalizationsHt();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'km':
      return AppLocalizationsKm();
    case 'ko':
      return AppLocalizationsKo();
    case 'kxd':
      return AppLocalizationsKxd();
    case 'lt':
      return AppLocalizationsLt();
    case 'mk':
      return AppLocalizationsMk();
    case 'ml':
      return AppLocalizationsMl();
    case 'mr':
      return AppLocalizationsMr();
    case 'ms':
      return AppLocalizationsMs();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'si':
      return AppLocalizationsSi();
    case 'sk':
      return AppLocalizationsSk();
    case 'sr':
      return AppLocalizationsSr();
    case 'sv':
      return AppLocalizationsSv();
    case 'sw':
      return AppLocalizationsSw();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'th':
      return AppLocalizationsTh();
    case 'tl':
      return AppLocalizationsTl();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'uz':
      return AppLocalizationsUz();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
