part of 'get_car_models_bloc.dart';

abstract class GetCarModelsEvent extends Equatable {
  const GetCarModelsEvent();

  @override
  List<Object> get props => [];
}

class GetCarModelsListEvent extends GetCarModelsEvent {
  final String? id;

  const GetCarModelsListEvent(
    this.id,
  );
}
