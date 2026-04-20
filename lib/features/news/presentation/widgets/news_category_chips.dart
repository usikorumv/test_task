import 'package:flutter/material.dart';
import 'package:test_task/features/news/data/models/news_category_enum.dart';

class NewsCategoryChips extends StatelessWidget {
  final List<NewsCategoryEnum> categories;
  final NewsCategoryEnum? selectedCategory;
  final ValueChanged<NewsCategoryEnum?> onCategoryTap;
  final String Function(NewsCategoryEnum category) labelBuilder;

  const NewsCategoryChips({
    required this.categories,
    required this.selectedCategory,
    required this.onCategoryTap,
    required this.labelBuilder,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 48,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = selectedCategory == category;
          return ChoiceChip(
            label: Text(labelBuilder(category)),
            selected: isSelected,
            onSelected: (selected) => onCategoryTap(selected ? category : null),
            showCheckmark: false,
            selectedColor: colorScheme.primary,
            labelStyle: TextStyle(
              color: isSelected
                  ? colorScheme.onPrimary
                  : colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
            backgroundColor: colorScheme.surfaceContainerHighest,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: BorderSide.none,
            ),
          );
        },
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemCount: categories.length,
      ),
    );
  }
}
