import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/business_logic/goals_cubit/goals_cubit.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/presentation/widgets/quick_action_button.dart';
class GoalsCategoryFilter extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  const GoalsCategoryFilter({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == selectedCategory;

          return QuickActionButton(
            height: 45,
            backColor: isSelected
                ? MyColors.softBrandColor
                : MyColors.cardSurfaceColor,
            lable: category,
            borderColor: isSelected ? MyColors.primaryColor : MyColors.borderColor,
            onTap: () => context.read<GoalsCubit>().selectCategory(category),
          );
        },
      ),
    );
  }
}
