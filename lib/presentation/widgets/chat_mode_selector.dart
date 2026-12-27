import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';

class ChatModeSelector extends StatelessWidget {
  const new({super.key, required this.selected, required this.onSelected});
  final int selected;
  final ValueChanged<int> onSelected;

  static const _modes = [
    (Icons.keyboard_outlined, 'كتابة'),
    (Icons.grid_view_outlined, 'بطاقات'),
    (Icons.mic_none, 'صوت'),
    (Icons.sign_language_outlined, 'إشارة'),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        for (final (i, (icon, label)) in _modes.indexed)
          Expanded(
            child: GestureDetector(
              onTap: () => onSelected(i),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 6),
                decoration: BoxDecoration(
                  color: i == selected
                      ? MyColors.softBrandColor
                      : MyColors.backgroundColor,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: i == selected
                        ? MyColors.primaryColor
                        : MyColors.borderColor,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(icon, color: MyColors.primaryTextColor),
                    Text(label, style: MyTextStyles.caption),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}