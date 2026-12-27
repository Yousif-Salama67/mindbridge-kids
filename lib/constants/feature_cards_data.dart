import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/strings.dart';
import 'package:mindbridge/data/models/feature_card_model.dart';
import 'package:material_ui/material_ui.dart';

class FeatureCardsData {

  static  List<FeatureCardModel> homeFeatures (BuildContext context) => [
    FeatureCardModel(
      icon: chatIcon,
      text: 'اتكلم مع بيبو',
      desc: "دردشة هادية",
      iconBackColor: MyColors.cardSurfaceColor,
      cardColor: MyColors.primaryColor,
      iconSize: 24,
      iconShapeSize: 50,
      isCenter: false,
      onTap: () {
        Navigator.pushNamed(context, chatScreenRoute);
      },
    ),
    FeatureCardModel(
      icon: smileIcon,
      text: 'عالم المشاعر',
      desc: "عبّر عن شعورك",
      iconBackColor: MyColors.cardSurfaceColor,
      cardColor: MyColors.secondaryColor,
      iconSize: 24,
      iconShapeSize: 50,
      isCenter: false,
      onTap: () => Navigator.pushNamed(context, feelingsScreenRoute),
    ),
    FeatureCardModel(
      icon: userIcon,
      text: 'المهارات الإجتماعية',
      desc: "مواقف يومية",
      iconBackColor: MyColors.cardSurfaceColor,
      cardColor: MyColors.accentColor,
      iconSize: 24,
      iconShapeSize: 50,
      isCenter: false,
      onTap: () {},

    ),
    FeatureCardModel(
      icon: gridIcon,
      text: "بطاقات التواصل",
      desc: "كون جملتك ACC",
      iconBackColor: MyColors.cardSurfaceColor,
       cardColor: MyColors.alternateColor,
      iconSize: 24,
      iconShapeSize: 50,
      isCenter: false,
      onTap: () => Navigator.pushNamed(context, accCardsScreenScreenRoute)
    ),
    FeatureCardModel(
      icon: gameIcon,
      text: 'الأنشطة',
      desc: "كمل تدريبك",
      iconBackColor: MyColors.softBrandColor,
      cardColor: MyColors.cardSurfaceColor,
      iconSize: 24,
      iconShapeSize: 50,
      isCenter: false,
      onTap: () => Navigator.pushNamed(context, activitiesScreenRoute),
    ),
    FeatureCardModel(
      icon: progIcon,
      text: 'تقدمي',
      desc: "اتدربت على 3 مواقف",
      iconBackColor: MyColors.cardSurfaceColor,
      cardColor: MyColors.successColor,
      iconSize: 24,
      iconShapeSize: 50,
      isCenter: false,
      onTap: () {},
    ),
  ];

  static final List<FeatureCardModel> feelingsFeatures = [
    FeatureCardModel(
      icon: smileIcon,
      text: 'مبسوط',
      iconBackColor: MyColors.cardSurfaceColor,
      cardColor: MyColors.accentColor,
      iconShape: BoxShape.circle,
      iconSize: 28,
      iconShapeSize: 60,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: progIcon,
      text: 'هادي',
      iconBackColor: MyColors.cardSurfaceColor,
      cardColor: MyColors.softBrandColor,
      iconShape: BoxShape.circle,
      iconSize: 28,
      iconShapeSize: 60,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: smileIcon,
      text: 'زعلان',
      iconBackColor: MyColors.cardSurfaceColor,
      cardColor: MyColors.alternateColor,
      iconShape: BoxShape.circle,
      iconSize: 28,
      iconShapeSize: 60,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: smileIcon,
      text: 'قلقان',
      iconBackColor: MyColors.cardSurfaceColor,
      cardColor: MyColors.secondaryColor,
      iconShape: BoxShape.circle,
      iconSize: 28,
      iconShapeSize: 60,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: smileIcon,
      text: 'متضايق',
      iconBackColor: MyColors.cardSurfaceColor,
      cardColor: MyColors.mySoftRedlColor,
      titleColor: MyColors.myRedlColor,
      iconShape: BoxShape.circle,
      iconSize: 28,
      iconShapeSize: 60,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: smileIcon,
      text: 'محتاج راحة',
      iconBackColor: MyColors.softBrandColor,
      cardColor: MyColors.cardSurfaceColor,
      iconShape: BoxShape.circle,
      iconSize: 28,
      iconShapeSize: 60,
      onTap: () {},
    ),
  ];
}