import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';
import 'package:mindbridge/data/models/acc_card_model.dart';

class AccWordChip extends StatelessWidget {
  final AccCardModel card;
  final int index;
  final ValueChanged<int> onRemove;
  final bool isDragging;
  final bool isTarget;

  const AccWordChip({
    super.key,
    required this.card,
    required this.index,
    required this.onRemove,
    this.isDragging = false,
    this.isTarget = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: isDragging || isTarget
            ? MyColors.softBrandColor
            : MyColors.alternateColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: MyColors.primaryColor,
        ),
        boxShadow: isDragging
            ? [
                const BoxShadow(
                  color: Color(0x22000000),
                  blurRadius: 8,
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            card.text,
            style: MyTextStyles.label.copyWith(
              color: MyColors.primaryTextColor,
              fontWeight: FontWeight.w800,
            ),
          ),
          const Gap(10),
          GestureDetector(
            onTap: () => onRemove(index),
            child: const Icon(
              Icons.close,
              size: 16,
              color: MyColors.primaryTextColor,
            ),
          ),
        ],
      ),
    );
  }
}