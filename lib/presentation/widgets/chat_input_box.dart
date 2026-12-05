import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';

class ChatInputBox extends StatelessWidget {
  const new({super.key, required this.onMicTap});
  final void Function() onMicTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: MyColors.cardSurfaceColor,
        border: Border.all(color: MyColors.borderColor, width: 1.5),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onMicTap,
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: MyColors.primaryColor,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.mic_none_rounded,
                size: 28,
                color: MyColors.primaryTextColor,
              ),
            ),
          ),
          Gap(12),
          Expanded(
            child: TextField(
              style: MyTextStyles.label.copyWith(
                color: MyColors.primaryTextColor,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'اكتب رسالة...',
                hintStyle: MyTextStyles.label.copyWith(
                  color: MyColors.primaryTextColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}