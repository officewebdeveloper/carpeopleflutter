part of 'bookmark_ad_bloc.dart';

abstract class BookmarkAdState extends Equatable {
  const BookmarkAdState();

  @override
  List<Object?> get props => [];
}

class BookmarkAdInitial extends BookmarkAdState {}

class BookmarkAdLoading extends BookmarkAdState {
  final bool? bookmarkCurrentState;

  const BookmarkAdLoading({
    required this.bookmarkCurrentState,
  });

  @override
  List<Object> get props => [
        bookmarkCurrentState!,
      ];
}

class BookmarkAdLoaded extends BookmarkAdState {
  final CarAd bookmarkAd;

  const BookmarkAdLoaded({required this.bookmarkAd});

  @override
  List<Object> get props => [bookmarkAd];
}

class BookmarkAdError extends BookmarkAdState {
  final Failure failure;
  final bool? lastBookmarkState;

  const BookmarkAdError({
    required this.failure,
    required this.lastBookmarkState,
  });

  @override
  List<Object?> get props => [
        failure,
        lastBookmarkState,
      ];
}
