part of 'delete_ad_bloc.dart';

abstract class DeleteAdState extends Equatable {
  const DeleteAdState();

  @override
  List<Object> get props => [];
}

class DeleteAdInitial extends DeleteAdState {}

class DeleteAdLoading extends DeleteAdState {}

class DeleteAdLoaded extends DeleteAdState {
  final String deleteResult;
  final DeleteSource source;
  final List<CarAd> myAdsList;

  const DeleteAdLoaded({
    required this.deleteResult,
    required this.source,
    required this.myAdsList,
  });

  @override
  List<Object> get props => [deleteResult, source, myAdsList];
}

class DeleteAdError extends DeleteAdState {
  final String errorMessage;
  final DeleteSource source;

  const DeleteAdError({
    required this.errorMessage,
    required this.source,
  });

  @override
  List<Object> get props => [errorMessage];
}

class HibernateAdLoaded extends DeleteAdState {
  final bool isHibernated;

  const HibernateAdLoaded({required this.isHibernated});

  @override
  List<Object> get props => [isHibernated];
}

class HibernateAdError extends DeleteAdState {
  final String errorMessage;

  const HibernateAdError({
    required this.errorMessage,
  });

  @override
  List<Object> get props => [errorMessage];
}
