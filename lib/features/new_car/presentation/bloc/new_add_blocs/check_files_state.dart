part of 'check_files_bloc.dart';

abstract class CheckFilesState extends Equatable {
  const CheckFilesState();

  @override
  List<Object> get props => [];
}

class CheckFilesInitial extends CheckFilesState {}

class CheckFilesLoading extends CheckFilesState {}

class CheckFilesLoaded extends CheckFilesState {
  final StepCheck stepCheck;

  const CheckFilesLoaded({required this.stepCheck});

  @override
  List<Object> get props => [stepCheck];
}

class CheckFilesError extends CheckFilesState {
  final Failure failure;

  const CheckFilesError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
