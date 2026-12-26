import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mindbridge/constants/goals_data.dart';

import 'goals_state.dart';

class GoalsCubit extends Cubit<GoalsState> {
  GoalsCubit() : super(_initialState());

  static GoalsState _initialState() {
    return GoalsState(
      categories: GoalsData.categories,
      selectedCategory: 'كل الأهداف',
      allScenarios: GoalsData.scenarios,
      filteredScenarios: GoalsData.scenarios,
    );
  }

  void selectCategory(String category) {
    if (category == state.selectedCategory) return;

    final filtered = category == 'كل الأهداف'
        ? state.allScenarios
        : state.allScenarios
            .where((scenario) => scenario.category == category)
            .toList();

    emit(
      state.copyWith(
        selectedCategory: category,
        filteredScenarios: filtered,
      ),
    );
  }
}
