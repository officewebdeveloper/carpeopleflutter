import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/util/app_util.dart';
import '../../../profile/presentation/bloc/comments_bloc.dart';
import 'comments_page.ui.dart';

class CommentsPage extends StatefulWidget {
  static const String routeName = "/comments";
  const CommentsPage({
    Key? key,
    required this.userId,
  }) : super(key: key);

  final String userId;

  @override
  State<CommentsPage> createState() => CommentsPageController();
}

class CommentsPageController extends State<CommentsPage> {
  CommentsBloc? commentsBloc;
  late ScrollController scrollController;

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController();
    Future.delayed(
      Duration.zero,
      () {
        commentsBloc!.add(CommentsEvent.getComments(widget.userId));
      },
    );
    scrollController.addListener(_onScroll);
  }

  @override
  Widget build(BuildContext context) {
    commentsBloc = BlocProvider.of<CommentsBloc>(context, listen: false);
    return CommentsPageView(this);
  }

  void _onScroll() {
    if (AppUtil.isAtBottomOfPage(scrollController) && commentsBloc!.hasMore) {
      commentsBloc!.add(CommentsEvent.getNextComments(widget.userId));
    }
  }

  void onRefresh() {
    commentsBloc!.add(CommentsEvent.getComments(widget.userId));
  }
}
