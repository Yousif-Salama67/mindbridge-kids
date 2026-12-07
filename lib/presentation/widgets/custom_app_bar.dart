import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';
import 'package:mindbridge/constants/strings.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget{
  const new({
    super.key,
    required this.text,
    this.textStyle = MyTextStyles.title,
    this.isLogoFirst = true,
  });
  final String text;
  final TextStyle textStyle;
  final bool isLogoFirst;

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    final logo = Image.asset(logoImage, width: 62);
    final title = Expanded(
      child: Text(text, style: textStyle.copyWith(fontWeight: .bold)),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 8),
      child: AppBar(
        title: title,
        leading: logo,
        backgroundColor: MyColors.backgroundColor,
        
      ),
    );
  }
}
