import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/time_zone_util.dart';
import '../../domain/entities/ticket_message.dart';
import '../../domain/usescases/get_ticket_messages_by_ticket_id.dart';

part 'ticket_messages_event.dart';
part 'ticket_messages_state.dart';

@injectable
class TicketMessagesBloc
    extends Bloc<TicketMessagesEvent, TicketMessagesState> {
  final String _direction = "DESC";
  final List<TicketMessage> _ticketMessages = [];
  String get _lastTicketMessageTime => _ticketMessages.isNotEmpty
      ? toServerTime(_ticketMessages.last.created?.toUtc())
      : "";
  int _lastPageLength = 0;

  List<TicketMessage> get messages => _ticketMessages;
  bool get hasMore => _lastPageLength >= AppConsts.apiItemLimit;
  TicketMessagesBloc(
    this.getTicketMessagesByTicketId,
  ) : super(TicketMessagesInitial()) {
    on<GetTicketMessagesEvent>(
      (event, emit) => _getTicketMessages(event, emit),
    );

    on<GetNextTicketMessagesEvent>(
      (event, emit) => _getNextTicketMessages(event, emit),
      transformer: AppUtil.throttleDroppable(AppConsts.throttleDuration),
    );
  }

  final GetTicketMessagesByTicketId? getTicketMessagesByTicketId;

  _getTicketMessages(
    GetTicketMessagesEvent event,
    Emitter<TicketMessagesState> emit,
  ) async {
    emit(TicketMessagesLoading());
    final failureOrList = await getTicketMessagesByTicketId!.getTicketMessages(
      event.ticketId,
      _direction,
      null,
      AppConsts.apiItemLimit,
    );
    _ticketMessages.clear();
    _lastPageLength = 0;
    emit(
      failureOrList.fold(
        (failure) => TicketMessagesError(failure: failure),
        (ticketMessagesResult) {
          _ticketMessages.addAll(ticketMessagesResult);
          _lastPageLength = ticketMessagesResult.length;
          return TicketMessagesLoaded(
            ticketMessages: ticketMessagesResult,
          );
        },
      ),
    );
  }

  _getNextTicketMessages(
    GetNextTicketMessagesEvent event,
    Emitter<TicketMessagesState> emit,
  ) async {
    emit(TicketNextMessagesLoading());
    final failureOrList = await getTicketMessagesByTicketId!.getTicketMessages(
      event.ticketId,
      _direction,
      _lastTicketMessageTime,
      AppConsts.apiItemLimit,
    );
    emit(
      failureOrList.fold(
        (failure) => TicketMessagesError(failure: failure),
        (ticketMessagesResult) {
          _ticketMessages.addAll(ticketMessagesResult);
          _lastPageLength = ticketMessagesResult.length;
          return TicketMessagesLoaded(
            ticketMessages: ticketMessagesResult,
          );
        },
      ),
    );
  }
}
