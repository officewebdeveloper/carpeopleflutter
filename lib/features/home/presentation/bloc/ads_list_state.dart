part of 'ads_list_bloc.dart';

abstract class AdsListState extends Equatable {
  const AdsListState();

  @override
  List<Object> get props => [];
}

class AdsListInitial extends AdsListState {}

class AdsListLoading extends AdsListState {}

class AdsNextListLoading extends AdsListState {}

class AdsListLoaded extends AdsListState {
  final List<CarAd> carAdsList;

  const AdsListLoaded({required this.carAdsList});

  @override
  List<Object> get props => [carAdsList];
}

class AdsListError extends AdsListState {
  final Failure failure;

  const AdsListError({
    required this.failure
  });

  @override
  List<Object> get props => [failure];
}
