import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/data/models/feature_card_model.dart';
import 'package:mindbridge/presentation/widgets/feature_card.dart';

class FeatureGrid extends StatelessWidget {
  const FeatureGrid({
    super.key,
    required this.items,
    this.crossAxisCount = 2,
    this.spacing = 12,
    this.childAspectRatio = 1.9,
    this.iconColor = MyColors.cardSurfaceColor,
  });

  final List<FeatureCardModel> items;
  final int crossAxisCount;
  final double spacing;
  final double childAspectRatio;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: spacing,
        mainAxisSpacing: spacing,
        childAspectRatio: childAspectRatio,
      ),
      itemBuilder: (context, index) {
        final item = items[index];

        return FeatureCard(
          iconBackColor: item.iconBackColor,
          cardColor: item.cardColor,
          icon: item.icon,
          iconColor: iconColor,
          titleColor: item.titleColor,
          text: item.text,
          desc: item.desc,
          iconSize: item.iconSize,
          iconShapeSize: item.iconShapeSize,
          iconShap: item.iconShape,
          isCenter: item.isCenter,
          onTap: item.onTap,
        );
      },
    );
  }
}
