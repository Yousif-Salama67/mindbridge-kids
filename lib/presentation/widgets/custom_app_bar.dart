import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';
import 'package:mindbridge/constants/my_text_styles.dart';
import 'package:mindbridge/constants/strings.dart';

class CustomAppBar extends StatelessWidget {
  const new({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(logoImage, width: 62),
        Gap(16),
        Text(
          text,
          style: MyTextStyles.title.copyWith(fontWeight: .bold),
        ),
      ],
    );
  }
}
