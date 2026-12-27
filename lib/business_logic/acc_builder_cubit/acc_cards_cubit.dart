import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:mindbridge/business_logic/acc_cards_cubit/acc_cards_state.dart';
import 'package:mindbridge/constants/acc_cards_data.dart';
import 'package:mindbridge/data/models/acc_card_model.dart';

class AccCardsCubit extends Cubit<AccCardsState> {
  final FlutterTts _tts = FlutterTts();

  int _nextId = 0;

  AccCardsCubit()
      : super(
          AccCardsState(
            selectedCategory: 'الكل',
            selectedCards: [
              AccCardsData.cards[0],
              AccCardsData.cards[1],
              AccCardsData.cards[2],
            ],
          ),
        ) {
    _nextId = 3;
    _initializeTts();
  }

  List<AccCardModel> get filteredCards {
    if (state.selectedCategory == 'الكل') {
      return AccCardsData.cards;
    }

    return AccCardsData.cards
        .where(
          (card) => card.category == state.selectedCategory,
        )
        .toList();
  }

  String get sentenceText {
    return state.selectedCards
        .map((card) => card.text)
        .join(' ');
  }

  Future<void> _initializeTts() async {
    await _tts.setLanguage('ar-SA');
    await _tts.setSpeechRate(0.45);
    await _tts.setPitch(1.0);
  }

  void selectCategory(String category) {
    emit(
      state.copyWith(selectedCategory: category),
    );
  }

  void addCard(AccCardModel card) {
    final updatedCards = [
      ...state.selectedCards,
      card.copyWith(id: 'selected_${_nextId++}'),
    ];

    emit(state.copyWith(selectedCards: updatedCards));
  }

  void removeCard(int index) {
    final updatedCards = [...state.selectedCards];

    updatedCards.removeAt(index);

    emit(state.copyWith(selectedCards: updatedCards));
  }

  void clearCards() {
    emit(state.copyWith(selectedCards: []));
  }

  void reorderCards(int oldIndex, int newIndex) {
    if (oldIndex == newIndex) return;

    final updatedCards = [...state.selectedCards];

    final card = updatedCards.removeAt(oldIndex);

    updatedCards.insert(newIndex, card);

    emit(state.copyWith(selectedCards: updatedCards));
  }

  Future<void> speakSentence() async {
    if (state.selectedCards.isEmpty) return;

    await _tts.stop();
    await _tts.speak(sentenceText);
  }

  @override
  Future<void> close() async {
    await _tts.stop();
    await super.close();
  }
}