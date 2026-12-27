import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';

class ChatBubble extends StatelessWidget {
  const new({super.key, required this.text, required this.isBot, this.onListen});
  final String text;
  final bool isBot;
  final VoidCallback? onListen;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isBot
          ? AlignmentDirectional.centerStart
          : AlignmentDirectional.centerEnd,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.8,
        ),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isBot ? MyColors.cardSurfaceColor : MyColors.actionColor,
          border: Border.all(
            color: isBot ? MyColors.borderColor : MyColors.actionColor,
          ),
          borderRadius: BorderRadiusDirectional.only(
            topStart: Radius.circular(isBot ? 4 : 24),
            topEnd: Radius.circular(isBot ? 24 : 4),
            bottomStart: const Radius.circular(24),
            bottomEnd: const Radius.circular(24),
          ),
        ),
        child: isBot
            ? Column(
          mainAxisSize: .min,
          crossAxisAlignment: .stretch,
          children: [
            Text(text, style: MyTextStyles.label),
            const Gap(12),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text('بيبو • رد إرشادي', style: MyTextStyles.caption),
                TextButton.icon(
                  onPressed: onListen,
                  style: TextButton.styleFrom(
                    backgroundColor: MyColors.accentColor,
                    foregroundColor: MyColors.primaryTextColor,
                  ),
                  icon: const Icon(Icons.volume_up_outlined, size: 18),
                  label: const Text('اسمع', style: MyTextStyles.caption),
                ),
              ],
            ),
          ],
        )
            : Text(text, style: MyTextStyles.label),
      ),
    );
  }
}