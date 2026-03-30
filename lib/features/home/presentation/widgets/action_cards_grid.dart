import 'package:flutter/material.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../data/mock_home_data.dart';
import 'action_card.dart';

class ActionCardsGrid extends StatelessWidget {
  const ActionCardsGrid({super.key, this.onCardTap});

  final ValueChanged<HomeQuickAction>? onCardTap;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      padding: EdgeInsets.zero,
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: AppSpacing.md,
      crossAxisSpacing: AppSpacing.md,
      childAspectRatio: 1.4,
      children: mockActionCards
          .map(
            (card) => ActionCard(
              title: card.title,
              icon: card.icon,
              color: card.color,
              onTap: () => onCardTap?.call(card.action),
            ),
          )
          .toList(),
    );
  }
}
