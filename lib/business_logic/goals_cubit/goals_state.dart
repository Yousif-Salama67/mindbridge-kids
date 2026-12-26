
import 'package:mindbridge/data/models/goals_scenario_model.dart';

class GoalsState {
  final List<String> categories;
  final String selectedCategory;
  final List<GoalsScenarioModel> allScenarios;
  final List<GoalsScenarioModel> filteredScenarios;

  const GoalsState({
    required this.categories,
    required this.selectedCategory,
    required this.allScenarios,
    required this.filteredScenarios,
  });

  GoalsState copyWith({
    List<String>? categories,
    String? selectedCategory,
    List<GoalsScenarioModel>? allScenarios,
    List<GoalsScenarioModel>? filteredScenarios,
  }) {
    return GoalsState(
      categories: categories ?? this.categories,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      allScenarios: allScenarios ?? this.allScenarios,
      filteredScenarios: filteredScenarios ?? this.filteredScenarios,
    );
  }
}
