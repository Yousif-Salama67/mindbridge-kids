import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/feature_cards_data.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/strings.dart';
import 'package:mindbridge/presentation/widgets/bebo_banner.dart';
import 'package:mindbridge/presentation/widgets/custom_app_bar.dart';
import 'package:mindbridge/presentation/widgets/custom_button.dart';
import 'package:mindbridge/presentation/widgets/feature_grid.dart';
import 'package:mindbridge/presentation/widgets/quick_action_button.dart';

class FeelingsScreen extends StatelessWidget {
  const FeelingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.backgroundColor,
      appBar: CustomAppBar(
        leadingWidget: QuickActionButton(
          height: 45,
          backColor: MyColors.cardSurfaceColor,
          icon: arrowIcon,
          shape: .circle,
          onTap: () => Navigator.pop(context),
        ),
        title: "عالم المشاعر",
        boldTextPosition: .first,
        actions: [
          QuickActionButton(
            height: 45,
            backColor: MyColors.accentColor,
            icon: soundIcon,
            shape: .circle,
            onTap: (){}
          ),
          QuickActionButton(
            height: 45,
            backColor: MyColors.alternateColor,
            icon: supportIcon,
            shape: .circle,
            onTap: (){}
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Gap(16),
              BeboBanner(
                height: 110,
                backColor: MyColors.alternateColor,
                logoSize: 50,
                title: "حاسس بإيه دلوقتي",
                desc: "اختار الشعور اللي تحب تشاركه، مفيش اجابة صح أو غلط",
              ),
              Gap(16),
              Expanded(
                child: SingleChildScrollView(
                  child: FeatureGrid(
                    items: FeatureCardsData.feelingsFeatures,
                    childAspectRatio: 1.25,
                    iconColor: MyColors.primaryTextColor,
                    spacing: 15,
                  ),
                ),
              ),
              Gap(12),
              CustomButton(text: "شارك شعورك «مبسوط» مع بيبو", onTap: (){}),
              Gap(8)
            ],
          ),
        ),
      ),
    );
  }
}
