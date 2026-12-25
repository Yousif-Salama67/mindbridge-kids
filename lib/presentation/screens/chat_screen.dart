// import 'package:gap/gap.dart';
// import 'package:material_ui/material_ui.dart';
// import 'package:mindbridge/constants/chat_data.dart';
// import 'package:mindbridge/constants/my_colors.dart';
// import 'package:mindbridge/constants/my_text_styles.dart';
// import 'package:mindbridge/data/models/chat_message_model.dart';
// import 'package:mindbridge/presentation/widgets/action_text_box.dart';
// import 'package:mindbridge/presentation/widgets/custom_app_bar.dart';
// import 'package:mindbridge/presentation/widgets/chat_bubble.dart';
// import 'package:mindbridge/presentation/widgets/chat_input_box.dart';
// import 'package:mindbridge/presentation/widgets/custom_bottom_nav_bar.dart';

// class ChatScreen extends StatefulWidget {
//   const new({super.key});

//   @override
//   State<ChatScreen> createState() => _ChatScreenState();
// }

// class _ChatScreenState extends State<ChatScreen> {
//   int currentIndex = 1;
//   late final List<ChatMessageModel> messages = [...ChatData.initialMessages];

//   void sendReply(String text) {
//     setState(() {
//       messages.add(ChatMessageModel(text: text, isBot: false));
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       bottomNavigationBar: CustomBottomNavBar(
//         initialIndex: currentIndex,
//         onTap: (index) {
//           setState(() {
//             currentIndex = index;
//           });

//           if (index == 2) {
//             Navigator.pop(context); // رجوع للرئيسية
//           }
//         },
//       ),
//       backgroundColor: MyColors.backgroundColor,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Column(
//             crossAxisAlignment: .start,
//             children: [
//               Gap(16),
//               CustomAppBar(
//                 text: "اتكلم مع بيبو",
//                 textStyle: MyTextStyles.display,
//                 isLogoFirst: true,
//               ),
//               Gap(24),
//               for (final message in messages) ...[
//                 ChatBubble(text: message.text, isBot: message.isBot),
//                 Gap(16),
//               ],
//               Text(
//                 "ممكن تختار رد:",
//                 style: MyTextStyles.label.copyWith(
//                   color: MyColors.primaryTextColor,
//                 ),
//               ),
//               Gap(12),
//               for (final reply in ChatData.quickReplies) ...[
//                 GestureDetector(
//                   onTap: () => sendReply(reply.text),
//                   child: ActionTextBox(desc: reply.text, boxColor: reply.color),
//                 ),
//                 Gap(12),
//               ],
//               Gap(4),
//               ChatInputBox(onMicTap: () {}),
//               Gap(16),
//               Text(
//                 "اسمع الرد ▶️",
//                 style: MyTextStyles.caption.copyWith(
//                   color: MyColors.primaryTextColor,
//                 ),
//               ),
//               Gap(16),
//               ActionTextBox(
//                 desc: "أنا محتاج شخص كبير",
//                 boxColor: MyColors.actionColor,
//               ),
//               Gap(24),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }