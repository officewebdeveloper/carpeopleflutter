part of 'filter_from_date_cubit.dart';

abstract class FilterFromDateState extends Equatable {
  const FilterFromDateState();

  @override
  List<Object?> get props => [];
}

class FilterFromDateInitial extends FilterFromDateState {}

class FilterFromDateLoaded extends FilterFromDateState {
  final DateTime? date;

  const FilterFromDateLoaded(this.date);

  @override
  List<Object?> get props => [date];
}

class FilterFromDateReset extends FilterFromDateState {}

class FilterFromDateError extends FilterFromDateState {
  final FilterPickDateError pickDateError;

  const FilterFromDateError(this.pickDateError);

  @override
  List<Object> get props => [pickDateError];
}
