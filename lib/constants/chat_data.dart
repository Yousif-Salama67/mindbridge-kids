import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/data/models/chat_message_model.dart';
import 'package:mindbridge/data/models/quick_reply_model.dart';

class ChatData {
  static final List<ChatMessageModel> initialMessages = [
    ChatMessageModel(
      text: 'أهلاً يا صديقي! حابب تحكيلي عن يومك؟',
      isBot: true,
    ),
    ChatMessageModel(text: 'أنا مبسوط 😊', isBot: false),
  ];

  static final List<QuickReplyModel> quickReplies = [
    QuickReplyModel(text: 'أنا مبسوط 😊', color: MyColors.softBrandColor),
    QuickReplyModel(text: 'أنا زعلان 😢', color: MyColors.actionColor),
    QuickReplyModel(text: 'عايز أتكلم', color: MyColors.alternateColor),
    QuickReplyModel(text: 'مش عارف أقول', color: MyColors.alternateColor),
  ];
}