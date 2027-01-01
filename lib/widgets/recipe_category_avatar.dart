import 'package:flutter/material.dart';
import '../database/recipe_category.dart';

/// Clean Material 3 rounded icon for each [RecipeCategory].
class RecipeCategoryIcon extends StatelessWidget {
  final RecipeCategory category;
  final double size;
  final Color color;

  const RecipeCategoryIcon({
    super.key,
    required this.category,
    this.size = 22,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Icon(
      category.icon,
      key: ValueKey('recipe_category_icon_${category.name}'),
      size: size,
      color: color,
    );
  }
}

/// Material 3 tonal container avatar displaying the recipe's category icon.
///
/// Uses flat M3 tonal fills (no gradients or glow shadows) for crisp contrast
/// in both light and dark themes.
class RecipeCategoryAvatar extends StatelessWidget {
  final String? categoryString;
  final double size;
  final double? iconSize;

  const RecipeCategoryAvatar({
    super.key,
    required this.categoryString,
    this.size = 44,
    this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    final category = RecipeCategory.fromString(categoryString);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final resolvedIconSize = iconSize ?? size * 0.52;

    final Color bgColor = isDark
        ? category.color.withValues(alpha: 0.24)
        : category.containerColor;

    final Color fgColor = isDark
        ? category.containerColor
        : category.onContainerColor;

    return Container(
      key: ValueKey('recipe_category_avatar_${category.name}'),
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: RecipeCategoryIcon(
          category: category,
          size: resolvedIconSize,
          color: fgColor,
        ),
      ),
    );
  }
}
