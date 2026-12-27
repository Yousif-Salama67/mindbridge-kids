import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/data/models/acc_card_model.dart';
import 'package:mindbridge/data/models/feature_card_model.dart';
import 'package:mindbridge/presentation/widgets/feature_grid.dart';

class AccCardsGrid extends StatelessWidget {
  final List<AccCardModel> cards;
  final ValueChanged<AccCardModel> onCardTap;

  const AccCardsGrid({super.key, required this.cards, required this.onCardTap});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final crossAxisCount = width < 300
            ? 2
            : width < 600
            ? 3
            : 4;
        final items = cards.map((card) {
          return FeatureCardModel(
            icon: card.icon,
            text: card.text,
            cardColor: MyColors.cardSurfaceColor,
            iconBackColor: card.iconBackColor,
            titleColor: MyColors.primaryTextColor,
            iconSize: 26,
            iconShapeSize: 53,
            iconShape: BoxShape.circle,
            isCenter: true,
            onTap: () => onCardTap(card),
          );
        }).toList();

        return FeatureGrid(
          items: items,
          crossAxisCount: crossAxisCount,
          spacing: 10,
          childAspectRatio: 0.9,
          iconColor: MyColors.primaryTextColor,
        );
      },
    );
  }
}
