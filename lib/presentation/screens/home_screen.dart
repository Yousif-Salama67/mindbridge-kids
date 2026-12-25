import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/feature_cards_data.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';
import 'package:mindbridge/presentation/widgets/bebo_avatar.dart';
import 'package:mindbridge/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:mindbridge/presentation/widgets/feature_grid.dart';
import 'package:mindbridge/constants/strings.dart';
import 'package:mindbridge/presentation/widgets/quick_action_button.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.backgroundColor,
      bottomNavigationBar: CustomBottomNavBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              children: [
                _HomeAppBar(),
                Gap(80),
                _HomeBanner(),
                Gap(16),
                FeatureGrid(
                  items: FeatureCardsData.homeFeatures(context),
                  iconColor: MyColors.primaryTextColor,
                  childAspectRatio: 1.01,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeAppBar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const BeboAvatar(
          width: 45,
          height: 45,
          shape: BoxShape.circle,
          avatarWidth: 28,
        ),
        const Gap(8),
        Column(
          crossAxisAlignment: .start,
          children: [
            Text("مايند بريدج", style: MyTextStyles.caption),
            Text(
              "أهلاً يا نور",
              style: MyTextStyles.body.copyWith(fontWeight: .w600),
            ),
          ],
        ),
        const Spacer(),
        const QuickActionButton(
          height: 45,
          backColor: MyColors.alternateColor,
          icon: supportIcon,
          lable: "مساعدة",
        ),
        const Gap(8),
        const QuickActionButton(
          height: 45,
          backColor: MyColors.cardSurfaceColor,
          icon: lockIcon,
        ),
      ],
    );
  }
}

class _HomeBanner extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: MyColors.softBrandColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(width: 0.5, color: MyColors.borderColor),
      ),
      child: Center(
        child: Row(
          children: [
            Image.asset(logoImage, width: 60),
            Gap(16),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                mainAxisAlignment: .center,
                children: [
                  Text(
                    "جاهز نتمرن سوا؟",
                    style: MyTextStyles.bodyLarge.copyWith(fontWeight: .bold),
                  ),
                  Text(
                    "اختار الحاجة اللي تحب تبدأ بيها دلوقتي.",
                    style: MyTextStyles.body,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
