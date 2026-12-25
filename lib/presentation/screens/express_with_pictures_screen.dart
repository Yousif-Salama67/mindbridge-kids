// import 'package:flutter/widgets.dart';
// import 'package:gap/gap.dart';
// import 'package:material_ui/material_ui.dart';
// import 'package:mindbridge/constants/feature_cards_data.dart';
// import 'package:mindbridge/constants/my_colors.dart';
// import 'package:mindbridge/constants/my_text_styles.dart';
// import 'package:mindbridge/presentation/widgets/action_text_box.dart';
// import 'package:mindbridge/presentation/widgets/custom_app_bar.dart';
// import 'package:mindbridge/presentation/widgets/custom_bottom_nav_bar.dart';
// import 'package:mindbridge/presentation/widgets/feature_grid.dart';

// class ExpressWithPicturesScreen extends StatelessWidget {
//   const new({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: MyColors.backgroundColor,
//       appBar: CustomAppBar(text: "عبّر بالصور"),
//       bottomNavigationBar: CustomBottomNavBar(),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: Column(
//               crossAxisAlignment: .start,
//               children: [
//                 Gap(8),
//                 Text(
//                   "اختارالصورة اللي تساعدك تقول اللي جواك",
//                   style: MyTextStyles.bodyLarge.copyWith(
//                     color: MyColors.primaryTextColor,
//                   ),
//                 ),
//                 Gap(16),
//                 FeatureGrid(items: FeatureCardsData.expressWithPicturesFeatures,iconColor: MyColors.primaryTextColor,),
//                 Gap(16),
//                 ActionTextBox(desc: "أنا + محتاج + مساعدة",),
//                 Gap(16),
//                 ActionTextBox(desc: "إرسال رسالة",boxColor: MyColors.primaryColor,),
//                 Gap(16),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
