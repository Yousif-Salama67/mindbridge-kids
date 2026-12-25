import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';
import 'package:mindbridge/constants/strings.dart';

class BeboBanner extends StatelessWidget {
  const new({super.key, 
    required this.height,
    required this.backColor,
    required this.logoSize,
    required this.title,
    required this.desc,
  });
  final double height;
  final Color backColor;
  final double logoSize;
  final String title;
  final String desc;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: backColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(width: 0.5, color: MyColors.borderColor),
      ),
      child: Center(
        child: Row(
          children: [
            Image.asset(logoImage, width: logoSize),
            Gap(16),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                mainAxisAlignment: .center,
                children: [
                  Text(
                    title,
                    style: MyTextStyles.bodyLarge.copyWith(fontWeight: .bold),
                  ),
                  Text(desc, style: MyTextStyles.body),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
