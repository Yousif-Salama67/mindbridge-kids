import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';
import 'package:mindbridge/constants/strings.dart';
import 'package:mindbridge/presentation/widgets/custom_button.dart';
import 'package:mindbridge/presentation/widgets/feature_tag.dart';
import 'package:mindbridge/presentation/widgets/welcome_appbar.dart';

class WelcomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              WelcomeAppbar(),
              Spacer(),
              _BeboAvatar(),
              Gap(16),
              Text(
                "أهلا بيك مع بيبو!",
                style: MyTextStyles.display.copyWith(fontWeight: .bold),
              ),
              Gap(16),
              Text(
                "مكان هادي وبسيط يساعدك تعبّر عن مشاعرك\nواحتياجاتك بالطريقةاللي تريحك",
                style: MyTextStyles.body,
                textAlign: .center,
              ),
              Gap(16),
              _WrapScreenTags(),
              Spacer(),
              CustomButton(
                text: "يلا نبدأ",
                onTap: () {},
                icon: Icons.arrow_forward_rounded,
              ),
              Gap(16),
              CustomButton(
                text: "اعداد حساب ولي الأمر والموافقة",
                backgroundColor: MyColors.cardSurfaceColor,
                haveBorder: true,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}




class _BeboAvatar extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 210,
      height: 210,
      decoration: BoxDecoration(
        color: MyColors.softBrandColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(width: 0.6, color: MyColors.borderColor),
      ),
      child: Center(child: Image.asset(logoImage)),
    );
  }
}

class _WrapScreenTags extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: .center,
      children: [
        FeatureTag(
          label: "كتابة أو بطاقات",
          backgroundColor: MyColors.accentColor,
        ),
        FeatureTag(
          label: "مواقف يومية",
          backgroundColor: MyColors.secondaryColor,
        ),
        FeatureTag(
          label: "بدون توتر",
          backgroundColor: MyColors.alternateColor,
        ),
      ],
    );
  }
}
