import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:mindbridge/business_logic/acc_cards_cubit/acc_cards_cubit.dart';
import 'package:mindbridge/business_logic/acc_cards_cubit/acc_cards_state.dart';
import 'package:mindbridge/constants/acc_cards_data.dart';

import 'package:mindbridge/constants/my_colors.dart';

import 'package:mindbridge/presentation/widgets/acc_cards_category_list.dart';
import 'package:mindbridge/presentation/widgets/acc_cards_composer.dart';
import 'package:mindbridge/presentation/widgets/acc_cards_grid.dart';
import 'package:mindbridge/presentation/widgets/backword_button.dart';
import 'package:mindbridge/presentation/widgets/custom_app_bar.dart';
import 'package:mindbridge/presentation/widgets/support_button.dart';

class AccCardsScreen extends StatelessWidget {
  const AccCardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AccCardsCubit(),
      child: const _AccCardsView(),
    );
  }
}

class _AccCardsView extends StatelessWidget {
  const _AccCardsView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccCardsCubit, AccCardsState>(
      builder: (context, state) {
        final cubit = context.read<AccCardsCubit>();

        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            backgroundColor: MyColors.backgroundColor,
            appBar: CustomAppBar(
              leadingWidget: BackwordButton(),
              title: "بطاقات التواصل",
              boldTextPosition: .first,
              actions: [SupportButton()],
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AccCardsComposer(
                      selectedCards: state.selectedCards,
                      onClear: cubit.clearCards,
                      onRemove: cubit.removeCard,
                      onReorder: cubit.reorderCards,
                      onSpeak: cubit.speakSentence,
                      onSend: () {},
                    ),

                    const SizedBox(height: 16),

                    AccCardsCategoryList(
                      categories: AccCardsData.categories,
                      selectedCategory: state.selectedCategory,
                      onCategorySelected: cubit.selectCategory,
                    ),

                    const SizedBox(height: 16),

                    AccCardsGrid(
                      cards: cubit.filteredCards,
                      onCardTap: cubit.addCard,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
