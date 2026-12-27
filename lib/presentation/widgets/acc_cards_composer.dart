import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/data/models/acc_card_model.dart';
import 'package:mindbridge/presentation/widgets/acc_composer_header.dart';
import 'package:mindbridge/presentation/widgets/acc_selected_words.dart';
import 'package:mindbridge/presentation/widgets/acc_composer_actions.dart';

class AccCardsComposer extends StatelessWidget {
  final List<AccCardModel> selectedCards;
  final VoidCallback onClear;
  final ValueChanged<int> onRemove;
  final Function(int, int) onReorder;
  final VoidCallback onSpeak;
  final VoidCallback onSend;

  const AccCardsComposer({
    super.key,
    required this.selectedCards,
    required this.onClear,
    required this.onRemove,
    required this.onReorder,
    required this.onSpeak,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: MyColors.cardSurfaceColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: MyColors.primaryColor,
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AccComposerHeader(
            isEmpty: selectedCards.isEmpty,
            onClear: onClear,
          ),

          const Gap(16),

          AccSelectedWords(
            selectedCards: selectedCards,
            onRemove: onRemove,
            onReorder: onReorder,
          ),

          const Gap(16),

          AccComposerActions(
            onSpeak: onSpeak,
            onSend: onSend,
          ),
        ],
      ),
    );
  }
}