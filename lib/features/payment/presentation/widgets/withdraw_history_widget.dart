import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_refreshable_list_builder.dart';
import '../../../../core/widgets/pagination_loading.dart';
import '../../../../core/widgets/refreshable_error_widget.dart';
import '../../../profile/presentation/bloc/get_user_info_bloc.dart';
import '../bloc/withdraws_bloc.dart';
import 'withdraw_history_item.dart';

class WithdrawHistoryWidget extends StatefulWidget {
  final String userId;
  final TabController? tabController;
  final ScrollController scrollController;

  const WithdrawHistoryWidget({
    Key? key,
    required this.userId,
    required this.tabController,
    required this.scrollController,
  }) : super(key: key);

  @override
  State<WithdrawHistoryWidget> createState() => _WithdrawHistoryWidgetState();
}

class _WithdrawHistoryWidgetState extends State<WithdrawHistoryWidget>
    with AutomaticKeepAliveClientMixin {
  WithdrawsBloc? withdrawsBloc;
  @override
  Widget build(BuildContext context) {
    super.build(context);
    final locale = AppLocalizations.of(context);
    withdrawsBloc = BlocProvider.of<WithdrawsBloc>(context, listen: false);

    return withdrawsBloc!.withdraws.isNotEmpty
        ? CustomRefreshableListBuilder(
            onRefresh: onRefresh,
            builder: (context, index) {
              if (index >= withdrawsBloc!.withdraws.length) {
                return const PaginationLoading();
              } else {
                return WithdrawHistoryItem(
                  index: index,
                  withdraw: withdrawsBloc!.withdraws[index],
                );
              }
            },
            controller: widget.scrollController,
            itemCount: withdrawsBloc!.hasMore
                ? withdrawsBloc!.withdraws.length + 1
                : withdrawsBloc!.withdraws.length,
            padding: const EdgeInsetsDirectional.only(
              top: StyleConsts.margin,
              bottom: 22,
            ),
          )
        : RefreshableErrorWidget(
            errorWidget: CustomErrorWidget(
              title: locale!.noWithdrawHistoryFound,
              message: locale.noWithdrawHistoryFoundDetail,
              svgHeight: 162,
              svgWidth: 220,
              svgImage: AppImages.notFoundVector,
              firstButtonTitle: locale.sendNewRequest,
              firstOnTap: () {
                widget.tabController!.animateTo(0);
              },
            ),
            onRefresh: onRefresh,
          );
  }

  Future<void> onRefresh() async {
    withdrawsBloc!.add(GetWithdrawsEvent(
      widget.userId,
    ));
    context.read<GetUserInfoBloc>().add(GetUserInfoByIdEvent(widget.userId));
  }

  @override
  bool get wantKeepAlive => true;
}
