import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/feature_cards_data.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';
import 'package:mindbridge/presentation/widgets/action_text_box.dart';
import 'package:mindbridge/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:mindbridge/presentation/widgets/custom_app_bar.dart';
import 'package:mindbridge/presentation/widgets/feature_grid.dart';
import 'package:mindbridge/constants/strings.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 2;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomBottomNavBar(
        initialIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });

          if (index == 1) {
            Navigator.pushNamed(context, chatScreenRoute).then((_) {
              if (!mounted) return;
              setState(() {
                currentIndex = 2;
              });
            });
          }
        },
      ),
      backgroundColor: MyColors.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Gap(24),
                CustomAppBar(text: "أهلاً يا سليم! 👋"),
                Gap(16),
                ActionTextBox(
                  titleText: "عامل إيه النهاردة؟",
                  desc: "أنا هنا أساعدك تعبر عن نفسك.",
                  height: 94,
                ),
                Gap(16),
                Text(
                  "اختار نعمل إيه سوا",
                  style: MyTextStyles.bodyLarge.copyWith(
                    color: MyColors.primaryTextColor,
                    fontWeight: .bold,
                  ),
                ),
                FeatureGrid(items: FeatureCardsData.homeFeatures(context)),
                Gap(16),
                ActionTextBox(
                  desc: "نشاط مقترح: طابق المشاعر",
                  boxColor: MyColors.actionColor,
                ),
                Gap(16),
                ActionTextBox(
                  desc: "أنا محتاج شخص كبير",
                  boxColor: MyColors.actionColor,
                ),
              ],
            ),        
          ),
        ),
      ),
      
    );
  }
}
