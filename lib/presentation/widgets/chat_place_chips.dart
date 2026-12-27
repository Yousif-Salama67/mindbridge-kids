import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';

class ChatPlaceChips extends StatelessWidget {
  const new({
    super.key,
    required this.places,
    required this.selected,
    required this.onSelected,
  });
  final List<String> places;
  final int selected;
  final ValueChanged<int> onSelected;


  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: [
        for (var i = 0; i < places.length; i++)
          ChoiceChip(
            label: Text(places[i], style: MyTextStyles.caption),
            selected: i == selected,
            onSelected: (_) => onSelected(i),
            showCheckmark: false,
            selectedColor: MyColors.primaryColor,
            backgroundColor: MyColors.cardSurfaceColor,
            side: const BorderSide(color: MyColors.borderColor),
            shape: const StadiumBorder(),
          ),
      ],
    );
  }
}