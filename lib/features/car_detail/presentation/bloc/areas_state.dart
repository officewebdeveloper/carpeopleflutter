part of 'areas_bloc.dart';

abstract class AreasState extends Equatable {
  const AreasState();

  @override
  List<Object> get props => [];
}

class AreasInitial extends AreasState {}

class AreasLoading extends AreasState {}

class AreasLoaded extends AreasState {
  final AreaList areas;

  const AreasLoaded({required this.areas});

  @override
  List<Object> get props => [areas];
}

class AreasError extends AreasState {
  final Failure failure;

  const AreasError({required this.failure});

  @override
  List<Object> get props => [
        failure,
      ];
}
