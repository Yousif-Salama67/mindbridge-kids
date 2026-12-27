import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';

class ChatInputBox extends StatelessWidget {
  const new({super.key, required this.controller, required this.onSend});
  final TextEditingController controller;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(28),
      borderSide: const BorderSide(color: MyColors.borderColor),
    );

    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            onSubmitted: (_) => onSend(),
            style: MyTextStyles.label,
            decoration: InputDecoration(
              hintText: 'اكتب رسالتك لبيبو هنا...',
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 14,
              ),
              enabledBorder: border,
              focusedBorder: border,
            ),
          ),
        ),
        const Gap(8),
        IconButton.filled(
          onPressed: onSend,
          style: IconButton.styleFrom(
            backgroundColor: MyColors.primaryColor,
            foregroundColor: MyColors.primaryTextColor,
            fixedSize: const Size(56, 56),
          ),
          icon: const Directionality(
            textDirection: .ltr,
            child: Icon(Icons.send_outlined),
          ),
        ),
      ],
    );
  }
}