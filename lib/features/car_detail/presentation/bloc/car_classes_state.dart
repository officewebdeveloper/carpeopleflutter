part of 'car_classes_bloc.dart';

abstract class CarClassesState extends Equatable {
  const CarClassesState();

  @override
  List<Object> get props => [];
}

class CarClassesInitial extends CarClassesState {}

class CarClassesLoading extends CarClassesState {}

class CarClassesLoaded extends CarClassesState {
  final CarClassList carClasses;

  const CarClassesLoaded({required this.carClasses});

  @override
  List<Object> get props => [carClasses];
}

class CarClassesError extends CarClassesState {
  final Failure failure;

  const CarClassesError({
    required this.failure,
  });

  @override
  List<Object> get props => [
        failure,
      ];
}
