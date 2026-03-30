import 'package:flutter_bloc/flutter_bloc.dart';
import 'report_form_state.dart';

class ReportFormCubit extends Cubit<ReportFormState> {
  ReportFormCubit() : super(const ReportFormState());

  void selectAbuseType(String type) {
    emit(state.copyWith(selectedAbuseType: type));
  }

  void updateDescription(String description) {
    emit(state.copyWith(description: description));
  }

  void toggleAnonymous() {
    emit(state.copyWith(isAnonymous: !state.isAnonymous));
  }

  void nextStep() {
    if (state.currentStep < state.totalSteps) {
      emit(state.copyWith(currentStep: state.currentStep + 1));
    }
  }
}
