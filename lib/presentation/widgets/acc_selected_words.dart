import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/data/models/acc_card_model.dart';
import 'package:mindbridge/presentation/widgets/acc_word_chip.dart';

class AccSelectedWords extends StatelessWidget {
  final List<AccCardModel> selectedCards;
  final ValueChanged<int> onRemove;
  final Function(int, int) onReorder;

  const AccSelectedWords({
    super.key,
    required this.selectedCards,
    required this.onRemove,
    required this.onReorder,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: List.generate(
        selectedCards.length,
        (index) {
          final card = selectedCards[index];

          return DragTarget<int>(
            onWillAcceptWithDetails: (details) {
              return details.data != index;
            },
            onAcceptWithDetails: (details) {
              onReorder(details.data, index);
            },
            builder: (context, candidates, rejected) {
              return LongPressDraggable<int>(
                data: index,
                feedback: Material(
                  color: Colors.transparent,
                  child: AccWordChip(
                    card: card,
                    index: index,
                    onRemove: onRemove,
                    isTarget: candidates.isNotEmpty,
                  ),
                ),
                childWhenDragging: Opacity(
                  opacity: 0.25,
                  child: AccWordChip(
                    card: card,
                    index: index,
                    onRemove: onRemove,
                  ),
                ),
                child: AccWordChip(
                  card: card,
                  index: index,
                  onRemove: onRemove,
                  isDragging: true,
                ),
              );
            },
          );
        },
      ),
    );
  }
}