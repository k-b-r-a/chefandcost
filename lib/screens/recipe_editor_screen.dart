import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:uuid/uuid.dart';
import '../database/database.dart';
import '../provider/database_provider.dart';
import '../provider/settings_provider.dart';
import '../provider/timers_provider.dart';
import '../l10n/app_localizations.dart';
import '../utils/recipe_utils.dart';
import '../utils/ingredient_text_editing_controller.dart';
import '../utils/unit_utils.dart';
import '../utils/dialog_utils.dart';
import '../utils/ui_utils.dart';
import '../widgets/global_ingredient_picker_sheet.dart';
import '../provider/web_layout_provider.dart';
import '../provider/cloud_sync_provider.dart';
import 'add_ingredient_screen.dart';
import 'kitchen_timers_screen.dart';
import 'compare_ingredients_screen.dart';
import '../services/app_tutorial_service.dart';
import '../database/sample_manufacturing_recipe.dart';
import '../database/recipe_category.dart';
import '../widgets/share_recipe_sheet.dart';
import '../widgets/gooey_toast.dart';
import '../features/mold_calculator/presentation/screens/mold_calculator_screen.dart';
import '../features/mold_calculator/presentation/providers/mold_calculator_provider.dart';

enum WebRecipeRightPanelMode {
  financials,
  ingredientPicker,
  newIngredient,
  editIngredient,
}

class InitialIngredientInput {
  final Ingredient ingredient;
  final double amount;
  const InitialIngredientInput({
    required this.ingredient,
    required this.amount,
  });
}

class InitialStepInput {
  final String instruction;
  const InitialStepInput({required this.instruction});
}

class RecipeTimerData {
  final String id;
  final TextEditingController nameController;
  int durationSeconds;

  RecipeTimerData({
    required this.id,
    required String name,
    required this.durationSeconds,
  }) : nameController = TextEditingController(text: name);

  String get formattedDuration {
    final mins = durationSeconds ~/ 60;
    final secs = durationSeconds % 60;
    if (mins > 0 && secs > 0) return '${mins}m ${secs}s';
    if (mins > 0) return '${mins}m';
    return '${secs}s';
  }
}

class RecipeEditorScreen extends ConsumerStatefulWidget {
  final String? recipeId;
  final double multiplier;
  final bool isTemporary;
  final String? initialName;
  final String? initialDescription;
  final String? initialYield;
  final String? initialYieldName;
  final String? initialProfitMargin;
  final String? initialPrice;
  final List<InitialIngredientInput>? initialIngredients;
  final List<InitialStepInput>? initialSteps;
  final RecipeEditorTutorialKeys? tutorialKeys;

  const RecipeEditorScreen({
    super.key,
    this.recipeId,
    this.multiplier = 1.0,
    this.isTemporary = false,
    this.initialName,
    this.initialDescription,
    this.initialYield,
    this.initialYieldName,
    this.initialProfitMargin,
    this.initialPrice,
    this.initialIngredients,
    this.initialSteps,
    this.tutorialKeys,
    this.onClose,
  });

  final VoidCallback? onClose;

  @override
  ConsumerState<RecipeEditorScreen> createState() => _RecipeEditorScreenState();
}

class _RecipeSnapshot {
  final String name;
  final String description;
  final String yieldVal;
  final String yieldName;
  final String margin;
  final String price;
  final String category;
  final List<String> spaceIds;
  final List<({String pk, double amount, String? targetUnitPk})> ingredients;
  final List<String> steps;
  final List<({String name, int seconds})> timers;

  _RecipeSnapshot({
    required this.name,
    required this.description,
    required this.yieldVal,
    required this.yieldName,
    required this.margin,
    required this.price,
    required this.category,
    required this.spaceIds,
    required this.ingredients,
    required this.steps,
    required this.timers,
  });

  bool hasChanged({
    required String currentName,
    required String currentDescription,
    required String currentYield,
    required String currentYieldName,
    required String currentMargin,
    required String currentPrice,
    required String currentCategory,
    required List<String> currentSpaceIds,
    required List<RecipeIngredientData> currentIngredients,
    required List<RecipeStepData> currentSteps,
    required List<RecipeTimerData> currentTimers,
  }) {
    if (category != currentCategory) return true;
    if (spaceIds.toSet().difference(currentSpaceIds.toSet()).isNotEmpty ||
        currentSpaceIds.toSet().difference(spaceIds.toSet()).isNotEmpty) {
      return true;
    }
    if (name.trim() != currentName.trim()) return true;
    if (description.trim() != currentDescription.trim()) return true;
    if (RecipeUtils.parseFormattedNumber(yieldVal) !=
        RecipeUtils.parseFormattedNumber(currentYield)) {
      return true;
    }
    if (yieldName.trim() != currentYieldName.trim()) return true;
    if (RecipeUtils.parseFormattedNumber(margin) !=
        RecipeUtils.parseFormattedNumber(currentMargin)) {
      return true;
    }
    if (RecipeUtils.parseFormattedNumber(price) !=
        RecipeUtils.parseFormattedNumber(currentPrice)) {
      return true;
    }

    // Ingredients comparison
    if (ingredients.length != currentIngredients.length) return true;
    for (int i = 0; i < ingredients.length; i++) {
      final initial = ingredients[i];
      final current = currentIngredients[i];
      if (initial.pk != current.ingredient.ingredientPk) return true;
      if ((initial.amount - current.amount).abs() > 0.0001) return true;
      if (initial.targetUnitPk != current.targetUnit?.unitPk) return true;
    }

    // Steps comparison
    final nonBlankCurrentSteps = currentSteps
        .where((s) => s.instructionController.text.trim().isNotEmpty)
        .toList();
    final nonBlankInitialSteps = steps
        .where((s) => s.trim().isNotEmpty)
        .toList();
    if (nonBlankInitialSteps.length != nonBlankCurrentSteps.length) return true;
    for (int i = 0; i < nonBlankInitialSteps.length; i++) {
      if (nonBlankInitialSteps[i].trim() !=
          nonBlankCurrentSteps[i].instructionController.text.trim()) {
        return true;
      }
    }

    // Timers comparison
    if (timers.length != currentTimers.length) return true;
    for (int i = 0; i < timers.length; i++) {
      if (timers[i].name != currentTimers[i].nameController.text.trim()) {
        return true;
      }
      if (timers[i].seconds != currentTimers[i].durationSeconds) return true;
    }

    return false;
  }
}

class _RecipeEditorScreenState extends ConsumerState<RecipeEditorScreen> {
  String get currency => ref.watch(settingsProvider).currencySymbol;

  final _formKey = GlobalKey<FormState>();
  late final RecipeEditorTutorialKeys _editorTutorialKeys =
      widget.tutorialKeys ?? RecipeEditorTutorialKeys();
  bool _isLoading = false;
  bool _isSaving = false;
  bool _isCalculating = false;
  bool _isUpdatingControllersInternally = false;
  bool _needsRecalculate = false;
  bool _isDescriptionExpanded = true;
  bool _showBottomFinancials = false;
  bool _isEditingName = false;
  bool _tutorialChecked = false;
  bool _isCheckingTutorial = false;
  VoidCallback? _tutorialCompletedListener;
  int? _tutorialExpandedIngredientIndex;
  int? _expandedIngredientIndex;
  WebRecipeRightPanelMode _webRightPanelMode =
      WebRecipeRightPanelMode.financials;
  WebRecipeRightPanelMode _previousRightPanelMode =
      WebRecipeRightPanelMode.financials;
  Ingredient? _selectedIngredientForEdit;
  String? _newIngredientInitialName;
  late final Future<bool> Function() _guardFunction;
  RecipeCanLeaveGuardNotifier? _guardNotifier;
  _RecipeSnapshot? _initialSnapshot;
  String? _currentRecipePk;

  // controllers
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _yieldController = TextEditingController(text: '1');
  final _yieldNameController = TextEditingController();
  final _profitMarginController = TextEditingController(text: '30');
  final _priceController = TextEditingController(text: '0');
  final _totalSaleController = TextEditingController(text: '0');

  final _nameFocusNode = FocusNode();
  final _webNameFocusNode = FocusNode();
  final _profitMarginFocusNode = FocusNode();
  final _priceFocusNode = FocusNode();
  final _totalSaleFocusNode = FocusNode();
  final _yieldFocusNode = FocusNode();
  final _webYieldFocusNode = FocusNode();
  final _rightPanelYieldFocusNode = FocusNode();

  // ingredients, steps and timers state
  final List<RecipeIngredientData> _ingredients = [];
  final List<RecipeStepData> _steps = [];
  final List<RecipeTimerData> _recipeTimers = [];
  RecipeIngredientSort _ingredientSort = RecipeIngredientSort.defaultOrder;
  bool _isReorderingIngredients = false;

  // ui state for calculations
  double _currentRevenue = 0.0;
  double _currentTotalRevenue = 0.0;
  double _currentTotalCost = 0.0;
  double _currentCostPerPortion = 0.0;
  double _currentProfitPerPortion = 0.0;
  double _currentTotalWeightGrams = 0.0;
  double _currentTotalVolumeMl = 0.0;

  // Temporary scaling tracking
  bool _isScaledTemporarily = false;
  double? _activeScaleMultiplier;
  double? _activeBatchCount;
  double? _activePortionsPerBatch;
  Map<String, String>? _unscaledIngredientAmounts;
  String? _unscaledYieldText;
  final ScrollController _scaleBarScrollController = ScrollController();
  String? _currentTutorialStepId;
  RecipeCategory _selectedCategory = RecipeCategory.cocina;
  final Set<String> _selectedSpaceIds = {};

  _RecipeSnapshot _createSnapshot() {
    return _RecipeSnapshot(
      name: _nameController.text,
      description: _descriptionController.text,
      yieldVal: _yieldController.text,
      yieldName: _yieldNameController.text,
      margin: _profitMarginController.text,
      price: _priceController.text,
      category: _selectedCategory.name,
      spaceIds: _selectedSpaceIds.toList(),
      ingredients: _ingredients
          .map(
            (e) => (
              pk: e.ingredient.ingredientPk,
              amount: e.amount,
              targetUnitPk: e.targetUnit?.unitPk,
            ),
          )
          .toList(),
      steps: _steps.map((e) => e.instructionController.text).toList(),
      timers: _recipeTimers
          .map(
            (e) => (
              name: e.nameController.text.trim(),
              seconds: e.durationSeconds,
            ),
          )
          .toList(),
    );
  }

  bool _hasUnsavedChanges() {
    if (widget.recipeId == null && !widget.isTemporary) {
      return _nameController.text.trim().isNotEmpty ||
          _descriptionController.text.trim().isNotEmpty ||
          _ingredients.isNotEmpty ||
          _steps.any((s) => s.instructionController.text.trim().isNotEmpty) ||
          _recipeTimers.isNotEmpty ||
          _selectedSpaceIds.isNotEmpty ||
          _selectedCategory != RecipeCategory.cocina;
    }
    if (_initialSnapshot == null) return false;
    return _initialSnapshot!.hasChanged(
      currentName: _nameController.text,
      currentDescription: _descriptionController.text,
      currentYield: _yieldController.text,
      currentYieldName: _yieldNameController.text,
      currentMargin: _profitMarginController.text,
      currentPrice: _priceController.text,
      currentCategory: _selectedCategory.name,
      currentSpaceIds: _selectedSpaceIds.toList(),
      currentIngredients: _ingredients,
      currentSteps: _steps,
      currentTimers: _recipeTimers,
    );
  }

  @override
  void initState() {
    super.initState();
    _currentRecipePk = widget.recipeId;
    if (widget.recipeId == null) {
      final visibleSpaces = ref.read(visibleWorkspacesProvider);
      if (visibleSpaces.length == 1) {
        _selectedSpaceIds.add(visibleSpaces.first.id);
      } else {
        final groups = ref.read(groupsStreamProvider).asData?.value ?? [];
        final activeGroups = groups.where((g) => !g.isDeleted);
        final defaultSpace = activeGroups
                .where((g) => g.id == 'group_default_principal')
                .firstOrNull ??
            activeGroups.firstOrNull;
        if (defaultSpace != null) {
          _selectedSpaceIds.add(defaultSpace.id);
        }
      }
    }
    _tutorialCompletedListener = () {
      if (!mounted) return;
      _maybeTriggerTutorial();
    };
    AppTutorialService.tutorialStepCompletedNotifier.addListener(
      _tutorialCompletedListener!,
    );
    if (widget.isTemporary && widget.multiplier != 1.0) {
      _isScaledTemporarily = true;
      _activeScaleMultiplier = widget.multiplier;
    }
    _guardFunction = () => _onPopRequested();
    _guardNotifier = ref.read(recipeCanLeaveGuardProvider.notifier);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _guardNotifier?.setGuard(_guardFunction);
      }
    });
    final initialLayout = ref.read(webLayoutProvider);
    if (initialLayout.selectedIngredient != null) {
      _selectedIngredientForEdit = initialLayout.selectedIngredient;
      _webRightPanelMode = WebRecipeRightPanelMode.editIngredient;
    } else if (initialLayout.isCreatingIngredient) {
      _webRightPanelMode = WebRecipeRightPanelMode.newIngredient;
    }
    _isEditingName = widget.recipeId == null && !widget.isTemporary;
    _isDescriptionExpanded = widget.recipeId == null && !widget.isTemporary;
    _yieldController.addListener(_calculateSummary);
    _priceController.addListener(_calculateSummary);
    _profitMarginController.addListener(_calculateSummary);
    _totalSaleController.addListener(_calculateSummary);

    _yieldFocusNode.addListener(() {
      if (_yieldFocusNode.hasFocus) {
        if (_yieldController.text.isNotEmpty) {
          _yieldController.selection = TextSelection(
            baseOffset: 0,
            extentOffset: _yieldController.text.length,
          );
        }
      } else {
        if (_yieldController.text.isNotEmpty) {
          final yieldVal = RecipeUtils.parseFormattedNumber(
            _yieldController.text,
          );
          _yieldController.text = RecipeUtils.formatNumber(
            yieldVal <= 0 ? 1 : yieldVal,
            decimalDigits: 0,
          );
        }
      }
    });
    _webYieldFocusNode.addListener(() {
      if (_webYieldFocusNode.hasFocus) {
        if (_yieldController.text.isNotEmpty) {
          _yieldController.selection = TextSelection(
            baseOffset: 0,
            extentOffset: _yieldController.text.length,
          );
        }
      } else {
        if (_yieldController.text.isNotEmpty) {
          final yieldVal = RecipeUtils.parseFormattedNumber(
            _yieldController.text,
          );
          _yieldController.text = RecipeUtils.formatNumber(
            yieldVal <= 0 ? 1 : yieldVal,
            decimalDigits: 0,
          );
        }
      }
    });
    _rightPanelYieldFocusNode.addListener(() {
      if (_rightPanelYieldFocusNode.hasFocus) {
        if (_yieldController.text.isNotEmpty) {
          _yieldController.selection = TextSelection(
            baseOffset: 0,
            extentOffset: _yieldController.text.length,
          );
        }
      } else {
        if (_yieldController.text.isNotEmpty) {
          final yieldVal = RecipeUtils.parseFormattedNumber(
            _yieldController.text,
          );
          _yieldController.text = RecipeUtils.formatNumber(
            yieldVal <= 0 ? 1 : yieldVal,
            decimalDigits: 0,
          );
        }
      }
    });
    _profitMarginFocusNode.addListener(() {
      if (_profitMarginFocusNode.hasFocus) {
        if (_profitMarginController.text.isNotEmpty) {
          _profitMarginController.selection = TextSelection(
            baseOffset: 0,
            extentOffset: _profitMarginController.text.length,
          );
        }
      } else {
        if (_profitMarginController.text.isNotEmpty) {
          final marginVal = RecipeUtils.parseFormattedNumber(
            _profitMarginController.text,
          );
          _profitMarginController.text = RecipeUtils.formatNumber(
            marginVal,
            decimalDigits: 0,
          );
        }
      }
    });
    _priceFocusNode.addListener(() {
      if (_priceFocusNode.hasFocus && _priceController.text.isNotEmpty) {
        _priceController.selection = TextSelection(
          baseOffset: 0,
          extentOffset: _priceController.text.length,
        );
      }
    });
    _totalSaleFocusNode.addListener(() {
      if (_totalSaleFocusNode.hasFocus &&
          _totalSaleController.text.isNotEmpty) {
        _totalSaleController.selection = TextSelection(
          baseOffset: 0,
          extentOffset: _totalSaleController.text.length,
        );
      }
    });

    if (widget.isTemporary && widget.recipeId == null) {
      _isLoading = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _loadTemporaryRecipeData();
          setState(() {
            _isLoading = false;
          });
          _calculateSummary();
        }
      });
    } else if (widget.recipeId != null) {
      _loadRecipeData();
    } else {
      // Initial empty step for new recipes
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _addStep(shouldFocus: false);
      });
    }
  }

  void _loadTemporaryRecipeData() {
    final theme = Theme.of(context);
    _nameController.text = widget.initialName ?? '';
    _descriptionController.text = widget.initialDescription ?? '';
    _yieldController.text = widget.initialYield ?? '1';
    _yieldNameController.text = widget.initialYieldName ?? '';
    _profitMarginController.text = widget.initialProfitMargin ?? '30';
    _priceController.text = widget.initialPrice ?? '0';

    if (widget.initialIngredients != null) {
      for (var initIng in widget.initialIngredients!) {
        final data = RecipeIngredientData(
          ingredient: initIng.ingredient,
          initialAmount: RecipeUtils.formatQuantity(initIng.amount),
        );
        data.amountController.addListener(_calculateSummary);
        _ingredients.add(data);
      }
    }

    if (widget.initialSteps != null) {
      for (var initStep in widget.initialSteps!) {
        _steps.add(
          RecipeStepData(
            initialInstruction: initStep.instruction,
            customController: IngredientTextEditingController(
              text: initStep.instruction,
              ingredients: _ingredients.map((e) => e.ingredient).toList(),
              colorScheme: theme.colorScheme,
            ),
          ),
        );
      }
    }

    if (_steps.isEmpty) _addStep(shouldFocus: false);

    if (widget.isTemporary && widget.multiplier != 1.0) {
      final mult = widget.multiplier;
      _unscaledIngredientAmounts = {
        for (var ing in _ingredients)
          ing.ingredient.ingredientPk: RecipeUtils.formatQuantity(
            RecipeUtils.parseFormattedNumber(ing.amountController.text) / mult,
          ),
      };
      final currYield = RecipeUtils.parseFormattedNumber(_yieldController.text);
      _unscaledYieldText = RecipeUtils.formatQuantity(currYield / mult);
    }

    _initialSnapshot = _createSnapshot();
  }

  void _showScaleByIngredientDialog({
    RecipeIngredientData? targetData,
    List<Unit>? units,
  }) {
    final l10n = AppLocalizations.of(context)!;
    if (_ingredients.isEmpty) {
      GooeyToast.showWarning(
        context,
        message: l10n.recipe_editor_add_ingredients_to_scale,
      );
      return;
    }

    final allUnits = units ?? ref.read(unitsProvider).value ?? [];
    final theme = Theme.of(context);

    int selectedIdx = targetData != null ? _ingredients.indexOf(targetData) : 0;
    if (selectedIdx < 0) selectedIdx = 0;

    final initialIngData = _ingredients[selectedIdx];
    final initialAmt = RecipeUtils.parseFormattedNumber(
      initialIngData.amountController.text,
    );
    final targetController = TextEditingController(
      text: RecipeUtils.formatQuantity(initialAmt > 0 ? initialAmt : 1.0),
    );

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final activeIng = _ingredients[selectedIdx];
            final baseAmt = RecipeUtils.parseFormattedNumber(
              activeIng.amountController.text,
            );
            final unitSymbol =
                activeIng.targetUnit?.symbol ??
                activeIng.sourceUnit?.symbol ??
                allUnits
                    .where((u) => u.unitPk == activeIng.ingredient.unitFk)
                    .firstOrNull
                    ?.symbol ??
                '';

            final targetAmt = RecipeUtils.parseFormattedNumber(
              targetController.text,
            );
            final multiplier = baseAmt > 0 ? targetAmt / baseAmt : 1.0;
            final isValid = targetAmt > 0 && baseAmt > 0;

            final currentYield = RecipeUtils.parseFormattedNumber(
              _yieldController.text,
            );
            final baseYield = currentYield <= 0 ? 1.0 : currentYield;
            final scaledYield = baseYield * (isValid ? multiplier : 1.0);

            return AlertDialog(
              backgroundColor: theme.colorScheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              title: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer.withValues(
                        alpha: 0.6,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.scale_rounded,
                      color: theme.colorScheme.primary,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.scale_by_ingredient,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          l10n.scale_by_ingredient_desc,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 8,
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 8),
                    if (_ingredients.length > 1) ...[
                      Text(
                        l10n.select_ingredient,
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest
                              .withValues(alpha: 0.4),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: theme.colorScheme.outlineVariant.withValues(
                              alpha: 0.5,
                            ),
                          ),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<int>(
                            value: selectedIdx,
                            isExpanded: true,
                            items: List.generate(_ingredients.length, (i) {
                              final ing = _ingredients[i];
                              return DropdownMenuItem<int>(
                                value: i,
                                child: Text(
                                  ing.ingredient.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13.5,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              );
                            }),
                            onChanged: (newIdx) {
                              if (newIdx != null && newIdx != selectedIdx) {
                                setDialogState(() {
                                  selectedIdx = newIdx;
                                  final newAmt =
                                      RecipeUtils.parseFormattedNumber(
                                        _ingredients[newIdx]
                                            .amountController
                                            .text,
                                      );
                                  targetController.text =
                                      RecipeUtils.formatQuantity(
                                        newAmt > 0 ? newAmt : 1.0,
                                      );
                                });
                              }
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                    ] else ...[
                      Text(
                        activeIng.ingredient.name,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            l10n.current_quantity,
                            style: TextStyle(
                              color: theme.colorScheme.onSurfaceVariant,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        Text(
                          '${RecipeUtils.formatQuantity(baseAmt)} $unitSymbol',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurface,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      l10n.target_quantity,
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: targetController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      autofocus: true,
                      decoration: InputDecoration(
                        suffixText: unitSymbol,
                        filled: true,
                        fillColor: theme.colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.3),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                      ),
                      onChanged: (_) => setDialogState(() {}),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isValid
                            ? theme.colorScheme.primaryContainer.withValues(
                                alpha: 0.35,
                              )
                            : theme.colorScheme.errorContainer.withValues(
                                alpha: 0.3,
                              ),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isValid
                              ? theme.colorScheme.primary.withValues(alpha: 0.4)
                              : theme.colorScheme.error.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  l10n.scale_factor_label(
                                    RecipeUtils.formatNumber(
                                      isValid ? multiplier : 0.0,
                                      decimalDigits: 2,
                                    ),
                                  ),
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isValid
                                        ? theme.colorScheme.primary
                                        : theme.colorScheme.error,
                                    fontSize: 13.5,
                                  ),
                                ),
                              ),
                              if (isValid) ...[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.primary,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    '${multiplier >= 1 ? "+" : ""}${RecipeUtils.formatNumber(((multiplier - 1) * 100), decimalDigits: 0)}%',
                                    style: TextStyle(
                                      color: theme.colorScheme.onPrimary,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10.5,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 4),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              '${l10n.unit_portions}: ${RecipeUtils.formatQuantity(baseYield)} → ${RecipeUtils.formatQuantity(scaledYield)}',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              actionsPadding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: Text(l10n.discard_button, softWrap: true),
                ),
                TextButton(
                  onPressed: isValid && multiplier > 0
                      ? () {
                          Navigator.of(dialogContext).pop();
                          _showScaledRecipeDialog(multiplier);
                        }
                      : null,
                  child: Text(l10n.scale_preview_button, softWrap: true),
                ),
                FilledButton(
                  key: const ValueKey('apply_scale_by_ingredient_button'),
                  onPressed: isValid && multiplier > 0
                      ? () {
                          Navigator.of(dialogContext).pop();
                          _applyScaledAmounts(multiplier, scaledYield);
                        }
                      : null,
                  child: Text(l10n.apply_button, softWrap: true),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _openTemporaryScaledRecipe(double multiplier) {
    if (multiplier == -1.0) {
      _showScaleByIngredientDialog();
    } else {
      _showScaledRecipeDialog(multiplier);
    }
  }

  void _showScaledRecipeDialog(double multiplier) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final currentYield = RecipeUtils.parseFormattedNumber(
      _yieldController.text,
    );
    final baseYield = currentYield <= 0 ? 1.0 : currentYield;
    final scaledYield = baseYield * multiplier;
    final scaledYieldText = RecipeUtils.formatQuantity(scaledYield);
    final unitName = _yieldNameController.text.trim().isNotEmpty
        ? _yieldNameController.text.trim()
        : l10n.unit_portions.toLowerCase();

    final originalName = _nameController.text.isEmpty
        ? l10n.recipe_title
        : _nameController.text;

    final scaledTotalCost = _currentTotalCost * multiplier;
    final scaledTotalRevenue = _currentTotalRevenue * multiplier;
    final scaledProfit = _currentRevenue * multiplier;

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          key: const ValueKey('scaled_recipe_dialog'),
          backgroundColor: theme.colorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 580, maxHeight: 720),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 18, 14, 16),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: theme.colorScheme.outlineVariant.withValues(
                          alpha: 0.3,
                        ),
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer.withValues(
                            alpha: 0.7,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.scale,
                          size: 20,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "$originalName (${RecipeUtils.formatMultiplier(multiplier)})",
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              "$scaledYieldText $unitName",
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary.withValues(
                            alpha: 0.1,
                          ),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: theme.colorScheme.primary.withValues(
                              alpha: 0.3,
                            ),
                          ),
                        ),
                        child: Text(
                          RecipeUtils.formatMultiplier(multiplier),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      IconButton(
                        icon: const Icon(Icons.close, size: 20),
                        tooltip: l10n.close_button,
                        onPressed: () => Navigator.of(dialogContext).pop(),
                      ),
                    ],
                  ),
                ),

                // Scrollable Content
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Temporary Banner Info
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primaryContainer
                                .withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: theme.colorScheme.primary.withValues(
                                alpha: 0.25,
                              ),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.info_outline_rounded,
                                size: 18,
                                color: theme.colorScheme.primary,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  l10n.temporary_view_banner(
                                    RecipeUtils.formatMultiplier(multiplier),
                                  ),
                                  softWrap: true,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: theme.colorScheme.onSurface,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Financial Summary Grid
                        Text(
                          l10n.financial_summary_title,
                          softWrap: true,
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurfaceVariant,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: _buildDialogMetricCard(
                                theme: theme,
                                label: l10n.total_cost,
                                value:
                                    '$currency${RecipeUtils.formatNumber(scaledTotalCost)}',
                                icon: Icons.inventory_2_outlined,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _buildDialogMetricCard(
                                theme: theme,
                                label: l10n.cost_per_portion,
                                value:
                                    '$currency${RecipeUtils.formatNumber(_currentCostPerPortion)}',
                                icon: Icons.pie_chart_outline_rounded,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: _buildDialogMetricCard(
                                theme: theme,
                                label: l10n.total_profit,
                                value:
                                    '+$currency${RecipeUtils.formatNumber(scaledProfit)}',
                                icon: Icons.savings_outlined,
                                isPrimary: true,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _buildDialogMetricCard(
                                theme: theme,
                                label: l10n.total_sale,
                                value:
                                    '$currency${RecipeUtils.formatNumber(scaledTotalRevenue)}',
                                icon: Icons.point_of_sale_outlined,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Scaled Ingredients
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              l10n.ingredients_title,
                              style: theme.textTheme.labelMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.onSurfaceVariant,
                                letterSpacing: 0.5,
                              ),
                            ),
                            Text(
                              '${_ingredients.length} ${l10n.ingredients_title.toLowerCase()}',
                              style: TextStyle(
                                fontSize: 11,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (_ingredients.isEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 24),
                            alignment: Alignment.center,
                            child: Text(
                              l10n.no_ingredients,
                              style: TextStyle(
                                color: theme.colorScheme.outline,
                                fontSize: 13,
                              ),
                            ),
                          )
                        else
                          Container(
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surfaceContainerHighest
                                  .withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: theme.colorScheme.outlineVariant
                                    .withValues(alpha: 0.3),
                              ),
                            ),
                            child: ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: _ingredients.length,
                              separatorBuilder: (context, index) => Divider(
                                height: 1,
                                thickness: 1,
                                color: theme.colorScheme.outlineVariant
                                    .withValues(alpha: 0.2),
                              ),
                              itemBuilder: (context, index) {
                                final ingData = _ingredients[index];
                                final originalAmt =
                                    RecipeUtils.parseFormattedNumber(
                                      ingData.amountController.text,
                                    );
                                final scaledAmt = originalAmt * multiplier;
                                final unitDisplay =
                                    ingData.targetUnit?.symbol ??
                                    ingData.sourceUnit?.symbol ??
                                    ingData.ingredient.unitFk;
                                final scaledIngCost =
                                    ingData.totalCost * multiplier;

                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 10,
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              ingData.ingredient.name,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 13,
                                              ),
                                            ),
                                            Text(
                                              '$currency${RecipeUtils.formatNumber(scaledIngCost)}',
                                              style: TextStyle(
                                                fontSize: 11,
                                                color: theme
                                                    .colorScheme
                                                    .onSurfaceVariant,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: theme.colorScheme.primary
                                              .withValues(alpha: 0.08),
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          border: Border.all(
                                            color: theme.colorScheme.primary
                                                .withValues(alpha: 0.2),
                                          ),
                                        ),
                                        child: Text(
                                          '${RecipeUtils.formatQuantity(scaledAmt)} $unitDisplay',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12.5,
                                            color: theme.colorScheme.primary,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                // Footer Actions
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    border: Border(
                      top: BorderSide(
                        color: theme.colorScheme.outlineVariant.withValues(
                          alpha: 0.25,
                        ),
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.of(dialogContext).pop(),
                        child: Text(l10n.close_button, softWrap: true),
                      ),
                      const SizedBox(width: 10),
                      FilledButton.icon(
                        key: const ValueKey('apply_scaled_recipe_button'),
                        icon: const Icon(Icons.check_rounded, size: 18),
                        label: Text(
                          l10n.apply_to_recipe_button,
                          softWrap: true,
                        ),
                        onPressed: () {
                          Navigator.of(dialogContext).pop();
                          _applyScaledAmounts(multiplier, scaledYield);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDialogMetricCard({
    required ThemeData theme,
    required String label,
    required String value,
    required IconData icon,
    bool isPrimary = false,
  }) {
    final isDark = theme.brightness == Brightness.dark;
    final numberColor = isDark ? Colors.white : Colors.black;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: isPrimary
            ? theme.colorScheme.primaryContainer.withValues(alpha: 0.35)
            : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isPrimary
              ? theme.colorScheme.primary.withValues(alpha: 0.3)
              : theme.colorScheme.outlineVariant.withValues(alpha: 0.25),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 14,
                color: isPrimary
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isPrimary
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: numberColor,
            ),
          ),
        ],
      ),
    );
  }

  void _applyScaleMultiplier(double multiplier) {
    if (_ingredients.isEmpty) {
      final l10n = AppLocalizations.of(context)!;
      GooeyToast.showWarning(
        context,
        message: l10n.recipe_editor_add_ingredients_to_scale,
      );
      return;
    }

    setState(() {
      if (_unscaledIngredientAmounts == null) {
        _unscaledIngredientAmounts = {
          for (var ing in _ingredients)
            ing.ingredient.ingredientPk: ing.amountController.text,
        };
        _unscaledYieldText = _yieldController.text;
      }

      if ((multiplier - 1.0).abs() < 0.0001) {
        for (var ing in _ingredients) {
          final original =
              _unscaledIngredientAmounts![ing.ingredient.ingredientPk];
          if (original != null) {
            ing.amountController.text = original;
          }
        }
        if (_unscaledYieldText != null) {
          _yieldController.text = _unscaledYieldText!;
        }
        _isScaledTemporarily = false;
        _activeScaleMultiplier = 1.0;
        _activeBatchCount = null;
        _activePortionsPerBatch = null;
        _unscaledIngredientAmounts = null;
        _unscaledYieldText = null;
      } else {
        _isScaledTemporarily = true;
        _activeScaleMultiplier = multiplier;
        _activeBatchCount = null;
        _activePortionsPerBatch = null;

        for (var ingData in _ingredients) {
          final baseStr =
              _unscaledIngredientAmounts![ingData.ingredient.ingredientPk] ??
              ingData.amountController.text;
          final baseAmt = RecipeUtils.parseFormattedNumber(baseStr);
          final newAmt = baseAmt * multiplier;
          ingData.amountController.text = RecipeUtils.formatQuantity(newAmt);
        }

        final baseYieldStr = _unscaledYieldText ?? _yieldController.text;
        final baseYield = RecipeUtils.parseFormattedNumber(baseYieldStr);
        final newYield = (baseYield <= 0 ? 1.0 : baseYield) * multiplier;
        _yieldController.text = RecipeUtils.formatQuantity(newYield);
      }
    });
    _calculateSummary();
  }

  void _applyScaledAmounts(
    double multiplier,
    double scaledYield, {
    double? batchCount,
    double? portionsPerBatch,
  }) {
    setState(() {
      if (_unscaledIngredientAmounts == null) {
        _unscaledIngredientAmounts = {
          for (var ing in _ingredients)
            ing.ingredient.ingredientPk: ing.amountController.text,
        };
        _unscaledYieldText = _yieldController.text;
      }
      if ((multiplier - 1.0).abs() < 0.0001) {
        for (var ing in _ingredients) {
          final original =
              _unscaledIngredientAmounts![ing.ingredient.ingredientPk];
          if (original != null) {
            ing.amountController.text = original;
          }
        }
        if (_unscaledYieldText != null) {
          _yieldController.text = _unscaledYieldText!;
        }
        _isScaledTemporarily = false;
        _activeScaleMultiplier = 1.0;
        _activeBatchCount = null;
        _activePortionsPerBatch = null;
        _unscaledIngredientAmounts = null;
        _unscaledYieldText = null;
      } else {
        _isScaledTemporarily = true;
        _activeScaleMultiplier = multiplier;
        _activeBatchCount = batchCount;
        _activePortionsPerBatch = portionsPerBatch;

        for (var ingData in _ingredients) {
          final baseStr =
              _unscaledIngredientAmounts![ingData.ingredient.ingredientPk] ??
              ingData.amountController.text;
          final baseAmt = RecipeUtils.parseFormattedNumber(baseStr);
          final newAmt = baseAmt * multiplier;
          ingData.amountController.text = RecipeUtils.formatQuantity(newAmt);
        }
        _yieldController.text = RecipeUtils.formatQuantity(scaledYield);
      }
    });
    _calculateSummary();
  }

  void _revertScaledRecipe() {
    if (_unscaledIngredientAmounts == null) return;
    setState(() {
      if (_unscaledYieldText != null) {
        _yieldController.text = _unscaledYieldText!;
      }
      for (var ing in _ingredients) {
        final original =
            _unscaledIngredientAmounts![ing.ingredient.ingredientPk];
        if (original != null) {
          ing.amountController.text = original;
        }
      }
      _unscaledIngredientAmounts = null;
      _unscaledYieldText = null;
      _isScaledTemporarily = false;
      _activeScaleMultiplier = null;
      _activeBatchCount = null;
      _activePortionsPerBatch = null;
    });
    _calculateSummary();
    final l10n = AppLocalizations.of(context)!;
    GooeyToast.show(
      context,
      message: l10n.scale_reverted_toast,
      duration: const Duration(seconds: 2),
    );
  }

  Future<void> _saveScaledRecipePermanently() async {
    final success = await _saveRecipe(popOnSuccess: false);
    if (success && mounted) {
      setState(() {
        _isScaledTemporarily = false;
        _activeScaleMultiplier = null;
        _activeBatchCount = null;
        _activePortionsPerBatch = null;
        _unscaledIngredientAmounts = null;
        _unscaledYieldText = null;
        _initialSnapshot = _createSnapshot();
      });
      final l10n = AppLocalizations.of(context)!;
      GooeyToast.showSuccess(
        context,
        message: l10n.scale_saved_toast,
        duration: const Duration(seconds: 2),
      );
    }
  }

  Widget _buildScaledBanner(ThemeData theme, AppLocalizations l10n) {
    final mult = _activeScaleMultiplier ?? widget.multiplier;
    final multStr = RecipeUtils.formatFractionOrDecimal(
      mult,
      preferFraction: true,
    );

    return Container(
      key: const ValueKey('temporary_scale_banner'),
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.primary.withValues(alpha: 0.35),
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.scale_rounded,
                  size: 18,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.scale_temporary_title(multStr),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            l10n.scale_temporary_notice,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (_unscaledIngredientAmounts != null)
                OutlinedButton.icon(
                  key: const ValueKey('revert_scaled_recipe_button'),
                  onPressed: _revertScaledRecipe,
                  icon: const Icon(Icons.restart_alt_rounded, size: 16),
                  label: Text(l10n.scale_revert_button),
                  style: OutlinedButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                  ),
                ),
              FilledButton.icon(
                key: const ValueKey('save_scaled_recipe_permanently_button'),
                onPressed: _saveScaledRecipePermanently,
                icon: const Icon(Icons.check_circle_outline_rounded, size: 16),
                label: Text(l10n.scale_save_as_real_button),
                style: FilledButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSampleRecipeBanner(ThemeData theme, AppLocalizations l10n) {
    return Container(
      key: const ValueKey('sample_manufacturing_recipe_banner'),
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.tertiaryContainer.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.tertiary.withValues(alpha: 0.4),
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: theme.colorScheme.tertiary.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.science_outlined,
                  size: 18,
                  color: theme.colorScheme.tertiary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.sample_manufacturing_badge,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onTertiaryContainer,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            l10n.sample_manufacturing_banner_desc,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              fontSize: 12,
            ),
            softWrap: true,
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                key: const ValueKey('save_sample_recipe_permanently_button'),
                onPressed: _saveSampleRecipePermanently,
                icon: const Icon(Icons.check_circle_outline_rounded, size: 16),
                label: Text(l10n.sample_manufacturing_save_btn),
                style: FilledButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
              ),
              OutlinedButton.icon(
                key: const ValueKey('dismiss_sample_recipe_button'),
                onPressed: _dismissSampleRecipe,
                icon: const Icon(Icons.delete_outline_rounded, size: 16),
                label: Text(l10n.sample_manufacturing_dismiss_btn),
                style: OutlinedButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  foregroundColor: theme.colorScheme.error,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _dismissSampleRecipe() async {
    final l10n = AppLocalizations.of(context)!;
    final confirm = await AppDialogs.confirmDelete(
      context,
      title: l10n.delete_recipe_title,
      message: l10n.delete_recipe_message,
      confirmText: l10n.delete_button,
      cancelText: l10n.discard_button,
    );
    if (confirm && mounted) {
      final db = ref.read(databaseProvider);
      final prefs = ref.read(sharedPreferencesProvider);
      await dismissSampleManufacturingRecipe(db, prefs: prefs);
      if (mounted) {
        if (widget.onClose != null) {
          widget.onClose!();
        } else {
          Navigator.of(context).pop();
        }
      }
    }
  }

  Future<void> _saveSampleRecipePermanently() async {
    final l10n = AppLocalizations.of(context)!;
    final db = ref.read(databaseProvider);
    final prefs = ref.read(sharedPreferencesProvider);
    final newPk = await convertSampleRecipeToPermanent(
      db,
      prefs: prefs,
      customName: _nameController.text.trim().isNotEmpty
          ? _nameController.text.trim()
          : null,
    );

    final savedDetail = await RecipeUtils.saveRecipe(
      db: db,
      recipePk: newPk,
      name: _nameController.text.trim(),
      description: _descriptionController.text.trim(),
      yieldText: _yieldController.text.trim(),
      yieldName: _yieldNameController.text.trim().isEmpty
          ? 'portions'
          : _yieldNameController.text.trim(),
      profitMarginText: _profitMarginController.text.trim(),
      priceText: _priceController.text.trim(),
      ingredients: _ingredients,
      steps: _steps,
      category: _selectedCategory.name,
      spaceIds: _selectedSpaceIds.toList(),
    );

    // Sync converted permanent recipe in the background without blocking the UI
    ref.read(cloudSyncProvider.notifier).syncRecipe(savedDetail);

    if (mounted) {
      AppSnackBar.showSuccess(context, l10n.scale_saved_toast);
      if (widget.onClose != null) {
        widget.onClose!();
      } else {
        Navigator.of(context).pop();
      }
    }
  }

  Future<void> _duplicateCurrentRecipe() async {
    if (widget.recipeId == null) return;
    final l10n = AppLocalizations.of(context)!;
    final db = ref.read(databaseProvider);
    final currentName = _nameController.text.trim().isNotEmpty
        ? _nameController.text.trim()
        : l10n.recipe_name;

    final newName = await AppDialogs.promptText(
      context,
      title: l10n.duplicate_button,
      initialValue: "$currentName (${l10n.duplicate_button})",
      labelText: l10n.recipe_name,
      confirmText: l10n.save_button,
      cancelText: l10n.discard_button,
    );

    if (newName != null && newName.isNotEmpty) {
      try {
        await db.duplicateRecipe(widget.recipeId!, newName);
        if (mounted) {
          AppSnackBar.showSuccess(context, l10n.recipe_duplicated_success);
        }
      } catch (e) {
        if (mounted) {
          AppSnackBar.showError(context, l10n.error_prefix(e.toString()));
        }
      }
    }
  }

  Future<void> _shareCurrentRecipe() async {
    final l10n = AppLocalizations.of(context)!;
    if (_nameController.text.trim().isEmpty) {
      GooeyToast.showWarning(
        context,
        message: l10n.recipe_editor_please_enter_name,
      );
      setState(() {
        _isEditingName = true;
      });
      _nameFocusNode.requestFocus();
      return;
    }

    final targetPk = _currentRecipePk ?? widget.recipeId;
    if (_hasUnsavedChanges() || targetPk == null) {
      final saved = await _saveRecipe(popOnSuccess: false);
      if (!saved) return;
    }

    final finalPk = _currentRecipePk ?? widget.recipeId;
    if (finalPk == null) return;

    final db = ref.read(databaseProvider);
    try {
      final detail = await db.getRecipeDetail(finalPk);
      if (mounted) {
        ShareRecipeSheet.show(context, recipeDetail: detail);
      }
    } catch (e) {
      if (mounted) {
        AppSnackBar.showError(context, l10n.error_prefix(e.toString()));
      }
    }
  }

  PopupMenuItem<double> _buildPopupMenuItem(
    BuildContext context,
    double value,
    String label,
  ) {
    final theme = Theme.of(context);
    return PopupMenuItem<double>(
      value: value,
      child: Center(
        child: Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
        ),
      ),
    );
  }

  Future<void> _loadRecipeData() async {
    setState(() => _isLoading = true);
    try {
      final db = ref.read(databaseProvider);
      final units = await db.getAllUnits();
      final detail = await db.getRecipeDetail(widget.recipeId!);
      if (!mounted) return;
      final theme = Theme.of(context);
      final settings = ref.read(settingsProvider);
      final l10n = AppLocalizations.of(context)!;
      final isSample = isSampleManufacturingRecipe(widget.recipeId);

      _nameController.text = isSample
          ? l10n.sample_manufacturing_recipe_title
          : detail.recipe.name;
      _descriptionController.text = isSample
          ? l10n.sample_manufacturing_recipe_desc
          : (detail.recipe.description ?? '');
      _yieldController.text = RecipeUtils.formatNumber(
        detail.recipe.defaultYield,
        decimalDigits: 0,
      );
      _yieldNameController.text = isSample
          ? l10n.sample_manufacturing_yield_name
          : detail.recipe.yieldName;
      _profitMarginController.text = RecipeUtils.formatNumber(
        detail.recipe.targetProfitMargin * 100,
        decimalDigits: 0,
      );
      _priceController.text = RecipeUtils.formatNumber(
        detail.recipe.targetPricePerPortion,
        decimalDigits: 2,
      );
      _selectedCategory = RecipeCategory.fromString(detail.recipe.category);
      _selectedSpaceIds
        ..clear()
        ..addAll(detail.spaceIds);

      for (var ingWithData in detail.ingredients) {
        Ingredient effectiveIng = ingWithData.ingredient;
        if (isSample) {
          if (effectiveIng.ingredientPk == kSampleFlourPk) {
            effectiveIng = effectiveIng.copyWith(
              name: l10n.sample_manufacturing_flour_name,
            );
          } else if (effectiveIng.ingredientPk == kSampleButterPk) {
            effectiveIng = effectiveIng.copyWith(
              name: l10n.sample_manufacturing_butter_name,
            );
          } else if (effectiveIng.ingredientPk == kSampleSugarPk) {
            effectiveIng = effectiveIng.copyWith(
              name: l10n.sample_manufacturing_sugar_name,
            );
          }
        }

        final sourceUnit = units
            .where((u) => u.unitPk == effectiveIng.unitFk)
            .firstOrNull;
        final targetUnit = sourceUnit != null
            ? UnitUtils.getTargetUnit(
                sourceUnit,
                units,
                settings,
                cocktail: _selectedCategory == RecipeCategory.cocteleria,
              )
            : null;
        final isCocktail = _selectedCategory == RecipeCategory.cocteleria;
        final isVolume = UnitUtils.isVolume(sourceUnit?.category);
        final data = RecipeIngredientData(
          ingredient: effectiveIng,
          initialAmount: RecipeUtils.formatQuantity(
            ingWithData.entry.amountNeeded,
          ),
          sourceUnit: sourceUnit,
          targetUnit: targetUnit,
          maxDecimalDigits: (isCocktail && isVolume) ? 2 : null,
          preferFraction: isCocktail && isVolume,
        );
        data.amountController.addListener(_calculateSummary);
        _ingredients.add(data);
      }

      final timerRegExp = RegExp(r'\[timer:(.*?)\|(\d+)\]');
      for (var step in detail.steps) {
        String rawInstruction = step.instruction;
        if (isSample) {
          if (step.stepNumber == 1) {
            rawInstruction = l10n.sample_manufacturing_step1;
          } else if (step.stepNumber == 2) {
            rawInstruction = l10n.sample_manufacturing_step2;
          } else if (step.stepNumber == 3) {
            rawInstruction = l10n.sample_manufacturing_step3;
          }
        }
        String cleanInstruction = rawInstruction;
        final matches = timerRegExp.allMatches(rawInstruction);
        for (final match in matches) {
          final timerName = match.group(1) ?? 'Timer';
          final durationSecs = int.tryParse(match.group(2) ?? '0') ?? 0;
          if (durationSecs > 0) {
            _recipeTimers.add(
              RecipeTimerData(
                id: const Uuid().v4(),
                name: timerName,
                durationSeconds: durationSecs,
              ),
            );
          }
        }
        cleanInstruction = cleanInstruction.replaceAll(timerRegExp, '').trim();

        _steps.add(
          RecipeStepData(
            initialInstruction: cleanInstruction,
            customController: IngredientTextEditingController(
              text: cleanInstruction,
              ingredients: _ingredients.map((e) => e.ingredient).toList(),
              colorScheme: theme.colorScheme,
            ),
          ),
        );
      }

      if (_steps.isEmpty) _addStep(shouldFocus: false);
    } catch (e) {
      // error handling
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
        _calculateSummary();
        _initialSnapshot = _createSnapshot();
        final pendingFactor =
            ref.read(pendingMoldScaleFactorProvider.notifier).consume();
        final initialScale = pendingFactor ??
            (!widget.isTemporary && (widget.multiplier - 1.0).abs() > 0.0001
                ? widget.multiplier
                : null);
        if (initialScale != null &&
            (initialScale - 1.0).abs() > 0.0001 &&
            _ingredients.isNotEmpty) {
          _applyScaleMultiplier(initialScale);
        }
      }
    }
  }

  void _addStep({int? atIndex, bool shouldFocus = true}) {
    setState(() {
      final theme = Theme.of(context);
      final newStep = RecipeStepData(
        customController: IngredientTextEditingController(
          ingredients: _ingredients.map((e) => e.ingredient).toList(),
          colorScheme: theme.colorScheme,
        ),
      );
      if (atIndex != null && atIndex < _steps.length) {
        _steps.insert(atIndex + 1, newStep);
      } else {
        _steps.add(newStep);
      }

      if (shouldFocus) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          newStep.focusNode.requestFocus();
        });
      }
    });
  }

  void _removeStep(int index) {
    setState(() {
      _steps[index].dispose();
      _steps.removeAt(index);
      if (_steps.isEmpty) {
        _addStep();
      }
    });
  }

  void _removeIngredient(int index) {
    setState(() {
      if (_expandedIngredientIndex == index) {
        _expandedIngredientIndex = null;
      } else if (_expandedIngredientIndex != null &&
          _expandedIngredientIndex! > index) {
        _expandedIngredientIndex = _expandedIngredientIndex! - 1;
      }
      _ingredients[index].amountController.removeListener(_calculateSummary);
      _ingredients[index].amountController.dispose();
      _ingredients.removeAt(index);

      final allIngs = _ingredients.map((e) => e.ingredient).toList();
      for (var step in _steps) {
        if (step.instructionController is IngredientTextEditingController) {
          final controller =
              step.instructionController as IngredientTextEditingController;
          controller.updateIngredients(allIngs);
        }
      }
      _calculateSummary();
    });
  }

  void _confirmDeleteIngredient(int index) async {
    final ingName = _ingredients[index].ingredient.name;
    final l10n = AppLocalizations.of(context)!;

    final confirm = await AppDialogs.confirmDelete(
      context,
      title: l10n.delete_ingredient_title,
      message: l10n.delete_ingredient_confirm(ingName),
      cancelText: l10n.discard_button,
      confirmText: l10n.delete_button,
    );

    if (confirm) {
      _removeIngredient(index);
    }
  }

  void _showMergeIngredientDialog(int sourceIndex, List<Unit> units) async {
    final sourceData = _ingredients[sourceIndex];
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final otherIngredients = <int, RecipeIngredientData>{};
    for (int i = 0; i < _ingredients.length; i++) {
      if (i != sourceIndex) {
        otherIngredients[i] = _ingredients[i];
      }
    }

    if (otherIngredients.isEmpty) {
      GooeyToast.showWarning(
        context,
        message: l10n.merge_no_other_ingredients,
      );
      return;
    }

    int? selectedTargetIndex;

    final targetIndex = await showDialog<int>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              title: Row(
                children: [
                  Icon(
                    Icons.merge_type_rounded,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.merge_ingredient_title,
                      softWrap: true,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.merge_ingredient_into_prompt(
                      sourceData.ingredient.name,
                    ),
                    softWrap: true,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.maxFinite,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: otherIngredients.entries.map((entry) {
                        final index = entry.key;
                        final data = entry.value;
                        final isSelected = selectedTargetIndex == index;
                        return Container(
                          margin: const EdgeInsets.only(bottom: 6),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? theme.colorScheme.primaryContainer.withValues(
                                    alpha: 0.4,
                                  )
                                : theme.colorScheme.surfaceContainerHighest
                                      .withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: isSelected
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.outlineVariant.withValues(
                                      alpha: 0.3,
                                    ),
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: ListTile(
                            dense: true,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            title: Text(
                              data.ingredient.isDeleted
                                  ? "${data.ingredient.name} (${l10n.ingredient_deleted_label})"
                                  : data.ingredient.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              '${data.amountController.text} ${data.targetUnit?.symbol ?? ""}',
                            ),
                            trailing: isSelected
                                ? Icon(
                                    Icons.check_circle,
                                    color: theme.colorScheme.primary,
                                  )
                                : null,
                            onTap: () {
                              setDialogState(() {
                                selectedTargetIndex = index;
                              });
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(null),
                  child: Text(l10n.discard_button, softWrap: true),
                ),
                FilledButton(
                  onPressed: selectedTargetIndex != null
                      ? () => Navigator.of(ctx).pop(selectedTargetIndex)
                      : null,
                  child: Text(l10n.merge_button, softWrap: true),
                ),
              ],
            );
          },
        );
      },
    );

    if (!mounted) return;

    if (targetIndex != null && targetIndex < _ingredients.length) {
      final targetData = _ingredients[targetIndex];
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => CompareIngredientsScreen(
            ingredient1: sourceData.ingredient,
            ingredient2: targetData.ingredient,
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _scaleBarScrollController.dispose();
    if (_tutorialCompletedListener != null) {
      AppTutorialService.tutorialStepCompletedNotifier.removeListener(
        _tutorialCompletedListener!,
      );
    }
    _guardNotifier?.clearIf(_guardFunction);
    _yieldController.removeListener(_calculateSummary);
    _priceController.removeListener(_calculateSummary);
    _profitMarginController.removeListener(_calculateSummary);
    _totalSaleController.removeListener(_calculateSummary);
    _nameController.dispose();
    _descriptionController.dispose();
    _yieldController.dispose();
    _yieldNameController.dispose();
    _profitMarginController.dispose();
    _priceController.dispose();
    _totalSaleController.dispose();
    _nameFocusNode.dispose();
    _webNameFocusNode.dispose();
    _profitMarginFocusNode.dispose();
    _priceFocusNode.dispose();
    _totalSaleFocusNode.dispose();
    _yieldFocusNode.dispose();
    _webYieldFocusNode.dispose();
    _rightPanelYieldFocusNode.dispose();
    for (var ingredient in _ingredients) {
      ingredient.amountController.dispose();
    }
    for (var step in _steps) {
      step.dispose();
    }
    super.dispose();
  }

  void _setControllerTextSilently(
    TextEditingController controller,
    String text,
  ) {
    if (controller.text == text) return;
    _isUpdatingControllersInternally = true;
    try {
      controller.text = text;
    } finally {
      _isUpdatingControllersInternally = false;
    }
  }

  void _calculateSummary() {
    if (_isLoading || _isSaving || _isUpdatingControllersInternally) return;
    if (_isCalculating) {
      _needsRecalculate = true;
      return;
    }
    _isCalculating = true;
    _needsRecalculate = false;

    try {
      double yieldVal = RecipeUtils.parseFormattedNumber(_yieldController.text);
      if (yieldVal <= 0) yieldVal = 1.0;

      double totalCost = 0.0;
      for (var ing in _ingredients) {
        totalCost += ing.totalCost;
      }

      // 1. Determine which value to update based on user focus
      if (_totalSaleFocusNode.hasFocus) {
        double totalSaleVal = RecipeUtils.parseFormattedNumber(
          _totalSaleController.text,
        );
        double pricePerPortion = totalSaleVal / yieldVal;
        _setControllerTextSilently(
          _priceController,
          RecipeUtils.formatNumber(pricePerPortion, decimalDigits: 2),
        );
      } else if (_profitMarginFocusNode.hasFocus) {
        double targetMarkup = RecipeUtils.parseFormattedNumber(
          _profitMarginController.text,
        );
        double recommendedPrice = RecipeUtils.calculatePriceFromMarkup(
          totalIngredientsCost: totalCost,
          yieldVal: yieldVal,
          targetMarkupPercent: targetMarkup,
        );
        _setControllerTextSilently(
          _priceController,
          RecipeUtils.formatNumber(recommendedPrice, decimalDigits: 2),
        );
      } else if (_priceFocusNode.hasFocus) {
        // manual price edit, margin will follow
      } else if (_yieldFocusNode.hasFocus ||
          _webYieldFocusNode.hasFocus ||
          _rightPanelYieldFocusNode.hasFocus) {
        // If yield changes, we maintain the configured profit margin and update the portion price
        double targetMarkup = RecipeUtils.parseFormattedNumber(
          _profitMarginController.text,
        );
        if (targetMarkup <= 0 && totalCost > 0) targetMarkup = 30.0;
        double recommendedPrice = RecipeUtils.calculatePriceFromMarkup(
          totalIngredientsCost: totalCost,
          yieldVal: yieldVal,
          targetMarkupPercent: targetMarkup,
        );
        _setControllerTextSilently(
          _priceController,
          RecipeUtils.formatNumber(recommendedPrice, decimalDigits: 2),
        );
      } else {
        // Unfocused (e.g., ingredient quantity or list changed):
        // Keep Portions and Price per Portion unchanged; only Margin % will update.
      }

      // 2. Perform general calculation
      final summary = RecipeUtils.calculateSummaryFromIngredients(
        ingredients: _ingredients,
        yieldText: _yieldController.text,
        priceText: _priceController.text,
      );

      final units = ref.read(unitsProvider).value ?? [];
      final totals = RecipeUtils.calculateTotalWeightAndVolume(
        ingredients: _ingredients,
        units: units,
      );

      // 3. Update state
      setState(() {
        _currentTotalCost = summary.totalCost;
        _currentTotalRevenue = summary.totalRevenue;
        _currentRevenue = summary.totalProfit;
        _currentCostPerPortion = summary.costPerPortion;
        _currentProfitPerPortion = summary.profitPerPortion;
        _currentTotalWeightGrams = totals.totalWeightGrams;
        _currentTotalVolumeMl = totals.totalVolumeMl;

        if (!_totalSaleFocusNode.hasFocus && !_isSaving) {
          _setControllerTextSilently(
            _totalSaleController,
            RecipeUtils.formatNumber(summary.totalRevenue, decimalDigits: 2),
          );
        }

        // Update profit margin unless user is actively editing Margin % or Portions
        if (!_profitMarginFocusNode.hasFocus &&
            !_yieldFocusNode.hasFocus &&
            !_webYieldFocusNode.hasFocus &&
            !_rightPanelYieldFocusNode.hasFocus &&
            !_isSaving) {
          _setControllerTextSilently(
            _profitMarginController,
            RecipeUtils.formatNumber(summary.profitMargin, decimalDigits: 0),
          );
        }
      });
    } finally {
      _isCalculating = false;
      if (_needsRecalculate) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _calculateSummary();
        });
      }
    }
  }

  Future<bool> _saveRecipe({bool popOnSuccess = true}) async {
    final l10n = AppLocalizations.of(context)!;
    if (_nameController.text.trim().isEmpty) {
      GooeyToast.showWarning(
        context,
        message: l10n.recipe_editor_please_enter_name,
      );
      setState(() {
        _isEditingName = true;
      });
      _nameFocusNode.requestFocus();
      return false;
    }
    if (_formKey.currentState == null || !_formKey.currentState!.validate()) {
      return false;
    }
    _isSaving = true;
    // Capture values IMMEDIATELY
    final name = _nameController.text;
    final description = _descriptionController.text;
    final yieldVal = _yieldController.text;
    final yieldName = _yieldNameController.text.isEmpty
        ? 'portions'
        : _yieldNameController.text;
    final margin = _profitMarginController.text;
    final price = _priceController.text;

    setState(() => _isSaving = true);
    try {
      final db = ref.read(databaseProvider);

      final List<RecipeStepData> stepsToSave = List.from(_steps);
      if (_recipeTimers.isNotEmpty) {
        final timerTags = _recipeTimers
            .map(
              (t) =>
                  '[timer:${t.nameController.text.trim().isEmpty ? 'Timer' : t.nameController.text.trim()}|${t.durationSeconds}]',
            )
            .join(' ');

        if (stepsToSave.isNotEmpty) {
          final lastStep = stepsToSave.last;
          final updatedInstruction =
              '${lastStep.instructionController.text.trim()} $timerTags'.trim();
          stepsToSave[stepsToSave.length - 1] = RecipeStepData(
            initialInstruction: updatedInstruction,
            customController: IngredientTextEditingController(
              text: updatedInstruction,
              ingredients: _ingredients.map((e) => e.ingredient).toList(),
              colorScheme: Theme.of(context).colorScheme,
            ),
          );
        } else {
          stepsToSave.add(
            RecipeStepData(
              initialInstruction: timerTags,
              customController: IngredientTextEditingController(
                text: timerTags,
                ingredients: _ingredients.map((e) => e.ingredient).toList(),
                colorScheme: Theme.of(context).colorScheme,
              ),
            ),
          );
        }
      }

      final savedDetail = await RecipeUtils.saveRecipe(
        db: db,
        recipePk: _currentRecipePk ?? widget.recipeId,
        name: name,
        description: description,
        yieldText: yieldVal,
        yieldName: yieldName,
        profitMarginText: margin,
        priceText: price,
        ingredients: _ingredients,
        steps: stepsToSave,
        category: _selectedCategory.name,
        spaceIds: _selectedSpaceIds.toList(),
      );

      _currentRecipePk = savedDetail.recipe.recipePk;

      // Delegate sync to the cloud provider asynchronously in the background.
      // Separating sync logic from the UI lifecycle ensures save is instant and
      // never makes the UI block, freeze, or become unusable.
      ref.read(cloudSyncProvider.notifier).syncRecipe(savedDetail);

      _initialSnapshot = _createSnapshot();
      if (mounted && popOnSuccess) {
        if (widget.onClose != null) {
          widget.onClose!();
        } else {
          Navigator.of(context).pop();
        }
      }
      return true;
    } catch (e) {
      // error handling
      if (mounted) setState(() => _isSaving = false);
      return false;
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  Future<bool> _onPopRequested() async {
    if (!_hasUnsavedChanges()) return true;

    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(
              Icons.help_outline_rounded,
              color: theme.colorScheme.primary,
              size: 24,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                l10n.unsaved_changes_title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          l10n.unsaved_changes_body,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop('discard'),
            child: Text(
              l10n.discard_button,
              style: TextStyle(
                color: theme.colorScheme.error,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop('save'),
            style: FilledButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(l10n.save_button),
          ),
        ],
      ),
    );

    if (result == 'save') {
      final success = await _saveRecipe(popOnSuccess: false);
      return success;
    }
    return result == 'discard';
  }

  void _maybeTriggerTutorial() {
    if (_tutorialChecked || _isCheckingTutorial || _isLoading || !mounted) {
      return;
    }
    _isCheckingTutorial = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) {
        _isCheckingTutorial = false;
        return;
      }
      final shown = await AppTutorialService.checkAndShowRecipeEditorTutorial(
        context,
        keys: _editorTutorialKeys,
        onStepFocus: _handleTutorialStepFocus,
        onFinish: _handleTutorialEnd,
        onSkip: _handleTutorialEnd,
      );
      if (shown) {
        _tutorialChecked = true;
      }
      _isCheckingTutorial = false;
    });
  }

  Future<void> _handleTutorialStepFocus(String stepId) async {
    _currentTutorialStepId = stepId;
    if (stepId == 'step_recipe_editor_scale_bar') {
      _animateScaleBarHorizontalScroll();
    } else if (stepId == 'step_recipe_editor_ingredient_hold') {
      if (_ingredients.isNotEmpty) {
        final units = ref.read(unitsProvider).value ?? [];
        final sortedIndices = RecipeUtils.getSortedIngredientIndices(
          ingredients: _ingredients,
          sort: _ingredientSort,
          units: units,
        );
        final firstOriginalIndex = sortedIndices.isNotEmpty
            ? sortedIndices.first
            : 0;
        if (_tutorialExpandedIngredientIndex != firstOriginalIndex) {
          if (mounted) {
            setState(() {
              _tutorialExpandedIngredientIndex = firstOriginalIndex;
            });
          }
          await Future.delayed(const Duration(milliseconds: 300));
        }
      }
    } else {
      if (_tutorialExpandedIngredientIndex != null) {
        if (mounted) {
          setState(() {
            _tutorialExpandedIngredientIndex = null;
          });
        }
      }
    }
  }

  Future<void> _animateScaleBarHorizontalScroll() async {
    if (!mounted) return;
    await Future.delayed(const Duration(milliseconds: 350));
    if (!mounted ||
        !_scaleBarScrollController.hasClients ||
        _currentTutorialStepId != 'step_recipe_editor_scale_bar') {
      return;
    }

    final maxScroll = _scaleBarScrollController.position.maxScrollExtent;
    if (maxScroll > 0) {
      await _scaleBarScrollController.animateTo(
        maxScroll,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOutCubic,
      );
      if (!mounted ||
          _currentTutorialStepId != 'step_recipe_editor_scale_bar') {
        return;
      }
      await Future.delayed(const Duration(milliseconds: 500));
      if (!mounted ||
          !_scaleBarScrollController.hasClients ||
          _currentTutorialStepId != 'step_recipe_editor_scale_bar') {
        return;
      }
      await _scaleBarScrollController.animateTo(
        0.0,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  Future<void> _handleTutorialEnd() async {
    _currentTutorialStepId = null;
    if (mounted && _tutorialExpandedIngredientIndex != null) {
      setState(() {
        _tutorialExpandedIngredientIndex = null;
      });
    }
  }

  @visibleForTesting
  Future<void> handleTutorialEnd() => _handleTutorialEnd();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final unitsAsync = ref.watch(unitsProvider);
    final settings = ref.watch(settingsProvider);

    ref.listen<AsyncValue<List<Ingredient>>>(ingredientsStreamProvider, (
      previous,
      next,
    ) {
      next.whenData((allIngredients) {
        final map = {for (var i in allIngredients) i.ingredientPk: i};
        final units = ref.read(unitsProvider).value ?? [];
        final settings = ref.read(settingsProvider);
        bool changed = false;
        for (int idx = 0; idx < _ingredients.length; idx++) {
          final current = _ingredients[idx];
          final updated = map[current.ingredient.ingredientPk];
          if (updated != null &&
              (updated.cost != current.ingredient.cost ||
                  updated.name != current.ingredient.name ||
                  updated.unitFk != current.ingredient.unitFk ||
                  updated.quantityForCost !=
                      current.ingredient.quantityForCost)) {
            final sourceUnit = units
                .where((u) => u.unitPk == updated.unitFk)
                .firstOrNull;
            final targetUnit = sourceUnit != null
                ? UnitUtils.getTargetUnit(
                    sourceUnit,
                    units,
                    settings,
                    cocktail: _selectedCategory == RecipeCategory.cocteleria,
                  )
                : null;

            final updatedData = RecipeIngredientData(
              ingredient: updated,
              initialTargetAmount: current.amountController.text,
              sourceUnit: sourceUnit ?? current.sourceUnit,
              targetUnit: targetUnit ?? current.targetUnit,
            );
            updatedData.amountController.addListener(_calculateSummary);
            current.amountController.removeListener(_calculateSummary);
            current.amountController.dispose();
            _ingredients[idx] = updatedData;
            changed = true;
          }
        }
        if (changed && mounted) {
          setState(() {
            _calculateSummary();
          });
          if (widget.recipeId != null && !widget.isTemporary) {
            _saveRecipe(popOnSuccess: false);
          }
        }
      });
    });

    if (_yieldNameController.text.isEmpty) {
      _yieldNameController.text = l10n.unit_portions.toLowerCase();
    }

    final screenWidth = MediaQuery.sizeOf(context).width;
    final isSmallScreen = screenWidth < 640;

    final mobileHeaderTitle = widget.isTemporary
        ? l10n.recipe_title
        : (widget.recipeId == null ? l10n.new_recipe_title : l10n.recipe_title);

    if (!_isLoading && !_tutorialChecked) {
      _maybeTriggerTutorial();
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final shouldPop = await _onPopRequested();
        if (shouldPop && context.mounted) {
          if (widget.onClose != null) {
            widget.onClose!();
          } else if (Navigator.of(context).canPop()) {
            Navigator.of(context).pop();
          } else {
            Navigator.of(context).pushReplacementNamed('/');
          }
        }
      },
      child: Scaffold(
        backgroundColor: theme.colorScheme.surface,
        appBar: AppBar(
          backgroundColor: theme.colorScheme.surface,
          elevation: 0,
          leading: widget.onClose != null
              ? IconButton(
                  icon: const Icon(Icons.arrow_back),
                  tooltip: l10n.back_to_home_tooltip,
                  onPressed: () async {
                    final shouldPop = await _onPopRequested();
                    if (shouldPop && context.mounted) {
                      widget.onClose!();
                    }
                  },
                )
              : const BackButton(),
          centerTitle: true,
          title: isSmallScreen
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      mobileHeaderTitle,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    if (widget.isTemporary)
                      Text(
                        l10n.temporary_view_title,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                  ],
                )
              : _isEditingName && !widget.isTemporary
              ? ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: TextField(
                    controller: _nameController,
                    focusNode: _nameFocusNode,
                    autofocus: true,
                    textCapitalization: TextCapitalization.sentences,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: InputDecoration(
                      hintText: l10n.recipe_name,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.check, size: 18),
                        tooltip: l10n.save_button,
                        onPressed: () {
                          setState(() {
                            _isEditingName = false;
                          });
                        },
                      ),
                    ),
                    onSubmitted: (_) {
                      setState(() {
                        _isEditingName = false;
                      });
                    },
                  ),
                )
              : InkWell(
                  onTap: () {
                    if (!widget.isTemporary) {
                      setState(() {
                        _isEditingName = true;
                      });
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (mounted) {
                          _nameFocusNode.requestFocus();
                          if (_nameController.text.isNotEmpty) {
                            _nameController.selection = TextSelection(
                              baseOffset: 0,
                              extentOffset: _nameController.text.length,
                            );
                          }
                        }
                      });
                    }
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ValueListenableBuilder<TextEditingValue>(
                                valueListenable: _nameController,
                                builder: (context, value, _) {
                                  final text = value.text;
                                  final resolvedTitle = widget.isTemporary
                                      ? (text.isEmpty ? l10n.recipe_title : text)
                                      : (text.isEmpty
                                            ? (widget.recipeId == null
                                                  ? l10n.new_recipe_title
                                                  : l10n.recipe_title)
                                            : text);
                                  return Text(
                                    resolvedTitle,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                    textAlign: TextAlign.center,
                                  );
                                },
                              ),
                              if (!widget.isTemporary) ...[
                                const SizedBox(width: 6),
                                Icon(
                                  Icons.edit_outlined,
                                  size: 16,
                                  color: theme.colorScheme.primary,
                                ),
                              ],
                            ],
                          ),
                          if (widget.isTemporary)
                            Text(
                              l10n.temporary_view_title,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
          actions: [
            IconButton(
              icon: const Icon(Icons.help_outline_rounded),
              tooltip: l10n.tutorial_help_tooltip,
              onPressed: () {
                AppTutorialService.showRecipeEditorTutorial(
                  context,
                  keys: _editorTutorialKeys,
                  onStepFocus: _handleTutorialStepFocus,
                  onFinish: _handleTutorialEnd,
                  onSkip: _handleTutorialEnd,
                );
              },
            ),
            if (!isSmallScreen) ...[
              if (!widget.isTemporary &&
                  (widget.recipeId != null || _currentRecipePk != null))
                IconButton(
                  key: const ValueKey('recipe_duplicate_button'),
                  icon: const Icon(Icons.copy_rounded),
                  tooltip: l10n.duplicate_button,
                  onPressed: _duplicateCurrentRecipe,
                ),
              _buildTimersMenu(theme, l10n),
            ] else ...[
              _buildToolsMenu(theme, l10n),
            ],
            if (!widget.isTemporary)
              IconButton(
                key: const ValueKey('recipe_share_button'),
                icon: const Icon(Icons.share_rounded),
                tooltip: l10n.share_recipe_menu_title,
                onPressed: _shareCurrentRecipe,
              ),
            if (!widget.isTemporary) ...[
              IconButton(
                icon: _isSaving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.check),
                onPressed: (_isLoading || _isSaving) ? null : _saveRecipe,
                tooltip: l10n.save_button,
              ),
            ],
          ],
        ),
        body: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : LayoutBuilder(
                builder: (context, constraints) {
                  final isDesktopWeb = constraints.maxWidth >= 640;
                  if (isDesktopWeb) {
                    return _buildDesktopWebLayout(
                      context,
                      theme,
                      l10n,
                      unitsAsync,
                      constraints,
                      _onPopRequested,
                    );
                  }
                  return _buildMobileLayout(
                    context,
                    theme,
                    l10n,
                    unitsAsync,
                    settings,
                  );
                },
              ),
      ), // close Scaffold (child of PopScope)
    ); // close PopScope
  }

  void _applyMarginPreset(double preset) {
    _profitMarginController.text = RecipeUtils.formatNumber(
      preset,
      decimalDigits: 0,
    );
    double yieldVal = RecipeUtils.parseFormattedNumber(_yieldController.text);
    if (yieldVal <= 0) yieldVal = 1.0;
    double totalCost = 0.0;
    for (var ing in _ingredients) {
      totalCost += ing.totalCost;
    }
    double recommendedPrice = RecipeUtils.calculatePriceFromMarkup(
      totalIngredientsCost: totalCost,
      yieldVal: yieldVal,
      targetMarkupPercent: preset,
    );
    _priceController.text = RecipeUtils.formatNumber(
      recommendedPrice,
      decimalDigits: 2,
    );
    _calculateSummary();
  }

  void _changeYieldBy(double delta) {
    final current = RecipeUtils.parseFormattedNumber(_yieldController.text);
    final baseVal = current <= 0 ? 1.0 : current;
    final newVal = (baseVal + delta).clamp(1.0, 99999.0);
    _applyYieldChange(newVal);
  }

  void _applyYieldChange(double newVal) {
    double totalCost = 0.0;
    for (var ing in _ingredients) {
      totalCost += ing.totalCost;
    }
    double targetMarkup = RecipeUtils.parseFormattedNumber(
      _profitMarginController.text,
    );
    if (targetMarkup <= 0 && totalCost > 0) targetMarkup = 30.0;
    double recommendedPrice = RecipeUtils.calculatePriceFromMarkup(
      totalIngredientsCost: totalCost,
      yieldVal: newVal,
      targetMarkupPercent: targetMarkup,
    );
    _priceController.text = RecipeUtils.formatNumber(
      recommendedPrice,
      decimalDigits: 2,
    );
    _yieldController.text = RecipeUtils.formatNumber(
      newVal,
      decimalDigits: newVal % 1 == 0 ? 0 : 2,
    );
    _calculateSummary();
  }

  Widget _buildWebScaleButton(ThemeData theme, AppLocalizations l10n) {
    return PopupMenuButton<double>(
      tooltip: l10n.scale_recipe_tooltip,
      onSelected: _openTemporaryScaledRecipe,
      itemBuilder: (context) => [
        _buildPopupMenuItem(context, 0.25, '1/4x'),
        _buildPopupMenuItem(context, 0.5, '1/2x'),
        _buildPopupMenuItem(context, 1.0, '1x'),
        _buildPopupMenuItem(context, 2.0, 'x2'),
        _buildPopupMenuItem(context, 3.0, 'x3'),
        _buildPopupMenuItem(context, 4.0, 'x4'),
        _buildPopupMenuItem(context, 5.0, 'x5'),
        const PopupMenuDivider(),
        PopupMenuItem<double>(
          value: -1.0,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.tune_rounded,
                size: 16,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Text(
                l10n.scale_by_ingredient,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ),
        ),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: theme.colorScheme.primary.withValues(alpha: 0.25),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.scale, size: 13, color: theme.colorScheme.primary),
            const SizedBox(width: 4),
            Text(
              l10n.scale_button,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(width: 2),
            Icon(
              Icons.arrow_drop_down,
              size: 14,
              color: theme.colorScheme.primary,
            ),
          ],
        ),
      ),
    );
  }

  void _startTimerFromMenu(String value, AppLocalizations l10n) {
    final index = int.tryParse(value.replaceFirst('start_timer_', ''));
    if (index != null && index >= 0 && index < _recipeTimers.length) {
      final timerData = _recipeTimers[index];
      final timerName = timerData.nameController.text.trim().isEmpty
          ? (_nameController.text.isEmpty
                ? l10n.recipe_timer_single
                : _nameController.text)
          : timerData.nameController.text.trim();
      ref
          .read(kitchenTimersProvider.notifier)
          .addTimer(timerName, timerData.durationSeconds);
      if (mounted) {
        GooeyToast.showSuccess(
          context,
          message: l10n.timer_started_snackbar(
            timerName,
            timerData.formattedDuration,
          ),
          duration: const Duration(seconds: 3),
          actionLabel: l10n.view_button,
          onAction: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const KitchenTimersScreen(),
              ),
            );
          },
        );
      }
    }
  }

  Widget _buildTimersMenu(ThemeData theme, AppLocalizations l10n) {
    if (_recipeTimers.isEmpty) {
      return IconButton(
        key: const ValueKey('recipe_timers_button'),
        icon: const Icon(Icons.timer_outlined),
        tooltip: l10n.timers_title,
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const KitchenTimersScreen(),
            ),
          );
        },
      );
    }

    return PopupMenuButton<String>(
      key: const ValueKey('recipe_timers_button'),
      icon: const Icon(Icons.timer_outlined),
      tooltip: l10n.timers_title,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      onSelected: (value) async {
        if (value == 'kitchen_timers') {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const KitchenTimersScreen(),
            ),
          );
        } else if (value == 'add_timer') {
          _showAddRecipeTimerDialog(theme, l10n);
        } else if (value.startsWith('start_timer_')) {
          _startTimerFromMenu(value, l10n);
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem<String>(
          value: 'kitchen_timers',
          child: Row(
            children: [
              Icon(
                Icons.timer_outlined,
                size: 20,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 12),
              Text(
                l10n.timers_title,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'add_timer',
          child: Row(
            children: [
              Icon(
                Icons.add_alarm_rounded,
                size: 20,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 12),
              Text(
                l10n.recipe_timer_add_badge,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        if (_recipeTimers.isNotEmpty) ...[
          const PopupMenuDivider(),
          ..._recipeTimers.asMap().entries.map((entry) {
            final idx = entry.key;
            final timer = entry.value;
            final name = timer.nameController.text.trim().isEmpty
                ? l10n.recipe_timer_single
                : timer.nameController.text.trim();
            return PopupMenuItem<String>(
              value: 'start_timer_$idx',
              child: Row(
                children: [
                  Icon(
                    Icons.play_arrow_rounded,
                    size: 20,
                    color: theme.colorScheme.secondary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '$name (${timer.formattedDuration})',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ],
    );
  }

  Future<void> _openMoldCalculator() async {
    final l10n = AppLocalizations.of(context)!;
    final kV = await Navigator.of(context).push<double>(
      MaterialPageRoute(
        builder: (ctx) => MoldCalculatorScreen(
          onApplyScaleFactor: (factor) => Navigator.of(ctx).pop(factor),
        ),
      ),
    );
    if (kV != null && kV > 0 && mounted) {
      _applyScaleMultiplier(kV);
      if (_ingredients.isNotEmpty) {
        GooeyToast.showSuccess(
          context,
          message: l10n.mold_calc_applied_factor_toast(
            RecipeUtils.formatNumber(
              kV,
              decimalDigits: 2,
              trimTrailingZeros: true,
            ),
          ),
        );
      }
    }
  }

  Widget _buildToolsMenu(ThemeData theme, AppLocalizations l10n) {
    return PopupMenuButton<String>(
      key: const ValueKey('recipe_tools_menu_button'),
      icon: const Icon(Icons.handyman_rounded),
      tooltip: l10n.tools_title,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      onSelected: (value) async {
        if (value == 'duplicate') {
          _duplicateCurrentRecipe();
        } else if (value == 'share_recipe') {
          _shareCurrentRecipe();
        } else if (value == 'kitchen_timers') {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const KitchenTimersScreen(),
            ),
          );
        } else if (value == 'mold_calculator') {
          await _openMoldCalculator();
        } else if (value == 'add_timer') {
          _showAddRecipeTimerDialog(theme, l10n);
        } else if (value.startsWith('start_timer_')) {
          _startTimerFromMenu(value, l10n);
        }
      },
      itemBuilder: (context) => [
        if (!widget.isTemporary) ...[
          if (widget.recipeId != null || _currentRecipePk != null)
            PopupMenuItem<String>(
              value: 'duplicate',
              child: Row(
                children: [
                  Icon(
                    Icons.copy_rounded,
                    size: 20,
                    color: theme.colorScheme.secondary,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    l10n.duplicate_button,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          PopupMenuItem<String>(
            value: 'share_recipe',
            child: Row(
              children: [
                Icon(
                  Icons.share_rounded,
                  size: 20,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 12),
                Text(
                  l10n.share_recipe_menu_title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          const PopupMenuDivider(),
        ],
        PopupMenuItem<String>(
          value: 'kitchen_timers',
          child: Row(
            children: [
              Icon(
                Icons.timer_outlined,
                size: 20,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.timers_title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'mold_calculator',
          child: Row(
            children: [
              Icon(
                Icons.straighten_rounded,
                size: 20,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.mold_calc_title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'add_timer',
          child: Row(
            children: [
              Icon(
                Icons.add_alarm_rounded,
                size: 20,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.recipe_timer_add_badge,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
        if (_recipeTimers.isNotEmpty) ...[
          const PopupMenuDivider(),
          ..._recipeTimers.asMap().entries.map((entry) {
            final idx = entry.key;
            final timer = entry.value;
            final name = timer.nameController.text.trim().isEmpty
                ? l10n.recipe_timer_single
                : timer.nameController.text.trim();
            return PopupMenuItem<String>(
              value: 'start_timer_$idx',
              child: Row(
                children: [
                  Icon(
                    Icons.play_arrow_rounded,
                    size: 20,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '$name (${timer.formattedDuration})',
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ],
    );
  }

  Widget _buildFinancialSectionHeader({
    required ThemeData theme,
    required String title,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 12, 6, 6),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.8,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }

  Widget _buildFinancialDataRow({
    required BuildContext context,
    required ThemeData theme,
    required IconData icon,
    required String label,
    required String value,
    Color? iconColor,
    bool isBold = false,
    bool isHighlighted = false,
    String? subtitle,
    Widget? trailingWidget,
  }) {
    final isDark = theme.brightness == Brightness.dark;
    final numberColor = isDark ? Colors.white : Colors.black;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isHighlighted ? 12 : 6,
        vertical: isHighlighted ? 10 : 7,
      ),
      margin: EdgeInsets.symmetric(vertical: isHighlighted ? 3 : 1),
      decoration: BoxDecoration(
        color: isHighlighted
            ? theme.colorScheme.primaryContainer.withValues(alpha: 0.35)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: isHighlighted
            ? Border.all(
                color: theme.colorScheme.primary.withValues(alpha: 0.35),
                width: 1.5,
              )
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: (iconColor ?? theme.colorScheme.primary).withValues(
                alpha: 0.12,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: 16,
              color: iconColor ?? theme.colorScheme.primary,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: isBold ? FontWeight.w800 : FontWeight.w600,
                    color: isHighlighted
                        ? theme.colorScheme.onPrimaryContainer
                        : theme.colorScheme.onSurface,
                    fontSize: isHighlighted ? 13 : 12,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 10.5,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (trailingWidget != null)
            trailingWidget
          else
            Text.rich(
              RecipeUtils.formatCurrencyTextSpan(
                context: context,
                text: value,
                currencySymbol: currency,
                style: TextStyle(
                  fontWeight: isBold ? FontWeight.w900 : FontWeight.w700,
                  fontSize: isHighlighted ? 14.5 : 12.5,
                  color: numberColor,
                ),
                currencyColor: numberColor,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFinancialEditableDataRow({
    required BuildContext context,
    required ThemeData theme,
    required IconData icon,
    required String label,
    required TextEditingController controller,
    required FocusNode focusNode,
    String? prefix,
    String? suffix,
    Color? iconColor,
  }) {
    final isDark = theme.brightness == Brightness.dark;
    final numberColor = isDark ? Colors.white : Colors.black;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: (iconColor ?? theme.colorScheme.primary).withValues(
                alpha: 0.12,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: 16,
              color: iconColor ?? theme.colorScheme.primary,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface,
                fontSize: 12,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 95,
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            decoration: null,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (prefix != null) ...[
                  Text(
                    prefix,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: numberColor,
                    ),
                  ),
                  const SizedBox(width: 2),
                ],
                Expanded(
                  child: TextField(
                    controller: controller,
                    focusNode: focusNode,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 12.5,
                      color: numberColor,
                    ),
                    decoration: InputDecoration(
                      border: const UnderlineInputBorder(),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: theme.colorScheme.outlineVariant
                              .withValues(alpha: 0.7),
                        ),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: theme.colorScheme.primary,
                          width: 1.5,
                        ),
                      ),
                      disabledBorder: InputBorder.none,
                      filled: false,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 2,
                        horizontal: 0,
                      ),
                    ),
                    onTap: () {
                      if (controller.text.isNotEmpty) {
                        controller.selection = TextSelection(
                          baseOffset: 0,
                          extentOffset: controller.text.length,
                        );
                      }
                    },
                    onEditingComplete: () => FocusScope.of(context).unfocus(),
                    onSubmitted: (_) => FocusScope.of(context).unfocus(),
                  ),
                ),
                if (suffix != null) ...[
                  const SizedBox(width: 2),
                  Text(
                    suffix,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: numberColor,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFinancialPortionsRow({
    required BuildContext context,
    required ThemeData theme,
    required AppLocalizations l10n,
  }) {
    final yieldVal = RecipeUtils.parseFormattedNumber(_yieldController.text);
    final isDark = theme.brightness == Brightness.dark;
    final numberColor = isDark ? Colors.white : Colors.black;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.people_outline_rounded,
                  size: 16,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.unit_portions,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface,
                    fontSize: 12,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              // Stepper: [-] [ Field ] [+]
              Container(
                height: 32,
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest.withValues(
                    alpha: 0.35,
                  ),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: theme.colorScheme.outlineVariant.withValues(
                      alpha: 0.4,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Decrement Button [-]
                    InkWell(
                      key: const ValueKey('decrement_portions_button'),
                      onTap: yieldVal > 1.0 ? () => _changeYieldBy(-1.0) : null,
                      borderRadius: const BorderRadius.horizontal(
                        left: Radius.circular(9),
                      ),
                      child: Container(
                        width: 28,
                        height: 30,
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.remove_rounded,
                          size: 15,
                          color: yieldVal > 1.0
                              ? theme.colorScheme.primary
                              : theme.colorScheme.outlineVariant,
                        ),
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 18,
                      color: theme.colorScheme.outlineVariant.withValues(
                        alpha: 0.4,
                      ),
                    ),
                    // Value Input
                    SizedBox(
                      width: 44,
                      child: TextField(
                        key: const ValueKey('right_panel_yield_field'),
                        controller: _yieldController,
                        focusNode: _rightPanelYieldFocusNode,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 12.5,
                          color: numberColor,
                        ),
                        decoration: InputDecoration(
                          border: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: theme.colorScheme.outlineVariant
                                  .withValues(alpha: 0.7),
                            ),
                          ),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: theme.colorScheme.outlineVariant
                                  .withValues(alpha: 0.7),
                            ),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: theme.colorScheme.primary,
                              width: 1.5,
                            ),
                          ),
                          disabledBorder: InputBorder.none,
                          filled: false,
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 2,
                            horizontal: 0,
                          ),
                        ),
                        onTap: () {
                          if (_yieldController.text.isNotEmpty) {
                            _yieldController.selection = TextSelection(
                              baseOffset: 0,
                              extentOffset: _yieldController.text.length,
                            );
                          }
                        },
                        onEditingComplete: () =>
                            FocusScope.of(context).unfocus(),
                        onSubmitted: (_) => FocusScope.of(context).unfocus(),
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 18,
                      color: theme.colorScheme.outlineVariant.withValues(
                        alpha: 0.4,
                      ),
                    ),
                    // Increment Button [+]
                    InkWell(
                      key: const ValueKey('increment_portions_button'),
                      onTap: () => _changeYieldBy(1.0),
                      borderRadius: const BorderRadius.horizontal(
                        right: Radius.circular(9),
                      ),
                      child: Container(
                        width: 28,
                        height: 30,
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.add_rounded,
                          size: 15,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          // Scale buttons row
          Row(
            children: [
              _buildWebScaleButton(theme, l10n),
              const SizedBox(width: 6),
              ...[0.25, 0.5, 2.0, 3.0, 4.0, 5.0].map((mult) {
                final key = mult == 0.25
                    ? 'scale_preset_x0_25'
                    : mult == 0.5
                    ? 'scale_preset_x0_5'
                    : 'scale_preset_x${mult.toInt()}';
                final label = RecipeUtils.formatMultiplier(mult);
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: InkWell(
                      key: ValueKey(key),
                      onTap: () => _openTemporaryScaledRecipe(mult),
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest
                              .withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: theme.colorScheme.outlineVariant.withValues(
                              alpha: 0.3,
                            ),
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          label,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: numberColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
          const SizedBox(height: 6),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              key: const ValueKey('scale_by_mold_web_button'),
              onPressed: _openMoldCalculator,
              icon: const Icon(Icons.straighten_rounded, size: 15),
              label: Text(l10n.mold_calc_title),
              style: OutlinedButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                textStyle: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWebPersistentFinancialPanel(
    BuildContext context,
    ThemeData theme,
    AppLocalizations l10n,
    Future<bool> Function() onPopRequested,
  ) {
    final currentMargin = RecipeUtils.parseFormattedNumber(
      _profitMarginController.text,
    );

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          left: BorderSide(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.35),
            width: 1,
          ),
        ),
      ),
      child: Column(
        children: [
          // Header Bar
          Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: theme.colorScheme.outlineVariant.withValues(
                    alpha: 0.25,
                  ),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer.withValues(
                      alpha: 0.7,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.receipt_long_rounded,
                    size: 18,
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.financial_summary_title,
                    softWrap: true,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3.5,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: theme.colorScheme.primary.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        l10n.recipe_editor_live,
                        softWrap: true,
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Scrollable List of Data
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children: [
                // SECTION 1: COSTOS
                _buildFinancialSectionHeader(
                  theme: theme,
                  title: l10n.financial_costs_section,
                ),
                _buildFinancialDataRow(
                  context: context,
                  theme: theme,
                  icon: Icons.inventory_2_outlined,
                  iconColor: theme.colorScheme.onSurfaceVariant,
                  label: l10n.total_cost,
                  value:
                      '$currency${RecipeUtils.formatNumber(_currentTotalCost)}',
                ),
                _buildFinancialPortionsRow(
                  context: context,
                  theme: theme,
                  l10n: l10n,
                ),
                _buildFinancialDataRow(
                  context: context,
                  theme: theme,
                  icon: Icons.pie_chart_outline_rounded,
                  iconColor: theme.colorScheme.onSurfaceVariant,
                  label: l10n.cost_per_portion,
                  value:
                      '$currency${RecipeUtils.formatNumber(_currentCostPerPortion)}',
                ),

                const SizedBox(height: 6),
                Divider(
                  height: 1,
                  thickness: 1,
                  color: theme.colorScheme.outlineVariant.withValues(
                    alpha: 0.2,
                  ),
                ),

                // SECTION 2: MARGEN Y PRECIOS
                _buildFinancialSectionHeader(
                  theme: theme,
                  title: l10n.financial_margin_pricing_section,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 4,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [15.0, 30.0, 50.0, 70.0].map((preset) {
                          final isSelected =
                              (currentMargin - preset).abs() < 0.5;
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 2,
                              ),
                              child: InkWell(
                                onTap: () => _applyMarginPreset(preset),
                                borderRadius: BorderRadius.circular(8),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? theme.colorScheme.primary
                                        : theme
                                              .colorScheme
                                              .surfaceContainerHighest
                                              .withValues(alpha: 0.35),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: isSelected
                                          ? theme.colorScheme.primary
                                          : theme.colorScheme.outlineVariant
                                                .withValues(alpha: 0.3),
                                    ),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    '${preset.toInt()}%',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: isSelected
                                          ? theme.colorScheme.onPrimary
                                          : (theme.brightness == Brightness.dark
                                              ? Colors.white
                                              : Colors.black),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                _buildFinancialEditableDataRow(
                  context: context,
                  theme: theme,
                  icon: Icons.percent_rounded,
                  iconColor: theme.colorScheme.primary,
                  label: l10n.financial_margin,
                  controller: _profitMarginController,
                  focusNode: _profitMarginFocusNode,
                  suffix: '%',
                ),
                _buildFinancialEditableDataRow(
                  context: context,
                  theme: theme,
                  icon: Icons.sell_outlined,
                  iconColor: theme.colorScheme.secondary,
                  label: l10n.financial_price,
                  controller: _priceController,
                  focusNode: _priceFocusNode,
                  prefix: currency,
                ),
                _buildFinancialEditableDataRow(
                  context: context,
                  theme: theme,
                  icon: Icons.point_of_sale_outlined,
                  iconColor: theme.colorScheme.secondary,
                  label: l10n.total_sale,
                  controller: _totalSaleController,
                  focusNode: _totalSaleFocusNode,
                  prefix: currency,
                ),

                const SizedBox(height: 6),
                Divider(
                  height: 1,
                  thickness: 1,
                  color: theme.colorScheme.outlineVariant.withValues(
                    alpha: 0.2,
                  ),
                ),

                // SECTION 3: RESULTADOS
                _buildFinancialSectionHeader(
                  theme: theme,
                  title: l10n.financial_results_section,
                ),
                // Highlighted Gross Profit row
                _buildFinancialDataRow(
                  context: context,
                  theme: theme,
                  icon: Icons.savings_outlined,
                  iconColor: theme.colorScheme.primary,
                  label: l10n.total_profit,
                  value:
                      '+$currency${RecipeUtils.formatNumber(_currentRevenue)}',
                  isBold: true,
                  isHighlighted: true,
                  subtitle:
                      '${_profitMarginController.text}% ${l10n.financial_margin.toLowerCase()}',
                ),
                const SizedBox(height: 3),
                _buildFinancialDataRow(
                  context: context,
                  theme: theme,
                  icon: Icons.trending_up_rounded,
                  iconColor: theme.colorScheme.primary,
                  label: l10n.profit_per_portion,
                  value:
                      '+$currency${RecipeUtils.formatNumber(_currentProfitPerPortion)}',
                  isBold: true,
                ),
                _buildFinancialDataRow(
                  context: context,
                  theme: theme,
                  icon: Icons.account_balance_wallet_outlined,
                  iconColor: theme.colorScheme.secondary,
                  label: l10n.financial_total_revenue,
                  value:
                      '$currency${RecipeUtils.formatNumber(_currentTotalRevenue)}',
                ),

                const SizedBox(height: 6),
                Divider(
                  height: 1,
                  thickness: 1,
                  color: theme.colorScheme.outlineVariant.withValues(
                    alpha: 0.2,
                  ),
                ),

                // SECTION 4: DATOS DE RECETA
                _buildFinancialSectionHeader(
                  theme: theme,
                  title: l10n.recipe_stats_section,
                ),
                _buildFinancialDataRow(
                  context: context,
                  theme: theme,
                  icon: Icons.egg_outlined,
                  iconColor: theme.colorScheme.onSurfaceVariant,
                  label: l10n.ingredients_title,
                  value: '${_ingredients.length}',
                ),
                if (_currentTotalWeightGrams > 0)
                  _buildFinancialDataRow(
                    context: context,
                    theme: theme,
                    icon: Icons.scale_outlined,
                    iconColor: theme.colorScheme.onSurfaceVariant,
                    label: l10n.total_weight,
                    value: RecipeUtils.formatWeight(_currentTotalWeightGrams),
                  ),
                if (_currentTotalVolumeMl > 0)
                  _buildFinancialDataRow(
                    context: context,
                    theme: theme,
                    icon: Icons.water_drop_outlined,
                    iconColor: theme.colorScheme.onSurfaceVariant,
                    label: l10n.total_volume,
                    value: RecipeUtils.formatVolume(_currentTotalVolumeMl),
                  ),
                _buildFinancialDataRow(
                  context: context,
                  theme: theme,
                  icon: Icons.format_list_numbered,
                  iconColor: theme.colorScheme.onSurfaceVariant,
                  label: l10n.recipe_steps,
                  value: '${_steps.length}',
                ),
                _buildFinancialDataRow(
                  context: context,
                  theme: theme,
                  icon: Icons.timer_outlined,
                  iconColor: theme.colorScheme.onSurfaceVariant,
                  label: l10n.recipe_timers_title,
                  value: '${_recipeTimers.length}',
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),

          // Bottom Action Buttons
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              border: Border(
                top: BorderSide(
                  color: theme.colorScheme.outlineVariant.withValues(
                    alpha: 0.25,
                  ),
                ),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!widget.isTemporary)
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      icon: _isSaving
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.check_rounded, size: 18),
                      label: Text(l10n.save_button),
                      onPressed: (_isLoading || _isSaving) ? null : _saveRecipe,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                if (widget.onClose != null) ...[
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.arrow_back_rounded, size: 18),
                      label: Text(l10n.back_button, softWrap: true),
                      onPressed: () async {
                        final ok = await onPopRequested();
                        if (ok && context.mounted) {
                          widget.onClose!();
                        }
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _selectCategory(RecipeCategory category) {
    if (_selectedCategory == category) return;
    final previousCategory = _selectedCategory;
    setState(() {
      _selectedCategory = category;
      final units = ref.read(unitsProvider).value ?? [];
      final settings = ref.read(settingsProvider);
      final wasCocktail = previousCategory == RecipeCategory.cocteleria;
      final isCocktail = _selectedCategory == RecipeCategory.cocteleria;

      for (var i = 0; i < _ingredients.length; i++) {
        final previous = _ingredients[i];
        final source = previous.sourceUnit;
        if (source == null) continue;
        final isVolume = UnitUtils.isVolume(source.category);
        final targetUnit = UnitUtils.getTargetUnit(
          source,
          units,
          settings,
          cocktail: isCocktail,
        );
        final shouldRoundMax2 = isVolume && (wasCocktail || isCocktail);
        final replacement = RecipeIngredientData(
          ingredient: previous.ingredient,
          initialAmount: shouldRoundMax2
              ? RecipeUtils.formatQuantity(previous.amount, maxDecimalDigits: 2)
              : previous.amount.toString(),
          sourceUnit: source,
          targetUnit: targetUnit,
          maxDecimalDigits: shouldRoundMax2 ? 2 : null,
          preferFraction: isCocktail && isVolume,
        );
        previous.amountController.removeListener(_calculateSummary);
        previous.amountController.dispose();
        replacement.amountController.addListener(_calculateSummary);
        _ingredients[i] = replacement;
      }
      _calculateSummary();
    });
  }

  Widget _buildCategorySelectorCard(ThemeData theme, AppLocalizations l10n) {
    final isDark = theme.brightness == Brightness.dark;
    const categories = RecipeCategory.values;

    Widget buildPill(RecipeCategory cat) {
      final isSelected = _selectedCategory == cat;

      final Color chipBg;
      final Color chipBorder;
      final Color chipFg;

      if (isSelected) {
        chipBg = isDark
            ? cat.color.withValues(alpha: 0.28)
            : cat.containerColor;
        chipBorder = cat.color;
        chipFg = isDark ? Colors.white : cat.onContainerColor;
      } else {
        chipBg = theme.colorScheme.surfaceContainerHighest.withValues(
          alpha: 0.4,
        );
        chipBorder = theme.colorScheme.outlineVariant.withValues(
          alpha: 0.25,
        );
        chipFg = theme.colorScheme.onSurfaceVariant;
      }

      return Material(
        color: Colors.transparent,
        child: InkWell(
          key: ValueKey('recipe_category_${cat.name}'),
          borderRadius: BorderRadius.circular(16),
          onTap: () => _selectCategory(cat),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: chipBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: chipBorder,
                width: isSelected ? 1.5 : 1.0,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: cat.color.withValues(alpha: 0.15),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(cat.icon, size: 18, color: chipFg),
                    const SizedBox(width: 6),
                    Text(
                      cat.localizedName(l10n),
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.w500,
                        color: chipFg,
                      ),
                      maxLines: 1,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return LayoutBuilder(
      key: const ValueKey('recipe_category_scroll'),
      builder: (context, constraints) {
        final useRow = constraints.maxWidth >= 280;
        if (useRow) {
          return Row(
            children: [
              for (int i = 0; i < categories.length; i++) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(child: buildPill(categories[i])),
              ],
            ],
          );
        }

        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final cat in categories)
              SizedBox(
                width: constraints.maxWidth,
                child: buildPill(cat),
              ),
          ],
        );
      },
    );
  }

  Widget _buildSpacesSelectorCard(ThemeData theme, AppLocalizations l10n) {
    final spaces =
        ref.watch(groupsStreamProvider).asData?.value ?? const <Group>[];
    final activeSpaces = spaces.where((space) => !space.isDeleted).toList();
    return Row(
      children: [
        Tooltip(
          message: l10n.groups_title,
          child: Icon(
            Icons.workspaces_outline,
            size: 18,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: SingleChildScrollView(
            key: const ValueKey('recipe_spaces_scroll'),
            scrollDirection: Axis.horizontal,
            child: Row(
              children: activeSpaces
                  .map((space) {
                    final spaceName = (space.id == 'group_default_principal' &&
                            (space.name == 'Principal' || space.name == 'Main'))
                        ? l10n.group_default_name
                        : space.name;
                    return Padding(
                      padding: const EdgeInsetsDirectional.only(end: 6),
                      child: FilterChip(
                        tooltip: spaceName,
                        visualDensity: VisualDensity.compact,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        labelStyle: theme.textTheme.labelMedium,
                        label: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 160),
                          child: Text(
                            spaceName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        selected: _selectedSpaceIds.contains(space.id),
                        onSelected: (selected) => setState(() {
                          if (selected) {
                            _selectedSpaceIds.add(space.id);
                          } else {
                            _selectedSpaceIds.remove(space.id);
                          }
                        }),
                      ),
                    );
                  })
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWebRecipeForm(
    BuildContext context,
    ThemeData theme,
    AppLocalizations l10n,
    AsyncValue<List<Unit>> unitsAsync,
  ) {
    return CustomScrollView(
      cacheExtent: 1000,
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(28.0, 20.0, 28.0, 0.0),
          sliver: SliverList.list(
            children: [
              if (_isScaledTemporarily) _buildScaledBanner(theme, l10n),
              if (isSampleManufacturingRecipe(widget.recipeId))
                _buildSampleRecipeBanner(theme, l10n),

              // Description Card
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest.withValues(
                    alpha: 0.2,
                  ),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.notes_rounded,
                          size: 18,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          l10n.recipe_description,
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _descriptionController,
                      textCapitalization: TextCapitalization.sentences,
                      maxLines: 3,
                      style: theme.textTheme.bodyMedium,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        filled: false,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                        hintText: l10n.recipe_description_hint,
                        hintStyle: TextStyle(color: theme.colorScheme.outlineVariant),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // Category Selector Card
              _buildCategorySelectorCard(theme, l10n),
              const SizedBox(height: 6),
              _buildSpacesSelectorCard(theme, l10n),
              const SizedBox(height: 16),

              // Ingredients Section Header
              KeyedSubtree(
                key: _editorTutorialKeys.recipeEditorIngredientsKey,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: _buildSectionHeader(
                        l10n.ingredients_title,
                        count: _ingredients.length,
                        badgeKey: const ValueKey('ingredients_counter_badge'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.tonalIcon(
                      onPressed: _showGlobalIngredientPicker,
                      icon: const Icon(Icons.add_rounded, size: 18),
                      label: Text(l10n.add_button),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const Divider(height: 1),
              const SizedBox(height: 12),

              // Recipe Scaling Selector Bar
              KeyedSubtree(
                key: _editorTutorialKeys.recipeEditorScaleBarKey,
                child: _buildScaleSelectorBar(theme, l10n),
              ),

              // Ingredient Sorting Controls
              _buildIngredientSortControls(theme, l10n),
            ],
          ),
        ),

        // Ingredients List (Virtualized Sliver)
        unitsAsync.when(
          data: (units) => _buildIngredientsSliver(
            context: context,
            theme: theme,
            l10n: l10n,
            units: units,
            horizontalPadding: 28.0,
          ),
          loading: () => const SliverToBoxAdapter(
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (e, _) => SliverToBoxAdapter(
            child: Center(child: Text(e.toString())),
          ),
        ),

        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 28.0),
          sliver: SliverList.list(
            children: [
              const SizedBox(height: 32),

              // Steps Section Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: _buildSectionHeader(
                      l10n.recipe_steps,
                      count: _steps.length,
                      badgeKey: const ValueKey('steps_counter_badge'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.tonalIcon(
                    onPressed: () => _addStep(),
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: Text(l10n.add_button),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Divider(height: 1),
              const SizedBox(height: 16),
            ],
          ),
        ),

        // Steps List (Virtualized Sliver)
        _buildStepsSliver(
          theme: theme,
          l10n: l10n,
          horizontalPadding: 28.0,
        ),

        SliverPadding(
          padding: const EdgeInsets.fromLTRB(28.0, 32.0, 28.0, 48.0),
          sliver: SliverToBoxAdapter(
            child: _buildRecipeTimersSection(theme, l10n),
          ),
        ),
      ],
    );
  }

  void _openIngredientInRightPanel(Ingredient ingredient) {
    setState(() {
      _previousRightPanelMode =
          _webRightPanelMode == WebRecipeRightPanelMode.ingredientPicker
          ? WebRecipeRightPanelMode.ingredientPicker
          : WebRecipeRightPanelMode.financials;
      _selectedIngredientForEdit = ingredient;
      _webRightPanelMode = WebRecipeRightPanelMode.editIngredient;
    });
  }

  void _updateIngredientInRecipe(Ingredient updated) {
    final units = ref.read(unitsProvider).value ?? [];
    final settings = ref.read(settingsProvider);
    final sourceUnit = units
        .where((u) => u.unitPk == updated.unitFk)
        .firstOrNull;
    final targetUnit = sourceUnit != null
        ? UnitUtils.getTargetUnit(
            sourceUnit,
            units,
            settings,
            cocktail: _selectedCategory == RecipeCategory.cocteleria,
          )
        : null;

    bool changed = false;
    for (int i = 0; i < _ingredients.length; i++) {
      if (_ingredients[i].ingredient.ingredientPk == updated.ingredientPk) {
        final old = _ingredients[i];
        final updatedData = RecipeIngredientData(
          ingredient: updated,
          initialTargetAmount: old.amountController.text,
          sourceUnit: sourceUnit ?? old.sourceUnit,
          targetUnit: targetUnit ?? old.targetUnit,
        );
        updatedData.amountController.addListener(_calculateSummary);
        old.amountController.removeListener(_calculateSummary);
        old.amountController.dispose();
        _ingredients[i] = updatedData;
        changed = true;
      }
    }
    if (changed && mounted) {
      setState(() {
        _calculateSummary();
      });
      if (widget.recipeId != null && !widget.isTemporary) {
        _saveRecipe(popOnSuccess: false);
      }
    }
  }

  Widget _buildDesktopWebRightPanel(
    BuildContext context,
    ThemeData theme,
    AppLocalizations l10n,
    Future<bool> Function() onPopRequested,
  ) {
    switch (_webRightPanelMode) {
      case WebRecipeRightPanelMode.financials:
        return KeyedSubtree(
          key: _editorTutorialKeys.recipeEditorFinanceKey,
          child: _buildWebPersistentFinancialPanel(
            context,
            theme,
            l10n,
            onPopRequested,
          ),
        );
      case WebRecipeRightPanelMode.ingredientPicker:
        return Container(
          decoration: BoxDecoration(color: theme.colorScheme.surface),
          child: GlobalIngredientPickerSheet(
            isPanel: true,
            currentIngredients: _ingredients,
            showPickerIngredientOptionsModal: _showPickerIngredientOptionsModal,
            onClose: () {
              setState(() {
                _webRightPanelMode = WebRecipeRightPanelMode.financials;
              });
            },
            onOpenNewIngredient: ([initialName]) {
              setState(() {
                _newIngredientInitialName = initialName;
                _previousRightPanelMode =
                    WebRecipeRightPanelMode.ingredientPicker;
                _webRightPanelMode = WebRecipeRightPanelMode.newIngredient;
              });
            },
            onAddIngredients: (selectedResults) {
              _addSelectedIngredients(selectedResults);
              setState(() {
                _webRightPanelMode = WebRecipeRightPanelMode.financials;
              });
            },
          ),
        );
      case WebRecipeRightPanelMode.newIngredient:
        return Container(
          decoration: BoxDecoration(color: theme.colorScheme.surface),
          child: AddIngredientScreen(
            initialName: _newIngredientInitialName,
            onClose: () {
              ref.read(webLayoutProvider.notifier).closeIngredientDetail();
              if (mounted) {
                setState(() {
                  _newIngredientInitialName = null;
                  _webRightPanelMode =
                      _previousRightPanelMode ==
                          WebRecipeRightPanelMode.ingredientPicker
                      ? WebRecipeRightPanelMode.ingredientPicker
                      : WebRecipeRightPanelMode.financials;
                });
              }
            },
          ),
        );
      case WebRecipeRightPanelMode.editIngredient:
        return Container(
          decoration: BoxDecoration(color: theme.colorScheme.surface),
          child: AddIngredientScreen(
            key: ValueKey(
              'edit_ing_${_selectedIngredientForEdit?.ingredientPk}',
            ),
            ingredient: _selectedIngredientForEdit,
            onClose: () async {
              if (_selectedIngredientForEdit != null) {
                final db = ref.read(databaseProvider);
                final updated = await db.getIngredientById(
                  _selectedIngredientForEdit!.ingredientPk,
                );
                if (updated != null && mounted) {
                  _updateIngredientInRecipe(updated);
                }
              }
              ref.read(webLayoutProvider.notifier).closeIngredientDetail();
              if (mounted) {
                setState(() {
                  _selectedIngredientForEdit = null;
                  _webRightPanelMode =
                      _previousRightPanelMode ==
                          WebRecipeRightPanelMode.ingredientPicker
                      ? WebRecipeRightPanelMode.ingredientPicker
                      : WebRecipeRightPanelMode.financials;
                });
              }
            },
          ),
        );
    }
  }

  Widget _buildDesktopWebLayout(
    BuildContext context,
    ThemeData theme,
    AppLocalizations l10n,
    AsyncValue<List<Unit>> unitsAsync,
    BoxConstraints constraints,
    Future<bool> Function() onPopRequested,
  ) {
    final double rightPanelWidth = constraints.maxWidth < 820
        ? 340.0
        : (constraints.maxWidth < 1100 ? 380.0 : 420.0);

    return Form(
      key: _formKey,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _buildWebRecipeForm(context, theme, l10n, unitsAsync),
          ),
          VerticalDivider(
            width: 1,
            thickness: 1,
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.35),
          ),
          SizedBox(
            width: rightPanelWidth,
            child: _buildDesktopWebRightPanel(
              context,
              theme,
              l10n,
              onPopRequested,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileLayout(
    BuildContext context,
    ThemeData theme,
    AppLocalizations l10n,
    AsyncValue<List<Unit>> unitsAsync,
    SettingsState settings,
  ) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 880),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Expanded(
                child: CustomScrollView(
                  cacheExtent: 1000,
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 22.0),
                      sliver: SliverList.list(
                        children: [
                          if (_isScaledTemporarily) ...[
                            const SizedBox(height: 12),
                            _buildScaledBanner(theme, l10n),
                          ],
                          if (isSampleManufacturingRecipe(widget.recipeId)) ...[
                            const SizedBox(height: 12),
                            _buildSampleRecipeBanner(theme, l10n),
                          ],
                          const SizedBox(height: 16),
                          _buildSectionHeader(l10n.recipe_name),
                          const SizedBox(height: 6),
                          _buildCustomTextField(
                            key: const ValueKey('recipe_name_input'),
                            controller: _nameController,
                            focusNode: _nameFocusNode,
                            label: '',
                            hint: l10n.recipe_name,
                            readOnly: widget.isTemporary,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return l10n.recipe_editor_please_enter_name;
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildSectionHeader(l10n.recipe_description),
                              IconButton(
                                icon: Icon(
                                  _isDescriptionExpanded
                                      ? Icons.keyboard_arrow_up
                                      : Icons.keyboard_arrow_down,
                                  color: theme.colorScheme.primary,
                                ),
                                onPressed: () => setState(() {
                                  _isDescriptionExpanded =
                                      !_isDescriptionExpanded;
                                }),
                              ),
                            ],
                          ),
                          if (_isDescriptionExpanded) ...[
                            _buildCustomTextField(
                              controller: _descriptionController,
                              label: '',
                              hint: l10n.recipe_description_hint,
                              maxLines: 3,
                            ),
                            const SizedBox(height: 8),
                          ],
                          const SizedBox(height: 12),
                          _buildCategorySelectorCard(theme, l10n),
                          const SizedBox(height: 6),
                          _buildSpacesSelectorCard(theme, l10n),
                          const SizedBox(height: 16),
                          KeyedSubtree(
                            key: _editorTutorialKeys.recipeEditorIngredientsKey,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: _buildSectionHeader(
                                    l10n.ingredients_title,
                                    count: _ingredients.length,
                                    badgeKey: const ValueKey(
                                      'ingredients_counter_badge_mobile',
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                InkWell(
                                  onTap: _showGlobalIngredientPicker,
                                  borderRadius: BorderRadius.circular(20),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: theme.colorScheme.surface
                                          .withValues(alpha: 0.45),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: theme.colorScheme.outlineVariant
                                            .withValues(alpha: 0.35),
                                        width: 1,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.add_rounded,
                                          size: 15,
                                          color: theme.colorScheme.primary,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          l10n.add_button,
                                          style: TextStyle(
                                            fontSize: 11.5,
                                            fontWeight: FontWeight.w700,
                                            color: theme.colorScheme.primary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Divider(height: 1),
                          const SizedBox(height: 12),

                          // Recipe Scaling Selector Bar
                          KeyedSubtree(
                            key: _editorTutorialKeys.recipeEditorScaleBarKey,
                            child: _buildScaleSelectorBar(theme, l10n),
                          ),

                          // Ingredient Sorting Controls
                          _buildIngredientSortControls(theme, l10n),
                        ],
                      ),
                    ),
                    unitsAsync.when(
                      data: (units) => _buildIngredientsSliver(
                        context: context,
                        theme: theme,
                        l10n: l10n,
                        units: units,
                        horizontalPadding: 22.0,
                      ),
                      loading: () => const SliverToBoxAdapter(
                        child: Center(child: CircularProgressIndicator()),
                      ),
                      error: (e, _) => SliverToBoxAdapter(
                        child: Center(child: Text(e.toString())),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 22.0),
                      sliver: SliverList.list(
                        children: [
                          const SizedBox(height: 32),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: _buildSectionHeader(
                                  l10n.recipe_steps,
                                  count: _steps.length,
                                  badgeKey: const ValueKey(
                                    'steps_counter_badge_mobile',
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              InkWell(
                                onTap: () => _addStep(),
                                borderRadius: BorderRadius.circular(20),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.surface.withValues(
                                      alpha: 0.45,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: theme.colorScheme.outlineVariant
                                          .withValues(alpha: 0.35),
                                      width: 1,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.add_rounded,
                                        size: 15,
                                        color: theme.colorScheme.primary,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        l10n.add_button,
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w700,
                                          color: theme.colorScheme.primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          const Divider(height: 1),
                          const SizedBox(height: 16),
                        ],
                      ),
                    ),
                    _buildStepsSliver(
                      theme: theme,
                      l10n: l10n,
                      horizontalPadding: 22.0,
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(22.0, 0.0, 22.0, 48.0),
                      sliver: SliverToBoxAdapter(
                        child: _buildRecipeTimersSection(theme, l10n),
                      ),
                    ),
                  ],
                ),
              ),
              AnimatedSize(
                duration: settings.animationsEnabled
                    ? const Duration(milliseconds: 250)
                    : Duration.zero,
                curve: Curves.fastOutSlowIn,
                alignment: Alignment.bottomCenter,
                child: AnimatedSwitcher(
                  duration: settings.animationsEnabled
                      ? const Duration(milliseconds: 250)
                      : Duration.zero,
                  reverseDuration: settings.animationsEnabled
                      ? const Duration(milliseconds: 200)
                      : Duration.zero,
                  layoutBuilder:
                      (Widget? currentChild, List<Widget> previousChildren) {
                        return Stack(
                          alignment: Alignment.bottomCenter,
                          children: <Widget>[
                            ...previousChildren,
                            ?currentChild,
                          ],
                        );
                      },
                  transitionBuilder:
                      (Widget child, Animation<double> animation) {
                        final isIncoming =
                            (child.key ==
                                    const ValueKey('expanded_financials') &&
                                _showBottomFinancials) ||
                            (child.key ==
                                    const ValueKey('collapsed_financials') &&
                                !_showBottomFinancials);

                        final curvedAnimation = CurvedAnimation(
                          parent: animation,
                          curve: isIncoming
                              ? Curves.easeOutCubic
                              : Curves.easeInCubic,
                        );

                        return FadeTransition(
                          opacity: curvedAnimation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0.0, 0.3),
                              end: Offset.zero,
                            ).animate(curvedAnimation),
                            child: child,
                          ),
                        );
                      },
                  child: KeyedSubtree(
                    key: _editorTutorialKeys.recipeEditorFinanceKey,
                    child: _showBottomFinancials
                        ? _buildBottomFinancials(context)
                        : _buildCollapsedBottomFinancials(context),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomFinancials(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Container(
      key: const ValueKey('expanded_financials'),
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 15,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      padding: EdgeInsets.only(
        left: 14,
        right: 14,
        top: 8,
        bottom: MediaQuery.of(context).padding.bottom + 8,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: () => setState(() => _showBottomFinancials = false),
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 4.0,
                horizontal: 12.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.hide_financial_summary,
                    softWrap: true,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.keyboard_arrow_down,
                    color: theme.colorScheme.primary,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),

          // --- ROW 1 (3 COLUMNS): Margin, Portions, Price per Portion ---
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _buildFinancialInputCard(
                    theme: theme,
                    label: l10n.financial_margin,
                    controller: _profitMarginController,
                    suffix: '%',
                    focusNode: _profitMarginFocusNode,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildFinancialInputCard(
                    theme: theme,
                    label: l10n.unit_portions,
                    controller: _yieldController,
                    focusNode: _yieldFocusNode,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildFinancialInputCard(
                    theme: theme,
                    label: l10n.financial_price,
                    controller: _priceController,
                    prefix: currency,
                    focusNode: _priceFocusNode,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // --- ROW 2: Fixed Total Profit on Left, Scrollable Metrics on Right ---
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // FIXED ON LEFT: Total Profit
                _buildMetricCard(
                  theme: theme,
                  label: l10n.total_profit,
                  value:
                      '$currency${RecipeUtils.formatNumber(_currentRevenue)}',
                  color: theme.colorScheme.primary,
                  isHighlighted: true,
                  minWidth: 110,
                ),
                const SizedBox(width: 6),
                VerticalDivider(
                  width: 10,
                  thickness: 1,
                  color: theme.colorScheme.outlineVariant.withValues(
                    alpha: 0.3,
                  ),
                ),
                const SizedBox(width: 2),
                // SCROLLABLE ON RIGHT: Other metric figures
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    child: Row(
                      children: [
                        _buildMetricCard(
                          theme: theme,
                          label: l10n.total_cost,
                          value:
                              '$currency${RecipeUtils.formatNumber(_currentTotalCost)}',
                          color: theme.colorScheme.onSurface,
                        ),
                        const SizedBox(width: 6),
                        _buildMetricCard(
                          theme: theme,
                          label: l10n.total_sale,
                          value:
                              '$currency${RecipeUtils.formatNumber(_currentTotalRevenue)}',
                          color: theme.colorScheme.secondary,
                        ),
                        const SizedBox(width: 6),
                        _buildMetricCard(
                          theme: theme,
                          label: l10n.cost_per_portion,
                          value:
                              '$currency${RecipeUtils.formatNumber(_currentCostPerPortion)}',
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 6),
                        _buildMetricCard(
                          theme: theme,
                          label: l10n.profit_per_portion,
                          value:
                              '$currency${RecipeUtils.formatNumber(_currentProfitPerPortion)}',
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 6),
                        _buildMetricCard(
                          theme: theme,
                          label: l10n.sale_per_portion,
                          value:
                              '$currency${RecipeUtils.formatNumber(RecipeUtils.parseFormattedNumber(_priceController.text))}',
                          color: theme.colorScheme.secondary,
                        ),
                        if (_currentTotalWeightGrams > 0) ...[
                          const SizedBox(width: 6),
                          _buildMetricCard(
                            theme: theme,
                            label: l10n.total_weight,
                            value: RecipeUtils.formatWeight(
                              _currentTotalWeightGrams,
                            ),
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ],
                        if (_currentTotalVolumeMl > 0) ...[
                          const SizedBox(width: 6),
                          _buildMetricCard(
                            theme: theme,
                            label: l10n.total_volume,
                            value: RecipeUtils.formatVolume(
                              _currentTotalVolumeMl,
                            ),
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFinancialInputCard({
    required ThemeData theme,
    required String label,
    required TextEditingController controller,
    String? prefix,
    String? suffix,
    required FocusNode focusNode,
  }) {
    final isDark = theme.brightness == Brightness.dark;
    final numberColor = isDark ? Colors.white : Colors.black;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(
          alpha: 0.25,
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        children: [
          SizedBox(
            height: 24,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                label,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.bold,
                  fontSize: 9.5,
                  height: 1.1,
                ),
                softWrap: true,
                maxLines: 2,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              if (prefix != null)
                Text(
                  '$prefix ',
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: numberColor,
                    fontSize: 12,
                  ),
                ),
              Expanded(
                child: TextField(
                  controller: controller,
                  focusNode: focusNode,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  textInputAction: TextInputAction.done,
                  onTap: () {
                    if (controller.text.isNotEmpty) {
                      controller.selection = TextSelection(
                        baseOffset: 0,
                        extentOffset: controller.text.length,
                      );
                    }
                  },
                  onEditingComplete: () => FocusScope.of(context).unfocus(),
                  onSubmitted: (_) => FocusScope.of(context).unfocus(),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                    fontSize: 13.5,
                    color: numberColor,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 2,
                      horizontal: 0,
                    ),
                    border: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: theme.colorScheme.outlineVariant
                            .withValues(alpha: 0.7),
                      ),
                    ),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: theme.colorScheme.outlineVariant
                            .withValues(alpha: 0.7),
                      ),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: theme.colorScheme.primary,
                        width: 1.5,
                      ),
                    ),
                    disabledBorder: InputBorder.none,
                    filled: false,
                  ),
                ),
              ),
              if (suffix != null)
                Text(
                  suffix,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: numberColor,
                    fontSize: 12,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard({
    required ThemeData theme,
    required String label,
    required String value,
    required Color color,
    bool isHighlighted = false,
    double? minWidth,
  }) {
    final isDark = theme.brightness == Brightness.dark;
    final numberColor = isDark ? Colors.white : Colors.black;

    return Container(
      constraints: BoxConstraints(minWidth: minWidth ?? 115),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: isHighlighted
            ? color.withValues(alpha: 0.12)
            : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isHighlighted
              ? color.withValues(alpha: 0.4)
              : Colors.transparent,
          width: isHighlighted ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              fontSize: 9.5,
              fontWeight: FontWeight.bold,
              height: 1.1,
            ),
            softWrap: true,
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text.rich(
              RecipeUtils.formatCurrencyTextSpan(
                context: context,
                text: value,
                currencySymbol: currency,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: numberColor,
                  fontSize: 13.5,
                ),
                currencyColor: numberColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCollapsedBottomFinancials(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final totalCostStr =
        '$currency${RecipeUtils.formatNumber(_currentTotalCost)}';
    final pricePerPortionStr =
        '$currency${RecipeUtils.formatNumber(RecipeUtils.parseFormattedNumber(_priceController.text))}';
    final profitPerPortionStr =
        '$currency${RecipeUtils.formatNumber(_currentProfitPerPortion)}';

    return InkWell(
      key: const ValueKey('collapsed_financials'),
      onTap: () => setState(() => _showBottomFinancials = true),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 5,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 6,
          bottom: MediaQuery.of(context).padding.bottom + 8,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  l10n.show_financial_summary,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                  softWrap: true,
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.keyboard_arrow_up,
                  color: theme.colorScheme.primary,
                  size: 20,
                ),
              ],
            ),
            const SizedBox(height: 2),
            Row(
              children: [
                Expanded(
                  child: _buildCollapsedMetric(
                    context,
                    l10n.total_cost,
                    totalCostStr,
                  ),
                ),
                Expanded(
                  child: _buildCollapsedMetric(
                    context,
                    l10n.price_per_portion,
                    pricePerPortionStr,
                  ),
                ),
                Expanded(
                  child: _buildCollapsedMetric(
                    context,
                    l10n.gain_per_portion,
                    profitPerPortionStr,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCollapsedMetric(
    BuildContext context,
    String label,
    String value,
  ) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final numberColor = isDark ? Colors.white : Colors.black;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
            fontSize: 10,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w900,
            color: numberColor,
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, {int? count, Key? badgeKey}) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Flexible(
          child: Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w900,
              letterSpacing: 0.5,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (count != null) ...[
          const SizedBox(width: 8),
          Container(
            key: badgeKey,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '$count',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onPrimaryContainer,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildCustomTextField({
    Key? key,
    required TextEditingController controller,
    required String label,
    String? hint,
    int maxLines = 1,
    bool readOnly = false,
    TextCapitalization textCapitalization = TextCapitalization.sentences,
    String? Function(String?)? validator,
    FocusNode? focusNode,
  }) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 4.0, bottom: 6.0),
            child: Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        TextFormField(
          key: key,
          controller: controller,
          focusNode: focusNode,
          maxLines: maxLines,
          textCapitalization: textCapitalization,
          validator: validator,
          readOnly: readOnly,
          decoration: InputDecoration(
            hintText: hint,
            filled: !readOnly,
            fillColor: theme.colorScheme.surfaceContainerHighest.withValues(
              alpha: 0.2,
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: readOnly ? 4 : 16,
              vertical: readOnly ? 4 : 12,
            ),
            border: readOnly
                ? InputBorder.none
                : const OutlineInputBorder(borderSide: BorderSide.none),
            enabledBorder: readOnly
                ? InputBorder.none
                : OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(
                      color: theme.colorScheme.outlineVariant.withValues(
                        alpha: 0.5,
                      ),
                    ),
                  ),
            focusedBorder: readOnly
                ? InputBorder.none
                : OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(
                      color: theme.colorScheme.primary,
                      width: 2,
                    ),
                  ),
          ),
          style: readOnly
              ? theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                )
              : null,
        ),
      ],
    );
  }

  Widget _buildEmptyPlaceholder(String message, IconData icon) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(40.0),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 48, color: theme.colorScheme.outline),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScaleOptionChip({
    required ThemeData theme,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    required Key key,
    IconData? icon,
    String? tooltip,
  }) {
    final chip = Material(
      color: Colors.transparent,
      child: InkWell(
        key: key,
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: isSelected
                ? theme.colorScheme.primaryContainer
                : theme.colorScheme.surfaceContainerHighest.withValues(
                    alpha: 0.35,
                  ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected
                  ? theme.colorScheme.primary.withValues(alpha: 0.7)
                  : theme.colorScheme.outlineVariant.withValues(alpha: 0.25),
              width: isSelected ? 1.5 : 1,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: theme.colorScheme.primary.withValues(alpha: 0.12),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 13,
                  color: isSelected
                      ? theme.colorScheme.onPrimaryContainer
                      : theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: 4),
              ],
              Text(
                label,
                softWrap: true,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                  color: isSelected
                      ? theme.colorScheme.onPrimaryContainer
                      : theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (tooltip != null) {
      return Tooltip(message: tooltip, child: chip);
    }
    return chip;
  }

  void _showScaleByPortionsDialog(ThemeData theme, AppLocalizations l10n) {
    if (_ingredients.isEmpty) {
      GooeyToast.showWarning(
        context,
        message: l10n.recipe_editor_add_ingredients_to_scale,
      );
      return;
    }

    final baseYieldStr = _unscaledYieldText ?? _yieldController.text;
    final baseYield = RecipeUtils.parseFormattedNumber(baseYieldStr);
    final validBaseYield = baseYield <= 0 ? 1.0 : baseYield;
    final currentYield = RecipeUtils.parseFormattedNumber(
      _yieldController.text,
    );
    final targetController = TextEditingController(
      text: RecipeUtils.formatQuantity(
        currentYield > 0 ? currentYield : validBaseYield,
      ),
    );

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final targetYield = RecipeUtils.parseFormattedNumber(
              targetController.text,
            );
            final scaleMultiplier = RecipeUtils.calculatePortionScaleMultiplier(
              baseServings: validBaseYield,
              targetServings: targetYield,
            );
            final isValid = targetYield > 0;

            return AlertDialog(
              key: const ValueKey('scale_by_portions_dialog'),
              title: Row(
                children: [
                  Icon(
                    Icons.people_outline_rounded,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${l10n.scale_button} - ${l10n.unit_portions}',
                      softWrap: true,
                    ),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    '${l10n.unit_portions}: ${RecipeUtils.formatQuantity(validBaseYield)}',
                    style: TextStyle(
                      fontSize: 13,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    softWrap: true,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    key: const ValueKey('target_portions_input'),
                    controller: targetController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: l10n.target_quantity,
                      suffixText: l10n.unit_portions.toLowerCase(),
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: (_) => setDialogState(() {}),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer.withValues(
                        alpha: 0.35,
                      ),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: theme.colorScheme.primary.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.scale_factor_label(
                            RecipeUtils.formatQuantity(scaleMultiplier),
                          ),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: theme.colorScheme.primary,
                          ),
                          softWrap: true,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            RecipeUtils.formatMultiplier(scaleMultiplier),
                            style: TextStyle(
                              color: theme.colorScheme.onPrimary,
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: Text(l10n.cancel_button, softWrap: true),
                ),
                FilledButton(
                  key: const ValueKey('apply_scale_by_portions_button'),
                  onPressed: isValid
                      ? () {
                          Navigator.of(dialogContext).pop();
                          _applyScaledAmounts(scaleMultiplier, targetYield);
                        }
                      : null,
                  child: Text(l10n.apply_button, softWrap: true),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showCustomMultiplierDialog(ThemeData theme, AppLocalizations l10n) {
    if (_ingredients.isEmpty) {
      GooeyToast.showWarning(
        context,
        message: l10n.recipe_editor_add_ingredients_to_scale,
      );
      return;
    }

    final baseYieldStr = _unscaledYieldText ?? _yieldController.text;
    final baseYield = RecipeUtils.parseFormattedNumber(baseYieldStr);
    final validBaseYield = baseYield <= 0 ? 1.0 : baseYield;
    final multiplierController = TextEditingController(
      text: RecipeUtils.formatQuantity(_activeScaleMultiplier ?? 1.0),
    );

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final parsedMultiplier = RecipeUtils.parseFormattedNumber(
              multiplierController.text,
            );
            final isValid = parsedMultiplier > 0;
            final displayMultiplier = isValid ? parsedMultiplier : 0.0;
            final resultingYield = validBaseYield * displayMultiplier;

            return AlertDialog(
              key: const ValueKey('scale_custom_multiplier_dialog'),
              title: Row(
                children: [
                  Icon(
                    Icons.edit_rounded,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.scale_custom_multiplier_title,
                      softWrap: true,
                    ),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    key: const ValueKey('custom_multiplier_input'),
                    controller: multiplierController,
                    autofocus: true,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: l10n.scale_custom_multiplier_label,
                      hintText: l10n.scale_custom_multiplier_hint,
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: (_) => setDialogState(() {}),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer.withValues(
                        alpha: 0.35,
                      ),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: theme.colorScheme.primary.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            '${l10n.unit_portions}: ${RecipeUtils.formatQuantity(resultingYield)}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: theme.colorScheme.primary,
                            ),
                            softWrap: true,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            RecipeUtils.formatMultiplier(displayMultiplier),
                            style: TextStyle(
                              color: theme.colorScheme.onPrimary,
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: Text(l10n.cancel_button, softWrap: true),
                ),
                FilledButton(
                  key: const ValueKey('apply_custom_multiplier_button'),
                  onPressed: isValid
                      ? () {
                          Navigator.of(dialogContext).pop();
                          _applyScaleMultiplier(parsedMultiplier);
                        }
                      : null,
                  child: Text(l10n.apply_button, softWrap: true),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showScaleByBatchDialog(ThemeData theme, AppLocalizations l10n) {
    if (_ingredients.isEmpty) {
      GooeyToast.showWarning(
        context,
        message: l10n.recipe_editor_add_ingredients_to_scale,
      );
      return;
    }

    final baseYieldStr = _unscaledYieldText ?? _yieldController.text;
    final baseYield = RecipeUtils.parseFormattedNumber(baseYieldStr);
    final validBaseYield = baseYield <= 0 ? 1.0 : baseYield;
    final batchCountController = TextEditingController(
      text: RecipeUtils.formatQuantity(_activeBatchCount ?? 1.0),
    );
    final portionsPerBatchController = TextEditingController(
      text: RecipeUtils.formatQuantity(
        _activePortionsPerBatch ?? validBaseYield,
      ),
    );

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final batchCount = RecipeUtils.parseFormattedNumber(
              batchCountController.text,
            );
            final portionsPerBatch = RecipeUtils.parseFormattedNumber(
              portionsPerBatchController.text,
            );
            final isValid = batchCount > 0 && portionsPerBatch > 0;
            final result = RecipeUtils.calculateBatchPortionScale(
              baseServings: validBaseYield,
              batchCount: batchCount,
              portionsPerBatch: portionsPerBatch,
            );

            return AlertDialog(
              key: const ValueKey('scale_by_batch_dialog'),
              title: Row(
                children: [
                  Icon(
                    Icons.layers_rounded,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.scale_batch_title,
                      softWrap: true,
                    ),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    '${l10n.unit_portions}: ${RecipeUtils.formatQuantity(validBaseYield)}',
                    style: TextStyle(
                      fontSize: 13,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    softWrap: true,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    key: const ValueKey('batch_count_input'),
                    controller: batchCountController,
                    autofocus: true,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: l10n.scale_batch_count_label,
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: (_) => setDialogState(() {}),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    key: const ValueKey('portions_per_batch_input'),
                    controller: portionsPerBatchController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: l10n.scale_batch_portions_label,
                      suffixText: l10n.unit_portions.toLowerCase(),
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: (_) => setDialogState(() {}),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer.withValues(
                        alpha: 0.35,
                      ),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: theme.colorScheme.primary.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            isValid
                                ? '${RecipeUtils.formatQuantity(batchCount)} × ${RecipeUtils.formatQuantity(portionsPerBatch)} = ${RecipeUtils.formatQuantity(result.totalPortions)} ${l10n.unit_portions.toLowerCase()}'
                                : '—',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: theme.colorScheme.primary,
                            ),
                            softWrap: true,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            RecipeUtils.formatMultiplier(result.multiplier),
                            style: TextStyle(
                              color: theme.colorScheme.onPrimary,
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: Text(l10n.cancel_button, softWrap: true),
                ),
                FilledButton(
                  key: const ValueKey('apply_scale_by_batch_button'),
                  onPressed: isValid
                      ? () {
                          Navigator.of(dialogContext).pop();
                          _applyScaledAmounts(
                            result.multiplier,
                            result.totalPortions,
                            batchCount: batchCount,
                            portionsPerBatch: portionsPerBatch,
                          );
                        }
                      : null,
                  child: Text(l10n.apply_button, softWrap: true),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildScaleSelectorBar(ThemeData theme, AppLocalizations l10n) {
    final activeMultiplier = _activeScaleMultiplier ?? 1.0;
    const presets = [0.25, 0.5, 1.0, 2.0, 3.0];
    final bool isCustomActive =
        _isScaledTemporarily &&
        presets.every((m) => (m - activeMultiplier).abs() > 0.001);

    return Padding(
      key: const ValueKey('recipe_scale_selector_bar'),
      padding: const EdgeInsets.only(bottom: 8.0),
      child: SingleChildScrollView(
        controller: _scaleBarScrollController,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.35,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.scale_rounded,
                    size: 14,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    l10n.scale_button,
                    softWrap: true,
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            if (MediaQuery.sizeOf(context).width < 640)
              Padding(
                padding: const EdgeInsets.only(right: 6),
                child: _buildScaleOptionChip(
                  theme: theme,
                  icon: Icons.people_outline_rounded,
                  label: isCustomActive
                      ? '${RecipeUtils.formatMultiplier(activeMultiplier)} (${_yieldController.text} ${l10n.unit_portions.toLowerCase()})'
                      : '${l10n.unit_portions}...',
                  isSelected: isCustomActive,
                  key: const ValueKey('scale_chip_custom_portions'),
                  tooltip: l10n.unit_portions,
                  onTap: () => _showScaleByPortionsDialog(theme, l10n),
                ),
              ),
            ...presets.map((mult) {
              final isSelected = !_isScaledTemporarily
                  ? mult == 1.0
                  : (mult - activeMultiplier).abs() < 0.001;
              final label = RecipeUtils.formatMultiplier(mult);
              final keySuffix = mult == 0.25
                  ? '0_25'
                  : mult == 0.5
                  ? '0_5'
                  : mult.toInt().toString();

              return Padding(
                padding: const EdgeInsets.only(right: 6),
                child: _buildScaleOptionChip(
                  theme: theme,
                  label: label,
                  isSelected: isSelected,
                  key: ValueKey('scale_chip_$keySuffix'),
                  tooltip: mult == 1.0
                      ? l10n.scale_revert_button
                      : l10n.scale_multiplier_button(
                          RecipeUtils.formatQuantity(mult),
                        ),
                  onTap: () {
                    if (isSelected && mult != 1.0) {
                      _applyScaleMultiplier(1.0);
                    } else {
                      _applyScaleMultiplier(mult);
                    }
                  },
                ),
              );
            }),
            _buildScaleOptionChip(
              theme: theme,
              icon: Icons.straighten_rounded,
              label: l10n.mold_calc_short_title,
              isSelected: false,
              key: const ValueKey('scale_chip_mold_calculator'),
              tooltip: l10n.mold_calc_title,
              onTap: _openMoldCalculator,
            ),
            const SizedBox(width: 6),
            _buildScaleOptionChip(
              theme: theme,
              icon: Icons.layers_rounded,
              label: _isScaledTemporarily &&
                      _activeBatchCount != null &&
                      _activePortionsPerBatch != null
                  ? '${RecipeUtils.formatQuantity(_activeBatchCount!)}×${RecipeUtils.formatQuantity(_activePortionsPerBatch!)} (${RecipeUtils.formatQuantity(_activeBatchCount! * _activePortionsPerBatch!)})'
                  : l10n.scale_batch_chip,
              isSelected: _isScaledTemporarily &&
                  _activeBatchCount != null &&
                  _activePortionsPerBatch != null,
              key: const ValueKey('scale_chip_batch_portions'),
              tooltip: l10n.scale_batch_tooltip,
              onTap: () => _showScaleByBatchDialog(theme, l10n),
            ),
            const SizedBox(width: 6),
            _buildScaleOptionChip(
              theme: theme,
              icon: Icons.edit_rounded,
              label: isCustomActive
                  ? RecipeUtils.formatMultiplier(activeMultiplier)
                  : l10n.scale_custom_multiplier_chip,
              isSelected: isCustomActive,
              key: const ValueKey('scale_chip_custom_multiplier'),
              tooltip: l10n.scale_custom_multiplier_tooltip,
              onTap: () => _showCustomMultiplierDialog(theme, l10n),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIngredientSortControls(ThemeData theme, AppLocalizations l10n) {
    return Padding(
      key: const ValueKey('recipe_ingredient_sort_controls'),
      padding: const EdgeInsets.only(bottom: 12.0),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.35,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.sort_rounded,
                    size: 14,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    l10n.sort_by,
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            _buildSortOptionChip(
              theme: theme,
              label: l10n.sort_default,
              icon: Icons.format_list_numbered_rounded,
              isSelected: _ingredientSort == RecipeIngredientSort.defaultOrder,
              onTap: () {
                if (_ingredientSort != RecipeIngredientSort.defaultOrder) {
                  setState(
                    () => _ingredientSort = RecipeIngredientSort.defaultOrder,
                  );
                }
              },
              key: const ValueKey('sort_ingredient_default'),
              tooltip: l10n.sort_default,
            ),
            const SizedBox(width: 6),
            _buildSortOptionChip(
              theme: theme,
              label: l10n.sort_type,
              icon: Icons.category_outlined,
              isSelected: _ingredientSort == RecipeIngredientSort.type,
              onTap: () {
                if (_ingredientSort != RecipeIngredientSort.type) {
                  setState(() {
                    _ingredientSort = RecipeIngredientSort.type;
                    _isReorderingIngredients = false;
                  });
                }
              },
              key: const ValueKey('sort_ingredient_type'),
              tooltip: l10n.sort_type,
            ),
            const SizedBox(width: 6),
            _buildSortOptionChip(
              theme: theme,
              label: l10n.sort_alphabetical,
              icon: Icons.sort_by_alpha_rounded,
              isSelected: _ingredientSort == RecipeIngredientSort.alphabetical,
              onTap: () {
                if (_ingredientSort != RecipeIngredientSort.alphabetical) {
                  setState(() {
                    _ingredientSort = RecipeIngredientSort.alphabetical;
                    _isReorderingIngredients = false;
                  });
                }
              },
              key: const ValueKey('sort_ingredient_alphabetical'),
              tooltip: l10n.sort_alphabetical,
            ),
            if (_ingredientSort == RecipeIngredientSort.defaultOrder &&
                _ingredients.length > 1) ...[
              const SizedBox(width: 6),
              _buildSortOptionChip(
                theme: theme,
                label: _isReorderingIngredients
                    ? l10n.done_button
                    : l10n.reorder_mode_label,
                icon: _isReorderingIngredients
                    ? Icons.check_rounded
                    : Icons.swap_vert_rounded,
                isSelected: _isReorderingIngredients,
                onTap: () {
                  setState(
                    () => _isReorderingIngredients = !_isReorderingIngredients,
                  );
                },
                key: const ValueKey('toggle_ingredient_reorder_mode'),
                tooltip: l10n.reorder_ingredient_tooltip,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSortOptionChip({
    required ThemeData theme,
    required String label,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
    required Key key,
    String? tooltip,
  }) {
    final chip = Material(
      color: Colors.transparent,
      child: InkWell(
        key: key,
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: isSelected
                ? theme.colorScheme.primaryContainer
                : theme.colorScheme.surfaceContainerHighest.withValues(
                    alpha: 0.35,
                  ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected
                  ? theme.colorScheme.primary.withValues(alpha: 0.7)
                  : theme.colorScheme.outlineVariant.withValues(alpha: 0.25),
              width: isSelected ? 1.5 : 1,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: theme.colorScheme.primary.withValues(alpha: 0.12),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 14,
                color: isSelected
                    ? theme.colorScheme.onPrimaryContainer
                    : theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 5),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                  color: isSelected
                      ? theme.colorScheme.onPrimaryContainer
                      : theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (tooltip != null) {
      return Tooltip(message: tooltip, child: chip);
    }
    return chip;
  }

  Widget _buildTypeGroupHeader(
    int rank,
    ThemeData theme,
    AppLocalizations l10n,
  ) {
    final (String title, IconData icon, Color color) = switch (rank) {
      0 => (l10n.sort_solids, Icons.grain_rounded, theme.colorScheme.secondary),
      1 => (
        l10n.sort_liquids,
        Icons.water_drop_outlined,
        theme.colorScheme.primary,
      ),
      2 => (
        l10n.sort_pieces,
        Icons.widgets_outlined,
        theme.colorScheme.tertiary,
      ),
      _ => (
        l10n.recipe_editor_other_category,
        Icons.inventory_2_outlined,
        theme.colorScheme.outline,
      ),
    };

    return Padding(
      padding: const EdgeInsets.only(top: 10.0, bottom: 4.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 12, color: color),
                const SizedBox(width: 4),
                Text(
                  title,
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: color,
                    fontSize: 11,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Divider(
              color: color.withValues(alpha: 0.2),
              thickness: 1,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientsSliver({
    required BuildContext context,
    required ThemeData theme,
    required AppLocalizations l10n,
    required List<Unit> units,
    required double horizontalPadding,
  }) {
    final sortedIndices = RecipeUtils.getSortedIngredientIndices(
      ingredients: _ingredients,
      sort: _ingredientSort,
      units: units,
    );
    final unitByPk = <String, Unit>{for (final u in units) u.unitPk: u};
    final animationsEnabled = ref.watch(
      settingsProvider.select((s) => s.animationsEnabled),
    );

    if (_ingredientSort == RecipeIngredientSort.defaultOrder &&
        _isReorderingIngredients &&
        _ingredients.length > 1) {
      return SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        sliver: SliverMainAxisGroup(
          slivers: [
            SliverReorderableList(
              itemCount: _ingredients.length,
              onReorder: (oldIndex, newIndex) {
                setState(() {
                  if (newIndex > oldIndex) newIndex -= 1;
                  final moved = _ingredients.removeAt(oldIndex);
                  _ingredients.insert(newIndex, moved);
                });
              },
              itemBuilder: (context, index) {
                final itemWidget = _buildIngredientItem(
                  index,
                  theme.colorScheme,
                  units,
                  unitByPk: unitByPk,
                  animationsEnabled: animationsEnabled,
                );
                final wrappedItemWidget = index == 0
                    ? KeyedSubtree(
                        key: _editorTutorialKeys.recipeEditorFirstIngredientKey,
                        child: itemWidget,
                      )
                    : itemWidget;
                return Padding(
                  key: ObjectKey(_ingredients[index]),
                  padding: const EdgeInsets.only(bottom: 8),
                  child: wrappedItemWidget,
                );
              },
            ),
            SliverToBoxAdapter(
              child: _buildAddIngredientSquare(theme, l10n),
            ),
          ],
        ),
      );
    }

    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      sliver: SliverList.separated(
        itemCount: _ingredients.length + 1,
        separatorBuilder: (context, index) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          if (index == _ingredients.length) {
            return _buildAddIngredientSquare(theme, l10n);
          }

          final originalIndex = sortedIndices[index];
          final itemWidget = _buildIngredientItem(
            originalIndex,
            theme.colorScheme,
            units,
            unitByPk: unitByPk,
            animationsEnabled: animationsEnabled,
          );

          final wrappedItemWidget = index == 0
              ? KeyedSubtree(
                  key: _editorTutorialKeys.recipeEditorFirstIngredientKey,
                  child: itemWidget,
                )
              : itemWidget;

          if (_ingredientSort == RecipeIngredientSort.type) {
            final currentRank = RecipeUtils.getIngredientTypeRank(
              _ingredients[originalIndex],
              units,
            );
            final bool showHeader =
                (index == 0) ||
                (RecipeUtils.getIngredientTypeRank(
                      _ingredients[sortedIndices[index - 1]],
                      units,
                    ) !=
                    currentRank);

            if (showHeader) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildTypeGroupHeader(currentRank, theme, l10n),
                  const SizedBox(height: 6),
                  wrappedItemWidget,
                ],
              );
            }
          }

          return wrappedItemWidget;
        },
      ),
    );
  }

  Widget _buildStepsSliver({
    required ThemeData theme,
    required AppLocalizations l10n,
    required double horizontalPadding,
  }) {
    if (_steps.isEmpty) {
      return SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        sliver: SliverToBoxAdapter(
          child: _buildEmptyPlaceholder(
            l10n.no_steps,
            Icons.format_list_numbered,
          ),
        ),
      );
    }

    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      sliver: SliverList.separated(
        itemCount: _steps.length,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) =>
            _buildStepItem(index, theme.colorScheme),
      ),
    );
  }

  Widget _buildAddIngredientSquare(ThemeData theme, AppLocalizations l10n) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: _showGlobalIngredientPicker,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest.withValues(
              alpha: 0.5,
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.35),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: theme.colorScheme.primary.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Icon(
                  Icons.add_rounded,
                  size: 20,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.ingredients_title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      l10n.add_button,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 13,
                color: theme.colorScheme.onSurfaceVariant.withValues(
                  alpha: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIngredientItem(
    int index,
    ColorScheme colorScheme,
    List<Unit> units, {
    required Map<String, Unit> unitByPk,
    required bool animationsEnabled,
  }) {
    final data = _ingredients[index];
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final itemColor = RecipeUtils.getIngredientColor(
      data.ingredient.name,
      colorScheme,
    );

    final originalUnitSymbol = unitByPk[data.ingredient.unitFk]?.symbol ?? '';
    final unitSymbol = data.targetUnit?.symbol ?? originalUnitSymbol;

    final isExpanded =
        _expandedIngredientIndex == index ||
        _tutorialExpandedIngredientIndex == index;

    return RepaintBoundary(
      child: GestureDetector(
        key: ObjectKey(data),
      onLongPress: () {
        setState(() {
          _expandedIngredientIndex = _expandedIngredientIndex == index
              ? null
              : index;
        });
      },
      onTap: () {
        if (MediaQuery.sizeOf(context).width >= 640) {
          _openIngredientInRightPanel(data.ingredient);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest.withValues(
            alpha: 0.1,
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: itemColor.withValues(alpha: 0.3), width: 1),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (_ingredientSort == RecipeIngredientSort.defaultOrder &&
                    _isReorderingIngredients &&
                    _ingredients.length > 1)
                  ReorderableDragStartListener(
                    index: index,
                    child: Tooltip(
                      message: l10n.reorder_ingredient_tooltip,
                      child: Padding(
                        key: ValueKey('ingredient_drag_handle_$index'),
                        padding: const EdgeInsets.only(right: 4),
                        child: Icon(
                          Icons.drag_indicator_rounded,
                          size: 18,
                          color: colorScheme.onSurfaceVariant.withValues(
                            alpha: 0.7,
                          ),
                        ),
                      ),
                    ),
                  ),
                Container(
                  width: 24,
                  height: 24,
                  margin: const EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    color: itemColor.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: itemColor.withValues(alpha: 0.35),
                      width: 1,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '${index + 1}',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
                Expanded(
                  flex: 5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.ingredient.isDeleted
                            ? "${data.ingredient.name} (${l10n.ingredient_deleted_label})"
                            : data.ingredient.name,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 4,
                        runSpacing: 2,
                        children: [
                          SizedBox(
                            width: 54,
                            child: TextField(
                              controller: data.amountController,
                              onTap: () {
                                data.amountController.selection = TextSelection(
                                  baseOffset: 0,
                                  extentOffset:
                                      data.amountController.text.length,
                                );
                              },
                              keyboardType:
                                  _selectedCategory == RecipeCategory.cocteleria
                                      ? TextInputType.text
                                      : const TextInputType.numberWithOptions(
                                          decimal: true,
                                        ),
                              textInputAction: TextInputAction.done,
                              onEditingComplete: () {
                                FocusScope.of(context).unfocus();
                              },
                              onSubmitted: (_) {
                                FocusScope.of(context).unfocus();
                              },
                              textAlign: TextAlign.start,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.primary,
                              ),
                              decoration: InputDecoration(
                                isDense: true,
                                filled: false,
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 4,
                                  horizontal: 0,
                                ),
                                border: const UnderlineInputBorder(),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: theme.colorScheme.outlineVariant
                                        .withValues(alpha: 0.7),
                                  ),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: theme.colorScheme.primary,
                                    width: 1.5,
                                  ),
                                ),
                                hintText: '0',
                                hintStyle: TextStyle(
                                  color: theme.colorScheme.outlineVariant,
                                ),
                              ),
                            ),
                          ),
                          Text(
                            unitSymbol,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (_selectedCategory == RecipeCategory.cocteleria &&
                              (unitSymbol.toLowerCase() == 'oz' ||
                                  unitSymbol.toLowerCase() == 'fl oz')) ...[
                            ListenableBuilder(
                              listenable: data.amountController,
                              builder: (context, _) {
                                final ozVal = RecipeUtils.parseFormattedNumber(
                                  data.amountController.text,
                                );
                                if (ozVal <= 0) return const SizedBox.shrink();
                                final mlVal = RecipeUtils.cocktailOzToMl(ozVal);
                                return Text(
                                  '(${RecipeUtils.formatQuantity(mlVal, maxDecimalDigits: 1)} ml)',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: theme.colorScheme.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                );
                              },
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CurrencyText(
                        l10n.ingredient_price_per_quantity(
                          '$currency${RecipeUtils.formatNumber(data.ingredient.cost)}',
                          RecipeUtils.formatQuantity(
                            data.ingredient.quantityForCost,
                          ),
                          originalUnitSymbol,
                        ),
                        currencySymbol: currency,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontSize: 9,
                        ),
                        textAlign: TextAlign.end,
                      ),
                      const SizedBox(height: 2),
                      CurrencyText(
                        '$currency ${RecipeUtils.formatNumber(data.totalCost)}',
                        currencySymbol: currency,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w900,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline, size: 22),
                  color: theme.colorScheme.error.withValues(alpha: 0.6),
                  onPressed: () => _confirmDeleteIngredient(index),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            AnimatedSize(
              duration: animationsEnabled
                  ? const Duration(milliseconds: 200)
                  : Duration.zero,
              curve: Curves.easeInOut,
              child: isExpanded
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(height: 8),
                        Divider(
                          height: 1,
                          color: theme.colorScheme.outlineVariant.withValues(
                            alpha: 0.4,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: _buildIngredientQuickActionButton(
                                key: const ValueKey('ingredient_action_scale'),
                                context: context,
                                icon: Icons.scale_rounded,
                                label: l10n.scale_button,
                                color: theme.colorScheme.primary,
                                onTap: () {
                                  setState(() {
                                    _expandedIngredientIndex = null;
                                  });
                                  _showScaleByIngredientDialog(
                                    targetData: data,
                                    units: units,
                                  );
                                },
                              ),
                            ),
                            Expanded(
                              child: _buildIngredientQuickActionButton(
                                key: const ValueKey('ingredient_action_edit'),
                                context: context,
                                icon: Icons.edit_outlined,
                                label: l10n.edit_button,
                                color: theme.colorScheme.secondary,
                                onTap: () async {
                                  setState(() {
                                    _expandedIngredientIndex = null;
                                  });
                                  if (MediaQuery.sizeOf(context).width >= 640) {
                                    _openIngredientInRightPanel(
                                      data.ingredient,
                                    );
                                  } else {
                                    await Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => AddIngredientScreen(
                                          ingredient: data.ingredient,
                                        ),
                                      ),
                                    );
                                    final db = ref.read(databaseProvider);
                                    final updatedIng = await db
                                        .getIngredientById(
                                          data.ingredient.ingredientPk,
                                        );
                                    if (updatedIng != null && mounted) {
                                      _updateIngredientInRecipe(updatedIng);
                                    }
                                  }
                                },
                              ),
                            ),
                            Expanded(
                              child: _buildIngredientQuickActionButton(
                                key: const ValueKey('ingredient_action_merge'),
                                context: context,
                                icon: Icons.merge_type_rounded,
                                label: l10n.merge_button,
                                color: theme.colorScheme.tertiary,
                                onTap: () {
                                  setState(() {
                                    _expandedIngredientIndex = null;
                                  });
                                  _showMergeIngredientDialog(index, units);
                                },
                              ),
                            ),
                            Expanded(
                              child: _buildIngredientQuickActionButton(
                                key: const ValueKey('ingredient_action_delete'),
                                context: context,
                                icon: Icons.delete_outline_rounded,
                                label: l10n.delete_button,
                                color: theme.colorScheme.error,
                                onTap: () {
                                  setState(() {
                                    _expandedIngredientIndex = null;
                                  });
                                  _confirmDeleteIngredient(index);
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
      ),
    );
  }

  Widget _buildIngredientQuickActionButton({
    Key? key,
    required BuildContext context,
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    return InkWell(
      key: key,
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: color),
            const SizedBox(height: 4),
            Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontSize: 11,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepItem(int index, ColorScheme colorScheme) {
    final step = _steps[index];
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return RepaintBoundary(
      child: Container(
        decoration: null,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(4, 8, 4, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    radius: 12,
                    backgroundColor: theme.colorScheme.primary,
                    child: Text(
                      '${index + 1}',
                      style: TextStyle(
                        fontSize: 12,
                        color: theme.colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline, size: 20),
                    onPressed: () => _removeStep(index),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
              const Divider(height: 16, thickness: 0.5),
              TextField(
                controller: step.instructionController,
                focusNode: step.focusNode,
                textCapitalization: TextCapitalization.sentences,
                maxLines: null,
                style: theme.textTheme.bodyLarge,
                textInputAction: TextInputAction.next,
                onSubmitted: (_) => _addStep(atIndex: index),
                decoration: InputDecoration(
                  hintText: l10n.step_instruction_hint,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  filled: false,
                  contentPadding: const EdgeInsets.only(bottom: 24, top: 4),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addSelectedIngredients(List<(Ingredient, double)> selectedResults) {
    setState(() {
      final settings = ref.read(settingsProvider);
      final units = ref.read(unitsProvider).value ?? [];
      for (var item in selectedResults) {
        final ing = item.$1;
        final amountInSource = item.$2;
        if (!_ingredients.any(
          (i) => i.ingredient.ingredientPk == ing.ingredientPk,
        )) {
          final sourceUnit = units
              .where((u) => u.unitPk == ing.unitFk)
              .firstOrNull;
          final targetUnit = sourceUnit != null
              ? UnitUtils.getTargetUnit(
                  sourceUnit,
                  units,
                  settings,
                  cocktail: _selectedCategory == RecipeCategory.cocteleria,
                )
              : null;

          final isCocktail = _selectedCategory == RecipeCategory.cocteleria;
          final isVolume = UnitUtils.isVolume(sourceUnit?.category);
          final data = RecipeIngredientData(
            ingredient: ing,
            initialAmount: RecipeUtils.formatQuantity(amountInSource),
            sourceUnit: sourceUnit,
            targetUnit: targetUnit,
            maxDecimalDigits: (isCocktail && isVolume) ? 2 : null,
            preferFraction: isCocktail && isVolume,
          );
          data.amountController.addListener(_calculateSummary);
          _ingredients.add(data);
        }
      }

      final allIngs = _ingredients.map((e) => e.ingredient).toList();
      for (var step in _steps) {
        if (step.instructionController is IngredientTextEditingController) {
          (step.instructionController as IngredientTextEditingController)
              .updateIngredients(allIngs);
        }
      }

      _calculateSummary();
    });
  }

  void _showGlobalIngredientPicker() {
    ref.read(ingredientSearchQueryProvider.notifier).setQuery('');
    ref.invalidate(ingredientsStreamProvider);
    ref.invalidate(unitsProvider);
    final renderBox = context.findRenderObject() as RenderBox?;
    final editorWidth = renderBox != null && renderBox.hasSize
        ? renderBox.size.width
        : MediaQuery.sizeOf(context).width;
    final isDesktopWeb = editorWidth >= 640;
    if (isDesktopWeb) {
      setState(() {
        _webRightPanelMode = WebRecipeRightPanelMode.ingredientPicker;
      });
      return;
    }
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (modalContext) => GlobalIngredientPickerSheet(
        currentIngredients: _ingredients,
        showPickerIngredientOptionsModal: _showPickerIngredientOptionsModal,
        onAddIngredients: _addSelectedIngredients,
      ),
    ).whenComplete(() {
      ref.read(ingredientSearchQueryProvider.notifier).setQuery('');
    });
  }

  Widget _buildRecipeTimersSection(ThemeData theme, AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 32),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: _buildSectionHeader(
                l10n.recipe_timers_section,
                count: _recipeTimers.length,
                badgeKey: const ValueKey('timers_counter_badge'),
              ),
            ),
            const SizedBox(width: 8),
            InkWell(
              onTap: () => _showAddRecipeTimerDialog(theme, l10n),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: theme.colorScheme.outlineVariant.withValues(
                      alpha: 0.35,
                    ),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.add_rounded,
                      size: 15,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      l10n.add_button,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.primary,
                      ),
                      softWrap: true,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Divider(height: 1),
        const SizedBox(height: 16),
        if (_recipeTimers.isEmpty)
          _buildEmptyPlaceholder(
            l10n.no_timers_in_recipe,
            Icons.timer_off_outlined,
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: _recipeTimers.map((timerData) {
                  return Container(
                    width: constraints.maxWidth > 500
                        ? (constraints.maxWidth / 2 - 12)
                        : constraints.maxWidth,
                    constraints: BoxConstraints(
                      maxWidth: constraints.maxWidth > 500
                          ? (constraints.maxWidth / 2 - 12)
                          : constraints.maxWidth,
                    ),
                    child: Card(
                      margin: EdgeInsets.zero,
                      elevation: 0,
                      color: theme.colorScheme.primaryContainer.withValues(
                        alpha: 0.18,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: BorderSide(
                          color: theme.colorScheme.primary.withValues(
                            alpha: 0.25,
                          ),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  final timerName =
                                      timerData.nameController.text
                                          .trim()
                                          .isEmpty
                                      ? (_nameController.text.isEmpty
                                            ? 'Recipe Timer'
                                            : _nameController.text)
                                      : timerData.nameController.text.trim();

                                  ref
                                      .read(kitchenTimersProvider.notifier)
                                      .addTimer(
                                        timerName,
                                        timerData.durationSeconds,
                                      );

                                  GooeyToast.showSuccess(
                                    context,
                                    message: l10n.timer_started_snackbar(
                                      timerName,
                                      timerData.formattedDuration,
                                    ),
                                    duration: const Duration(seconds: 3),
                                    actionLabel: l10n.view_button,
                                    onAction: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const KitchenTimersScreen(),
                                        ),
                                      );
                                    },
                                  );
                                },
                                icon: const Icon(
                                  Icons.play_arrow_rounded,
                                  size: 20,
                                ),
                                label: Text(
                                  '${timerData.nameController.text} (${timerData.formattedDuration})',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  softWrap: true,
                                ),
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 10,
                                  ),
                                  backgroundColor: theme.colorScheme.primary,
                                  foregroundColor: theme.colorScheme.onPrimary,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                              ),
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.edit_outlined,
                                size: 18,
                                color: theme.colorScheme.primary,
                              ),
                              onPressed: () => _showAddRecipeTimerDialog(
                                theme,
                                l10n,
                                existingTimer: timerData,
                              ),
                              tooltip: l10n.edit_button,
                              visualDensity: VisualDensity.compact,
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.close,
                                size: 18,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                              onPressed: () {
                                setState(() {
                                  _recipeTimers.remove(timerData);
                                });
                              },
                              tooltip: l10n.delete_button,
                              visualDensity: VisualDensity.compact,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
      ],
    );
  }

  void _showAddRecipeTimerDialog(
    ThemeData theme,
    AppLocalizations l10n, {
    RecipeTimerData? existingTimer,
  }) {
    final timerNameController = TextEditingController(
      text: existingTimer != null ? existingTimer.nameController.text : '',
    );
    int selectedMins = existingTimer != null
        ? (existingTimer.durationSeconds ~/ 60)
        : 5;
    int selectedSecs = existingTimer != null
        ? (existingTimer.durationSeconds % 60)
        : 0;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: theme.colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: EdgeInsets.only(
                  left: 24.0,
                  right: 24.0,
                  top: 24.0,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 24.0,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      existingTimer != null
                          ? l10n.recipe_timer_edit_title
                          : l10n.recipe_timer_add_title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      softWrap: true,
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: timerNameController,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        labelText: l10n.recipe_timer_name_label,
                        hintText: l10n.recipe_timer_name_hint,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        prefixIcon: const Icon(Icons.timer_outlined),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.keyboard_arrow_up),
                              onPressed: () =>
                                  setModalState(() => selectedMins++),
                            ),
                            Container(
                              width: 60,
                              height: 44,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: theme.colorScheme.surfaceContainerHighest
                                    .withValues(alpha: 0.5),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                selectedMins.toString().padLeft(2, '0'),
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.keyboard_arrow_down),
                              onPressed: () => setModalState(() {
                                if (selectedMins > 0) selectedMins--;
                              }),
                            ),
                            Text(
                              l10n.recipe_timer_min,
                              style: theme.textTheme.bodySmall,
                              softWrap: true,
                            ),
                          ],
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
                          child: Text(
                            ':',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Column(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.keyboard_arrow_up),
                              onPressed: () => setModalState(() {
                                if (selectedSecs < 55) selectedSecs += 5;
                              }),
                            ),
                            Container(
                              width: 60,
                              height: 44,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: theme.colorScheme.surfaceContainerHighest
                                    .withValues(alpha: 0.5),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                selectedSecs.toString().padLeft(2, '0'),
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.keyboard_arrow_down),
                              onPressed: () => setModalState(() {
                                if (selectedSecs >= 5) selectedSecs -= 5;
                              }),
                            ),
                            Text(
                              l10n.recipe_timer_sec,
                              style: theme.textTheme.bodySmall,
                              softWrap: true,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      alignment: WrapAlignment.center,
                      children: [1, 3, 5, 8, 10, 15, 20, 30, 45, 60].map((m) {
                        return ChoiceChip(
                          label: Text('+$m m'),
                          selected: selectedMins == m && selectedSecs == 0,
                          onSelected: (_) {
                            setModalState(() {
                              selectedMins = m;
                              selectedSecs = 0;
                            });
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        final totalSecs = (selectedMins * 60) + selectedSecs;
                        if (totalSecs > 0) {
                          final timerName =
                              timerNameController.text.trim().isEmpty
                              ? 'Timer ${selectedMins}m'
                              : timerNameController.text.trim();
                          setState(() {
                            if (existingTimer != null) {
                              existingTimer.nameController.text = timerName;
                              existingTimer.durationSeconds = totalSecs;
                            } else {
                              _recipeTimers.add(
                                RecipeTimerData(
                                  id: const Uuid().v4(),
                                  name: timerName,
                                  durationSeconds: totalSecs,
                                ),
                              );
                            }
                          });
                          Navigator.of(context).pop();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: theme.colorScheme.onPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        existingTimer != null
                            ? l10n.save_changes_button
                            : l10n.add_timer_preset_button,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                        softWrap: true,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showPickerIngredientOptionsModal(
    BuildContext context,
    WidgetRef ref,
    Ingredient ing,
    List<Ingredient> allIngredients,
    ThemeData theme,
    AppLocalizations l10n,
    StateSetter setModalState,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: theme.colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onSurfaceVariant.withValues(
                      alpha: 0.4,
                    ),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  ing.name,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: theme.colorScheme.secondaryContainer,
                    child: Icon(
                      Icons.edit_outlined,
                      color: theme.colorScheme.onSecondaryContainer,
                    ),
                  ),
                  title: Text(
                    l10n.edit_ingredient_action,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    softWrap: true,
                  ),
                  subtitle: Text(
                    l10n.edit_ingredient_action_desc,
                    softWrap: true,
                  ),
                  onTap: () async {
                    Navigator.of(ctx).pop();
                    if (MediaQuery.sizeOf(context).width >= 640) {
                      _openIngredientInRightPanel(ing);
                    } else {
                      await Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => AddIngredientScreen(ingredient: ing),
                        ),
                      );
                      setModalState(() {});
                    }
                  },
                ),
                const Divider(),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: theme.colorScheme.primaryContainer,
                    child: Icon(
                      Icons.merge_type_rounded,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  title: Text(
                    l10n.merge_ingredient_action,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    softWrap: true,
                  ),
                  subtitle: Text(
                    l10n.merge_ingredient_action_db_desc,
                    softWrap: true,
                  ),
                  onTap: () {
                    Navigator.of(ctx).pop();
                    _showGlobalMergeDialog(
                      context,
                      ref,
                      ing,
                      allIngredients,
                      theme,
                      l10n,
                    );
                  },
                ),
                const Divider(),
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: theme.colorScheme.errorContainer,
                    child: Icon(
                      Icons.delete_outline_rounded,
                      color: theme.colorScheme.error,
                    ),
                  ),
                  title: Text(
                    l10n.delete_ingredient_action,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.error,
                    ),
                    softWrap: true,
                  ),
                  subtitle: Text(
                    l10n.delete_ingredient_permanent_desc,
                    softWrap: true,
                  ),
                  onTap: () {
                    Navigator.of(ctx).pop();
                    _confirmGlobalDeleteIngredient(
                      context,
                      ref,
                      ing,
                      theme,
                      l10n,
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _confirmGlobalDeleteIngredient(
    BuildContext context,
    WidgetRef ref,
    Ingredient ing,
    ThemeData theme,
    AppLocalizations l10n,
  ) async {
    final confirm = await AppDialogs.confirmDelete(
      context,
      title: l10n.delete_ingredient_title,
      message: l10n.delete_ingredient_confirm(ing.name),
      cancelText: l10n.cancel_button,
      confirmText: l10n.delete_button,
    );

    if (confirm) {
      final db = ref.read(databaseProvider);
      await db.deleteIngredient(ing);
      ref.invalidate(ingredientsStreamProvider);

      if (context.mounted) {
        AppSnackBar.show(context, l10n.ingredient_deleted_snackbar(ing.name));
      }
    }
  }

  void _showGlobalMergeDialog(
    BuildContext context,
    WidgetRef ref,
    Ingredient sourceIng,
    List<Ingredient> allIngredients,
    ThemeData theme,
    AppLocalizations l10n,
  ) async {
    final otherIngredients = allIngredients
        .where((i) => i.ingredientPk != sourceIng.ingredientPk)
        .toList();

    if (otherIngredients.isEmpty) {
      GooeyToast.showWarning(
        context,
        message: l10n.merge_no_other_database_ingredients,
      );
      return;
    }

    Ingredient? selectedTarget;

    final target = await showDialog<Ingredient>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              title: Row(
                children: [
                  Icon(
                    Icons.merge_type_rounded,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.merge_ingredient_title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                      softWrap: true,
                    ),
                  ),
                ],
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.merge_ingredient_into_prompt(sourceIng.name),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      softWrap: true,
                    ),
                    const SizedBox(height: 12),
                    ...otherIngredients.map((targetIng) {
                      final isSelected =
                          selectedTarget?.ingredientPk ==
                          targetIng.ingredientPk;
                      return Container(
                        margin: const EdgeInsets.only(bottom: 6),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? theme.colorScheme.primaryContainer.withValues(
                                  alpha: 0.4,
                                )
                              : theme.colorScheme.surfaceContainerHighest
                                    .withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isSelected
                                ? theme.colorScheme.primary
                                : theme.colorScheme.outlineVariant.withValues(
                                    alpha: 0.3,
                                  ),
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: ListTile(
                          dense: true,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          title: Text(
                            targetIng.name,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          trailing: isSelected
                              ? Icon(
                                  Icons.check_circle,
                                  color: theme.colorScheme.primary,
                                )
                              : null,
                          onTap: () {
                            setDialogState(() {
                              selectedTarget = targetIng;
                            });
                          },
                        ),
                      );
                    }),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(null),
                  child: Text(l10n.cancel_button),
                ),
                FilledButton(
                  onPressed: selectedTarget != null
                      ? () => Navigator.of(ctx).pop(selectedTarget)
                      : null,
                  child: Text(l10n.merge_button),
                ),
              ],
            );
          },
        );
      },
    );

    if (!context.mounted) return;

    if (target != null) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => CompareIngredientsScreen(
            ingredient1: sourceIng,
            ingredient2: target,
          ),
        ),
      );
    }
  }
}
