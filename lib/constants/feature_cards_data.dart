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
      onTap: () => Navigator.pushNamed(context, expressWithPicturesScreenRoute),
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
      iconBackColor: MyColors.primaryColor,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: sadIcon,
      text: 'حزين',
      iconBackColor: MyColors.accentColor,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: angryIcon,
      text: 'غاضب',
      iconBackColor: MyColors.myCoralColor,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: questionIcon,
      text: 'خائف',
      iconBackColor: MyColors.myBluelColor,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: calmIcon,
      text: 'هادئ',
      iconBackColor: MyColors.secondaryColor,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: questionIcon,
      text: 'محتار',
      iconBackColor: MyColors.myRedlColor,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
  ];

  static final List<FeatureCardModel> expressWithPicturesFeatures = [
    FeatureCardModel(
      icon: userIcon,
      text: 'أنا',
      iconBackColor: MyColors.softBrandColor,
      isVertical: false,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: plusIcon,
      text: 'عايز',
      iconBackColor: MyColors.accentColor,
      isVertical: false,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: questionIcon,
      text: 'مساعدة',
      iconBackColor: MyColors.actionColor,
      isVertical: false,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: waterIcon,
      text: 'مياه',
      iconBackColor: MyColors.alternateColor,
      isVertical: false,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: gameIcon,
      text: 'ألعب',
      iconBackColor: MyColors.actionColor,
      isVertical: false,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: pauseIcon,
      text: 'أرتاح',
      iconBackColor: MyColors.secondaryColor,
      isVertical: false,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: xIcon,
      text: 'توقف',
      iconBackColor: MyColors.actionColor,
      isVertical: false,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: questionIcon,
      text: 'مش فاهم',
      iconBackColor: MyColors.alternateColor,
      isVertical: false,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: checkIcon,
      text: 'نعم',
      iconBackColor: MyColors.softBrandColor,
      isVertical: false,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
    FeatureCardModel(
      icon: minusIcon,
      text: 'لا',
      iconBackColor: MyColors.actionColor,
      isVertical: false,
      iconSize: 24,
      iconShapeSize: 40,
      onTap: () {},
    ),
  ];

}