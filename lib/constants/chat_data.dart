import 'package:mindbridge/data/models/chat_message_model.dart';

class ChatData {
  static const places = ['في المدرسة', 'في البيت', 'مع أصحابي'];

  static const initialMessages = [
    ChatMessageModel(
      text: 'أهلاً يا نور! يومك في المدرسة عامل إزاي النهاردة؟ تحب تحكيلي حاجة حصلت؟',
      isBot: true,
    ),
    ChatMessageModel(text: 'محتاج أستريح شوية من الدوشة.', isBot: false),
  ];

  static const quickReplies = ['ممكن أروح ركن هادي؟', 'محتاج مساعدة'];

  static const botReply = 'أنا سامعك. تحب تحكيلي أكتر؟ ';
}