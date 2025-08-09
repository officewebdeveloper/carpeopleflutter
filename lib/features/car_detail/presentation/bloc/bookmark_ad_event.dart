part of 'bookmark_ad_bloc.dart';

abstract class BookmarkAdEvent extends Equatable {
  const BookmarkAdEvent();

  @override
  List<Object?> get props => [];
}

class PostBookmarkAdEvent extends BookmarkAdEvent {
  final String? adId;
  final String userId;
  final bool? lastBookmarkState;

  const PostBookmarkAdEvent(
    this.adId,
    this.userId,
    this.lastBookmarkState,
  );

  @override
  List<Object?> get props => [
        adId,
        userId,
        lastBookmarkState,
      ];
}

class RefreshBookmarkAdEvent extends BookmarkAdEvent {
  const RefreshBookmarkAdEvent();

  @override
  List<Object> get props => [];
}
