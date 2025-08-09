import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/custom_refreshable_list_builder.dart';
import '../../../../core/widgets/pagination_loading.dart';
import '../../../profile/presentation/bloc/comments_bloc.dart';
import 'comment_item_widget.dart';

class CommentsListWidget extends StatelessWidget {
  const CommentsListWidget({
    Key? key,
    required this.onRefresh,
    required this.scrollController,
  }) : super(key: key);

  final VoidCallback onRefresh;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    final commentsBloc = BlocProvider.of<CommentsBloc>(context, listen: false);
    return CustomRefreshableListBuilder(
      onRefresh: () async => onRefresh,
      shrinkWrap: true,
      padding: const EdgeInsetsDirectional.only(
        top: StyleConsts.margin,
        bottom: StyleConsts.mediumMargin,
      ),
      controller: scrollController,
      itemCount: commentsBloc.hasMore
          ? commentsBloc.comments.length + 1
          : commentsBloc.comments.length,
      builder: (context, index) {
        return index >= commentsBloc.comments.length
            ? const PaginationLoading()
            : Container(
                decoration: StyleConsts.universalDecoration,
                margin: const EdgeInsetsDirectional.only(
                  start: StyleConsts.margin,
                  end: StyleConsts.margin,
                  bottom: StyleConsts.margin,
                ),
                padding: const EdgeInsetsDirectional.only(
                  top: StyleConsts.mediumMargin,
                  bottom: StyleConsts.mediumMargin,
                ),
                child: CommentItemWidget(
                  comment: commentsBloc.comments[index],
                ),
              );
      },
    );
  }
}
