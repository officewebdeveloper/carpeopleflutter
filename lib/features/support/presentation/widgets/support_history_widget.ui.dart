import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_footer.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/custom_refreshable_list_builder.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/pagination_loading.dart';
import '../../../../core/widgets/refreshable_error_widget.dart';
import '../../../../core/widgets/widget_view.dart';
import '../bloc/tickets_bloc.dart';
import 'support_history_widget.dart';
import 'ticket_item_widget.dart';

class SupportHistoryWidgetView
    extends WidgetView<SupportHistoryWidget, SupportHistoryWidgetController> {
  const SupportHistoryWidgetView(SupportHistoryWidgetController state,
      {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TicketsBloc, TicketsState>(
      builder: (context, tState) {
        if (tState is TicketsLoading) {
          return const CustomLoadingWidget(pop: true);
        } else if (tState is TicketsLoaded || tState is TicketsNextLoading) {
          return state.ticketsBloc.tickets.isNotEmpty
              ? Column(
                  children: [
                    Expanded(
                      child: CustomRefreshableListBuilder(
                        onRefresh: state.onRefresh,
                        controller: state.scrollController,
                        builder: (context, index) {
                          if (index >= state.ticketsBloc.tickets.length) {
                            return const PaginationLoading();
                          } else {
                            return TicketItemWidget(
                              ticket: state.ticketsBloc.tickets[index],
                            );
                          }
                        },
                        itemCount: state.ticketsBloc.hasMore
                            ? state.ticketsBloc.tickets.length + 1
                            : state.ticketsBloc.tickets.length,
                        padding: const EdgeInsetsDirectional.only(
                          top: StyleConsts.margin,
                          bottom: StyleConsts.padding,
                        ),
                      ),
                    ),
                    CustomFooter(
                      onTap: state.goToSendTicketPage,
                      title: state.locale!.sendNewTicket,
                    )
                  ],
                )
              : RefreshableErrorWidget(
                  errorWidget: CustomErrorWidget(
                    svgImage: AppImages.notFoundVector,
                    svgWidth: 210,
                    svgHeight: 160,
                    title: state.locale!.noTicketsFound,
                    message: state.locale!.clickButtonToSendANewTicket,
                    firstButtonTitle: state.locale!.sendNewTicket,
                    firstOnTap: state.goToSendTicketPage,
                  ),
                  onRefresh: state.onRefresh,
                );
        } else if (tState is TicketsError) {
          return HttpErrorWidget(
            failure: tState.failure,
            onRetry: state.onRetry,
          );
        } else {
          return const Offstage();
        }
      },
    );
  }
}
