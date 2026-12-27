import 'package:flutter_tts/flutter_tts.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/chat_data.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/my_text_styles.dart';
import 'package:mindbridge/constants/strings.dart';
import 'package:mindbridge/data/models/chat_message_model.dart';
import 'package:mindbridge/presentation/widgets/backword_button.dart';
import 'package:mindbridge/presentation/widgets/bebo_banner.dart';
import 'package:mindbridge/presentation/widgets/chat_bubble.dart';
import 'package:mindbridge/presentation/widgets/chat_input_box.dart';
import 'package:mindbridge/presentation/widgets/chat_mode_selector.dart';
import 'package:mindbridge/presentation/widgets/chat_place_chips.dart';
import 'package:mindbridge/presentation/widgets/custom_app_bar.dart';
import 'package:mindbridge/presentation/widgets/quick_action_button.dart';
import 'package:mindbridge/presentation/widgets/support_button.dart';

class ChatScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();
  final _scroll = ScrollController();
  final _tts = FlutterTts();
  final List<ChatMessageModel> _messages = [...ChatData.initialMessages];
  int _place = 0;
  int _mode = 0;

  Future<void> _speak(String text) async {
    await _tts.stop();
    await _tts.setLanguage('ar-SA');
    await _tts.speak(text);
  }

  void _send(String text) {
    if (text.trim().isEmpty) return;
    setState(() {
      _messages.add(ChatMessageModel(text: text.trim(), isBot: false));
      _messages.add(
        const ChatMessageModel(text: ChatData.botReply, isBot: true),
      );
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scroll.dispose();
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.backgroundColor,
      appBar: CustomAppBar(
        leadingWidget: const BackwordButton(),
        title: 'اتكلم مع بيبو',
        boldTextPosition: .first,
        actions: [
          QuickActionButton(
            height: 45,
            backColor: MyColors.accentColor,
            icon: soundIcon,
            shape: .circle,
            onTap: () => _speak(_messages.lastWhere((m) => m.isBot).text),
          ),
          const SupportButton(),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              controller: _scroll,
              padding: const EdgeInsets.all(16),
              children: [
                const BeboBanner(
                  height: 110,
                  backColor: MyColors.softBrandColor,
                  logoSize: 60,
                  title:" 'بيبو بيسمعك'",
                  desc: "اختار مكان أو احكيلي براحتك.",
                ),
                const Gap(12),
                ChatPlaceChips(
                  places: ChatData.places,
                  selected: _place,
                  onSelected: (i) => setState(() => _place = i),
                ),
                const Gap(16),
                for (final message in _messages) ...[
                  ChatBubble(
                    text: message.text,
                    isBot: message.isBot,
                    onListen: () => _speak(message.text),
                  ),
                  const Gap(16),
                ],
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final reply in ChatData.quickReplies)
                      ActionChip(
                        label: Text(reply, style: MyTextStyles.caption),
                        onPressed: () => _send(reply),
                        backgroundColor: MyColors.cardSurfaceColor,
                        side: const BorderSide(color: MyColors.borderColor),
                        shape: const StadiumBorder(),
                        padding: const EdgeInsets.all(12),
                      ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: MyColors.cardSurfaceColor,
              border: Border(top: BorderSide(color: MyColors.borderColor)),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                children: [
                  ChatModeSelector(
                    selected: _mode,
                    onSelected: (i) => setState(() => _mode = i),
                  ),
                  const Gap(12),
                  ChatInputBox(
                    controller: _controller,
                    onSend: () {
                      _send(_controller.text);
                      _controller.clear();
                    },
                  ),

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}