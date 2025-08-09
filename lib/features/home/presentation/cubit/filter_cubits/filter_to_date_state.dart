part of 'filter_to_date_cubit.dart';

abstract class FilterToDateState extends Equatable {
  const FilterToDateState();

  @override
  List<Object?> get props => [];
}

class FilterToDateInitial extends FilterToDateState {}

class FilterToDateLoaded extends FilterToDateState {
  final DateTime? date;

  const FilterToDateLoaded(this.date);

  @override
  List<Object?> get props => [date];
}

class FilterToDateReset extends FilterToDateState {}

class FilterToDateError extends FilterToDateState {
  final FilterPickDateError pickDateError;

  const FilterToDateError(this.pickDateError);

  @override
  List<Object> get props => [pickDateError];
}
