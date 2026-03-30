import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/status_badge.dart';
import 'my_reports_state.dart';

class MyReportsCubit extends Cubit<MyReportsState> {
  MyReportsCubit() : super(const MyReportsState());

  void setFilter(ReportStatus? filter) {
    if (filter == state.selectedFilter) {
      emit(state.copyWith(clearFilter: true));
    } else {
      emit(MyReportsState(selectedFilter: filter));
    }
  }
}
