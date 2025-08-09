part of 'get_car_brands_bloc.dart';

abstract class GetCarBrandsState extends Equatable {
  const GetCarBrandsState();

  @override
  List<Object> get props => [];
}

class GetCarBrandsInitial extends GetCarBrandsState {}

class GetCarBrandsLoading extends GetCarBrandsState {}

class GetCarBrandsLoaded extends GetCarBrandsState {
  final List<CarBrand> carBrnads;

  const GetCarBrandsLoaded({required this.carBrnads});

  @override
  List<Object> get props => [carBrnads];
}

class GetCarBrandsError extends GetCarBrandsState {
  final Failure failure;

  const GetCarBrandsError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}
