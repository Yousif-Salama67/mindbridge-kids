import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';
import 'package:mindbridge/constants/strings.dart';
import 'package:mindbridge/presentation/widgets/custom_button.dart';
import 'package:mindbridge/presentation/widgets/quick_action_button.dart';

class AccComposerActions extends StatelessWidget {
  final VoidCallback onSpeak;
  final VoidCallback onSend;

  const AccComposerActions({
    super.key,
    required this.onSpeak,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        QuickActionButton(
          height: 55,
          backColor: MyColors.accentColor,
          isBorder: true,
          icon: soundIcon,
          lable: 'اسمع',
          lableTextStyle: MyTextStyles.caption.copyWith(
            fontWeight: FontWeight.bold,
          ),
          borderRadius: 32,
          borderColor: MyColors.myYellowColor,
          onTap: onSpeak,
        ),
        const Gap(12),
        Expanded(
          child: CustomButton(
            height: 55,
            text: 'تأكيد وإرسال',
            backgroundColor: MyColors.primaryColor,
            textColor: MyColors.primaryTextColor,
            icon: arrowIcon,
            borderRadius: 28,
            iconBeforeText: true,
            onTap: onSend,
          ),
        ),
      ],
    );
  }
}