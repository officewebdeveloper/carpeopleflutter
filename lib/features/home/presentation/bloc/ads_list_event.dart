part of 'ads_list_bloc.dart';

abstract class AdsListEvent extends Equatable {
  const AdsListEvent();

  @override
  List<Object> get props => [];
}

class GetAdsListEvent extends AdsListEvent {
  final String userId;
  final Map<String, dynamic> filterData;
  final String carId;
  final int sort;

  const GetAdsListEvent(
    this.userId,
    this.filterData,
    this.carId,
    this.sort,
  );

  @override
  List<Object> get props => [
        userId,
        filterData,
        carId,
        sort,
      ];
}

class GetNextAdsListEvent extends AdsListEvent {
  final String userId;
  final Map<String, dynamic> filterData;
  final String carId;
  final int sort;

  const GetNextAdsListEvent(
    this.userId,
    this.filterData,
    this.carId,
    this.sort,
  );

  @override
  List<Object> get props => [
        userId,
        filterData,
        carId,
        sort,
      ];
}
