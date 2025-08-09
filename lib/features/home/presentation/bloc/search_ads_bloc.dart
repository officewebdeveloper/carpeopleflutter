import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/time_zone_util.dart';
import '../../domain/entities/car_ad.dart';
import '../../domain/usescases/post_search_ads_by_user_id.dart';

part 'search_ads_event.dart';
part 'search_ads_state.dart';

@injectable
class SearchAdsBloc extends Bloc<SearchAdsEvent, SearchAdsState> {
  final String _searchDirection = "DESC";
  final List<CarAd> _ads = [];
  String get _lastAdTime =>
      _ads.isNotEmpty ? toServerTime(_ads.last.created?.toUtc()) : "";
  int _lastPageLength = 0;

  List<CarAd> get ads => _ads;
  bool get hasMore => _lastPageLength >= AppConsts.apiItemLimit;
  SearchAdsBloc(
    this.postSearchAdsByUserId,
  ) : super(SearchAdsInitial()) {
    on<PostSearchAdsEvent>(
      (event, emit) => searchAds(event, emit),
    );

    on<PostNextSearchAdsEvent>(
      (event, emit) => searchNextAds(event, emit),
      transformer: AppUtil.throttleDroppable(AppConsts.throttleDuration),
    );

    on<ResetSearchAdsEvent>(
      (event, emit) => emit(SearchAdsInitial()),
    );
  }

  final PostSearchAdsByUserId? postSearchAdsByUserId;

  searchAds(
    PostSearchAdsEvent event,
    Emitter<SearchAdsState> emit,
  ) async {
    emit(SearchAdsLoading());
    final failureOrList = await postSearchAdsByUserId!.getData(
      event.userId,
      event.query,
      event.adId,
      _searchDirection,
      AppConsts.apiItemLimit,
      null,
    );
    _ads.clear();
    _lastPageLength = 0;
    emit(
      failureOrList.fold(
        (failure) => SearchAdsError(failure: failure),
        (searchAdsResult) {
          _ads.addAll(searchAdsResult);
          _lastPageLength = searchAdsResult.length;
          return SearchAdsLoaded(carSearchAds: searchAdsResult);
        },
      ),
    );
  }

  searchNextAds(
    PostNextSearchAdsEvent event,
    Emitter<SearchAdsState> emit,
  ) async {
    emit(SearchNextAdsLoading());
    final failureOrList = await postSearchAdsByUserId!.getData(
      event.userId,
      event.query,
      event.adId,
      _searchDirection,
      AppConsts.apiItemLimit,
      _lastAdTime,
    );
    emit(
      failureOrList.fold(
        (failure) => SearchAdsError(failure: failure),
        (searchAdsResult) {
          _ads.addAll(searchAdsResult);
          _lastPageLength = searchAdsResult.length;
          return SearchAdsLoaded(carSearchAds: searchAdsResult);
        },
      ),
    );
  }
}
