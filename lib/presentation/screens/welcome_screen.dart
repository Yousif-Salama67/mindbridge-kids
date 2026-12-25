import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';
import 'package:mindbridge/constants/strings.dart';
import 'package:mindbridge/presentation/widgets/bebo_avatar.dart';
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
              const WelcomeAppbar(),
              const Spacer(),
              const BeboAvatar(width: 210,height: 210,avatarWidth: 140,),
              const Gap(16),
              Text(
                "أهلا بيك مع بيبو!",
                style: MyTextStyles.display.copyWith(fontWeight: .bold),
              ),
              const Gap(16),
              const Text(
                "مكان هادي وبسيط يساعدك تعبّر عن مشاعرك\nواحتياجاتك بالطريقةاللي تريحك",
                style: MyTextStyles.body,
                textAlign: .center,
              ),
              const Gap(16),
              const _WrapScreenTags(),
              const Spacer(),
              CustomButton(
                text: "يلا نبدأ",
                onTap: () {
                  Navigator.pushNamed(context, homeScreenRoute);
                },
                icon: Icons.arrow_forward_rounded,
              ),
              const Gap(16),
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

class _WrapScreenTags extends StatelessWidget {
  const new({super.key});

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
