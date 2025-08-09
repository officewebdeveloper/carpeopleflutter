import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/time_zone_util.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../domain/usescases/get_bookmarked_ads_list.dart';

part 'bookmarked_ads_list_event.dart';
part 'bookmarked_ads_list_state.dart';

@injectable
class BookmarkedAdsListBloc
    extends Bloc<BookmarkedAdsListEvent, BookmarkedAdsListState> {
  final String _direction = "DESC";
  final List<CarAd> _bookmarks = [];
  String get _lastBookmarkTime => _bookmarks.isNotEmpty
      ? toServerTime(_bookmarks.last.created?.toUtc())
      : "";
  int _lastPageLength = 0;

  List<CarAd> get bookmarks => _bookmarks;
  bool get hasMore => _lastPageLength >= AppConsts.apiItemLimit;
  BookmarkedAdsListBloc(
    this.getBookmarkedAdsList,
  ) : super(BookmarkedAdsListInitial()) {
    on<GetBookmarkedAdsListEvent>(
      (event, emit) => getBookmarks(event, emit),
    );

    on<GetNextBookmarkedAdsListEvent>(
      (event, emit) => getNextBookmarks(event, emit),
      transformer: AppUtil.throttleDroppable(AppConsts.throttleDuration),
    );
  }

  final GetBookmarkedAdsList? getBookmarkedAdsList;

  getBookmarks(
    GetBookmarkedAdsListEvent event,
    Emitter<BookmarkedAdsListState> emit,
  ) async {
    emit(BookmarkedAdsListLoading());
    final failureOrList = await getBookmarkedAdsList!.getData(
      event.userId,
      _direction,
      AppConsts.apiItemLimit,
      null,
    );
    _bookmarks.clear();
    _lastPageLength = 0;
    emit(
      failureOrList.fold(
        (failure) => BookmarkedAdsListError(
          failure: failure,
        ),
        (bookmarkedAdsListResult) {
          _bookmarks.addAll(bookmarkedAdsListResult);
          _lastPageLength = bookmarkedAdsListResult.length;
          return BookmarkedAdsListLoaded(
            bookmarkedAdsList: bookmarkedAdsListResult,
          );
        },
      ),
    );
  }

  getNextBookmarks(
    GetNextBookmarkedAdsListEvent event,
    Emitter<BookmarkedAdsListState> emit,
  ) async {
    emit(BookmarkedAdsNextListLoading());
    final failureOrList = await getBookmarkedAdsList!.getData(
      event.userId,
      _direction,
      AppConsts.apiItemLimit,
      _lastBookmarkTime,
    );
    emit(
      failureOrList.fold(
        (failure) => BookmarkedAdsListError(
          failure: failure,
        ),
        (bookmarkedAdsListResult) {
          _bookmarks.addAll(bookmarkedAdsListResult);
          _lastPageLength = bookmarkedAdsListResult.length;
          return BookmarkedAdsListLoaded(
            bookmarkedAdsList: bookmarkedAdsListResult,
          );
        },
      ),
    );
  }
}
