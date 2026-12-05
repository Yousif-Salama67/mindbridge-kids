import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:mindbridge/constants/my_text_styles.dart';
import 'package:mindbridge/constants/strings.dart';

class CustomAppBar extends StatelessWidget {
  const new({super.key, required this.text ,this.textStyle = MyTextStyles.title,
    this.isLogoFirst = true,});
  final String text;
  final TextStyle textStyle;
  final bool isLogoFirst;
  @override
  Widget build(BuildContext context) {
    final logo = Image.asset(logoImage, width: 62);
    final title = Expanded(
      child: Text(text, style: textStyle.copyWith(fontWeight: .bold)),
    );
    return Row(
      children:isLogoFirst ? [logo, Gap(16), title] : [title, Gap(16), logo],
    );
  }
}
