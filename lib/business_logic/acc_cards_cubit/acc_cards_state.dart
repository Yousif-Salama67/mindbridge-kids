import 'package:mindbridge/data/models/acc_card_model.dart';

class AccCardsState {
  final String selectedCategory;
  final List<AccCardModel> selectedCards;

  const AccCardsState({
    required this.selectedCategory,
    required this.selectedCards,
  });

  AccCardsState copyWith({
    String? selectedCategory,
    List<AccCardModel>? selectedCards,
  }) {
    return AccCardsState(
      selectedCategory: selectedCategory ?? this.selectedCategory,
      selectedCards: selectedCards ?? this.selectedCards,
    );
  }
}