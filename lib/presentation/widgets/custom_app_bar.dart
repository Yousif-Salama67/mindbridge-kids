import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_text_styles.dart';

enum BoldTextPosition { first, second, none }

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget leadingWidget;
  final String? title;
  final String? subtitle;
  final BoldTextPosition boldTextPosition;
  final List<Widget> actions;

  @override
  final Size preferredSize;

  const CustomAppBar({
    super.key,
    required this.leadingWidget,
    this.title,
    this.subtitle,
    this.boldTextPosition = BoldTextPosition.second,
    this.actions = const [],
  }) : preferredSize = const Size.fromHeight(65),
       assert(actions.length <= 2);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
        child: Row(
          children: [
            leadingWidget,
        
            if (title != null || subtitle != null) ...[
              const Gap(8),
        
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (title != null)
                    Text(
                      title!,
                      style: boldTextPosition == BoldTextPosition.first
                          ? MyTextStyles.body.copyWith(fontWeight: FontWeight.w600)
                          : MyTextStyles.caption,
                    ),
        
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: boldTextPosition == BoldTextPosition.second
                          ? MyTextStyles.body.copyWith(fontWeight: FontWeight.w600)
                          : MyTextStyles.caption,
                    ),
                ],
              ),
            ],
        
            if (actions.isNotEmpty) ...[const Spacer(), ..._buildActions()],
          ],
        ),
      ),
    );
  }

  List<Widget> _buildActions() {
    final widgets = <Widget>[];

    for (int i = 0; i < actions.length; i++) {
      if (i > 0) {
        widgets.add(const Gap(8));
      }

      widgets.add(actions[i]);
    }

    return widgets;
  }
}
