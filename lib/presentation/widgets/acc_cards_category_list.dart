import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';
import 'package:mindbridge/presentation/widgets/quick_action_button.dart';

class AccCardsCategoryList extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;

  const AccCardsCategoryList({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 58,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        separatorBuilder: (_, _) => const Gap(8),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == selectedCategory;

          return QuickActionButton(
            height: 45,
            hPadding: 16,
            vPadding: 6,
            borderRadius: 28,
            backColor: isSelected
                ? MyColors.primaryColor
                : MyColors.cardSurfaceColor,
            borderColor: isSelected
                ? MyColors.primaryColor
                : MyColors.borderColor,
            lable: category,
            lableTextStyle: MyTextStyles.label.copyWith(
              color: MyColors.primaryTextColor,
              fontWeight: .bold,
            ),
            onTap: () => onCategorySelected(category),
          );
        },
      ),
    );
  }
}