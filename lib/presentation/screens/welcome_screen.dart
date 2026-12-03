import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';
import 'package:mindbridge/constants/strings.dart';
import 'package:mindbridge/presentation/widgets/custom_button.dart';

class WelcomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Center(
          child: Column(
            crossAxisAlignment: .center,
            children: [
              Gap(150),
              Text("أهلا بيك في عالم بيبو!", style: MyTextStyles.display),
              Gap(16),
              Image.asset(logoImage),
              Gap(16),
              SizedBox(
                width: double.infinity,
                child: Text(
                  "كل طفل يستحق أن يُسمع ويُفهم",
                  textAlign: .center,
                  style: MyTextStyles.display,
                ),
              ),
              Gap(16),
              Text(
                'مساحة آمنة تساعدك تعبّر عن نفسك وتتعلم طرق جديدة للتواصل',
                style: MyTextStyles.body.copyWith(
                  color: MyColors.primaryTextColor,
                ),
              ),
              Gap(16),
              CustomButton(text: "يلا نبدأ"),
              Gap(16),
              Row(
                mainAxisAlignment: .center,
                children: [
                  Text(
                    "العربية",
                    style: MyTextStyles.label.copyWith(
                      color: MyColors.primaryTextColor,
                    ),
                  ),
                  Gap(16),
                  Container(
                    height: 5,
                    width: 5,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: MyColors.primaryTextColor
                    ),
                  ),
                  Gap(16),
                  Text(
                    "English",
                    style: MyTextStyles.label.copyWith(
                      color: MyColors.primaryTextColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
