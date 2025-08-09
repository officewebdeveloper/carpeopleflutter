part of 'get_car_brands_bloc.dart';

abstract class GetCarBrandsEvent extends Equatable {
  const GetCarBrandsEvent();

  @override
  List<Object> get props => [];
}

class GetCarBrandsListEvent extends GetCarBrandsEvent {
  const GetCarBrandsListEvent();

  @override
  List<Object> get props => [];
}
