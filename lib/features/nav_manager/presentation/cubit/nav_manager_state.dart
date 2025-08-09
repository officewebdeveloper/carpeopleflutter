part of 'nav_manager_cubit.dart';

// ignore: must_be_immutable
class NavManagerState extends Equatable {
  int indexValue;

  NavManagerState({
    required this.indexValue,
  });

  @override
  List<Object?> get props => [
        indexValue,
      ];
}
