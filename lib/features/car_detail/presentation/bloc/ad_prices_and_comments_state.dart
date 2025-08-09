part of 'ad_prices_and_comments_bloc.dart';

abstract class AdPricesAndCommentsState extends Equatable {
  const AdPricesAndCommentsState();

  @override
  List<Object> get props => [];
}

class AdPricesInitial extends AdPricesAndCommentsState {}

class AdPricesLoading extends AdPricesAndCommentsState {}

class AdPricesAndCommentsLoaded extends AdPricesAndCommentsState {
  final List<AdPrice> adPrices;
  final List<Comment> comments;

  const AdPricesAndCommentsLoaded({
    required this.adPrices,
    required this.comments,
  });

  @override
  List<Object> get props => [
        adPrices,
        comments,
      ];
}

class AdPricesError extends AdPricesAndCommentsState {
  final Failure failure;

  const AdPricesError({
    required this.failure,
  });

  @override
  List<Object> get props => [
        failure,
      ];
}
