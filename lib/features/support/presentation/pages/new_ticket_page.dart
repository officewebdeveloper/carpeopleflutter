import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../bloc/send_ticket_bloc.dart';
import '../bloc/tickets_bloc.dart';
import 'new_ticket_page.ui.dart';

class NewTicketPage extends StatefulWidget {
  static const String routeName = '/sendNewTicket';
  const NewTicketPage({
    Key? key,
  }) : super(key: key);

  @override
  State<NewTicketPage> createState() => NewTicketPageController();
}

class NewTicketPageController extends State<NewTicketPage> {
  AppLocalizations? locale;
  late SendTicketBloc sendTicketBloc;

  late GetStorageController controller;

  TextEditingController? titleController;

  TextEditingController? messageController;

  final formKey = GlobalKey<FormBuilderState>();

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController();
    messageController = TextEditingController();
  }

  @override
  void dispose() {
    titleController!.dispose();
    messageController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _initData(context);

    return NewTicketPageView(this);
  }

  void _initData(BuildContext context) {
    locale = AppLocalizations.of(context);

    sendTicketBloc = BlocProvider.of<SendTicketBloc>(context);
    controller = Get.put(GetStorageController());
  }

  void sendTicketStateHandler(BuildContext context, SendTicketState state) {
    if (state is SendTicketError) {
      AppUtil.popLoading(context);
      AppUtil.showFailureToast(
        context,
        state.failure,
      );
    }

    if (state is SendTicketLoaded) {
      try {
        AppUtil.popLoading(context);
        AppUtil.popLoading(context);
        context.read<TicketsBloc>().add(
              GetTicketsEvent(controller.getUserId),
            );
        AppUtil.showToast(
          locale!.ticketSent,
          duration: const Duration(seconds: 4),
        );
      } catch (e, s) {
        AppUtil.captureException(e, stackTrace: s);
      }
    }
  }

  void onSendTap() {
    try {
      formKey.currentState!.save();
      if (formKey.currentState!.validate()) {
        FocusManager.instance.primaryFocus?.unfocus();
        AppUtil.showLoading(context);
        sendTicketBloc.add(
          PostSendTicketEvent(
            controller.getUserId,
            "example@gmail.com",
            titleController!.text.trim(),
            messageController!.text.trim(),
          ),
        );
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}
