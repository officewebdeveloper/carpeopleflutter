import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/util/app_util.dart';
import '../../domain/entities/ticket.dart';
import '../bloc/send_ticket_bloc.dart';
import '../bloc/ticket_messages_bloc.dart';
import 'support_chat_page.ui.dart';

class SupportChatPage extends StatefulWidget {
  static const String routeName = '/supportChat';

  const SupportChatPage({Key? key}) : super(key: key);

  @override
  State<SupportChatPage> createState() => SupportChatPageController();
}

class SupportChatPageController extends State<SupportChatPage> {
  TextEditingController? messageController;
  ScrollController? scrollController;
  late TicketMessagesBloc messagesBloc;
  late SendTicketBloc _sendTicketBloc;
  Ticket? parentTicket;
  FocusNode focusNode = FocusNode();

  String? title;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  void _initComponent() {
    messageController = TextEditingController();
    scrollController = ScrollController();
    Future.delayed(Duration.zero, () {
      getData();
      _sendTicketBloc = BlocProvider.of<SendTicketBloc>(context, listen: false);
    });

    scrollController!.addListener(_onScroll);
  }

  @override
  void dispose() {
    messageController!.dispose();
    scrollController!.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _initData(context);

    return SupportChatPageView(this);
  }

  void _initData(BuildContext context) {
    parentTicket = ModalRoute.of(context)!.settings.arguments as Ticket?;

    messagesBloc = BlocProvider.of<TicketMessagesBloc>(
      context,
      listen: false,
    );

    title = "#${parentTicket!.ticketId}";
  }

  void getData({bool nextPage = false}) {
    if (nextPage) {
      messagesBloc.add(GetNextTicketMessagesEvent(parentTicket!.id));
    } else {
      messagesBloc.add(GetTicketMessagesEvent(parentTicket!.id));
    }
  }

  void sendTicketStateHandler(BuildContext context, SendTicketState state) {
    if (state is AnswerTicketError) {
      AppUtil.popLoading(context);
      AppUtil.showToast(state.errorMessage);
    }

    if (state is AnswerTicketLoaded) {
      AppUtil.popLoading(context);
      getData();
    }
  }

  void _onScroll() {
    if (AppUtil.isAtBottomOfPage(scrollController!) && messagesBloc.hasMore) {
      getData(nextPage: true);
    }
  }

  void onSendTap(String ticketId, String message) {
    AppUtil.showLoading(context);
    _sendTicketBloc.add(
      PostAnswerTicketEvent(context, ticketId, message),
    );
  }
}
