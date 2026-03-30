import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/section_header.dart';
import '../../data/mock_resources_data.dart';
import '../widgets/article_card.dart';
import '../widgets/resource_card.dart';

class ResourcesPage extends StatelessWidget {
  const ResourcesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.pagePaddingH),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpacing.xl),
          Text('Resources', style: AppTextStyles.h1),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Information and support for staying safe online.',
            style: AppTextStyles.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.xl),
          ...mockResources.map(
            (resource) => ResourceCard(
              item: resource,
              onTap: resource.title == 'Online Safety Tips'
                  ? () => context.push('/safety-tips')
                  : null,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(
            title: 'Articles & FAQs',
            actionLabel: 'View All',
          ),
          const SizedBox(height: AppSpacing.md),
          ...mockArticles.map((article) => ArticleCard(article: article)),
          const SizedBox(height: AppSpacing.xxl),
        ],
      ),
    );
  }
}
