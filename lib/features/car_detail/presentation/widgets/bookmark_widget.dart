import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../my_ads/data/models/tag_model.dart';
import '../bloc/bookmark_ad_bloc.dart';

class BookmarkWidget extends StatefulWidget {
  const BookmarkWidget({
    Key? key,
    required this.carAd,
    required this.infoTag,
    required this.controller,
    required this.bookmarkAdStateHandler,
  }) : super(key: key);

  final CarAd? carAd;
  final TagModel? infoTag;
  final GetStorageController controller;
  final Function(BuildContext context, BookmarkAdState state)
      bookmarkAdStateHandler;

  @override
  State<BookmarkWidget> createState() => _BookmarkWidgetState();
}

class _BookmarkWidgetState extends State<BookmarkWidget> {
  late BookmarkAdBloc _bookmarkAdBloc;
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      _bookmarkAdBloc = BlocProvider.of<BookmarkAdBloc>(context, listen: false);
      _bookmarkAdBloc.add(const RefreshBookmarkAdEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.infoTag == null &&
        widget.carAd!.user!.id != widget.controller.getUserId) {
      return BlocConsumer<BookmarkAdBloc, BookmarkAdState>(
        listener: widget.bookmarkAdStateHandler,
        builder: (context, bookmarkState) {
          if (bookmarkState is BookmarkAdLoaded) {
            return _BookmarkIcon(
              isBookmarked: bookmarkState.bookmarkAd.isBookmarked ?? false,
              onPressed: () {
                _bookmarkAdBloc.add(
                  PostBookmarkAdEvent(
                    widget.carAd!.id,
                    widget.controller.getUserId,
                    bookmarkState.bookmarkAd.isBookmarked ?? false,
                  ),
                );
              },
            );
          } else if (bookmarkState is BookmarkAdLoading) {
            return _BookmarkIcon(
              isBookmarked: bookmarkState.bookmarkCurrentState ?? false,
              onPressed: () {},
            );
          } else if (bookmarkState is BookmarkAdError) {
            //debugPrint('Bookmark Error');
            return _BookmarkIcon(
              isBookmarked: bookmarkState.lastBookmarkState,
              onPressed: () {
                _bookmarkAdBloc.add(
                  PostBookmarkAdEvent(
                    widget.carAd!.id,
                    widget.controller.getUserId,
                    bookmarkState.lastBookmarkState,
                  ),
                );
              },
            );
          } else {
            return _BookmarkIcon(
              isBookmarked: widget.carAd!.isBookmarked ?? false,
              onPressed: () {
                _bookmarkAdBloc.add(
                  PostBookmarkAdEvent(
                    widget.carAd!.id,
                    widget.controller.getUserId,
                    widget.carAd!.isBookmarked,
                  ),
                );
              },
            );
          }
        },
      );
    } else {
      if (kIsIOS) {
        return const Offstage();
      } else {
        return const SizedBox(width: StyleConsts.margin);
      }
    }
  }
}

class _BookmarkIcon extends StatelessWidget {
  const _BookmarkIcon({
    Key? key,
    required this.isBookmarked,
    required this.onPressed,
  }) : super(key: key);

  final bool? isBookmarked;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return isBookmarked!
        ? IconButton(
            icon: const CustomIcon(icon: AppIcons.bookmarkFilled),
            onPressed: onPressed)
        : IconButton(
            icon: const CustomIcon(icon: AppIcons.bookmarks),
            onPressed: onPressed,
          );
  }
}
