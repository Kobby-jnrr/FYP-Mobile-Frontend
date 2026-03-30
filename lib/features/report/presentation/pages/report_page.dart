import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_shadows.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../cubit/report_form_cubit.dart';
import '../cubit/report_form_state.dart';
import '../widgets/abuse_type_selector.dart';
import '../widgets/anonymous_toggle.dart';
import '../widgets/attachment_area.dart';

class ReportPage extends StatelessWidget {
  const ReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ReportFormCubit(),
      child: const _ReportPageBody(),
    );
  }
}

class _ReportPageBody extends StatelessWidget {
  const _ReportPageBody();

  static const double _headerHeight = 96;
  static const double _headerAccentSize = 76;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReportFormCubit, ReportFormState>(
      builder: (context, state) {
        final cubit = context.read<ReportFormCubit>();
        return SingleChildScrollView(
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: AppSpacing.xl + _headerHeight,
                  bottom: AppSpacing.xxl,
                ),
                child: GestureDetector(
                  onTap: Focus.of(context).unfocus,
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.xl,
                      (_headerAccentSize / 2) + AppSpacing.lg,
                      AppSpacing.xl,
                      AppSpacing.xl,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                      boxShadow: AppShadows.soft,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Step indicator
                        Text(
                          'Step ${state.currentStep} of ${state.totalSteps}',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text('Describe the Incident', style: AppTextStyles.h3),
                        const SizedBox(height: AppSpacing.lg),
                        // Abuse type
                        Text('Type of Abuse', style: AppTextStyles.subtitle2),
                        const SizedBox(height: AppSpacing.md),
                        AbuseTypeSelector(
                          selectedType: state.selectedAbuseType,
                          onSelected: cubit.selectAbuseType,
                        ),
                        const SizedBox(height: AppSpacing.xxl),
                        // Description
                        AppTextField(
                          label: 'Description',
                          hint: 'Explain what happened...',
                          maxLines: 4,
                          onChanged: cubit.updateDescription,
                        ),
                        const SizedBox(height: AppSpacing.xxl),
                        // Attachment
                        const AttachmentArea(),
                        const SizedBox(height: AppSpacing.xxl),
                        // Anonymous toggle
                        AnonymousToggle(
                          isAnonymous: state.isAnonymous,
                          onChanged: (_) => cubit.toggleAnonymous(),
                        ),
                        const SizedBox(height: AppSpacing.xxl),
                        // Next button
                        AppButton(label: 'Next', onPressed: cubit.nextStep),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.pagePaddingH,
                  AppSpacing.xl,
                  AppSpacing.pagePaddingH + _headerAccentSize + AppSpacing.lg,
                  0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Report Incident', style: AppTextStyles.h1),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      "Report any abuse or harassment you've experienced.",
                      style: AppTextStyles.bodyMedium,
                    ),
                  ],
                ),
              ),
              Positioned(
                top: AppSpacing.xl + _headerHeight - (_headerAccentSize / 2),
                right: AppSpacing.pagePaddingH,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.cardBackground,
                    shape: BoxShape.circle,
                  ),
                  child: Container(
                    width: _headerAccentSize,
                    height: _headerAccentSize,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.accentLight, AppColors.accent],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: PhosphorIcon(
                        PhosphorIcons.hand(PhosphorIconsStyle.fill),
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
