import 'package:equatable/equatable.dart';
import '../../../../core/widgets/status_badge.dart';

class MyReportsState extends Equatable {
  const MyReportsState({this.selectedFilter});

  final ReportStatus? selectedFilter;

  MyReportsState copyWith({ReportStatus? selectedFilter, bool clearFilter = false}) {
    return MyReportsState(
      selectedFilter: clearFilter ? null : (selectedFilter ?? this.selectedFilter),
    );
  }

  @override
  List<Object?> get props => [selectedFilter];
}
