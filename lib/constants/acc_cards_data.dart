import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/strings.dart';
import 'package:mindbridge/data/models/acc_card_model.dart';

class AccCardsData {
  static const List<String> categories = [
    'الكل',
    'الاحتياجات',
    'المشاعر',
    'الأشخاص',
  ];

  static const List<AccCardModel> cards = [
    AccCardModel(
      id: '1',
      text: 'أنا',
      category: 'الأشخاص',
      icon: smileIcon,
      iconBackColor: MyColors.secondaryColor
    ),
    AccCardModel(
      id: '2',
      text: 'محتاج',
      category: 'الاحتياجات',
      icon: smileIcon,
      iconBackColor: MyColors.accentColor
    ),
    AccCardModel(
      id: '3',
      text: 'مساعدة',
      category: 'الاحتياجات',
      icon: smileIcon,
      iconBackColor: MyColors.softBrandColor
    ),
    AccCardModel(
      id: '4',
      text: 'ماء',
      category: 'الاحتياجات',
      icon: smileIcon,
      iconBackColor: MyColors.alternateColor
    ),
    AccCardModel(
      id: '5',
      text: 'راحة',
      category: 'الاحتياجات',
      icon: smileIcon,
      iconBackColor: MyColors.softBrandColor
    ),
    AccCardModel(
      id: '6',
      text: 'ماما',
      category: 'الأشخاص',
      icon: smileIcon,
      iconBackColor: MyColors.secondaryColor
    ),
    AccCardModel(
      id: '7',
      text: 'مبسوط',
      category: 'المشاعر',
      icon: smileIcon,
      iconBackColor: MyColors.accentColor
    ),
    AccCardModel(
      id: '8',
      text: 'ألعب',
      category: 'المشاعر',
      icon: smileIcon,
      iconBackColor: MyColors.alternateColor
    ),
    AccCardModel(
      id: '9',
      text: 'شكراً',
      category: 'المشاعر',
      icon: smileIcon,
      iconBackColor: MyColors.myGreenColor
    ),
  ];
}