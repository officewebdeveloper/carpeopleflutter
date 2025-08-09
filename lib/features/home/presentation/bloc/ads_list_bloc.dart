import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/app_util.dart';
import '../../data/models/car_ad_model.dart';
import '../../domain/entities/car_ad.dart';
import '../../domain/usescases/get_ads_list.dart';

part 'ads_list_event.dart';
part 'ads_list_state.dart';

@injectable
class AdsListBloc extends Bloc<AdsListEvent, AdsListState> {
  final List<CarAd> _ads = [];
  String get _lastAdId => _ads.isNotEmpty ? _ads.last.id ?? "" : "";
  int _lastPageLength = 0;

  List<CarAd> get ads => _ads;
  bool get hasMore => _lastPageLength >= AppConsts.apiItemLimit;
  AdsListBloc(
    this.getAdsList,
  ) : super(AdsListInitial()) {
    on<GetAdsListEvent>(
      (event, emit) => _getAds(event, emit),
    );

    on<GetNextAdsListEvent>(
      (event, emit) => _getNextAds(event, emit),
      transformer: AppUtil.throttleDroppable(AppConsts.throttleDuration),
    );
  }

  final GetAdsList? getAdsList;

  _getAds(GetAdsListEvent event, Emitter<AdsListState> emit) async {
    emit(AdsListLoading());
    final failureOrList = await getAdsList!.getData(
      event.userId,
      event.filterData,
      event.carId,
      event.sort == 0 ? event.sort : 1,
      event.sort == 1 ? "ASC" : "DESC",
      null,
      AppConsts.apiItemLimit,
    );
    _ads.clear();
    _lastPageLength = 0;
    emit(
      failureOrList.fold(
        (failure) => AdsListError(failure: failure),
        (adsListResult) {
          _ads.addAll(adsListResult);
          _lastPageLength = adsListResult.length;
          return AdsListLoaded(carAdsList: adsListResult);
        },
      ),
    );
  }

  _getNextAds(GetNextAdsListEvent event, Emitter<AdsListState> emit) async {
    emit(AdsNextListLoading());
    final failureOrList = await getAdsList!.getData(
      event.userId,
      event.filterData,
      event.carId,
      event.sort == 0 ? event.sort : 1,
      event.sort == 1 ? "ASC" : "DESC",
      _lastAdId,
      AppConsts.apiItemLimit,
    );
    emit(
      failureOrList.fold(
        (failure) => AdsListError(failure: failure),
        (adsListResult) {
          if (adsListResult.isNotEmpty) {
            _ads.addAll(adsListResult);
          } else {
            adsListResult.add(CarAdModel(id: _ads.last.id));
          }
          _lastPageLength = adsListResult.length;
          return AdsListLoaded(carAdsList: adsListResult);
        },
      ),
    );
  }
}
