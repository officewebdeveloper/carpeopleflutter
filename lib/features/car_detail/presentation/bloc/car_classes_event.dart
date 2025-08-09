part of 'car_classes_bloc.dart';

abstract class CarClassesEvent extends Equatable {
  const CarClassesEvent();

  @override
  List<Object> get props => [];
}

class GetCarClassesEvent extends CarClassesEvent {
  const GetCarClassesEvent();
}
