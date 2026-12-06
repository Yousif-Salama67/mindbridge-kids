import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/strings.dart';
import 'package:mindbridge/data/models/feature_card_model.dart';
import 'package:material_ui/material_ui.dart';

class FeatureCardsData {

  static  List<FeatureCardModel> homeFeatures (BuildContext context) => [
    FeatureCardModel(
      icon: logoImage,
      text: 'اتكلم مع بيبو',
      iconBackColor: MyColors.primaryColor,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: smileIcon,
      text: 'عالم المشاعر',
      iconBackColor: MyColors.accentColor,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () => Navigator.pushNamed(context, feelingsScreenRoute),
    ),
    FeatureCardModel(
      icon: chatIcon,
      text: 'مهارات التواصل',
      iconBackColor: MyColors.secondaryColor,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},

    ),
    FeatureCardModel(
      icon: gridIcon,
      text: 'عبّر بالصور',
      iconBackColor: MyColors.mySkyBlueColor,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: gameIcon,
      text: 'العب واتعلم',
      iconBackColor: MyColors.myGreenColor,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: handIcon,
      text: 'إشارات إيدي',
      iconBackColor: MyColors.myCoralColor,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
  ];

  static final List<FeatureCardModel> feelingsFeatures = [
    FeatureCardModel(
      icon: smileIcon,
      text: 'سعيد',
      iconBackColor: MyColors.accentColor,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: sadIcon,
      text: 'حزين',
      iconBackColor: MyColors.alternateColor,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: angryIcon,
      text: 'غاضب',
      iconBackColor: MyColors.actionColor,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: questionIcon,
      text: 'خائف',
      iconBackColor: MyColors.secondaryColor,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: calmIcon,
      text: 'هادئ',
      iconBackColor: MyColors.softBrandColor,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: questionIcon,
      text: 'محتار',
      iconBackColor: MyColors.actionColor,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
  ];
}