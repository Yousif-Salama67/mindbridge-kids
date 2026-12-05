import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/strings.dart';
import 'package:mindbridge/data/models/feature_card_model.dart';

class FeatureCardsData {

  static final List<FeatureCardModel> homeFeatures = [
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
      onTap: () {},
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
    
  ];


}