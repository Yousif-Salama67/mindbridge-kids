import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mindbridge/constants/my_colors.dart';
import 'package:mindbridge/constants/strings.dart';
import 'package:mindbridge/business_logic/goals_cubit/goals_cubit.dart';
import 'package:mindbridge/business_logic/goals_cubit/goals_state.dart';
import 'package:mindbridge/presentation/widgets/custom_app_bar.dart';
import 'package:mindbridge/presentation/widgets/goals_category_filter.dart';
import 'package:mindbridge/presentation/widgets/goals_scenarios_list.dart';
import 'package:mindbridge/presentation/widgets/quick_action_button.dart';
import 'package:mindbridge/presentation/widgets/screen_banner.dart';

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GoalsCubit(),
      child: const _ActivitiesView(),
    );
  }
}

class _ActivitiesView extends StatelessWidget {
  const _ActivitiesView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.backgroundColor,
      appBar: CustomAppBar(
        leadingWidget: QuickActionButton(
          height: 45,
          backColor: MyColors.cardSurfaceColor,
          icon: arrowIcon,
          shape: .circle,
          onTap: () => Navigator.pop(context),
        ),
        title: "الأنشطة والأهداف",
        boldTextPosition: .first,
        actions: [
          QuickActionButton(
            height: 45,
            backColor: MyColors.alternateColor,
            icon: supportIcon,
            shape: .circle,
            onTap: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: BlocBuilder<GoalsCubit, GoalsState>(
            builder: (context, state) {
              return Column(
                children: [
                  ScreenBanner(
                    mainText: "طلب المساعدة في الفصل",
                    desc: "استكمال النشاط السابق",
                    height: 100,
                    borderRadius: 32,
                    backColor: MyColors.primaryColor,
                    actionWidget: QuickActionButton(
                      height: 85,
                      backColor: MyColors.cardSurfaceColor,
                      icon: playIcon,
                      isBorder: false,
                      shape: .circle,
                      onTap: () {},
                    ),
                  ),
                  const Gap(16),
                  GoalsCategoryFilter(
                    categories: state.categories,
                    selectedCategory: state.selectedCategory,
                    onCategorySelected: (category) {
                      context.read<GoalsCubit>().selectCategory(category);
                    },
                  ),
                  const Gap(8),
                  GoalsScenariosList(
                    scenarios: state.filteredScenarios,
                    selectedCategory: state.selectedCategory,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
