import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/feature_cards_data.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/presentation/widgets/bebo_avatar.dart';
import 'package:mindbridge/presentation/widgets/bebo_banner.dart';
import 'package:mindbridge/presentation/widgets/custom_app_bar.dart';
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
      appBar: CustomAppBar(
        leadingWidget: const BeboAvatar(
          width: 45,
          height: 45,
          avatarWidth: 28,
          shape: BoxShape.circle,
        ),
        title: "مايند بريدج",
        subtitle: "أهلاً يا نور",
        actions: [
          QuickActionButton(
            height: 45,
            backColor: MyColors.alternateColor,
            icon: supportIcon,
            lable: "مساعدة",
            onTap: (){},
          ),
          QuickActionButton(
            height: 45,
            backColor: MyColors.cardSurfaceColor,
            icon: lockIcon,
            onTap: (){}
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomNavBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              Gap(16),
              BeboBanner(
                height: 110,
                backColor: MyColors.softBrandColor,
                logoSize: 60,
                title: "جاهز نتمرن سوا؟",
                desc: "اختار الحاجة اللي تحب تبدأ بيها دلوقتي.",
              ),
              Gap(16),
              Expanded(
                child: SingleChildScrollView(
                  child: FeatureGrid(
                    items: FeatureCardsData.homeFeatures(context),
                    iconColor: MyColors.primaryTextColor,
                    childAspectRatio: 1.01,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
