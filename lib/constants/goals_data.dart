
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/strings.dart';
import 'package:mindbridge/data/models/goals_scenario_model.dart';

class GoalsData {
  static const List<String> categories = [
    'كل الأهداف',
    'طلب المساعدة',
    'طلب استراحة',
    'المشاعر',
    'لغة الإشارة',
  ];

  static const List<GoalsScenarioModel> scenarios = [
    GoalsScenarioModel(
      id: '1',
      category: 'طلب المساعدة',
      title: 'سؤال صعب في الفصل',
      subtitle: 'اتدرب إزاي تطلب شرح إضافي بهدوء',
      icon: pauseIcon,
      badgeColor: MyColors.secondaryColor,
      iconBgColor: MyColors.accentColor,
    ),
    GoalsScenarioModel(
      id: '2',
      category: 'طلب استراحة',
      title: 'لما الصوت يكون عالي',
      subtitle: 'اطلب استراحة قصيرة في مكان هادي',
      icon: sadIcon,
      badgeColor: MyColors.softBrandColor,
      iconBgColor: MyColors.softBrandColor,
    ),
    GoalsScenarioModel(
      id: '3',
      category: 'المشاعر',
      title: 'أحكي عن شعوري النهاردة',
      subtitle: 'اختار البطاقة اللي تعبّر عنك',
      icon: smileIcon,
      badgeColor: MyColors.accentColor,
      iconBgColor: MyColors.secondaryColor,
    ),
    GoalsScenarioModel(
      id: '4',
      category: 'لغة الإشارة',
      title: 'جرّب SignBridge',
      subtitle: 'مفردات محدودة من لغة الإشارة',
      icon: pauseIcon,
      badgeColor: MyColors.alternateColor,
      iconBgColor: MyColors.alternateColor,
    ),
  ];
}
