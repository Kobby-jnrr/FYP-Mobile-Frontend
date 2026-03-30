import 'package:equatable/equatable.dart';

class ReportFormState extends Equatable {
  const ReportFormState({
    this.selectedAbuseType,
    this.description = '',
    this.isAnonymous = true,
    this.currentStep = 1,
    this.totalSteps = 3,
  });

  final String? selectedAbuseType;
  final String description;
  final bool isAnonymous;
  final int currentStep;
  final int totalSteps;

  ReportFormState copyWith({
    String? selectedAbuseType,
    String? description,
    bool? isAnonymous,
    int? currentStep,
  }) {
    return ReportFormState(
      selectedAbuseType: selectedAbuseType ?? this.selectedAbuseType,
      description: description ?? this.description,
      isAnonymous: isAnonymous ?? this.isAnonymous,
      currentStep: currentStep ?? this.currentStep,
      totalSteps: totalSteps,
    );
  }

  @override
  List<Object?> get props => [
        selectedAbuseType,
        description,
        isAnonymous,
        currentStep,
      ];
}
