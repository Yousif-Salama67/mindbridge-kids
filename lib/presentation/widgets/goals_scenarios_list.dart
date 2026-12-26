import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/data/models/goals_scenario_model.dart';
import 'package:mindbridge/presentation/widgets/scenario_card.dart';

class GoalsScenariosList extends StatelessWidget {
  final List<GoalsScenarioModel> scenarios;
  final String selectedCategory;

  const GoalsScenariosList({
    super.key,
    required this.scenarios,
    required this.selectedCategory,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: ListView.separated(
          key: ValueKey(selectedCategory),
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          itemCount: scenarios.length,
          separatorBuilder: (_, __) => const SizedBox(height: 14),
          itemBuilder: (context, index) {
            return ScenarioCard(
              item: scenarios[index],
            );
          },
        ),
      ),
    );
  }
}
