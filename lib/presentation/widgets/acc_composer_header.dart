import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';

class AccComposerHeader extends StatelessWidget {
  final bool isEmpty;
  final VoidCallback onClear;

  const AccComposerHeader({
    super.key,
    required this.isEmpty,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'جملتي:',
          style: MyTextStyles.caption.copyWith(
            color: MyColors.primaryTextColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: isEmpty ? null : onClear,
          child: Text(
            'مسح الكل',
            style: MyTextStyles.caption.copyWith(
              color: MyColors.secondaryTextColor,
              fontWeight: FontWeight.w700,
              decorationStyle: TextDecorationStyle.solid,
              decorationColor: MyColors.primaryTextColor,
              decorationThickness: 1.5,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}