import 'package:flutter/widgets.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';

class ChatBubble extends StatelessWidget {
  const new({super.key, required this.text, required this.isBot});
  final String text;
  final bool isBot;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isBot
          ? AlignmentDirectional.centerStart
          : AlignmentDirectional.centerEnd,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.75,
        ),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: isBot ? MyColors.cardSurfaceColor : MyColors.softBrandColor,
          border: isBot
              ? Border.all(color: MyColors.borderColor, width: 1.5)
              : null,
          borderRadius: BorderRadiusDirectional.only(
            topStart: Radius.circular(24),
            topEnd: Radius.circular(24),
            bottomStart: Radius.circular(isBot ? 4 : 24),
            bottomEnd: Radius.circular(isBot ? 24 : 4),
          ),
        ),
        child: Text(
          text,
          style: MyTextStyles.body.copyWith(color: MyColors.primaryTextColor),
        ),
      ),
    );
  }
}