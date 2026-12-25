// import 'package:gap/gap.dart';
// import 'package:material_ui/material_ui.dart';
// import 'package:mindbridge/constants/feature_cards_data.dart';
// import 'package:mindbridge/constants/my_colors.dart';
// import 'package:mindbridge/constants/my_text_styles.dart';
// import 'package:mindbridge/presentation/widgets/action_text_box.dart';
// import 'package:mindbridge/presentation/widgets/custom_app_bar.dart';
// import 'package:mindbridge/presentation/widgets/feature_grid.dart';

// class FeelingsScreen extends StatelessWidget {
//   const FeelingsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: MyColors.backgroundColor,
//       appBar: CustomAppBar(text: "عالم المشاعر"),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Column(
//             crossAxisAlignment: .start,
//             children: [
//               Gap(8),
//               Text(
//                 "كل المشاعر مهمة. إيه أقرب إحساس ليك؟",
//                 style: MyTextStyles.bodyLarge.copyWith(
//                   color: MyColors.primaryTextColor,
//                 ),
//               ),
//               Gap(16),
//               FeatureGrid(
//                 items: FeatureCardsData.feelingsFeatures,
//                 // childAspectRatio: 1.6,
//               ),
//               Gap(16),
//               ActionTextBox(
//                 desc:
//                     "أحيانًا بنحس بالغضب لما حاجة مش بتمشي زي ما إحنا عايزين.",
//                 descTextStyle: MyTextStyles.body,
//                 boxColor: MyColors.softBrandColor,
//                 height: 96,
//               ),
//               Gap(16),
//               ActionTextBox(
//                 desc: "جرّب نشاط بسيط",
//                 boxColor: MyColors.primaryColor,
//               ),
//               Gap(16),
//               ActionTextBox(
//                 desc: "أنا محتاج شخص كبير",
//                 boxColor: MyColors.actionColor,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
