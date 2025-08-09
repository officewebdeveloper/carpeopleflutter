import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../bloc/tickets_bloc.dart';
import '../pages/new_ticket_page.dart';
import 'support_history_widget.ui.dart';

class SupportHistoryWidget extends StatefulWidget {
  const SupportHistoryWidget({
    Key? key,
  }) : super(key: key);

  @override
  State<SupportHistoryWidget> createState() => SupportHistoryWidgetController();
}

class SupportHistoryWidgetController extends State<SupportHistoryWidget> {
  late TicketsBloc ticketsBloc;

  late GetStorageController controller;

  ScrollController? scrollController;

  AppLocalizations? locale;

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController();

    scrollController!.addListener(_onScroll);
  }

  @override
  void dispose() {
    scrollController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _initComponent(context);

    return SupportHistoryWidgetView(this);
  }

  void onRetry() {
    ticketsBloc.add(
      GetTicketsEvent(
        controller.getUserId,
      ),
    );
  }

  Future<void> onRefresh() async {
    ticketsBloc.add(
      GetTicketsEvent(
        controller.getUserId,
      ),
    );
  }

  void _initComponent(BuildContext context) {
    locale = AppLocalizations.of(context);
    controller = Get.put(GetStorageController());
    ticketsBloc = BlocProvider.of<TicketsBloc>(
      context,
      listen: false,
    );

    ticketsBloc.add(
      GetTicketsEvent(
        controller.getUserId,
      ),
    );
  }

  void goToSendTicketPage() {
    Navigator.pushNamed(
      context,
      NewTicketPage.routeName,
    );
  }

  void _onScroll() {
    if (AppUtil.isAtBottomOfPage(scrollController!) && ticketsBloc.hasMore) {
      ticketsBloc.add(
        GetNextTicketsEvent(
          controller.getUserId,
        ),
      );
    }
  }
}
