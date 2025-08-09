import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../domain/usescases/post_bookmark_ad.dart';

part 'bookmark_ad_event.dart';
part 'bookmark_ad_state.dart';

@injectable
class BookmarkAdBloc extends Bloc<BookmarkAdEvent, BookmarkAdState> {
  BookmarkAdBloc(
    this.postBookmarkAd,
  ) : super(BookmarkAdInitial()) {
    on<PostBookmarkAdEvent>(
      (event, emit) async {
        emit(BookmarkAdLoading(
            bookmarkCurrentState: !(event.lastBookmarkState ?? false)));
        final failureOrList =
            await postBookmarkAd!.getData(event.adId, event.userId);
        emit(
          failureOrList.fold(
            (failure) => BookmarkAdError(
              failure: failure,
              lastBookmarkState: event.lastBookmarkState,
            ),
            (bookmarkAdResult) =>
                BookmarkAdLoaded(bookmarkAd: bookmarkAdResult),
          ),
        );
      },
    );

    on<RefreshBookmarkAdEvent>((event, emit) {
      emit(BookmarkAdInitial());
    });
  }

  final PostBookmarkAd? postBookmarkAd;
}
