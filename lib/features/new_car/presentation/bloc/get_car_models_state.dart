part of 'get_car_models_bloc.dart';

abstract class GetCarModelsState extends Equatable {
  const GetCarModelsState();

  @override
  List<Object> get props => [];
}

class GetCarModelsInitial extends GetCarModelsState {}

class GetCarModelsLoading extends GetCarModelsState {}

class GetCarModelsLoaded extends GetCarModelsState {
  final List<CarModel> carModels;

  const GetCarModelsLoaded({required this.carModels});

  @override
  List<Object> get props => [carModels];
}

class GetCarModelsError extends GetCarModelsState {
  final Failure failure;

  const GetCarModelsError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
