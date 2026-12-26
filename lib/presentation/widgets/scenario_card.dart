import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';
import 'package:mindbridge/data/models/goals_scenario_model.dart';
import 'package:mindbridge/presentation/widgets/feature_tag.dart';
import 'package:mindbridge/presentation/widgets/icon_card_shape.dart';

class ScenarioCard extends StatelessWidget {
  final GoalsScenarioModel item;

  const ScenarioCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: MyColors.cardSurfaceColor,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: MyColors.borderColor,width: 0.6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          IconCardShape(
            icon: item.icon,
            iconBackColor: item.iconBgColor,
            iconShapeSize: 60,
            iconSize: 28,
            iconColor: MyColors.primaryTextColor,
          ),
          Gap(14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FeatureTag(
                  label: item.category,
                  backgroundColor: item.badgeColor,
                ),
                Gap(8),
                Text(
                  item.title,
                  style: MyTextStyles.body.copyWith(
                    color: MyColors.primaryTextColor,
                    fontWeight: .bold
                  ),
                ),
                const Gap(4),
                Text(
                  item.subtitle,
                  style: MyTextStyles.caption.copyWith(
                    color: MyColors.secondaryTextColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
