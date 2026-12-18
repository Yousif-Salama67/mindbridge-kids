import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_text_styles.dart';

class FeatureTag extends StatelessWidget {
  final String label;
  final Color backgroundColor;

  const FeatureTag({super.key, 
    required this.label,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: MyTextStyles.caption
      ),
    );
  }
}