import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../profile/presentation/bloc/comments_bloc.dart';
import '../widgets/comments_list_widget.dart';
import 'comments_page.dart';

class CommentsPageView
    extends WidgetView<CommentsPage, CommentsPageController> {
  const CommentsPageView(CommentsPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: AppLocalizations.of(context)!.reviews,
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: AppLocalizations.of(context)!.reviews,
        leading: CustomBackButton(context),
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<CommentsBloc, CommentsState>(
              builder: (context, cState) {
                return cState.maybeWhen(
                  loading: () => const CustomLoadingWidget(pop: true),
                  loaded: () => CommentsListWidget(
                    onRefresh: state.onRefresh,
                    scrollController: state.scrollController,
                  ),
                  loadingNext: () => CommentsListWidget(
                    onRefresh: state.onRefresh,
                    scrollController: state.scrollController,
                  ),
                  orElse: () => const Offstage(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
